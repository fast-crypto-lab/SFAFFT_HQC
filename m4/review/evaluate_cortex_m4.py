#!/usr/bin/env python3
"""Reproduce Cortex-M4 stack, flash, RAM, and differential-vector checks."""

import hashlib
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
PQM4 = ROOT / "pqm4"
BASELINES = {"1": "hqc-128", "3": "hqc-192", "5": "hqc-256"}


def run(command, *, capture=False):
    print("+", " ".join(map(str, command)))
    return subprocess.run(command, cwd=PQM4, check=True, text=True,
                          stdout=subprocess.PIPE if capture else None).stdout


def make(implementation, *targets):
    run(["make", "PLATFORM=mps2-an386", "AIO=1", "MUPQ_ITERATIONS=1",
         f"IMPLEMENTATION_PATH={implementation}", *targets])


def implementation_name(path):
    return str(path).replace("/", "_")


def stack_result(implementation):
    relative = str(implementation).lstrip("/")
    result = PQM4 / "benchmarks/stack" / relative / "frommake"
    text = result.read_text()
    values = [int(value) for value in re.findall(r"(?:keypair|encaps|decaps) stack usage:\n(\d+)", text)]
    size_line = text.splitlines()[1].split()
    return values, tuple(map(int, size_line[:4]))


def library_size(implementation):
    archive = PQM4 / "obj" / f"lib{implementation_name(implementation)}.a"
    line = run(["arm-none-eabi-size", "-t", archive], capture=True).splitlines()[-1]
    return tuple(map(int, line.split()[:4]))


def testvectors(implementation):
    name = implementation_name(implementation)
    elf = f"elf/{name}_testvectors.elf"
    make(implementation, elf)
    return subprocess.check_output([
        "qemu-system-arm", "-M", "mps2-an386", "-nographic", "-semihosting",
        "-kernel", str(PQM4 / elf)])


def stage(source, destination, architecture):
    shutil.copytree(source / "src/common", destination)
    if architecture == "m4":
        shutil.copytree(source / "src/m4", destination, dirs_exist_ok=True)
    else:
        shutil.copy2(source / "src/portable_c/parameters.h", destination / "parameters.h")


def main():
    if not (PQM4 / ".git").is_dir():
        raise SystemExit("run ./pqm4.sh first")

    rows = []
    with tempfile.TemporaryDirectory(prefix="hqc-cortex-m4-") as temporary:
        temporary = Path(temporary).resolve()
        for level, baseline_name in BASELINES.items():
            source = ROOT / f"hqc-{level}"
            optimized = temporary / "crypto_kem" / f"hqc-{level}" / "m4f"
            portable = temporary / "crypto_kem" / f"hqc-{level}-portable" / "clean"
            stage(source, optimized, "m4")
            stage(source, portable, "portable")

            make(optimized, f"run-hqc-{level}-stack-tests", "libs")
            optimized_stack, optimized_elf = stack_result(optimized)
            optimized_library = library_size(optimized)

            baseline = Path("mupq/pqclean/crypto_kem") / baseline_name / "clean"
            make(baseline, f"run-{baseline_name}-stack-tests", "libs")
            baseline_stack, baseline_elf = stack_result(baseline)
            baseline_library = library_size(baseline)

            optimized_vectors = testvectors(optimized)
            portable_vectors = testvectors(portable)
            if optimized_vectors != portable_vectors:
                raise SystemExit(f"HQC-{level}: optimized and portable vectors differ")

            rows.append((
                level, optimized_library[0], baseline_library[0],
                optimized_elf[1] + optimized_elf[2] + max(optimized_stack),
                baseline_elf[1] + baseline_elf[2] + max(baseline_stack),
                *optimized_stack, *baseline_stack,
                hashlib.sha256(optimized_vectors).hexdigest()))

    print("\n| set | flash opt/base | peak RAM opt/base | stack KG | stack Enc | stack Dec | vectors SHA-256 |")
    print("| --- | ---: | ---: | ---: | ---: | ---: | --- |")
    for row in rows:
        level, flash, base_flash, ram, base_ram, kg, enc, dec, base_kg, base_enc, base_dec, digest = row
        print(f"| HQC-{level} | {flash:,}/{base_flash:,} | {ram:,}/{base_ram:,} | "
              f"{kg:,}/{base_kg:,} | {enc:,}/{base_enc:,} | {dec:,}/{base_dec:,} | `{digest}` |")


if __name__ == "__main__":
    main()
