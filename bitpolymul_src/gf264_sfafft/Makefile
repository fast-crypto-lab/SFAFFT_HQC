

CC = clang
LD = clang


CFLAGS   := -O3 -std=c11 -Wall -Wextra -Wpedantic -fno-omit-frame-pointer #-Werror
INCPATH  := -I/usr/local/include -I/opt/local/include -I/usr/include -I./include -I./src/common
LDFLAGS  := $(LDFLAGS)
LIBS     := #-lcrypto

LIBNAME = fftpolymulgf264

PROJ ?= avx2
#PROJ ?= ref
#PROJ ?= neon_pmull64

OS := $(shell uname -s)
ARCH := $(shell uname -m)
# This library multiplies over GF(2^64) and therefore needs PMULL64, so the
# Armv8 default is neon_pmull64.  Armv8 hardware without the crypto extension
# (the Cortex-A72 in the Raspberry Pi 4, for ex) cannot run this library

ifneq (,$(filter $(ARCH),arm64 aarch64))
PROJ    = neon_pmull64
endif

# Cross-build for AArch64 so the NEON path can be exercised on an x86 host under
# qemu-user, without Arm hardware:
#
#   make QEMUAARCH64=1 && ./polymul-non2len-test
#
# Correctness only. The benchmark testers read PMCCNTR_EL0, which qemu-user does
# not emulate, so "make bench QEMUAARCH64=1" builds but dies with SIGILL.
ifeq ($(QEMUAARCH64),1)
CC = aarch64-linux-gnu-gcc -static
LD = aarch64-linux-gnu-gcc -static
PROJ = neon_pmull64
endif
ifeq  ($(ARCH), aarch64)
# gcc, as in gf256x2_sfafft: clang on AArch64 rejects -march=native
CC = gcc
LD = gcc
CFLAGS    +=  -flax-vector-conversions -march=native
endif

EXT_SRC_DIRS  =

ifeq ($(PROJ),ref)

EXT_SRC_DIRS  += ./src/ref
INCPATH      += -I./src/ref

else ifeq ($(PROJ),avx2)

EXT_SRC_DIRS  += ./src/avx2
INCPATH      += -I./src/avx2
CFLAGS       += -mavx2 -mpclmul -mbmi

else ifeq ($(PROJ),neon_pmull64)

EXT_SRC_DIRS  += ./src/neon_pmull64
INCPATH      += -I./src/neon_pmull64
CFLAGS    +=  -flax-vector-conversions -march=armv8-a+crypto

endif


ifdef ASAN
CFLAGS  += -fsanitize=address -fno-sanitize-recover=all
LDFLAGS += -fsanitize=address -fno-sanitize-recover=all
endif


TESTINCPATH   := $(INCPATH) -I./benchmark -I./tests

#############################

CSRC        := $(wildcard src/common/*.c) $(wildcard $(EXT_SRC_DIRS)/*.c)
SRC_O       := $(CSRC:.c=.o)
SRC_O_NODIR := $(notdir $(SRC_O))
OBJS         = $(SRC_O_NODIR)

#############################

OS := $(shell uname -s)
ARCH := $(shell uname -m)
ifeq  ($(OS), Darwin)
ifeq  ($(ARCH), arm64)
CFLAGS    += -D_APPLE_SILICON_
OBJS      += m1cycles.o
endif
endif


#############################

.INTERMEDIATE:  $(OBJS)

.PHONY: all clean


all: polymul-pow2len-test polymul-non2len-test # lib

profile: CFLAGS += -D_PROFILE_ $(TESTINCPATH)
profile: clean polymul-profile-test

# Benchmark only
bench: CFLAGS += $(TESTINCPATH)
bench: clean polymul-benchmark-test

%-test: $(OBJS) %-test.o
	$(LD) $(LDFLAGS) $(LIBPATH) -o $@ $^  $(LIBS)

%-benchmark: $(OBJS) %-benchmark.o
	$(LD) $(LDFLAGS) $(LIBPATH) -o $@ $^  $(LIBS)

lib: $(OBJS)
	ar rcs lib$(LIBNAME).a $^

%.o: tests/%.c
	$(CC) $(CFLAGS) $(INCPATH) $(TESTINCPATH) -o $@ -c $<

%.o: benchmark/%.c
	$(CC) $(CFLAGS) $(TESTINCPATH) -o $@ -c $<

define GEN_O
%.o: $(1)/%.c
	$(CC) $(CFLAGS) $(INCPATH) -o $$@ -c $$<
endef
$(foreach dir, $(EXT_SRC_DIRS), $(eval $(call GEN_O,$(dir))))

%.o: src/common/%.c
	$(CC) $(CFLAGS) $(INCPATH) -o $@ -c $<

%.o: src/common/%.S
	$(CC) $(CFLAGS) $(INCPATH) -o $@ -c $<

%.S: %.c
	$(CC) $(CFLAGS) -S -c  -o$@ $^


#############################

clean:
	-rm *.o *.s *.q *.a test speed *-test *-benchmark

