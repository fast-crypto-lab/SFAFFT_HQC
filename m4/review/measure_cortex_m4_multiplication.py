#!/usr/bin/env python3
"""Build and flash three STM32L4R5 benchmarks; verify 1,000 random-input SysTick samples per column."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import statistics
import subprocess
import time

import serial

ROOT = Path(__file__).resolve().parents[1]


def source_metadata(root):
    commit = None
    if (root / ".git").exists():
        commit = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=root, text=True).strip()
    paths = sorted(path for pattern in ("hqc-*/src/**/*", "review/*.py", "review/*.c")
                   for path in root.glob(pattern) if path.is_file())
    return {"source_commit": commit,
            "source_sha256": {str(path.relative_to(root)): hashlib.sha256(path.read_bytes()).hexdigest()
                              for path in paths}}


def carryless_mul(a, b):
    """Independent binary-polynomial Karatsuba; no implementation kernels."""
    width = max(a.bit_length(), b.bit_length())
    if width <= 256:
        product = 0
        while a:
            lowest = a & -a
            product ^= b << (lowest.bit_length() - 1)
            a ^= lowest
        return product
    half = (width + 1) // 2
    mask = (1 << half) - 1
    al, ah = a & mask, a >> half
    bl, bh = b & mask, b >> half
    low = carryless_mul(al, bl)
    high = carryless_mul(ah, bh)
    middle = carryless_mul(al ^ ah, bl ^ bh) ^ low ^ high
    return low ^ (middle << half) ^ (high << (2 * half))


def summarize(raw, sizes, samples=1000):
    if "MULTIPLICATION COMPLETE" not in raw or "FAIL" in raw:
        raise ValueError("benchmark did not complete")
    rows = re.findall(r"SAMPLE bits=(\d+) trial=(\d+) cycles=(\d+) sha256=([0-9a-f]{64})", raw)
    if len(rows) != samples * len(sizes):
        raise ValueError("unexpected sample count")
    state = 0x6d2b79f5

    def random_word():
        nonlocal state
        state ^= (state << 13) & 0xffffffff
        state ^= state >> 17
        state ^= (state << 5) & 0xffffffff
        return state

    result = {}
    position = 0
    for bits in sizes:
        values = []
        for run in range(samples):
            size, trial, cycles, digest = rows[position]
            position += 1
            if int(size) != bits or int(trial) != run:
                raise ValueError(f"missing or duplicate trials for {bits}")
            a, b = bytearray(), bytearray()
            for _ in range((bits + 31) // 32):
                a.extend(random_word().to_bytes(4, "little"))
                b.extend(random_word().to_bytes(4, "little"))
            mask = (1 << bits) - 1
            product = carryless_mul(int.from_bytes(a, "little") & mask,
                                    int.from_bytes(b, "little") & mask)
            if bits in (17669, 35851, 57637):
                product = (product & mask) ^ (product >> bits)
                byte_count = ((bits + 63) // 64) * 8
            else:
                byte_count = bits // 4
            expected = hashlib.sha256(product.to_bytes(byte_count, "little")).hexdigest()
            if digest != expected:
                raise ValueError(f"independent multiplication mismatch: bits={bits}, run={run}")
            values.append(int(cycles))
            if run % 100 == 0:
                print(f"{bits}: verified {run + 1}/{samples}", flush=True)
        result[str(bits)] = dict(samples=values, min=min(values), median=statistics.median(values),
                                 mean=statistics.mean(values), max=max(values), verified=samples,
                                 discarded_samples=0)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--samples", type=int, choices=(1000,), default=1000)
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    results = {"method": "pqm4 hal_get_time (SysTick); interrupts enabled; 1000 pseudorandom-input samples; no discarded warm-up; seed 0x6d2b79f5; host independent product SHA-256 checks",
               "clock_hz": 20000000,
               "compiler": subprocess.check_output(["arm-none-eabi-gcc", "--version"], text=True).splitlines()[0],
               **source_metadata(ROOT),
               "pqm4_commit": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT / "pqm4", text=True).strip(),
               "columns": {}, "firmware_sha256": {}}
    for level, sizes in [(1, [16384, 17669]), (3, [32768, 35851]), (5, [57637])]:
        folder = output / f"hqc-{level}"
        folder.mkdir(exist_ok=True)
        with (folder / "build.log").open("w") as log:
            subprocess.run(["python3", str(ROOT / "review/build_cortex_m4_profile.py"), str(level),
                            "--benchmark", "multiplication", "--multiplication-samples", str(args.samples),
                            "--output", str(folder)],
                           stdout=log, stderr=subprocess.STDOUT, check=True)
        binary = folder / f"hqc-{level}-multiplication.bin"
        results["firmware_sha256"][str(level)] = hashlib.sha256(binary.read_bytes()).hexdigest()
        print(f"HQC-{level}: built; checking and measuring {sizes}", flush=True)
        with serial.Serial(args.port, 38400, timeout=1) as uart:
            uart.reset_input_buffer()
            with (folder / "flash.log").open("w") as log:
                subprocess.run(["st-flash", "--reset", "write", str(binary), "0x08000000"],
                               stdout=log, stderr=subprocess.STDOUT, check=True)
            deadline = time.monotonic() + 1800
            started = False
            lines = []
            with (folder / "uart.log").open("w") as log:
                while time.monotonic() < deadline:
                    line = uart.readline().decode("ascii", errors="replace").strip()
                    if not line:
                        continue
                    log.write(line + "\n")
                    log.flush()
                    if line == "MULTIPLICATION BEGIN":
                        started = True
                    if started:
                        lines.append(line)
                    if line.startswith("CHECK"):
                        print(line, flush=True)
                    if started and line == "MULTIPLICATION END":
                        break
                else:
                    raise TimeoutError(f"HQC-{level}: UART timed out")
        columns = summarize("\n".join(lines), sizes, args.samples)
        results["columns"].update(columns)
        (output / "results.json").write_text(json.dumps(results, indent=2) + "\n")
        for bits, column in columns.items():
            print(f"{bits}: min={column['min']} median={column['median']} "
                  f"mean={column['mean']} max={column['max']} PASS ({args.samples}/{args.samples})", flush=True)


if __name__ == "__main__":
    main()
