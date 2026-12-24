#ifndef BTFY_GF2T16_BATCH32_IMPL_H
#define BTFY_GF2T16_BATCH32_IMPL_H

#include <stdint.h>

#include "gfv_tower.h"
#include "parameters.h"

#if defined(_M4_ASM_)
void btfy_gf2t16_s0_asm(uint32_t *vec);
void ibtfy_gf2t16_s0_asm(uint32_t *vec);
void btfy_gf2t16_s1_asm(uint32_t *vec);
void ibtfy_gf2t16_s1_asm(uint32_t *vec);
void btfy_gf2t16_s2_asm(uint32_t *vec);
void ibtfy_gf2t16_s2_asm(uint32_t *vec);
void btfy_gf2t16_s3_asm(uint32_t *vec);
void ibtfy_gf2t16_s3_asm(uint32_t *vec);
void btfy_gf2t16_s4_asm(uint32_t *vec);
void ibtfy_gf2t16_s4_asm(uint32_t *vec);
void btfy_gf2t16_s5_asm(uint32_t *vec);
void ibtfy_gf2t16_s5_asm(uint32_t *vec);
void btfy_gf2t16_s6_asm(uint32_t *vec);
void ibtfy_gf2t16_s6_asm(uint32_t *vec);
#endif

/* Faster unrolled version. The clear table-driven version is kept in
 * btfy_gf2t16_batch32_impl_clear.h but is not included by default. */


/* si=6  scalar 0x027c  47 XOR */
static inline void btfy_mul_s6_c(uint32_t out[16], const uint32_t in[16]){
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[7]^=x[4];x[6]^=x[3];x[2]^=x[1];x[5]^=x[2];x[3]^=x[7];x[10]^=x[1];x[1]^=x[7];x[7]^=x[0];x[5]^=x[6];x[3]^=x[13];x[13]^=x[11];
    x[9]^=x[15];x[6]^=x[10];x[2]^=x[8];x[8]^=x[15];x[1]^=x[5];x[15]^=x[10];x[10]^=x[0];x[15]^=x[14];x[10]^=x[9];x[14]^=x[5];
    out[8]=x[14];x[11]^=x[6];x[5]^=x[8];x[8]^=x[2];x[9]^=x[4];x[5]^=x[9];out[15]=x[5];x[9]^=x[3];x[6]^=x[7];out[12]=x[6];x[7]^=x[2];
    out[14]=x[7];x[8]^=x[13];out[3]=x[8];x[2]^=x[4];x[3]^=x[12];out[11]=x[3];x[15]^=x[6];out[9]=x[15];x[13]^=x[3];x[12]^=x[1];
    x[0]^=x[13];x[0]^=x[9];out[5]=x[0];x[1]^=x[11];out[13]=x[1];x[11]^=x[3];x[4]^=x[12];out[10]=x[4];x[13]^=x[7];out[1]=x[13];x[12]^=x[10];
    out[6]=x[12];x[2]^=x[11];x[11]^=x[15];out[2]=x[11];x[10]^=x[8];out[0]=x[10];x[2]^=x[14];out[7]=x[2];x[9]^=x[2];out[4]=x[9];
}
/* si=5  scalar 0x041a  45 XOR */
static inline void btfy_mul_s5_c(uint32_t out[16], const uint32_t in[16]){
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[8]^=x[3];x[14]^=x[13];x[10]^=x[8];x[5]^=x[2];x[2]^=x[1];x[1]^=x[6];x[6]^=x[0];x[3]^=x[11];x[15]^=x[9];x[9]^=x[5];x[5]^=x[6];x[4]^=x[10];
    out[15]=x[4];x[10]^=x[13];x[14]^=x[2];x[11]^=x[10];x[13]^=x[9];x[13]^=x[7];x[6]^=x[15];x[0]^=x[11];x[15]^=x[14];out[1]=x[15];
    x[10]^=x[1];x[1]^=x[14];x[14]^=x[3];x[3]^=x[9];out[14]=x[3];x[9]^=x[8];x[8]^=x[7];x[7]^=x[12];x[12]^=x[2];x[8]^=x[2];
    out[12]=x[8];x[2]^=x[0];x[0]^=x[14];out[2]=x[0];x[7]^=x[4];x[14]^=x[13];out[5]=x[14];x[13]^=x[6];out[10]=x[13];x[1]^=x[12];x[12]^=x[5];
    out[8]=x[12];x[11]^=x[15];out[3]=x[11];x[5]^=x[9];out[13]=x[5];x[9]^=x[10];out[6]=x[9];x[10]^=x[7];out[9]=x[10];x[6]^=x[12];x[2]^=x[10];
    out[7]=x[2];x[1]^=x[5];out[0]=x[1];x[7]^=x[0];out[11]=x[7];x[6]^=x[2];out[4]=x[6];
}
/* si=4  scalar 0x0b72  47 XOR */
static inline void btfy_mul_s4_c(uint32_t out[16], const uint32_t in[16]){
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[6]^=x[3];x[5]^=x[6];x[7]^=x[15];x[1]^=x[10];x[9]^=x[3];x[15]^=x[13];x[13]^=x[2];x[6]^=x[11];x[14]^=x[5];x[10]^=x[11];
    x[0]^=x[5];x[3]^=x[12];x[1]^=x[15];x[11]^=x[13];x[4]^=x[14];x[13]^=x[4];out[10]=x[13];x[4]^=x[8];x[7]^=x[14];x[15]^=x[0];
    out[9]=x[15];x[14]^=x[10];x[14]^=x[0];x[4]^=x[14];out[15]=x[4];x[0]^=x[11];x[5]^=x[8];x[8]^=x[6];x[2]^=x[1];x[10]^=x[3];
    out[2]=x[10];x[1]^=x[13];x[3]^=x[14];x[14]^=x[9];out[0]=x[14];x[11]^=x[12];out[3]=x[11];x[12]^=x[7];out[11]=x[12];x[6]^=x[7];
    x[7]^=x[9];x[9]^=x[13];x[6]^=x[15];x[2]^=x[12];out[7]=x[2];x[3]^=x[1];out[6]=x[3];x[0]^=x[5];x[5]^=x[7];x[7]^=x[1];
    out[14]=x[7];x[5]^=x[2];out[5]=x[5];x[9]^=x[6];out[13]=x[9];x[8]^=x[7];out[12]=x[8];x[1]^=x[4];out[1]=x[1];x[6]^=x[3];
    out[8]=x[6];x[0]^=x[6];out[4]=x[0];
}
/* si=3  scalar 0x1636  45 XOR */
static inline void btfy_mul_s3_c(uint32_t out[16], const uint32_t in[16]){
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[0]^=x[13];x[2]^=x[8];x[5]^=x[14];x[10]^=x[7];x[11]^=x[0];x[12]^=x[7];x[9]^=x[12];x[14]^=x[9];x[3]^=x[2];x[9]^=x[4];
    x[6]^=x[11];x[1]^=x[0];x[11]^=x[4];x[2]^=x[5];x[0]^=x[7];x[13]^=x[14];x[7]^=x[13];x[14]^=x[0];x[5]^=x[10];x[7]^=x[11];x[11]^=x[8];
    out[14]=x[11];x[0]^=x[2];x[8]^=x[1];x[4]^=x[8];x[8]^=x[14];out[8]=x[8];x[7]^=x[3];x[2]^=x[12];out[0]=x[2];x[1]^=x[10];
    out[7]=x[1];x[12]^=x[6];out[6]=x[12];x[6]^=x[15];x[15]^=x[14];out[9]=x[15];x[3]^=x[12];x[14]^=x[3];out[13]=x[14];x[3]^=x[6];
    x[10]^=x[9];x[10]^=x[3];out[5]=x[10];x[0]^=x[6];out[4]=x[0];x[9]^=x[6];out[2]=x[9];x[3]^=x[1];out[10]=x[3];x[6]^=x[7];
    out[1]=x[6];x[7]^=x[2];x[4]^=x[5];out[3]=x[4];x[5]^=x[0];out[12]=x[5];x[7]^=x[4];out[11]=x[7];x[13]^=x[4];out[15]=x[13];
}
/* si=2  scalar 0x257e  48 XOR */
static inline void btfy_mul_s2_c(uint32_t out[16], const uint32_t in[16]){
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[14]^=x[11];x[7]^=x[1];x[2]^=x[7];x[0]^=x[6];x[14]^=x[9];x[12]^=x[2];x[3]^=x[12];x[10]^=x[13];x[13]^=x[8];x[7]^=x[14];
    x[9]^=x[15];x[9]^=x[10];x[1]^=x[5];x[6]^=x[7];x[15]^=x[2];x[2]^=x[10];x[6]^=x[4];out[11]=x[6];x[4]^=x[12];x[12]^=x[1];
    x[1]^=x[0];x[10]^=x[3];x[5]^=x[7];x[1]^=x[9];x[3]^=x[8];x[7]^=x[0];x[8]^=x[14];x[13]^=x[1];x[12]^=x[13];out[6]=x[12];x[13]^=x[11];
    out[10]=x[13];x[7]^=x[10];x[10]^=x[14];out[7]=x[10];x[11]^=x[3];out[14]=x[11];x[0]^=x[15];x[3]^=x[0];x[15]^=x[7];x[5]^=x[3];
    out[4]=x[5];x[3]^=x[9];out[15]=x[3];x[2]^=x[6];out[0]=x[2];x[1]^=x[6];out[2]=x[1];x[7]^=x[1];out[8]=x[7];x[0]^=x[12];
    x[14]^=x[4];x[14]^=x[0];out[12]=x[14];x[0]^=x[13];out[3]=x[0];x[15]^=x[13];out[9]=x[15];x[9]^=x[4];out[5]=x[9];x[4]^=x[5];
    out[13]=x[4];x[8]^=x[7];out[1]=x[8];
}
/* si=1  scalar 0x4502  42 XOR */
static inline void btfy_mul_s1_c(uint32_t out[16], const uint32_t in[16]){
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[6]^=x[0];x[7]^=x[1];x[3]^=x[4];x[4]^=x[6];x[6]^=x[2];x[8]^=x[4];x[6]^=x[5];x[4]^=x[10];x[9]^=x[5];x[9]^=x[7];x[5]^=x[3];x[10]^=x[5];
    out[4]=x[10];x[1]^=x[8];x[3]^=x[12];x[11]^=x[3];x[3]^=x[6];out[2]=x[3];x[8]^=x[11];x[5]^=x[7];x[7]^=x[4];x[2]^=x[11];
    out[12]=x[2];x[11]^=x[9];x[11]^=x[14];x[4]^=x[6];x[6]^=x[15];x[15]^=x[9];x[9]^=x[1];out[7]=x[9];x[11]^=x[13];out[9]=x[11];x[1]^=x[0];
    out[6]=x[1];x[0]^=x[13];x[6]^=x[14];out[1]=x[6];x[5]^=x[14];out[0]=x[5];x[14]^=x[12];x[12]^=x[10];x[0]^=x[15];out[14]=x[0];x[15]^=x[4];
    out[10]=x[15];x[4]^=x[14];x[13]^=x[12];out[13]=x[13];x[4]^=x[8];out[11]=x[4];x[12]^=x[2];out[5]=x[12];x[14]^=x[1];
    out[15]=x[14];x[7]^=x[13];out[3]=x[7];x[8]^=x[15];out[8]=x[8];
}
/* si=0  scalar 0xbcce  44 XOR */
static inline void btfy_mul_s0_c(uint32_t out[16], const uint32_t in[16]){
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[11]^=x[3];x[4]^=x[11];x[8]^=x[13];x[6]^=x[12];x[14]^=x[8];x[15]^=x[7];x[3]^=x[9];x[3]^=x[15];x[7]^=x[4];x[10]^=x[7];
    x[13]^=x[6];x[6]^=x[10];x[10]^=x[2];x[7]^=x[14];out[14]=x[7];x[4]^=x[0];x[5]^=x[4];x[4]^=x[6];x[6]^=x[11];x[14]^=x[11];
    x[4]^=x[15];x[12]^=x[10];x[13]^=x[5];x[10]^=x[14];out[0]=x[10];x[14]^=x[3];x[0]^=x[14];out[2]=x[0];x[2]^=x[3];x[2]^=x[8];
    out[7]=x[2];x[8]^=x[9];x[9]^=x[4];x[3]^=x[4];out[9]=x[3];x[4]^=x[7];out[12]=x[4];x[14]^=x[12];out[10]=x[14];x[8]^=x[6];x[12]^=x[1];
    out[5]=x[12];x[5]^=x[1];x[1]^=x[9];out[3]=x[1];x[9]^=x[13];out[11]=x[9];x[13]^=x[12];out[4]=x[13];x[8]^=x[12];out[8]=x[8];
    x[6]^=x[10];x[5]^=x[2];out[13]=x[5];x[15]^=x[6];out[6]=x[15];x[6]^=x[9];out[1]=x[6];x[11]^=x[6];out[15]=x[11];
}

#define DEFINE_BTFY_MUL_ASM(STAGE)                                               \
static inline void btfy_mul_s##STAGE(uint32_t out[16], const uint32_t in[16])   \
{                                                                                \
    btfy_mul_s##STAGE##_asm(out, in);                                            \
}                                                                                \
static inline void ibtfy_mul_s##STAGE(uint32_t out[16], const uint32_t in[16])  \
{                                                                                \
    btfy_mul_s##STAGE##_asm(out, in);                                            \
}

#define DEFINE_BTFY_MUL_C(STAGE)                                                 \
static inline void btfy_mul_s##STAGE(uint32_t out[16], const uint32_t in[16])   \
{                                                                                \
    btfy_mul_s##STAGE##_c(out, in);                                              \
}                                                                                \
static inline void ibtfy_mul_s##STAGE(uint32_t out[16], const uint32_t in[16])  \
{                                                                                \
    btfy_mul_s##STAGE##_c(out, in);                                              \
}

#if defined(_M4_ASM_)
void btfy_mul_s0_asm(uint32_t out[16], const uint32_t in[16]);
void btfy_mul_s1_asm(uint32_t out[16], const uint32_t in[16]);
void btfy_mul_s2_asm(uint32_t out[16], const uint32_t in[16]);

DEFINE_BTFY_MUL_ASM(0)
DEFINE_BTFY_MUL_ASM(1)
DEFINE_BTFY_MUL_ASM(2)
#else
DEFINE_BTFY_MUL_C(0)
DEFINE_BTFY_MUL_C(1)
DEFINE_BTFY_MUL_C(2)
#endif

DEFINE_BTFY_MUL_C(3)
DEFINE_BTFY_MUL_C(4)
DEFINE_BTFY_MUL_C(5)
DEFINE_BTFY_MUL_C(6)

#undef DEFINE_BTFY_MUL_ASM
#undef DEFINE_BTFY_MUL_C


#define BTFY32_STAGE_NOVAR(IDX, VEC, UNIT, BASE_MUL) do {                         \
    uint32_t *poly = (VEC)+(IDX)*(UNIT)*16;                                       \
    unsigned unit_2 = (UNIT)/2;                                                   \
    uint32_t bf[16];                                                             \
    for(unsigned i=0;i<unit_2;i++){                                               \
        uint32_t *lo = poly+i*16;                                                 \
        uint32_t *hi = poly+(unit_2+i)*16;                                        \
        BASE_MUL(bf, hi);                                                        \
        for(int j=0;j<16;j++){ lo[j] ^= bf[j]; hi[j] ^= lo[j]; }                 \
    }                                                                             \
} while(0)

#define BTFY32_STAGE_VAR(IDX, VEC, UNIT, BASE_MUL, VAR_MUL) do {                  \
    uint32_t *poly = (VEC)+(IDX)*(UNIT)*16;                                       \
    unsigned unit_2 = (UNIT)/2;                                                   \
    uint32_t bf[16], bv[16];                                                      \
    for(unsigned i=0;i<unit_2;i++){                                               \
        uint32_t *lo = poly+i*16;                                                 \
        uint32_t *hi = poly+(unit_2+i)*16;                                        \
        BASE_MUL(bf, hi);                                                        \
        VAR_MUL(bv, hi);                                                         \
        for(int j=0;j<16;j++) bf[j] ^= bv[j];                                    \
        for(int j=0;j<16;j++){ lo[j] ^= bf[j]; hi[j] ^= lo[j]; }                 \
    }                                                                             \
} while(0)

#define IBTFY32_STAGE_NOVAR(IDX, VEC, UNIT, BASE_MUL) do {                        \
    uint32_t *poly = (VEC)+(IDX)*(UNIT)*16;                                       \
    unsigned unit_2 = (UNIT)/2;                                                   \
    uint32_t bf[16];                                                             \
    for(unsigned i=0;i<unit_2;i++){                                               \
        uint32_t *lo = poly+i*16;                                                 \
        uint32_t *hi = poly+(unit_2+i)*16;                                        \
        for(int j=0;j<16;j++) hi[j] ^= lo[j];                                    \
        BASE_MUL(bf, hi);                                                        \
        for(int j=0;j<16;j++) lo[j] ^= bf[j];                                    \
    }                                                                             \
} while(0)

#define IBTFY32_STAGE_VAR(IDX, VEC, UNIT, BASE_MUL, VAR_MUL) do {                 \
    uint32_t *poly = (VEC)+(IDX)*(UNIT)*16;                                       \
    unsigned unit_2 = (UNIT)/2;                                                   \
    uint32_t bf[16], bv[16];                                                      \
    for(unsigned i=0;i<unit_2;i++){                                               \
        uint32_t *lo = poly+i*16;                                                 \
        uint32_t *hi = poly+(unit_2+i)*16;                                        \
        for(int j=0;j<16;j++) hi[j] ^= lo[j];                                    \
        BASE_MUL(bf, hi);                                                        \
        VAR_MUL(bv, hi);                                                         \
        for(int j=0;j<16;j++) bf[j] ^= bv[j];                                    \
        for(int j=0;j<16;j++) lo[j] ^= bf[j];                                    \
    }                                                                             \
} while(0)

#define BTFY32_S0_NOVAR(IDX, VEC) do {                                            \
    uint32_t *poly = (VEC)+(IDX)*32;                                              \
    uint32_t bf[16];                                                             \
    ibtfy_mul_s0(bf, poly+16);                                                    \
    for(int j=0;j<16;j++){ poly[j] ^= bf[j]; poly[16+j] ^= poly[j]; }            \
} while(0)

#define BTFY32_S0_VAR1(IDX, VEC, VAR0) do {                                       \
    uint32_t *poly = (VEC)+(IDX)*32;                                              \
    uint32_t bf[16], bv[16];                                                      \
    ibtfy_mul_s0(bf, poly+16);                                                    \
    VAR0(bv, poly+16);                                                           \
    for(int j=0;j<16;j++) bf[j] ^= bv[j];                                        \
    for(int j=0;j<16;j++){ poly[j] ^= bf[j]; poly[16+j] ^= poly[j]; }            \
} while(0)

#define BTFY32_S0_VAR2(IDX, VEC, VAR0, VAR1) do {                                 \
    uint32_t *poly = (VEC)+(IDX)*32;                                              \
    uint32_t bf[16], bv[16];                                                      \
    ibtfy_mul_s0(bf, poly+16);                                                    \
    VAR0(bv, poly+16);                                                           \
    for(int j=0;j<16;j++) bf[j] ^= bv[j];                                        \
    VAR1(bv, poly+16);                                                           \
    for(int j=0;j<16;j++) bf[j] ^= bv[j];                                        \
    for(int j=0;j<16;j++){ poly[j] ^= bf[j]; poly[16+j] ^= poly[j]; }            \
} while(0)

#define IBTFY32_S0_NOVAR(IDX, VEC) do {                                           \
    uint32_t *poly = (VEC)+(IDX)*32;                                              \
    uint32_t bf[16];                                                             \
    for(int j=0;j<16;j++) poly[16+j] ^= poly[j];                                 \
    ibtfy_mul_s0(bf, poly+16);                                                    \
    for(int j=0;j<16;j++) poly[j] ^= bf[j];                                      \
} while(0)

#define IBTFY32_S0_VAR1(IDX, VEC, VAR0) do {                                      \
    uint32_t *poly = (VEC)+(IDX)*32;                                              \
    uint32_t bf[16], bv[16];                                                      \
    for(int j=0;j<16;j++) poly[16+j] ^= poly[j];                                 \
    ibtfy_mul_s0(bf, poly+16);                                                    \
    VAR0(bv, poly+16);                                                           \
    for(int j=0;j<16;j++) bf[j] ^= bv[j];                                        \
    for(int j=0;j<16;j++) poly[j] ^= bf[j];                                      \
} while(0)

#define IBTFY32_S0_VAR2(IDX, VEC, VAR0, VAR1) do {                                \
    uint32_t *poly = (VEC)+(IDX)*32;                                              \
    uint32_t bf[16], bv[16];                                                      \
    for(int j=0;j<16;j++) poly[16+j] ^= poly[j];                                 \
    ibtfy_mul_s0(bf, poly+16);                                                    \
    VAR0(bv, poly+16);                                                           \
    for(int j=0;j<16;j++) bf[j] ^= bv[j];                                        \
    VAR1(bv, poly+16);                                                           \
    for(int j=0;j<16;j++) bf[j] ^= bv[j];                                        \
    for(int j=0;j<16;j++) poly[j] ^= bf[j];                                      \
} while(0)

#define BTFY32_S5_IMPL(VEC, UNIT) do { BTFY32_STAGE_NOVAR(0, VEC, UNIT, btfy_mul_s5); BTFY32_STAGE_VAR(1, VEC, UNIT, btfy_mul_s5, gf216v_mul_0x2); } while(0)
#define IBTFY32_S5_IMPL(VEC, UNIT) do { IBTFY32_STAGE_NOVAR(0, VEC, UNIT, ibtfy_mul_s5); IBTFY32_STAGE_VAR(1, VEC, UNIT, ibtfy_mul_s5, gf216v_mul_0x2); } while(0)
#define BTFY32_S4_IMPL(VEC, UNIT) do { BTFY32_STAGE_NOVAR(0, VEC, UNIT, btfy_mul_s4); BTFY32_STAGE_VAR(1, VEC, UNIT, btfy_mul_s4, gf216v_mul_0x2); BTFY32_STAGE_VAR(2, VEC, UNIT, btfy_mul_s4, gf216v_mul_0x4); BTFY32_STAGE_VAR(3, VEC, UNIT, btfy_mul_s4, gf216v_mul_0x6); } while(0)
#define IBTFY32_S4_IMPL(VEC, UNIT) do { IBTFY32_STAGE_NOVAR(0, VEC, UNIT, ibtfy_mul_s4); IBTFY32_STAGE_VAR(1, VEC, UNIT, ibtfy_mul_s4, gf216v_mul_0x2); IBTFY32_STAGE_VAR(2, VEC, UNIT, ibtfy_mul_s4, gf216v_mul_0x4); IBTFY32_STAGE_VAR(3, VEC, UNIT, ibtfy_mul_s4, gf216v_mul_0x6); } while(0)

#define BTFY32_S3_IMPL(VEC, UNIT) do { \
    BTFY32_STAGE_NOVAR(0, VEC, UNIT, btfy_mul_s3); BTFY32_STAGE_VAR(1, VEC, UNIT, btfy_mul_s3, gf216v_mul_0x2); \
    BTFY32_STAGE_VAR(2, VEC, UNIT, btfy_mul_s3, gf216v_mul_0x4); BTFY32_STAGE_VAR(3, VEC, UNIT, btfy_mul_s3, gf216v_mul_0x6); \
    BTFY32_STAGE_VAR(4, VEC, UNIT, btfy_mul_s3, gf216v_mul_0xa); BTFY32_STAGE_VAR(5, VEC, UNIT, btfy_mul_s3, gf216v_mul_0x8); \
    BTFY32_STAGE_VAR(6, VEC, UNIT, btfy_mul_s3, gf216v_mul_0xe); BTFY32_STAGE_VAR(7, VEC, UNIT, btfy_mul_s3, gf216v_mul_0xc); \
} while(0)
#define IBTFY32_S3_IMPL(VEC, UNIT) do { \
    IBTFY32_STAGE_NOVAR(0, VEC, UNIT, ibtfy_mul_s3); IBTFY32_STAGE_VAR(1, VEC, UNIT, ibtfy_mul_s3, gf216v_mul_0x2); \
    IBTFY32_STAGE_VAR(2, VEC, UNIT, ibtfy_mul_s3, gf216v_mul_0x4); IBTFY32_STAGE_VAR(3, VEC, UNIT, ibtfy_mul_s3, gf216v_mul_0x6); \
    IBTFY32_STAGE_VAR(4, VEC, UNIT, ibtfy_mul_s3, gf216v_mul_0xa); IBTFY32_STAGE_VAR(5, VEC, UNIT, ibtfy_mul_s3, gf216v_mul_0x8); \
    IBTFY32_STAGE_VAR(6, VEC, UNIT, ibtfy_mul_s3, gf216v_mul_0xe); IBTFY32_STAGE_VAR(7, VEC, UNIT, ibtfy_mul_s3, gf216v_mul_0xc); \
} while(0)

#define BTFY32_S2_IMPL(VEC, UNIT) do { \
    BTFY32_STAGE_NOVAR(0, VEC, UNIT, btfy_mul_s2); BTFY32_STAGE_VAR(1, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x2); \
    BTFY32_STAGE_VAR(2, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x4); BTFY32_STAGE_VAR(3, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x6); \
    BTFY32_STAGE_VAR(4, VEC, UNIT, btfy_mul_s2, gf216v_mul_0xa); BTFY32_STAGE_VAR(5, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x8); \
    BTFY32_STAGE_VAR(6, VEC, UNIT, btfy_mul_s2, gf216v_mul_0xe); BTFY32_STAGE_VAR(7, VEC, UNIT, btfy_mul_s2, gf216v_mul_0xc); \
    BTFY32_STAGE_VAR(8, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x14); BTFY32_STAGE_VAR(9, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x16); \
    BTFY32_STAGE_VAR(10, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x10); BTFY32_STAGE_VAR(11, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x12); \
    BTFY32_STAGE_VAR(12, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x1e); BTFY32_STAGE_VAR(13, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x1c); \
    BTFY32_STAGE_VAR(14, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x1a); BTFY32_STAGE_VAR(15, VEC, UNIT, btfy_mul_s2, gf216v_mul_0x18); \
} while(0)
#define IBTFY32_S2_IMPL(VEC, UNIT) do { \
    IBTFY32_STAGE_NOVAR(0, VEC, UNIT, ibtfy_mul_s2); IBTFY32_STAGE_VAR(1, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x2); \
    IBTFY32_STAGE_VAR(2, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x4); IBTFY32_STAGE_VAR(3, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x6); \
    IBTFY32_STAGE_VAR(4, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0xa); IBTFY32_STAGE_VAR(5, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x8); \
    IBTFY32_STAGE_VAR(6, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0xe); IBTFY32_STAGE_VAR(7, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0xc); \
    IBTFY32_STAGE_VAR(8, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x14); IBTFY32_STAGE_VAR(9, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x16); \
    IBTFY32_STAGE_VAR(10, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x10); IBTFY32_STAGE_VAR(11, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x12); \
    IBTFY32_STAGE_VAR(12, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x1e); IBTFY32_STAGE_VAR(13, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x1c); \
    IBTFY32_STAGE_VAR(14, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x1a); IBTFY32_STAGE_VAR(15, VEC, UNIT, ibtfy_mul_s2, gf216v_mul_0x18); \
} while(0)

#define BTFY32_S1_IMPL(VEC, UNIT) do { \
    BTFY32_STAGE_NOVAR(0, VEC, UNIT, btfy_mul_s1); BTFY32_STAGE_VAR(1, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x2); \
    BTFY32_STAGE_VAR(2, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x4); BTFY32_STAGE_VAR(3, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x6); \
    BTFY32_STAGE_VAR(4, VEC, UNIT, btfy_mul_s1, gf216v_mul_0xa); BTFY32_STAGE_VAR(5, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x8); \
    BTFY32_STAGE_VAR(6, VEC, UNIT, btfy_mul_s1, gf216v_mul_0xe); BTFY32_STAGE_VAR(7, VEC, UNIT, btfy_mul_s1, gf216v_mul_0xc); \
    BTFY32_STAGE_VAR(8, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x14); BTFY32_STAGE_VAR(9, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x16); \
    BTFY32_STAGE_VAR(10, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x10); BTFY32_STAGE_VAR(11, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x12); \
    BTFY32_STAGE_VAR(12, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x1e); BTFY32_STAGE_VAR(13, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x1c); \
    BTFY32_STAGE_VAR(14, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x1a); BTFY32_STAGE_VAR(15, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x18); \
    BTFY32_STAGE_VAR(16, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x20); BTFY32_STAGE_VAR(17, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x22); \
    BTFY32_STAGE_VAR(18, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x24); BTFY32_STAGE_VAR(19, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x26); \
    BTFY32_STAGE_VAR(20, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x2a); BTFY32_STAGE_VAR(21, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x28); \
    BTFY32_STAGE_VAR(22, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x2e); BTFY32_STAGE_VAR(23, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x2c); \
    BTFY32_STAGE_VAR(24, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x34); BTFY32_STAGE_VAR(25, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x36); \
    BTFY32_STAGE_VAR(26, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x30); BTFY32_STAGE_VAR(27, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x32); \
    BTFY32_STAGE_VAR(28, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x3e); BTFY32_STAGE_VAR(29, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x3c); \
    BTFY32_STAGE_VAR(30, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x3a); BTFY32_STAGE_VAR(31, VEC, UNIT, btfy_mul_s1, gf216v_mul_0x38); \
} while(0)
#define IBTFY32_S1_IMPL(VEC, UNIT) do { \
    IBTFY32_STAGE_NOVAR(0, VEC, UNIT, ibtfy_mul_s1); IBTFY32_STAGE_VAR(1, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x2); \
    IBTFY32_STAGE_VAR(2, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x4); IBTFY32_STAGE_VAR(3, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x6); \
    IBTFY32_STAGE_VAR(4, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0xa); IBTFY32_STAGE_VAR(5, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x8); \
    IBTFY32_STAGE_VAR(6, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0xe); IBTFY32_STAGE_VAR(7, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0xc); \
    IBTFY32_STAGE_VAR(8, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x14); IBTFY32_STAGE_VAR(9, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x16); \
    IBTFY32_STAGE_VAR(10, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x10); IBTFY32_STAGE_VAR(11, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x12); \
    IBTFY32_STAGE_VAR(12, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x1e); IBTFY32_STAGE_VAR(13, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x1c); \
    IBTFY32_STAGE_VAR(14, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x1a); IBTFY32_STAGE_VAR(15, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x18); \
    IBTFY32_STAGE_VAR(16, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x20); IBTFY32_STAGE_VAR(17, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x22); \
    IBTFY32_STAGE_VAR(18, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x24); IBTFY32_STAGE_VAR(19, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x26); \
    IBTFY32_STAGE_VAR(20, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x2a); IBTFY32_STAGE_VAR(21, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x28); \
    IBTFY32_STAGE_VAR(22, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x2e); IBTFY32_STAGE_VAR(23, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x2c); \
    IBTFY32_STAGE_VAR(24, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x34); IBTFY32_STAGE_VAR(25, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x36); \
    IBTFY32_STAGE_VAR(26, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x30); IBTFY32_STAGE_VAR(27, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x32); \
    IBTFY32_STAGE_VAR(28, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x3e); IBTFY32_STAGE_VAR(29, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x3c); \
    IBTFY32_STAGE_VAR(30, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x3a); IBTFY32_STAGE_VAR(31, VEC, UNIT, ibtfy_mul_s1, gf216v_mul_0x38); \
} while(0)

#if defined(_M4_ASM_)
#define BTFY32_S6(VEC) btfy_gf2t16_s6_asm((VEC))
#define IBTFY32_S6(VEC) ibtfy_gf2t16_s6_asm((VEC))
#define BTFY32_S5(VEC) btfy_gf2t16_s5_asm((VEC))
#define IBTFY32_S5(VEC) ibtfy_gf2t16_s5_asm((VEC))
#define BTFY32_S4(VEC) btfy_gf2t16_s4_asm((VEC))
#define IBTFY32_S4(VEC) ibtfy_gf2t16_s4_asm((VEC))
#define BTFY32_S3(VEC) btfy_gf2t16_s3_asm((VEC))
#define IBTFY32_S3(VEC) ibtfy_gf2t16_s3_asm((VEC))
#define BTFY32_S2(VEC) btfy_gf2t16_s2_asm((VEC))
#define IBTFY32_S2(VEC) ibtfy_gf2t16_s2_asm((VEC))
#define BTFY32_S1(VEC) btfy_gf2t16_s1_asm((VEC))
#define IBTFY32_S1(VEC) ibtfy_gf2t16_s1_asm((VEC))
#define BTFY32_S0(VEC) btfy_gf2t16_s0_asm((VEC))
#define IBTFY32_S0(VEC) ibtfy_gf2t16_s0_asm((VEC))
#else
#define BTFY32_S6(VEC) BTFY32_STAGE_NOVAR(0, VEC, 128, btfy_mul_s6)
#define IBTFY32_S6(VEC) IBTFY32_STAGE_NOVAR(0, VEC, 128, ibtfy_mul_s6)
#define BTFY32_S5(VEC) BTFY32_S5_IMPL(VEC, 64)
#define IBTFY32_S5(VEC) IBTFY32_S5_IMPL(VEC, 64)
#define BTFY32_S4(VEC) BTFY32_S4_IMPL(VEC, 32)
#define IBTFY32_S4(VEC) IBTFY32_S4_IMPL(VEC, 32)
#define BTFY32_S3(VEC) BTFY32_S3_IMPL(VEC, 16)
#define IBTFY32_S3(VEC) IBTFY32_S3_IMPL(VEC, 16)
#define BTFY32_S2(VEC) BTFY32_S2_IMPL(VEC, 8)
#define IBTFY32_S2(VEC) IBTFY32_S2_IMPL(VEC, 8)
#define BTFY32_S1(VEC) BTFY32_S1_IMPL(VEC, 4)
#define IBTFY32_S1(VEC) IBTFY32_S1_IMPL(VEC, 4)

#define BTFY32_S0(VEC) do { \
    BTFY32_S0_VAR1(0, VEC, gf216v_mul_0x2); BTFY32_S0_NOVAR(1, VEC); BTFY32_S0_VAR1(2, VEC, gf216v_mul_0x6); BTFY32_S0_VAR1(3, VEC, gf216v_mul_0x4); \
    BTFY32_S0_VAR1(4, VEC, gf216v_mul_0x8); BTFY32_S0_VAR1(5, VEC, gf216v_mul_0xa); BTFY32_S0_VAR1(6, VEC, gf216v_mul_0xc); BTFY32_S0_VAR1(7, VEC, gf216v_mul_0xe); \
    BTFY32_S0_VAR1(8, VEC, gf216v_mul_0x16); BTFY32_S0_VAR1(9, VEC, gf216v_mul_0x14); BTFY32_S0_VAR1(10, VEC, gf216v_mul_0x12); BTFY32_S0_VAR1(11, VEC, gf216v_mul_0x10); \
    BTFY32_S0_VAR1(12, VEC, gf216v_mul_0x1c); BTFY32_S0_VAR1(13, VEC, gf216v_mul_0x1e); BTFY32_S0_VAR1(14, VEC, gf216v_mul_0x18); BTFY32_S0_VAR1(15, VEC, gf216v_mul_0x1a); \
    BTFY32_S0_VAR1(16, VEC, gf216v_mul_0x22); BTFY32_S0_VAR1(17, VEC, gf216v_mul_0x20); BTFY32_S0_VAR1(18, VEC, gf216v_mul_0x26); BTFY32_S0_VAR1(19, VEC, gf216v_mul_0x24); \
    BTFY32_S0_VAR1(20, VEC, gf216v_mul_0x28); BTFY32_S0_VAR1(21, VEC, gf216v_mul_0x2a); BTFY32_S0_VAR1(22, VEC, gf216v_mul_0x2c); BTFY32_S0_VAR1(23, VEC, gf216v_mul_0x2e); \
    BTFY32_S0_VAR1(24, VEC, gf216v_mul_0x36); BTFY32_S0_VAR1(25, VEC, gf216v_mul_0x34); BTFY32_S0_VAR1(26, VEC, gf216v_mul_0x32); BTFY32_S0_VAR1(27, VEC, gf216v_mul_0x30); \
    BTFY32_S0_VAR1(28, VEC, gf216v_mul_0x3c); BTFY32_S0_VAR1(29, VEC, gf216v_mul_0x3e); BTFY32_S0_VAR1(30, VEC, gf216v_mul_0x38); BTFY32_S0_VAR1(31, VEC, gf216v_mul_0x3a); \
    BTFY32_S0_VAR2(32, VEC, gf216v_mul_0x4c, gf216v_mul_0x2); BTFY32_S0_VAR1(33, VEC, gf216v_mul_0x4c); BTFY32_S0_VAR2(34, VEC, gf216v_mul_0x48, gf216v_mul_0x2); BTFY32_S0_VAR1(35, VEC, gf216v_mul_0x48); \
    BTFY32_S0_VAR2(36, VEC, gf216v_mul_0x46, gf216v_mul_0x2); BTFY32_S0_VAR1(37, VEC, gf216v_mul_0x46); BTFY32_S0_VAR2(38, VEC, gf216v_mul_0x42, gf216v_mul_0x2); BTFY32_S0_VAR1(39, VEC, gf216v_mul_0x42); \
    BTFY32_S0_VAR2(40, VEC, gf216v_mul_0x58, gf216v_mul_0x2); BTFY32_S0_VAR1(41, VEC, gf216v_mul_0x58); BTFY32_S0_VAR2(42, VEC, gf216v_mul_0x5c, gf216v_mul_0x2); BTFY32_S0_VAR1(43, VEC, gf216v_mul_0x5c); \
    BTFY32_S0_VAR2(44, VEC, gf216v_mul_0x52, gf216v_mul_0x2); BTFY32_S0_VAR1(45, VEC, gf216v_mul_0x52); BTFY32_S0_VAR2(46, VEC, gf216v_mul_0x56, gf216v_mul_0x2); BTFY32_S0_VAR1(47, VEC, gf216v_mul_0x56); \
    BTFY32_S0_VAR2(48, VEC, gf216v_mul_0x6c, gf216v_mul_0x2); BTFY32_S0_VAR1(49, VEC, gf216v_mul_0x6c); BTFY32_S0_VAR2(50, VEC, gf216v_mul_0x68, gf216v_mul_0x2); BTFY32_S0_VAR1(51, VEC, gf216v_mul_0x68); \
    BTFY32_S0_VAR2(52, VEC, gf216v_mul_0x66, gf216v_mul_0x2); BTFY32_S0_VAR1(53, VEC, gf216v_mul_0x66); BTFY32_S0_VAR2(54, VEC, gf216v_mul_0x62, gf216v_mul_0x2); BTFY32_S0_VAR1(55, VEC, gf216v_mul_0x62); \
    BTFY32_S0_VAR2(56, VEC, gf216v_mul_0x78, gf216v_mul_0x2); BTFY32_S0_VAR1(57, VEC, gf216v_mul_0x78); BTFY32_S0_VAR2(58, VEC, gf216v_mul_0x7c, gf216v_mul_0x2); BTFY32_S0_VAR1(59, VEC, gf216v_mul_0x7c); \
    BTFY32_S0_VAR2(60, VEC, gf216v_mul_0x72, gf216v_mul_0x2); BTFY32_S0_VAR1(61, VEC, gf216v_mul_0x72); BTFY32_S0_VAR2(62, VEC, gf216v_mul_0x76, gf216v_mul_0x2); BTFY32_S0_VAR1(63, VEC, gf216v_mul_0x76); \
} while(0)

#define IBTFY32_S0(VEC) do { \
    IBTFY32_S0_VAR1(0, VEC, gf216v_mul_0x2); IBTFY32_S0_NOVAR(1, VEC); IBTFY32_S0_VAR1(2, VEC, gf216v_mul_0x6); IBTFY32_S0_VAR1(3, VEC, gf216v_mul_0x4); \
    IBTFY32_S0_VAR1(4, VEC, gf216v_mul_0x8); IBTFY32_S0_VAR1(5, VEC, gf216v_mul_0xa); IBTFY32_S0_VAR1(6, VEC, gf216v_mul_0xc); IBTFY32_S0_VAR1(7, VEC, gf216v_mul_0xe); \
    IBTFY32_S0_VAR1(8, VEC, gf216v_mul_0x16); IBTFY32_S0_VAR1(9, VEC, gf216v_mul_0x14); IBTFY32_S0_VAR1(10, VEC, gf216v_mul_0x12); IBTFY32_S0_VAR1(11, VEC, gf216v_mul_0x10); \
    IBTFY32_S0_VAR1(12, VEC, gf216v_mul_0x1c); IBTFY32_S0_VAR1(13, VEC, gf216v_mul_0x1e); IBTFY32_S0_VAR1(14, VEC, gf216v_mul_0x18); IBTFY32_S0_VAR1(15, VEC, gf216v_mul_0x1a); \
    IBTFY32_S0_VAR1(16, VEC, gf216v_mul_0x22); IBTFY32_S0_VAR1(17, VEC, gf216v_mul_0x20); IBTFY32_S0_VAR1(18, VEC, gf216v_mul_0x26); IBTFY32_S0_VAR1(19, VEC, gf216v_mul_0x24); \
    IBTFY32_S0_VAR1(20, VEC, gf216v_mul_0x28); IBTFY32_S0_VAR1(21, VEC, gf216v_mul_0x2a); IBTFY32_S0_VAR1(22, VEC, gf216v_mul_0x2c); IBTFY32_S0_VAR1(23, VEC, gf216v_mul_0x2e); \
    IBTFY32_S0_VAR1(24, VEC, gf216v_mul_0x36); IBTFY32_S0_VAR1(25, VEC, gf216v_mul_0x34); IBTFY32_S0_VAR1(26, VEC, gf216v_mul_0x32); IBTFY32_S0_VAR1(27, VEC, gf216v_mul_0x30); \
    IBTFY32_S0_VAR1(28, VEC, gf216v_mul_0x3c); IBTFY32_S0_VAR1(29, VEC, gf216v_mul_0x3e); IBTFY32_S0_VAR1(30, VEC, gf216v_mul_0x38); IBTFY32_S0_VAR1(31, VEC, gf216v_mul_0x3a); \
    IBTFY32_S0_VAR2(32, VEC, gf216v_mul_0x4c, gf216v_mul_0x2); IBTFY32_S0_VAR1(33, VEC, gf216v_mul_0x4c); IBTFY32_S0_VAR2(34, VEC, gf216v_mul_0x48, gf216v_mul_0x2); IBTFY32_S0_VAR1(35, VEC, gf216v_mul_0x48); \
    IBTFY32_S0_VAR2(36, VEC, gf216v_mul_0x46, gf216v_mul_0x2); IBTFY32_S0_VAR1(37, VEC, gf216v_mul_0x46); IBTFY32_S0_VAR2(38, VEC, gf216v_mul_0x42, gf216v_mul_0x2); IBTFY32_S0_VAR1(39, VEC, gf216v_mul_0x42); \
    IBTFY32_S0_VAR2(40, VEC, gf216v_mul_0x58, gf216v_mul_0x2); IBTFY32_S0_VAR1(41, VEC, gf216v_mul_0x58); IBTFY32_S0_VAR2(42, VEC, gf216v_mul_0x5c, gf216v_mul_0x2); IBTFY32_S0_VAR1(43, VEC, gf216v_mul_0x5c); \
    IBTFY32_S0_VAR2(44, VEC, gf216v_mul_0x52, gf216v_mul_0x2); IBTFY32_S0_VAR1(45, VEC, gf216v_mul_0x52); IBTFY32_S0_VAR2(46, VEC, gf216v_mul_0x56, gf216v_mul_0x2); IBTFY32_S0_VAR1(47, VEC, gf216v_mul_0x56); \
    IBTFY32_S0_VAR2(48, VEC, gf216v_mul_0x6c, gf216v_mul_0x2); IBTFY32_S0_VAR1(49, VEC, gf216v_mul_0x6c); IBTFY32_S0_VAR2(50, VEC, gf216v_mul_0x68, gf216v_mul_0x2); IBTFY32_S0_VAR1(51, VEC, gf216v_mul_0x68); \
    IBTFY32_S0_VAR2(52, VEC, gf216v_mul_0x66, gf216v_mul_0x2); IBTFY32_S0_VAR1(53, VEC, gf216v_mul_0x66); IBTFY32_S0_VAR2(54, VEC, gf216v_mul_0x62, gf216v_mul_0x2); IBTFY32_S0_VAR1(55, VEC, gf216v_mul_0x62); \
    IBTFY32_S0_VAR2(56, VEC, gf216v_mul_0x78, gf216v_mul_0x2); IBTFY32_S0_VAR1(57, VEC, gf216v_mul_0x78); IBTFY32_S0_VAR2(58, VEC, gf216v_mul_0x7c, gf216v_mul_0x2); IBTFY32_S0_VAR1(59, VEC, gf216v_mul_0x7c); \
    IBTFY32_S0_VAR2(60, VEC, gf216v_mul_0x72, gf216v_mul_0x2); IBTFY32_S0_VAR1(61, VEC, gf216v_mul_0x72); IBTFY32_S0_VAR2(62, VEC, gf216v_mul_0x76, gf216v_mul_0x2); IBTFY32_S0_VAR1(63, VEC, gf216v_mul_0x76); \
} while(0)
#endif

#endif
