

CC = clang
LD = clang


CFLAGS   := -O3 -std=c11 -Wall -Wextra -Wpedantic -fno-omit-frame-pointer -g #-Werror
INCPATH  := -I/usr/local/include -I/opt/local/include -I/usr/include -I./include -I./src/common
LDFLAGS  := $(LDFLAGS)
LIBS     := #-lcrypto

LIBNAME = fftpolymulgf256x2

#PROJ ?= ref
PROJ ?= gfni
#PROJ ?= neon

OS := $(shell uname -s)
ARCH := $(shell uname -m)
ifneq (,$(filter $(ARCH),arm64 aarch64))
PROJ    = neon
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
PROJ = neon
endif


EXT_SRC_DIRS  =

ifeq ($(PROJ),ref)

EXT_SRC_DIRS  += ./src/ref
INCPATH      += -I./src/ref

else ifeq ($(PROJ),gfni)

EXT_SRC_DIRS  += ./src/avx2gfni
INCPATH      += -I./src/avx2gfni
CFLAGS       += -mavx2 -mgfni -mpclmul -mbmi

else ifeq ($(PROJ),neon)

EXT_SRC_DIRS  += ./src/neon
INCPATH      += -I./src/neon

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

ifeq  ($(ARCH), aarch64)
CFLAGS    +=  -flax-vector-conversions -march=native -fpermissive -Wno-error=incompatible-pointer-types
CC = gcc
LD = gcc
CFLAGS    += -DPERF_CYCLES
OBJS      += hal.o
endif

#############################

.INTERMEDIATE:  $(OBJS)

.PHONY: all clean


all: polymul-test polymul-non2len-test # polymul-addfft-benchmark polymulcrt-test # 

profile: CFLAGS += -D_PROFILE_ $(TESTINCPATH)
profile: clean polymul-profile-test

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
	$(CC) $(CFLAGS) $(INCPATH) $(TESTINCPATH) -o $@ -c $<

#m1cycles.o: benchmark/m1cycles.c
#	$(CC) $(CFLAGS) $(TESTINCPATH) -o $@ -c $<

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

