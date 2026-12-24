# HQC on Arm Cortex-M4

This repository provides an optimized implementation of HQC for Arm Cortex-M4 microcontrollers, using Strided Frobenius Additive FFT (SFAFFT) to accelerate polynomial multiplication and improve overall performance. Code can be tested with QEMU emulation or deployed on an STM32L4R5 Nucleo-144 board for benchmarking.

## Attribution and Licensing

This repository is based on and modified from `HQC_with_additive_fft_M4`, originally published by ChunTaoPengim.

Original repository:

`https://github.com/ChunTaoPengim/HQC_with_additive_fft_M4`


## benchmark results

### Multiplication 
| size (bits) | 16384 | HQC-1: 17669 | 32768 | HQC-3: 35851 | HQC-5: 57637 |
| :--- |:---| :--- | :--- | :--- | :--- |
| SFAFFT | 868926 | 1164924 | 2151192 | 3532807 | 4825975 |

### HQC component
Cycle counts below match the measurements used in the paper: medians of 1,000
runs on STM32L4R5, using pqm4 `cc2c1b9` and Arm GCC 12.2.1 with `-O3`.
The paper reports these KEM results rounded to kilo-cycles.

| operation | hqc-1 | hqc-3 | hqc-5 |
| :--- | :--- | :--- | :--- |
| KeyGen | 2324227.5 | 6666893.5 | 11050135 |
| Encap  | 4217476 | 12302384 | 19995880 |
| Decap  | 7171018 | 19378729 | 31286251 |

## Prerequisites

Linux (recommended: Ubuntu) or MacOS is required to use this project.
If you are using Windows, we highly recommend using an Ubuntu virtual machine, e.g., using [Virtual Box](https://www.virtualbox.org/).

**Arm GCC Toolchain**:
- **Preferred**: Download from [Arm GNU Toolchain Downloads](https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads)(In our paper we use version 12.2.1)
- Ubuntu/Debian: `sudo apt install gcc-arm-none-eabi`
- macOS: `brew install gcc-arm-embedded`

**QEMU with Arm support**:
- Ubuntu/Debian: `sudo apt install qemu-system-arm`
- macOS: `brew install qemu`

**Python 3.9 or later** is required for the scripts in `review/`.

**For  stlink**:
- Ubuntu/Debian: `sudo apt install stlink-tools`
- macOS: `brew install stlink`

**For serial output**:
- Ubuntu/Debian: `sudo apt install python3-serial`
- Cross-platform: `pip install pyserial`

## Quick Start
We use qemu and pqm4(https://github.com/mupq/pqm4) to test and benchmark our projects:  

### Building and Running

Navigate to any project directory and use these commands:

**QEMU (Emulation)**:
```bash
cd hqc-1/                    # or any project directory
make clean                   # Required when switching test modes
make PLATFORM=qemu            # Build
make run-qemu PLATFORM=qemu   # Build and run
```

### Test multiplications

```bash
cd hqc-1/                    # or any project directory
make clean                   # Required when switching test modes
make MODE=MUL PLATFORM=qemu   # Build the multiplication test
make MODE=MUL run-qemu PLATFORM=qemu   # Build and run
```

### Test All Projects
Run from the repository root. This runs the QEMU KEM tests for HQC-1, HQC-3,
and HQC-5; multiplication and portable-C tests are separate.

```bash
./run-all-tests.sh            # Run tests for all projects
```

### Known-answer tests
Run from the repository root. This builds HQC-1, HQC-3, and HQC-5 with
`MODE=KAT`, runs them in QEMU, and compares the printed `PQCkemKAT_*.rsp` with
the official HQC KATs (`hqc_official/kats/ref/` in the parent repository,
upstream commit `6fd7ec3`) by SHA-256. The reconstructed files are kept in
`kat/`.

```bash
./run-kat-tests.sh            # Exits non-zero if any set differs
```

## Output Files

Each build generates platform-specific binaries:
- `bin/qemu.bin` - QEMU binary
- `elf/qemu.elf` - QEMU ELF (for debugging)

## Hardware Setup

### Connecting the STM32L4R5 Nucleo-144 board
- Connect the Micro-USB cable to the top of development board.

### Follow instructions in pqm4
Use the script to clone pqm4 and copy files to the directory:

```bash
./pqm4.sh
cd pqm4
```

### Config and serial output

To view output from the board, make file and connect via serial terminal, use HQC-1 as an example:


```bash
# make files
make -j4 PLATFORM=nucleo-l4r5zi MUPQ_ITERATIONS=1000 AIO=1 IMPLEMENTATION_PATH=crypto_kem/hqc-1/m4f

# flash the board (sometimes you should flash it twice)
st-flash write bin/crypto_kem_hqc-1_m4f_speed.bin 0x8000000

# connect to serial terminal:
pyserial-miniterm /dev/tty.usbmodem* 38400
```
If the last command doesn't work, try:
```bash
# connect to serial terminal (to exit the serial terminal, press Ctrl + ]):
python3 -m serial.tools.miniterm /dev/cu.usbmodem* 38400
```

### Polynomial multiplication cycles

pqm4's `speed` test only times KeyGen, Encap, and Decap. To also time the HQC
multiplication, copy this repository's `speed.c` into pqm4 (from inside
`pqm4/`), then build and flash as above:

```bash
cp ../speed.c mupq/crypto_kem/speed.c
```

The output additionally contains `mul cycles:` (the HQC-1/3/5 columns of the
Multiplication table), `enc cycles:`, and `dec cycles:`. This `speed.c` only
supports HQC; restore pqm4's file with `git -C mupq checkout crypto_kem/speed.c`.

To measure all five columns, including 16384 and 32768 bits (FFT
multiplication without CRT), run from the repository root:

```bash
python3 review/measure_cortex_m4_multiplication.py --samples 1000 \
  --port <serial-port> --output <output-dir>
```

It builds and flashes the benchmark for each parameter set, checks every
product against a reference multiplication, and prints the min/median cycles
per column. The table above reports the medians.
Timing uses pqm4's `hal_get_time()` (SysTick), with interrupts enabled.
All 1,000 pseudorandom-input samples are retained; no warm-up is discarded.

## Additional evaluation

Run from the repository root after `./pqm4.sh`.

### Memory (QEMU, no board needed)

```bash
python3 review/evaluate_cortex_m4.py
```

Builds the optimized code and the PQClean clean baseline in pqm4, checks that
the optimized and portable C KEM test vectors match, and prints Flash, peak RAM,
and stack in bytes (optimized / PQClean; Arm GCC 12.2.1):

| Set | Flash | Peak RAM | KeyGen stack | Encap stack | Decap stack |
| --- | ---: | ---: | ---: | ---: | ---: |
| HQC-1 | 291,683 / 18,196 | 76,224 / 65,524 | 49,316 / 33,528 | 59,636 / 51,312 | 66,436 / 55,768 |
| HQC-3 | 367,793 / 20,412 | 144,748 / 129,388 | 91,028 / 65,552 | 112,244 / 101,520 | 125,860 / 110,536 |
| HQC-5 | 457,285 / 25,780 | 225,860 / 205,596 | 136,724 / 103,640 | 174,284 / 161,392 | 196,076 / 175,848 |

Peak RAM is `.data + .bss` plus the largest stack. On the STM32L4R5 board,
Flash and stack are identical and peak RAM is 75,780 / 144,300 / 225,412 bytes,
because the board HAL uses less `.data` and `.bss`.

### Memory (board, FAFFT baseline)

Both implementations were measured on STM32L4R5 using Arm GCC 12.2.1, `-O3`,
pqm4 `cc2c1b9`, and the same stack-test harness at 120 MHz. The FAFFT baseline
is from `HQC_with_additive_fft_M4` revision `b32fbdbe`. Stack is the maximum of
five canary runs per operation; all 30 KEM key checks passed.

```bash
git clone https://github.com/ChunTaoPengim/HQC_with_additive_fft_M4.git /tmp/hqc-fafft-baseline
git -C /tmp/hqc-fafft-baseline checkout b32fbdbe
python3 review/compare_fafft_resources.py --baseline /tmp/hqc-fafft-baseline \
  --port /dev/cu.usbmodem1303 --output /tmp/hqc-fair-resources
```

All sizes are bytes. Flash is the implementation archive's code and read-only
constants. Static RAM is the complete stack-test executable's `.data + .bss`,
including the same global KEM buffers for both implementations. Peak RAM is
static RAM plus maximum stack usage.

| Set | Implementation | Flash | Static RAM | KeyGen stack | Encap stack | Decap stack | Max stack | Peak RAM |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| HQC-1 | FAFFT baseline | 226,915 | 11,480 | 42,528 | 52,856 | 59,656 | 59,656 | 71,136 |
| HQC-1 | SFAFFT | 291,683 | 9,344 | 49,316 | 59,636 | 66,436 | 66,436 | 75,780 |
| HQC-3 | FAFFT baseline | 259,387 | 20,576 | 84,544 | 105,776 | 119,392 | 119,392 | 139,968 |
| HQC-3 | SFAFFT | 367,793 | 18,440 | 91,028 | 112,244 | 125,860 | 125,860 | 144,300 |
| HQC-5 | FAFFT baseline | 367,351 | 31,472 | 111,832 | 141,064 | 162,900 | 162,900 | 194,372 |
| HQC-5 | SFAFFT | 457,285 | 29,336 | 136,724 | 174,284 | 196,076 | 196,076 | 225,412 |

Strided pointwise multiplication uses 8 KiB of input-layout/product buffers
in HQC-1 and HQC-3, and 16 KiB in HQC-5. HQC-1 also uses Karatsuba scratch;
HQC-3/HQC-5 retain another 8/16 KiB of inner-FFT evaluation buffers. HQC-5's
two 16 KiB workspaces coexist, accounting for most of its 33,220/33,176-byte
Encap/Decap stack increases. Smaller CRT workspaces partially offset the
pointwise-buffer costs in HQC-1/HQC-3. These are selected workspace sizes,
not total net increases in peak RAM.

### Multiplication share of KEM operations (board)

```bash
python3 review/build_cortex_m4_profile.py 1 --output <output-dir>   # also 3 and 5
st-flash write <output-dir>/hqc-1-profile.bin 0x8000000
# save the serial output (38400 baud) to hqc-1.log, then:
python3 review/summarize_cortex_m4_profile.py hqc-1.log
```

The profiler runs 1,000 KEM operations and times the multiplication calls
inside them; the summary prints the share of cycles spent in multiplication:

| Set | KeyGen | Encap | Decap |
| --- | ---: | ---: | ---: |
| HQC-1 | 51% | 53% | 47% |
| HQC-3 | 53% | 56% | 54% |
| HQC-5 | 44% | 46% | 45% |

### Sparse modulus (no board needed)

```bash
python3 review/derive_beta.py
```

Recovers the minimal polynomial of beta used by the sparse modulus and prints
`PASS` if it is consistent and irreducible.

## Development

- `common/`: Shared build system, HAL, and utilities
- `common/common.mk`: Common Makefile infrastructure
- `common/qemu.mk`: QEMU-specific build configuration
