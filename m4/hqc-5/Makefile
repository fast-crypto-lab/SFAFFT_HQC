COMM_DIR = src/common/
LIB_DIR = lib
TARGET_DIR := tests/

SRC_DIR := src/m4/

CFLAGS += -I$(LIB_DIR) -I$(COMM_DIR) -I$(SRC_DIR) -I$(TARGET_DIR)

# MODE selects the test program:
#   KEM     KEM functional test (Cortex-M4, default)
#   MUL     polynomial multiplication test (Cortex-M4)
#   KAT     known-answer test vectors (Cortex-M4)
#   C       KEM functional test (portable C, host)
#   RS_ENC  Reed-Solomon encoding test (portable C, host)
#   RS_SYN  Reed-Solomon syndrome test (portable C, host)
#   GF256   GF(2^8) arithmetic test (portable C, host)
MODE ?= KEM

ifeq ($(MODE), KEM)
    TARGET := tests/test_kem.c
else ifeq ($(MODE), MUL)
    TARGET := tests/test_mul.c
else ifeq ($(MODE), KAT)
    TARGET := tests/test_kat.c
else ifeq ($(MODE), C)
    SRC_DIR := src/portable_c/
    TARGET := tests/test_portableCkem.c
else ifeq ($(MODE), RS_ENC)
    SRC_DIR := src/portable_c/
    TARGET := tests/test_rs_encoding.c
else ifeq ($(MODE), RS_SYN)
    SRC_DIR := src/portable_c/
    TARGET := tests/test_rs_syndrome.c
else ifeq ($(MODE), GF256)
    SRC_DIR := src/portable_c/
    TARGET := tests/test_0x11dgf256.c
else
    $(error Unknown MODE: $(MODE). Must be KEM, MUL, KAT, C, RS_ENC, RS_SYN or GF256)
endif

HQC_SRC := $(wildcard src/common/*.c) $(wildcard $(SRC_DIR)/*.c) $(wildcard $(LIB_DIR)/*.c)
M4_ASM_SRC := $(wildcard $(SRC_DIR)/*.S)

# src = all c files in the project folder
# Separate C and ASM sources
PROJECT_C_SOURCES = $(HQC_SRC) $(TARGET)
PROJECT_ASM_SOURCES = $(M4_ASM_SRC)
PROJECT_C_OBJS = $(addprefix obj/,$(PROJECT_C_SOURCES:.c=.c.o))
PROJECT_ASM_OBJS = $(addprefix obj/,$(PROJECT_ASM_SOURCES:.S=.S.o))
PROJECT_OBJS = $(PROJECT_C_OBJS) $(PROJECT_ASM_OBJS)


ifeq ($(SRC_DIR), src/portable_c/)
    CFLAGS += -I./portable_c/
    include ./portable_c/portable_c.mk
else
    include ../common/common.mk
endif
