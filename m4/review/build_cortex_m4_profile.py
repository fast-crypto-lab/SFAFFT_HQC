#!/usr/bin/env python3
"""Build the Cortex-M4 polynomial/KEM profiler for one HQC parameter set."""

import argparse
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
PQM4 = ROOT / "pqm4"
ARCH = ["-mcpu=cortex-m4", "-mthumb", "-mfloat-abi=hard", "-mfpu=fpv4-sp-d16"]


def instrument_hqc(source):
    pattern = r"(PQCLEAN_HQC(?:128|192|256)_CLEAN_vect_mul(?:_2)?\([^;\n]*\);)"

    def instrument(match):
        return ("{ uint64_t profile_start=hal_get_time(); " + match[1] +
                " profile_mul_cycles += hal_get_time()-profile_start; ++profile_mul_calls; }")

    source, count = re.subn(pattern, instrument, source)
    if count != 3:
        raise ValueError(f"expected three KEM multiplication call sites, found {count}")
    return ("#include \"hal.h\"\nextern uint64_t profile_mul_cycles;\n"
            "extern unsigned profile_mul_calls;\n" + source)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("level", choices=("1", "3", "5"))
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--portable", action="store_true",
                        help="build the same profiler with the portable-C backend")
    parser.add_argument("--benchmark", choices=("profile", "multiplication"), default="profile")
    parser.add_argument("--multiplication-samples", type=int, choices=(1000,), default=1000)
    args = parser.parse_args()
    if not (PQM4 / ".git").is_dir():
        parser.error("run ./pqm4.sh first")

    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    backend = "portable_c" if args.portable else "m4"
    source_dirs = [ROOT / f"hqc-{args.level}/src/common", ROOT / f"hqc-{args.level}/src/{backend}"]
    sources = sorted(str(path) for directory in source_dirs for pattern in ("*.c", "*.S")
                     for path in directory.glob(pattern))
    if args.benchmark == "profile":
        original = source_dirs[0] / "hqc.c"
        stage = output / f"hqc-{args.level}-instrumented"
        stage.mkdir(exist_ok=True)
        instrumented = stage / "hqc.c"
        instrumented.write_text(instrument_hqc(original.read_text()))
        sources[sources.index(str(original))] = str(instrumented)
    sources += [str(PQM4 / path) for path in (
        "mupq/common/fips202.c", "mupq/common/sp800-185.c",
        "mupq/common/nistseedexpander.c", "common/keccakf1600.S",
        "common/aes.c", "common/aes-encrypt.S", "common/aes-keyschedule.S",
        "common/aes-publicinputs.c", "common/aes-publicinputs.S",
        "mupq/common/sha2.c", "common/crypto_hashblocks_sha512_inner32.s",
        "common/crypto_hashblocks_sha512.c")]
    suffix = ("portable-" if args.portable else "") + args.benchmark
    elf = output / f"hqc-{args.level}-{suffix}.elf"
    binary = output / f"hqc-{args.level}-{suffix}.bin"
    command = ["arm-none-eabi-gcc", *ARCH, "-O3", "-g3", "-std=gnu99", "-fno-common",
               "-DMUPQ", "-DPQM4", f"-DHQC_LEVEL={args.level}", "-Wl,--gc-sections",
               "--specs=nosys.specs", "-ffreestanding", "-nostartfiles", "-DSTM32L4",
               "-DSTM32L4R5ZI", "-o", str(elf),
               str(ROOT / ("review/bench_cortex_m4_multiplication.c" if args.benchmark == "multiplication"
                           else "review/bench_cortex_m4_profile.c")),
               *sources, *("-I" + str(directory) for directory in source_dirs),
               "-I" + str(PQM4 / "common"), "-I" + str(PQM4 / "mupq/common"),
               "-I" + str(PQM4 / "libopencm3/include"),
               "-T" + str(PQM4 / "ldscripts/nucleo-l4r5zi.ld"),
               "-L" + str(PQM4 / "libopencm3/lib"), str(PQM4 / "common/hal-opencm3.c")]
    if args.benchmark == "multiplication":
        command.append(f"-DMULTIPLICATION_SAMPLES={args.multiplication_samples}")
    command += ["-Wl,--wrap=" + symbol for symbol in
                ("_sbrk", "_close", "_isatty", "_kill", "_lseek", "_read", "_write",
                 "_fstat", "_getpid")]
    command += ["-Wl,--start-group", "-lc", "-lgcc", "-lopencm3_stm32l4", "-lm",
                "-Wl,--end-group"]
    subprocess.run(command, check=True)
    subprocess.run(["arm-none-eabi-objcopy", "-Obinary", str(elf), str(binary)], check=True)
    print(binary)


if __name__ == "__main__":
    main()
