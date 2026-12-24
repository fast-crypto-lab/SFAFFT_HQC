# Sfafft with HQC
Sfafft and its applications on HQC
## Contents

#### HQC implementations: 
1.  `hqc_official/` : contains the official x86_64 and reference code cloned from the official website (https://gitlab.com/pqc-hqc/hqc/)
```
hqc_official/
├── CMakeLists.txt           # Project-specific build configuration
├── lib/                     # Libraries
|    └── fips202/            # Reference implementation for FIPS202
└── src/                     # Implementation files
     ├── common/             # Common files shared across all implementations
     ├── ref/                # Reference implementation
     └── x86_64/             # Optimized implementation for x86_64 (AVX2 with PCLMULDQD)
```

2.  `hqc-fft/` : contains our optimization for x86_64, GFNI, Apple M1 and Arm Cortex-a72. We use symbolic link for unchanged files in the official package.
```
hqc-fft/
├── Makefile                 # Project-specific build configuration
├── benchmark/               # Benchmark tools. (a symbolic link to benchmarktool/)
├── lib/                     # Libraries
|    └── fips202/            # Reference implementation for FIPS202. (a symbolic link to hqc_official/lib/fips202/)
├── src/                     # Implementation files
|    ├── a72/                # Optimized HQC implementation for Arm Cortex-a72. (Armv8 without crypto extension)
|    ├── armv8/              # Optimized HQC implementation for Armv8. (with crypto extension)
|    ├── cachekey/           # Interface, structures, and implementations for supporting common input transform functionalities.
|    ├── code_x86/           # Optimized RS encoder and RM decoder on x86 platforms. (AVX2 and GFNI)
|    ├── common/             # Common files shared across all implementations. (a symbolic link to hqc_official/src/common/)
|    ├── ref/                # Reference implementation. (a symbolic link to hqc_official/src/ref/)
|    └── x86_official/       # Optimized implementation for x86_64. (a symbolic link to hqc_official/src/x86_64/)
└── tests/                   # Unit-testers and benchmarkers.
```
The polynomial multiplication comes straight from `bitpolymul_src/`: the Makefile
compiles the selected library out of its own directory, so `lib/` holds no
symbolic links for it.

#### Libraries for multiplication for bit-polynomials : bitpolymul_src/

```
bitpolymul_src/               # Libraries for multiplication for bit-polynomials
├── gf256x2_sfafft/           # SFAFFT on GF(256^2): GFNI and Cortex-A72 implementations
|    ├── include/             # Public headers
|    └── src/
|         ├── common/         # Platform-independent half, always compiled in
|         ├── ref/            # Portable C
|         ├── avx2gfni/       # x86-64 with AVX2, PCLMULQDQ and GFNI
|         └── neon/           # Armv8-A NEON without the crypto extension (Cortex-A72)
└── gf264_sfafft/             # SFAFFT on GF(2^64): x86 AVX2 and Apple M1 implementations
     ├── include/             # Public headers
     └── src/
          ├── common/         # Platform-independent half, always compiled in
          ├── ref/            # Portable C
          ├── avx2/           # x86-64 with AVX2 and PCLMULQDQ
          └── neon_pmull64/   # Armv8-A NEON with the crypto extension, i.e. PMULL64 (Apple M1)
```

The two libraries cover different instruction sets on purpose. `gf264_sfafft`
multiplies over GF(2^64) and its NEON code needs PMULL64, so it requires the
Armv8 crypto extension. `gf256x2_sfafft` is byte-oriented and its NEON code
stays within baseline Armv8-A, such as the Cortex-A72 in the Raspberry Pi 4.

#### Benchmark tools : benchmarktool/

#### Arm Cortex-M4 implementation : m4/

HQC with SFAFFT for the STM32L4R5 (Cortex-M4F), built with pqm4 or under QEMU.
It has its own build and test instructions in `m4/README.md`. It is based on
https://github.com/ChunTaoPengim/HQC_with_additive_fft_M4, released under CC0
(`m4/LICENSE`).

#### Measurements behind the paper's tables : bench-20261001/

The output directories of the benchmark drivers (see Benchmark below) for the
three machines the paper reports: `gfni0` (AMD EPYC 9754), `m1` (Apple M1) and
`pi4` (Raspberry Pi 4). Each holds `env.txt` and the `results.tsv` medians;
`*/ccpy26/` holds the re-measured outputs of the [CCPY26] artifact.

## License

Released into the public domain under the Unlicense (`LICENSE`).
`hqc_official/` keeps the upstream HQC license and `m4/` keeps its CC0 notice;
both are public-domain dedications as well.

## Makefile guide

This guide explains how to use the Makefile to build and test different configurations of the implementation.

### Basic Usage

```bash
cd hqc-fft
make TARGET=<multiplication> PLATFORM=<instruction set> PROJ=<parameter set>
```

The default setting is `TARGET=gf264_sfafft PLATFORM=ref PROJ=hqc-1`, which
builds the portable-C SFAFFT over GF(2^64) for HQC parameter set 1.

### Configuration Options

#### TARGET - Where the polynomial multiplication comes from

- `gf264_sfafft` - Our SFAFFT over GF(2^64). (`bitpolymul_src/gf264_sfafft`)
- `gf256x2_sfafft` - Our SFAFFT over GF(256^2). (`bitpolymul_src/gf256x2_sfafft`)
- `hqc_official` - The official HQC multiplication, without SFAFFT. This is the baseline the paper compares against and uses no bitpolymul library.

#### PLATFORM - The instruction set

For the two SFAFFT targets this selects `bitpolymul_src/$(TARGET)/src/$(PLATFORM)`,
which is compiled together with `src/common` of the same library.

- `ref` - Portable C, runs on every platform
- `avx2` - x86-64 with AVX2 and PCLMULQDQ
- `avx2gfni` - x86-64 with AVX2, PCLMULQDQ and GFNI
- `neon` - Armv8-A NEON without the crypto extension (Cortex-A72, e.g. Raspberry Pi 4)
- `neon_pmull64` - Armv8-A NEON with the crypto extension, i.e. PMULL64 (Apple M1)

Not every pair exists. The available combinations are:

|                  | `ref` | `avx2` | `avx2gfni` | `neon` | `neon_pmull64` |
|------------------|:-----:|:------:|:----------:|:------:|:--------------:|
| `gf264_sfafft`   |   x   |    x   |            |        |        x       |
| `gf256x2_sfafft` |   x   |        |      x     |    x   |                |
| `hqc_official`   |   x   |    x   |            |    x   |        x       |

An unsupported pair stops the build with a message listing what is available for
that target.

#### PROJ - Parameter Sets

Choose one of three HQC parameter sets:

- `hqc-1` - HQC parameter set 1
- `hqc-3` - HQC parameter set 3
- `hqc-5` - HQC parameter set 5

#### Examples

```bash
make                                                        # gf264_sfafft, ref, hqc-1
make TARGET=gf264_sfafft   PLATFORM=avx2         PROJ=hqc-3
make TARGET=gf256x2_sfafft PLATFORM=avx2gfni     PROJ=hqc-1  # if your CPU has GFNI
make TARGET=gf264_sfafft   PLATFORM=neon_pmull64 PROJ=hqc-1  # on an Apple M1
make TARGET=gf256x2_sfafft PLATFORM=neon         PROJ=hqc-1  # on a Raspberry Pi 4
make TARGET=hqc_official   PLATFORM=avx2         PROJ=hqc-1  # the official AVX2 baseline
```

#### Testing

After compiling, run the following commands to test and benchmark different components.

```bash
./bin/gf2x-test
./bin/hqc-test
./bin/code-test
```

That is all it takes on x86-64, where the cycle count comes from `rdtsc`. Two
platforms need one step first, because on both the counter is privileged.

**Raspberry Pi 4, and any AArch64 Linux.** Build and load the `enable_ccr`
kernel module once per boot. Without it the `mrs PMCCNTR_EL0` in
`benchmark/benchmark.h` traps and the tester dies with SIGILL. Building it needs
the headers for the running kernel; `benchmark/enable_ccr/README.md` covers that
and what to do when the headers tree turns out to be incomplete:

```bash
(cd benchmark/enable_ccr && make && sudo insmod enable_ccr.ko)
./bin/hqc-test
```

**Apple M1.** Run the testers as root. The M1 counter is read through the
kernel's private `kperf` interface (`benchmark/m1cycles.c`) and only root may
configure it; without `sudo` the setup calls fail and the reported counts are
meaningless:

```bash
sudo ./bin/gf2x-test
sudo ./bin/hqc-test
sudo ./bin/code-test
```

Building with `CYCLES=systime` sidesteps both — no module, no root — at the cost
of measuring wall-clock nanoseconds instead of cycles. See the Benchmark section.

## Known-answer tests

`hqc-kat` builds the NIST KAT driver from the official package against whichever
TARGET, PLATFORM and PROJ are selected. It writes
`PQCkemKAT_<CRYPTO_SECRETKEYBYTES>.{req,rsp}` into the working directory, where
the number is 2321 for `hqc-1`, 4602 for `hqc-3` and 7333 for `hqc-5`.

`hqc_official/kats/ref/$(PROJ)/` holds upstream's own vectors for the commit this
tree is based on, so a build can be checked against them directly:

```bash
cd hqc-fft
make TARGET=gf256x2_sfafft PLATFORM=avx2gfni PROJ=hqc-1 hqc-kat && ./bin/hqc-kat
cmp PQCkemKAT_2321.rsp ../hqc_official/kats/ref/hqc-1/PQCkemKAT_2321.rsp
```

`cmp` printing nothing is the result: 100 records of pk, sk, ct and ss matching
the official implementation exactly. Every supported TARGET and PLATFORM does,
for every parameter set, which is the property the SFAFFT work has to preserve.
`hqc_official/PROVENANCE.md` records which upstream commit those vectors and the
source beside them come from.


## Benchmark

Three drivers, all run from the repository root. Each writes a directory holding
`env.txt` (host, CPU, commit, and every knob that was set), `raw.log`,
`results.tsv`, `results.csv` and `table.tex`.

```bash
sudo ./benchmarktool/bench_quiesce.sh        # turbo off, SMT off, governor performance
./benchmarktool/bench_run.sh                 # KEM: keygen, encaps, decaps
WHAT=mul ./benchmarktool/bench_run.sh        # vect_mul, HQC's ring multiplication
./benchmarktool/bench_run_polymul.sh         # the multiplication libraries, swept by length
sudo ./benchmarktool/bench_quiesce.sh --restore
```

On Apple Silicon run `bench_run_m1.sh` in place of `bench_run.sh`; it takes the
same options and writes the same files. `bench_quiesce.sh` does not apply there.

### What each measures

| driver | binary | reports | keyed by |
|---|---|---|---|
| `bench_run.sh` (`WHAT=kem`) | `hqc-test` | keygen, encaps, decaps | target, platform, parameter set |
| `bench_run.sh` `WHAT=mul` | `gf2x-test` | `vect_mul` | target, platform, parameter set |
| `bench_run_polymul.sh` | `polymul*test` | `bitmul`, `inp_tr` | library, platform, length |

`WHAT=mul` is the multiplication as HQC calls it, which is how the SFAFFT
backends compare against the official Toom–Cook–Karatsuba one.
`bench_run_polymul.sh` is the standalone sweep over polynomial lengths.

### Selecting configurations

`CONFIGS` and `PROJS` for the two `bench_run` drivers; `LIBS` for the polymul
one. All default from the host architecture.

```bash
CONFIGS="gf256x2_sfafft/avx2gfni" PROJS="hqc-1 hqc-5" ./benchmarktool/bench_run.sh
LIBS="gf264_sfafft/ref gf256x2_sfafft/ref" ./benchmarktool/bench_run_polymul.sh
REPEAT=5 PIN=4 OUT=bench-epyc ./benchmarktool/bench_run.sh
```

Valid `CONFIGS` pairs are the `TARGET`/`PLATFORM` combinations above. `LIBS`
pairs use each library's own `PROJ` vocabulary, which differ:
`gf264_sfafft` takes `ref`, `avx2` or `neon_pmull64`; `gf256x2_sfafft` takes
`ref`, `gfni` or `neon`.

### Where the cycles come from

`CYCLES=hw`, the default, reads the hardware counter: `rdtsc` on x86-64,
`PMCCNTR_EL0` on AArch64, kperf on Apple Silicon. x86-64 needs nothing; the other
two do, and the drivers stop with an explanation rather than produce nonsense.

**Raspberry Pi 4** — build and load the kernel module once per boot, then
benchmark. It needs the headers for the running kernel; if `make` reports
"Kernel configuration is invalid", `benchmarktool/enable_ccr/README.md` says how
to repair the headers tree:

```bash
sudo apt-get install raspberrypi-kernel-headers
(cd benchmarktool/enable_ccr && make && sudo insmod enable_ccr.ko)
./benchmarktool/bench_run.sh
```

**Apple M1** — the driver runs the testers under `sudo` for you, so give it the
credential first and it will not prompt mid-sweep:

```bash
sudo -v
./benchmarktool/bench_run_m1.sh
```

**Either, without the privilege** — `CYCLES=systime` measures wall-clock
nanoseconds through `clock_gettime(CLOCK_MONOTONIC)`; no module, no root:

```bash
CYCLES=systime ./benchmarktool/bench_run.sh
```

The unit is recorded in `env.txt` and printed beside every result, so cycles and
nanoseconds are never confused.

### Method

Turbo and SMT must be off, which is what `bench_quiesce.sh` arranges and
restores; the drivers refuse to run otherwise. `ALLOW_NOISY=1` overrides that
for a quick look, but those numbers are not publishable.
