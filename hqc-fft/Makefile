ifeq ($(ROOT),)
ROOT:=.
endif

CC := gcc

CFLAGS:=-O3 -std=c99 -fpermissive -Wno-error=incompatible-pointer-types -Wall -Wextra

# CYCLES selects the timer benchmark.h uses:
#   hw      (default) hardware cycle counter: rdtsc on x86, PMCCNTR_EL0 on
#           aarch64 (the latter needs the enable_ccr module; see
#           benchmark/enable_ccr/README.md).
#   systime wall-clock nanoseconds via clock_gettime(CLOCK_MONOTONIC). Needs no
#           privileged counter or kernel module, at the cost of wall-clock
#           resolution; -D_POSIX_C_SOURCE exposes clock_gettime under -std=c99.
CYCLES ?= hw
ifeq ($(CYCLES),systime)
CFLAGS += -DCONFIG_BENCH_SYSTIME -D_POSIX_C_SOURCE=199309L
else ifneq ($(CYCLES),hw)
$(error CYCLES="$(CYCLES)" is not recognised. Use hw or systime)
endif

# PROFILE=1 also measures the cycles spent in polynomial multiplication inside
# each KEM operation (benchmark/kem_prof.h); hqc-test then reports that share
# next to the KeyGen/Encaps/Decaps totals. Off by default: the binary is then
# identical to a build without this option.
PROFILE ?= 0
ifeq ($(PROFILE),1)
CFLAGS += -D_PROFILE_KEM_
endif

SHA3_SRC:=$(ROOT)/lib/fips202/fips202.c
SHA3_INCLUDE:=-I $(ROOT)/lib/fips202

SRC        := $(ROOT)/src
BITPOLYMUL := $(ROOT)/../bitpolymul_src
LIB        :=

# ---------------------------------------------------------------------------
#   make TARGET=<multiplication> PLATFORM=<instruction set> PROJ=<parameter set>
#
# TARGET names the directory the polynomial multiplication comes from:
#
#   gf264_sfafft     our SFAFFT over GF(2^64)    bitpolymul_src/gf264_sfafft
#   gf256x2_sfafft   our SFAFFT over GF(256)^2   bitpolymul_src/gf256x2_sfafft
#   hqc_official     the official HQC multiplication, no SFAFFT (the baseline
#                    the paper compares against; uses no bitpolymul library)
#
# PLATFORM names the instruction set.  For the two SFAFFT targets it selects
# bitpolymul_src/$(TARGET)/src/$(PLATFORM), compiled together with src/common
# of the same library:
#
#   ref            portable C, runs anywhere
#   avx2           x86-64 with AVX2 and PCLMULQDQ
#   avx2gfni       x86-64 with AVX2, PCLMULQDQ and GFNI
#   neon           Armv8-A NEON without the crypto extension (Cortex-A72)
#   neon_pmull64   Armv8-A NEON with the crypto extension, i.e. PMULL64 (Apple M1)
#
# Not every pair exists: the two libraries deliberately cover different
# instruction sets, which is the point of having both.  Available combinations:
#
#                    ref   avx2   avx2gfni   neon   neon_pmull64
#   gf264_sfafft      x      x                          x
#   gf256x2_sfafft    x               x         x
#   hqc_official      x      x                  x       x
#
# PROJ is the HQC parameter set: hqc-1, hqc-3 or hqc-5.
#
# Examples:
#   make                                              # gf264_sfafft, ref, hqc-1
#   make TARGET=gf256x2_sfafft PLATFORM=avx2gfni PROJ=hqc-3
#   make TARGET=hqc_official   PLATFORM=avx2          # the official AVX2 baseline
# ---------------------------------------------------------------------------

TARGET   ?= gf264_sfafft
PLATFORM ?= ref
PROJ     ?= hqc-1

# --- resolve TARGET ---------------------------------------------------------

ifeq ($(TARGET),hqc_official)

USE_SFAFFT := 0
ifeq (,$(filter $(PLATFORM),ref avx2 neon neon_pmull64))
$(error PLATFORM="$(PLATFORM)" is not available for TARGET=hqc_official. Available: ref avx2 neon neon_pmull64)
endif

else

USE_SFAFFT   := 1
POLYMUL_ROOT := $(BITPOLYMUL)/$(TARGET)
ifeq (,$(wildcard $(POLYMUL_ROOT)/src))
$(error TARGET="$(TARGET)" is not a library under $(BITPOLYMUL). Available: $(patsubst $(BITPOLYMUL)/%/src,%,$(wildcard $(BITPOLYMUL)/*/src)) hqc_official)
endif
ifeq (,$(wildcard $(POLYMUL_ROOT)/src/$(PLATFORM)))
$(error PLATFORM="$(PLATFORM)" is not available for TARGET="$(TARGET)". Available: $(filter-out common,$(notdir $(wildcard $(POLYMUL_ROOT)/src/*))))
endif

# src/common holds the platform-independent half of the library and is always
# compiled in alongside the selected src/$(PLATFORM).
POLYMUL_DIRS    := $(POLYMUL_ROOT)/src/common $(POLYMUL_ROOT)/src/$(PLATFORM)
POLYMUL_SRCS    := $(foreach d,$(POLYMUL_DIRS),$(wildcard $(d)/*.c))
POLYMUL_OBJS    := $(notdir $(POLYMUL_SRCS:.c=.o))
POLYMUL_INCLUDE := $(addprefix -I,$(POLYMUL_DIRS)) -I$(POLYMUL_ROOT)/include

endif

# --- resolve PLATFORM -------------------------------------------------------
#
# The order of the -I flags matters: src/cachekey must come before src/ref and
# src/armv8, because it carries the gf2x.h that replaces theirs.

INCLUDE := $(SHA3_INCLUDE) -I$(ROOT)/benchmark

ifeq ($(PLATFORM),ref)

ifeq ($(USE_SFAFFT),1)
INCLUDE += $(POLYMUL_INCLUDE) -I$(SRC)/cachekey
endif
INCLUDE += -I$(SRC)/ref -I$(SRC)/common
INCLUDE += -I$(SRC)/ref/$(PROJ) -I$(SRC)/common/$(PROJ)

else ifneq (,$(filter $(PLATFORM),avx2 avx2gfni))

CFLAGS += -funroll-all-loops -flto -mavx -mavx2 -mbmi -mpclmul
ifeq ($(PLATFORM),avx2gfni)
CFLAGS += -mgfni
endif
ifeq ($(USE_SFAFFT),1)
INCLUDE += $(POLYMUL_INCLUDE) -I$(SRC)/code_x86 -I$(SRC)/cachekey
endif
INCLUDE += -I$(SRC)/x86_official/avx256 -I$(SRC)/x86_official/common -I$(SRC)/common
ifeq ($(USE_SFAFFT),1)
INCLUDE += -I$(SRC)/code_x86/$(PLATFORM)/$(PROJ)
endif
INCLUDE += -I$(SRC)/x86_official/avx256/$(PROJ) -I$(SRC)/x86_official/common/$(PROJ) -I$(SRC)/common/$(PROJ)

else ifeq ($(PLATFORM),neon_pmull64)

# -mcpu=apple-m1 is what the paper's M1 numbers were measured with, and
# _APPLE_SILICON_ selects the M1 cycle counter in benchmark/benchmark.h.  On
# another Armv8 part with the crypto extension, override CFLAGS accordingly.
CFLAGS += -mcpu=apple-m1 -mtune=apple-m1 -D_APPLE_SILICON_ -pedantic
ifeq ($(USE_SFAFFT),1)
CFLAGS  += -DNEW_CODE
INCLUDE += $(POLYMUL_INCLUDE) -I$(SRC)/cachekey
endif
INCLUDE += -I$(SRC)/armv8 -I$(SRC)/common
INCLUDE += -I$(SRC)/armv8/$(PROJ) -I$(SRC)/common/$(PROJ)

else ifeq ($(PLATFORM),neon)

# Cycles come from benchmark.h reading PMCCNTR_EL0 directly, the same harness
# x86 uses; that register is readable from user mode only once the enable_ccr
# kernel module is loaded (see benchmark/enable_ccr/README.md).
CFLAGS += -g -funroll-all-loops -Wpedantic -fno-omit-frame-pointer -flax-vector-conversions -march=native
ifeq ($(USE_SFAFFT),1)
CFLAGS  += -DNEW_CODE
INCLUDE += $(POLYMUL_INCLUDE) -I$(SRC)/cachekey
endif
INCLUDE += -I$(SRC)/a72 -I$(SRC)/armv8 -I$(SRC)/common
INCLUDE += -I$(SRC)/armv8/$(PROJ) -I$(SRC)/common/$(PROJ)

else

$(error PLATFORM="$(PLATFORM)" is not recognised. Available: ref avx2 avx2gfni neon neon_pmull64)

endif


# The NIST KAT driver ships with the official package. It needs nothing beyond
# api.h and symmetric.h (prng_init / prng_get_bytes), which HQC_OBJS already
# provides, so it is compiled straight out of hqc_official/.
MAIN_KAT := $(ROOT)/../hqc_official/packaging/utils/helpers/main_kat.c
#MAIN_HQC:=$(ROOT)/src/main_hqc.c

HQC_OBJS:= code.o crypto_memset.o fft.o kem.o symmetric.o gf.o gf2x.o hqc.o parsing.o reed_muller.o reed_solomon.o vector.o 
#HQC_OBJS_VERBOSE:=vector.o reed_muller.o reed_solomon-verbose.o fft.o gf.o gf2x.o code-verbose.o parsing.o hqc-verbose.o kem-verbose.o shake_ds.o shake_prng.o api_cachekey.o
LIB_OBJS:= fips202.o
ifeq ($(USE_SFAFFT),1)
LIB_OBJS+= $(POLYMUL_OBJS)
endif

TEST_DIR:=$(ROOT)/tests
bench_INCLUDE:=
OS := $(shell uname -s)
ARCH := $(shell uname -m)
ifeq  ($(OS), Darwin)
ifeq  ($(ARCH), arm64)
	LIB_OBJS    += m1cycles.o
	bench_src   := $(ROOT)/benchmark/m1cycles.c
	bench_INCLUDE:=-I $(ROOT)/benchmark
#TEST_DIR	:= $(ROOT)/tests_m1
endif
endif

BIN:=bin
BUILD:=bin/build

all: code-test hqc-test gf2x-test

folders:
	@echo -e "\n### Creating folders\n"
	mkdir -p $(BUILD)

fips202.o: | folders
	@/bin/echo -e "\n### Compiling fips202"
	$(CC) $(CFLAGS) -c $(SHA3_SRC) $(SHA3_INCLUDE) -o $(BUILD)/$@

m1cycles.o: | folders
	@/bin/echo -e "\n### Compiling m1cycles"
	$(CC) $(CFLAGS) -c $(bench_src) $(bench_INCLUDE) -o $(BUILD)/$@

# The pattern rules below are tried in the order they appear, so a file that
# exists in several source trees is taken from the first tree listed here.
# src/cachekey therefore shadows src/ref and src/armv8 for gf2x.c.

ifeq ($(USE_SFAFFT),1)
ifneq (,$(filter $(PLATFORM),avx2 avx2gfni))
%.o: $(SRC)/code_x86/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

%.o: $(SRC)/code_x86/$(PLATFORM)/$(PROJ)/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@
endif
endif

ifeq ($(USE_SFAFFT),1)
%.o: $(SRC)/cachekey/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@
endif

ifeq ($(PLATFORM),ref)
%.o: $(SRC)/ref/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@
endif

%.o: $(SRC)/common/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

ifeq ($(USE_SFAFFT),1)
define POLYMUL_RULE
%.o: $(1)/%.c | folders
	@/bin/echo -e "\n### Compiling $$@"
	$$(CC) $$(CFLAGS) -c $$< $$(INCLUDE) $$(LIB) -o $$(BUILD)/$$@
endef
$(foreach d,$(POLYMUL_DIRS),$(eval $(call POLYMUL_RULE,$(d))))
endif

ifeq ($(PLATFORM),neon)
%.o: $(SRC)/a72/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

%.o : $(SRC)/a72/$(PROJ)/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@
endif

ifneq (,$(filter $(PLATFORM),neon neon_pmull64))
%.o: $(SRC)/armv8/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

%.o : $(SRC)/armv8/$(PROJ)/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@
endif

%.o: $(ROOT)/benchmark/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

%.o: $(TEST_DIR)/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

ifneq (,$(filter $(PLATFORM),avx2 avx2gfni))
%.o: $(SRC)/x86_official/avx256/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

%.o : $(SRC)/x86_official/common/$(PROJ)/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

%.o: $(SRC)/x86_official/avx256/$(PROJ)/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@

%.o: $(SRC)/x86_official/common/%.c | folders
	@/bin/echo -e "\n### Compiling $@"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -o $(BUILD)/$@
endif

%-verbose.o: $(SRC)/%.c | folders
	@echo -e "\n### Compiling $@ (verbose mode)\n"
	$(CC) $(CFLAGS) -c $< $(INCLUDE) $(LIB) -D VERBOSE -o $(BUILD)/$@

hqc-128: $(HQC_OBJS) $(LIB_OBJS) | folders
	@echo -e "\n### Compiling hqc-256\n"
	$(CC) $(CFLAGS) $(MAIN_HQC) $(addprefix $(BUILD)/, $^) $(INCLUDE) $(LIB) -o $(BIN)/$@

# Writes PQCkemKAT_<CRYPTO_SECRETKEYBYTES>.{req,rsp} into the working directory.
# The .rsp is byte-for-byte comparable with hqc_official/kats/ref/$(PROJ)/ --
# see the "Known-answer tests" section of README.md.
hqc-kat: $(HQC_OBJS) $(LIB_OBJS) | folders
	@/bin/echo -e "\n### Compiling hqc-kat"
	$(CC) $(CFLAGS) $(MAIN_KAT) $(addprefix $(BUILD)/, $^) $(INCLUDE) $(LIB) -o $(BIN)/$@

hqc-128-verbose: $(HQC_OBJS_VERBOSE) $(LIB_OBJS) | folders
	@echo -e "\n### Compiling hqc-256 (verbose mode)\n"
	$(CC) $(CFLAGS) $(MAIN_HQC) $(addprefix $(BUILD)/, $^) $(INCLUDE) $(LIB) -D VERBOSE -o $(BIN)/$@

gf2x-test: gf2x-test.o $(HQC_OBJS) $(LIB_OBJS) | folders
	@/bin/echo -e "\n### Compiling gf2x-test.c"
	$(CC) $(CFLAGS) $(addprefix $(BUILD)/, $^) $(INCLUDE) $(LIB) -o $(BIN)/$@

hqc-test: hqc-test.o $(HQC_OBJS) $(LIB_OBJS) | folders
	@/bin/echo -e "\n### Compiling hqc-test.c"
	$(CC) $(CFLAGS) $(addprefix $(BUILD)/, $^) $(INCLUDE) $(LIB) -o $(BIN)/$@

code-test: code-test.o $(HQC_OBJS) $(LIB_OBJS) | folders
	@/bin/echo -e "\n### Compiling code-test.c"
	$(CC) $(CFLAGS) $(addprefix $(BUILD)/, $^) $(INCLUDE) $(LIB) -o $(BIN)/$@

%-test: %-test.o $(HQC_OBJS) $(LIB_OBJS) | folders
	@/bin/echo -e "\n### Compiling hqc-test.c"
	$(CC) $(CFLAGS) $(addprefix $(BUILD)/, $^) $(INCLUDE) $(LIB) -o $(BIN)/$@


clean:
	rm -f PQCkemKAT_*
	rm -f vgcore.*
	rm -rf ./bin
