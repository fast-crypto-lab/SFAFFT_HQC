#ifndef BTFY_GF2T16_BATCH16_IMPL_H
#define BTFY_GF2T16_BATCH16_IMPL_H

#include <stdint.h>

#include "parameters.h"
#include "gfv_tower.h"

#if defined(_M4_ASM_)
void btfy_gf2t16_s0_full_asm(uint32_t *vec);
void ibtfy_gf2t16_s0_full_asm(uint32_t *vec);
void btfy_gf2t16_s1_full_asm(uint32_t *vec);
void ibtfy_gf2t16_s1_full_asm(uint32_t *vec);
void btfy_gf2t16_s2_full_asm(uint32_t *vec);
void ibtfy_gf2t16_s2_full_asm(uint32_t *vec);
void btfy_gf2t16_s3_full_asm(uint32_t *vec);
void ibtfy_gf2t16_s3_full_asm(uint32_t *vec);
void btfy_gf2t16_s4_asm(uint32_t *vec);
void ibtfy_gf2t16_s4_asm(uint32_t *vec);
void btfy_gf2t16_s5_asm(uint32_t *vec);
void ibtfy_gf2t16_s5_asm(uint32_t *vec);
void btfy_gf2t16_s6_asm(uint32_t *vec);
void ibtfy_gf2t16_s6_asm(uint32_t *vec);
#endif

/* Faster unrolled version. The clear table-driven version is kept in
 * btfy_gf2t16_batch16_impl_clear.h but is not included by default. */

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

#if defined(_M4_ASM_)
void btfy_mul_s0_asm(uint32_t out[16], const uint32_t in[16]);
void btfy_mul_s1_asm(uint32_t out[16], const uint32_t in[16]);
void btfy_mul_s2_asm(uint32_t out[16], const uint32_t in[16]);
static inline void btfy_mul_s0(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s0_asm(out, in); }
static inline void btfy_mul_s1(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s1_asm(out, in); }
static inline void btfy_mul_s2(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s2_asm(out, in); }
#else
static inline void btfy_mul_s0(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s0_c(out, in); }
static inline void btfy_mul_s1(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s1_c(out, in); }
static inline void btfy_mul_s2(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s2_c(out, in); }
#endif
static inline void btfy_mul_s3(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s3_c(out, in); }
static inline void btfy_mul_s4(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s4_c(out, in); }
static inline void btfy_mul_s5(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s5_c(out, in); }
static inline void btfy_mul_s6(uint32_t out[16], const uint32_t in[16]){ btfy_mul_s6_c(out, in); }

static inline void butterfly_u16x2_s6(uint32_t *poly, unsigned unit)
{
    unsigned unit_4 = unit / 4;
    uint32_t buffer[16];
    for(unsigned i=0;i<unit_4;i++){
        btfy_mul_s6( buffer, poly+(unit_4+i)*16 );
        for(int j=0;j<16;j++){
            poly[i*16+j] ^= buffer[j];
            poly[(unit_4+i)*16+j] ^= poly[i*16+j];
        }
    }
}

#define BTFY_UNIT_s5 64
#define BTFY_UNIT_s4 32
#define BTFY_UNIT_s3 16
#define BTFY_UNIT_s2 8
#define BTFY_UNIT_s1 4
#define BTFY_UNIT_4_s5 16
#define BTFY_UNIT_4_s4 8
#define BTFY_UNIT_4_s3 4
#define BTFY_UNIT_4_s2 2
#define BTFY_UNIT_4_s1 1

#define BTFY_STAGE_PROTO(NAME, IDX) static inline void butterfly_u16x2_##NAME##_##IDX(uint32_t *poly, unsigned unit);
#define BTFY_S0_PROTO(IDX) static inline void butterfly_u16x2scalar_s0_##IDX(uint32_t *poly);
BTFY_STAGE_PROTO(s5, 0) BTFY_STAGE_PROTO(s5, 1)
BTFY_STAGE_PROTO(s4, 0) BTFY_STAGE_PROTO(s4, 1) BTFY_STAGE_PROTO(s4, 2) BTFY_STAGE_PROTO(s4, 3)
BTFY_STAGE_PROTO(s3, 0) BTFY_STAGE_PROTO(s3, 1) BTFY_STAGE_PROTO(s3, 2) BTFY_STAGE_PROTO(s3, 3)
BTFY_STAGE_PROTO(s3, 4) BTFY_STAGE_PROTO(s3, 5) BTFY_STAGE_PROTO(s3, 6) BTFY_STAGE_PROTO(s3, 7)
BTFY_STAGE_PROTO(s2, 0) BTFY_STAGE_PROTO(s2, 1) BTFY_STAGE_PROTO(s2, 2) BTFY_STAGE_PROTO(s2, 3)
BTFY_STAGE_PROTO(s2, 4) BTFY_STAGE_PROTO(s2, 5) BTFY_STAGE_PROTO(s2, 6) BTFY_STAGE_PROTO(s2, 7)
BTFY_STAGE_PROTO(s2, 8) BTFY_STAGE_PROTO(s2, 9) BTFY_STAGE_PROTO(s2, 10) BTFY_STAGE_PROTO(s2, 11)
BTFY_STAGE_PROTO(s2, 12) BTFY_STAGE_PROTO(s2, 13) BTFY_STAGE_PROTO(s2, 14) BTFY_STAGE_PROTO(s2, 15)
BTFY_STAGE_PROTO(s1, 0) BTFY_STAGE_PROTO(s1, 1) BTFY_STAGE_PROTO(s1, 2) BTFY_STAGE_PROTO(s1, 3)
BTFY_STAGE_PROTO(s1, 4) BTFY_STAGE_PROTO(s1, 5) BTFY_STAGE_PROTO(s1, 6) BTFY_STAGE_PROTO(s1, 7)
BTFY_STAGE_PROTO(s1, 8) BTFY_STAGE_PROTO(s1, 9) BTFY_STAGE_PROTO(s1, 10) BTFY_STAGE_PROTO(s1, 11)
BTFY_STAGE_PROTO(s1, 12) BTFY_STAGE_PROTO(s1, 13) BTFY_STAGE_PROTO(s1, 14) BTFY_STAGE_PROTO(s1, 15)
BTFY_STAGE_PROTO(s1, 16) BTFY_STAGE_PROTO(s1, 17) BTFY_STAGE_PROTO(s1, 18) BTFY_STAGE_PROTO(s1, 19)
BTFY_STAGE_PROTO(s1, 20) BTFY_STAGE_PROTO(s1, 21) BTFY_STAGE_PROTO(s1, 22) BTFY_STAGE_PROTO(s1, 23)
BTFY_STAGE_PROTO(s1, 24) BTFY_STAGE_PROTO(s1, 25) BTFY_STAGE_PROTO(s1, 26) BTFY_STAGE_PROTO(s1, 27)
BTFY_STAGE_PROTO(s1, 28) BTFY_STAGE_PROTO(s1, 29) BTFY_STAGE_PROTO(s1, 30) BTFY_STAGE_PROTO(s1, 31)
BTFY_S0_PROTO(0) BTFY_S0_PROTO(1) BTFY_S0_PROTO(2) BTFY_S0_PROTO(3)
BTFY_S0_PROTO(4) BTFY_S0_PROTO(5) BTFY_S0_PROTO(6) BTFY_S0_PROTO(7)
BTFY_S0_PROTO(8) BTFY_S0_PROTO(9) BTFY_S0_PROTO(10) BTFY_S0_PROTO(11)
BTFY_S0_PROTO(12) BTFY_S0_PROTO(13) BTFY_S0_PROTO(14) BTFY_S0_PROTO(15)
BTFY_S0_PROTO(16) BTFY_S0_PROTO(17) BTFY_S0_PROTO(18) BTFY_S0_PROTO(19)
BTFY_S0_PROTO(20) BTFY_S0_PROTO(21) BTFY_S0_PROTO(22) BTFY_S0_PROTO(23)
BTFY_S0_PROTO(24) BTFY_S0_PROTO(25) BTFY_S0_PROTO(26) BTFY_S0_PROTO(27)
BTFY_S0_PROTO(28) BTFY_S0_PROTO(29) BTFY_S0_PROTO(30) BTFY_S0_PROTO(31)
#undef BTFY_S0_PROTO
#undef BTFY_STAGE_PROTO

#define BTFY_STAGE_CALL(STAGE, IDX, VEC) butterfly_u16x2_##STAGE##_##IDX((VEC)+(IDX)*BTFY_UNIT_##STAGE*8, BTFY_UNIT_##STAGE)
#define IBTFY_STAGE_CALL(STAGE, IDX, VEC) ibutterfly_u16x2_##STAGE##_##IDX((VEC)+(IDX)*BTFY_UNIT_##STAGE*8, BTFY_UNIT_##STAGE)
#define BTFY_S0_CALL(IDX, VEC) butterfly_u16x2scalar_s0_##IDX((VEC)+(IDX)*32)
#define IBTFY_S0_CALL(IDX, VEC) ibutterfly_u16x2scalar_s0_##IDX((VEC)+(IDX)*32)
#if defined(_M4_ASM_)
#define BTFY_S6(VEC) btfy_gf2t16_s6_asm((VEC))
#define IBTFY_S6(VEC) ibtfy_gf2t16_s6_asm((VEC))
#define BTFY_S5(VEC) btfy_gf2t16_s5_asm((VEC))
#define IBTFY_S5(VEC) ibtfy_gf2t16_s5_asm((VEC))
#define BTFY_S4(VEC) btfy_gf2t16_s4_asm((VEC))
#define IBTFY_S4(VEC) ibtfy_gf2t16_s4_asm((VEC))
#define BTFY_S3(VEC) btfy_gf2t16_s3_full_asm((VEC))
#define IBTFY_S3(VEC) ibtfy_gf2t16_s3_full_asm((VEC))
#define BTFY_S2(VEC) btfy_gf2t16_s2_full_asm((VEC))
#define IBTFY_S2(VEC) ibtfy_gf2t16_s2_full_asm((VEC))
#define BTFY_S1(VEC) btfy_gf2t16_s1_full_asm((VEC))
#define IBTFY_S1(VEC) ibtfy_gf2t16_s1_full_asm((VEC))
#define BTFY_S0(VEC) btfy_gf2t16_s0_full_asm((VEC))
#define IBTFY_S0(VEC) ibtfy_gf2t16_s0_full_asm((VEC))
#else
#define BTFY_S6(VEC) butterfly_u16x2_s6((VEC), 128)
#define IBTFY_S6(VEC) ibutterfly_u16x2_s6((VEC), 128)

#define BTFY_S5(VEC) do { BTFY_STAGE_CALL(s5, 0, VEC); BTFY_STAGE_CALL(s5, 1, VEC); } while(0)
#define IBTFY_S5(VEC) do { IBTFY_STAGE_CALL(s5, 0, VEC); IBTFY_STAGE_CALL(s5, 1, VEC); } while(0)
#define BTFY_S4(VEC) do { BTFY_STAGE_CALL(s4, 0, VEC); BTFY_STAGE_CALL(s4, 1, VEC); BTFY_STAGE_CALL(s4, 2, VEC); BTFY_STAGE_CALL(s4, 3, VEC); } while(0)
#define IBTFY_S4(VEC) do { IBTFY_STAGE_CALL(s4, 0, VEC); IBTFY_STAGE_CALL(s4, 1, VEC); IBTFY_STAGE_CALL(s4, 2, VEC); IBTFY_STAGE_CALL(s4, 3, VEC); } while(0)
#define BTFY_S3(VEC) do { \
    BTFY_STAGE_CALL(s3, 0, VEC); BTFY_STAGE_CALL(s3, 1, VEC); BTFY_STAGE_CALL(s3, 2, VEC); BTFY_STAGE_CALL(s3, 3, VEC); \
    BTFY_STAGE_CALL(s3, 4, VEC); BTFY_STAGE_CALL(s3, 5, VEC); BTFY_STAGE_CALL(s3, 6, VEC); BTFY_STAGE_CALL(s3, 7, VEC); \
} while(0)
#define IBTFY_S3(VEC) do { \
    IBTFY_STAGE_CALL(s3, 0, VEC); IBTFY_STAGE_CALL(s3, 1, VEC); IBTFY_STAGE_CALL(s3, 2, VEC); IBTFY_STAGE_CALL(s3, 3, VEC); \
    IBTFY_STAGE_CALL(s3, 4, VEC); IBTFY_STAGE_CALL(s3, 5, VEC); IBTFY_STAGE_CALL(s3, 6, VEC); IBTFY_STAGE_CALL(s3, 7, VEC); \
} while(0)
#define BTFY_S2(VEC) do { \
    BTFY_STAGE_CALL(s2, 0, VEC); BTFY_STAGE_CALL(s2, 1, VEC); BTFY_STAGE_CALL(s2, 2, VEC); BTFY_STAGE_CALL(s2, 3, VEC); \
    BTFY_STAGE_CALL(s2, 4, VEC); BTFY_STAGE_CALL(s2, 5, VEC); BTFY_STAGE_CALL(s2, 6, VEC); BTFY_STAGE_CALL(s2, 7, VEC); \
    BTFY_STAGE_CALL(s2, 8, VEC); BTFY_STAGE_CALL(s2, 9, VEC); BTFY_STAGE_CALL(s2, 10, VEC); BTFY_STAGE_CALL(s2, 11, VEC); \
    BTFY_STAGE_CALL(s2, 12, VEC); BTFY_STAGE_CALL(s2, 13, VEC); BTFY_STAGE_CALL(s2, 14, VEC); BTFY_STAGE_CALL(s2, 15, VEC); \
} while(0)
#define IBTFY_S2(VEC) do { \
    IBTFY_STAGE_CALL(s2, 0, VEC); IBTFY_STAGE_CALL(s2, 1, VEC); IBTFY_STAGE_CALL(s2, 2, VEC); IBTFY_STAGE_CALL(s2, 3, VEC); \
    IBTFY_STAGE_CALL(s2, 4, VEC); IBTFY_STAGE_CALL(s2, 5, VEC); IBTFY_STAGE_CALL(s2, 6, VEC); IBTFY_STAGE_CALL(s2, 7, VEC); \
    IBTFY_STAGE_CALL(s2, 8, VEC); IBTFY_STAGE_CALL(s2, 9, VEC); IBTFY_STAGE_CALL(s2, 10, VEC); IBTFY_STAGE_CALL(s2, 11, VEC); \
    IBTFY_STAGE_CALL(s2, 12, VEC); IBTFY_STAGE_CALL(s2, 13, VEC); IBTFY_STAGE_CALL(s2, 14, VEC); IBTFY_STAGE_CALL(s2, 15, VEC); \
} while(0)
#define BTFY_S1(VEC) do { \
    BTFY_STAGE_CALL(s1, 0, VEC); BTFY_STAGE_CALL(s1, 1, VEC); BTFY_STAGE_CALL(s1, 2, VEC); BTFY_STAGE_CALL(s1, 3, VEC); \
    BTFY_STAGE_CALL(s1, 4, VEC); BTFY_STAGE_CALL(s1, 5, VEC); BTFY_STAGE_CALL(s1, 6, VEC); BTFY_STAGE_CALL(s1, 7, VEC); \
    BTFY_STAGE_CALL(s1, 8, VEC); BTFY_STAGE_CALL(s1, 9, VEC); BTFY_STAGE_CALL(s1, 10, VEC); BTFY_STAGE_CALL(s1, 11, VEC); \
    BTFY_STAGE_CALL(s1, 12, VEC); BTFY_STAGE_CALL(s1, 13, VEC); BTFY_STAGE_CALL(s1, 14, VEC); BTFY_STAGE_CALL(s1, 15, VEC); \
    BTFY_STAGE_CALL(s1, 16, VEC); BTFY_STAGE_CALL(s1, 17, VEC); BTFY_STAGE_CALL(s1, 18, VEC); BTFY_STAGE_CALL(s1, 19, VEC); \
    BTFY_STAGE_CALL(s1, 20, VEC); BTFY_STAGE_CALL(s1, 21, VEC); BTFY_STAGE_CALL(s1, 22, VEC); BTFY_STAGE_CALL(s1, 23, VEC); \
    BTFY_STAGE_CALL(s1, 24, VEC); BTFY_STAGE_CALL(s1, 25, VEC); BTFY_STAGE_CALL(s1, 26, VEC); BTFY_STAGE_CALL(s1, 27, VEC); \
    BTFY_STAGE_CALL(s1, 28, VEC); BTFY_STAGE_CALL(s1, 29, VEC); BTFY_STAGE_CALL(s1, 30, VEC); BTFY_STAGE_CALL(s1, 31, VEC); \
} while(0)
#define IBTFY_S1(VEC) do { \
    IBTFY_STAGE_CALL(s1, 0, VEC); IBTFY_STAGE_CALL(s1, 1, VEC); IBTFY_STAGE_CALL(s1, 2, VEC); IBTFY_STAGE_CALL(s1, 3, VEC); \
    IBTFY_STAGE_CALL(s1, 4, VEC); IBTFY_STAGE_CALL(s1, 5, VEC); IBTFY_STAGE_CALL(s1, 6, VEC); IBTFY_STAGE_CALL(s1, 7, VEC); \
    IBTFY_STAGE_CALL(s1, 8, VEC); IBTFY_STAGE_CALL(s1, 9, VEC); IBTFY_STAGE_CALL(s1, 10, VEC); IBTFY_STAGE_CALL(s1, 11, VEC); \
    IBTFY_STAGE_CALL(s1, 12, VEC); IBTFY_STAGE_CALL(s1, 13, VEC); IBTFY_STAGE_CALL(s1, 14, VEC); IBTFY_STAGE_CALL(s1, 15, VEC); \
    IBTFY_STAGE_CALL(s1, 16, VEC); IBTFY_STAGE_CALL(s1, 17, VEC); IBTFY_STAGE_CALL(s1, 18, VEC); IBTFY_STAGE_CALL(s1, 19, VEC); \
    IBTFY_STAGE_CALL(s1, 20, VEC); IBTFY_STAGE_CALL(s1, 21, VEC); IBTFY_STAGE_CALL(s1, 22, VEC); IBTFY_STAGE_CALL(s1, 23, VEC); \
    IBTFY_STAGE_CALL(s1, 24, VEC); IBTFY_STAGE_CALL(s1, 25, VEC); IBTFY_STAGE_CALL(s1, 26, VEC); IBTFY_STAGE_CALL(s1, 27, VEC); \
    IBTFY_STAGE_CALL(s1, 28, VEC); IBTFY_STAGE_CALL(s1, 29, VEC); IBTFY_STAGE_CALL(s1, 30, VEC); IBTFY_STAGE_CALL(s1, 31, VEC); \
} while(0)
#define BTFY_S0(VEC) do { \
    BTFY_S0_CALL(0, VEC); BTFY_S0_CALL(1, VEC); BTFY_S0_CALL(2, VEC); BTFY_S0_CALL(3, VEC); BTFY_S0_CALL(4, VEC); BTFY_S0_CALL(5, VEC); BTFY_S0_CALL(6, VEC); BTFY_S0_CALL(7, VEC); \
    BTFY_S0_CALL(8, VEC); BTFY_S0_CALL(9, VEC); BTFY_S0_CALL(10, VEC); BTFY_S0_CALL(11, VEC); BTFY_S0_CALL(12, VEC); BTFY_S0_CALL(13, VEC); BTFY_S0_CALL(14, VEC); BTFY_S0_CALL(15, VEC); \
    BTFY_S0_CALL(16, VEC); BTFY_S0_CALL(17, VEC); BTFY_S0_CALL(18, VEC); BTFY_S0_CALL(19, VEC); BTFY_S0_CALL(20, VEC); BTFY_S0_CALL(21, VEC); BTFY_S0_CALL(22, VEC); BTFY_S0_CALL(23, VEC); \
    BTFY_S0_CALL(24, VEC); BTFY_S0_CALL(25, VEC); BTFY_S0_CALL(26, VEC); BTFY_S0_CALL(27, VEC); BTFY_S0_CALL(28, VEC); BTFY_S0_CALL(29, VEC); BTFY_S0_CALL(30, VEC); BTFY_S0_CALL(31, VEC); \
} while(0)
#define IBTFY_S0(VEC) do { \
    IBTFY_S0_CALL(0, VEC); IBTFY_S0_CALL(1, VEC); IBTFY_S0_CALL(2, VEC); IBTFY_S0_CALL(3, VEC); IBTFY_S0_CALL(4, VEC); IBTFY_S0_CALL(5, VEC); IBTFY_S0_CALL(6, VEC); IBTFY_S0_CALL(7, VEC); \
    IBTFY_S0_CALL(8, VEC); IBTFY_S0_CALL(9, VEC); IBTFY_S0_CALL(10, VEC); IBTFY_S0_CALL(11, VEC); IBTFY_S0_CALL(12, VEC); IBTFY_S0_CALL(13, VEC); IBTFY_S0_CALL(14, VEC); IBTFY_S0_CALL(15, VEC); \
    IBTFY_S0_CALL(16, VEC); IBTFY_S0_CALL(17, VEC); IBTFY_S0_CALL(18, VEC); IBTFY_S0_CALL(19, VEC); IBTFY_S0_CALL(20, VEC); IBTFY_S0_CALL(21, VEC); IBTFY_S0_CALL(22, VEC); IBTFY_S0_CALL(23, VEC); \
    IBTFY_S0_CALL(24, VEC); IBTFY_S0_CALL(25, VEC); IBTFY_S0_CALL(26, VEC); IBTFY_S0_CALL(27, VEC); IBTFY_S0_CALL(28, VEC); IBTFY_S0_CALL(29, VEC); IBTFY_S0_CALL(30, VEC); IBTFY_S0_CALL(31, VEC); \
} while(0)
#endif


static inline void ibutterfly_u16x2_s6(uint32_t *poly, unsigned unit)
{
    unsigned unit_4 = unit / 4;
    uint32_t bf[16];
    for(unsigned i=0;i<unit_4;i++){
        for(int j=0;j<16;j++) poly[(unit_4+i)*16+j] ^= poly[i*16+j];
        btfy_mul_s6( bf, poly+(unit_4+i)*16 );                       
        for(int j=0;j<16;j++) poly[i*16+j] ^= bf[j];
    }
}


#define DEFINE_BTFY_STAGE_NOVAR(FN, BASE_MUL)                                      \
static inline __attribute__((always_inline)) void FN(uint32_t *poly, unsigned unit){\
    unsigned unit_4 = unit/4;                                                      \
    uint32_t bf[16];                                                              \
    for(unsigned i=0;i<unit_4;i++){                                                \
        uint32_t *hi = poly+(unit_4+i)*16;                                         \
        BASE_MUL(bf, hi);                                                         \
        for(int j=0;j<16;j++){                                                     \
            poly[i*16+j] ^= bf[j];                                                 \
            hi[j] ^= poly[i*16+j];                                                 \
        }                                                                          \
    }                                                                              \
}

#define DEFINE_BTFY_STAGE_VAR(FN, BASE_MUL, VAR_MUL)                               \
static inline __attribute__((always_inline)) void FN(uint32_t *poly, unsigned unit){\
    unsigned unit_4 = unit/4;                                                      \
    uint32_t bf[16], bv[16];                                                       \
    for(unsigned i=0;i<unit_4;i++){                                                \
        uint32_t *hi = poly+(unit_4+i)*16;                                         \
        BASE_MUL(bf, hi);                                                         \
        VAR_MUL(bv, hi);                                                          \
        for(int j=0;j<16;j++) bf[j] ^= bv[j];                                      \
        for(int j=0;j<16;j++){                                                     \
            poly[i*16+j] ^= bf[j];                                                 \
            hi[j] ^= poly[i*16+j];                                                 \
        }                                                                          \
    }                                                                              \
}

#define DEFINE_IBTFY_STAGE_NOVAR(FN, BASE_MUL)                                     \
static inline __attribute__((always_inline)) void FN(uint32_t *poly, unsigned unit){\
    unsigned unit_4 = unit/4;                                                      \
    uint32_t bf[16];                                                              \
    for(unsigned i=0;i<unit_4;i++){                                                \
        uint32_t *lo = poly+i*16;                                                  \
        uint32_t *hi = poly+(unit_4+i)*16;                                         \
        for(int j=0;j<16;j++) hi[j] ^= lo[j];                                      \
        BASE_MUL(bf, hi);                                                         \
        for(int j=0;j<16;j++) lo[j] ^= bf[j];                                      \
    }                                                                              \
}

#define DEFINE_IBTFY_STAGE_VAR(FN, BASE_MUL, VAR_MUL)                              \
static inline __attribute__((always_inline)) void FN(uint32_t *poly, unsigned unit){\
    unsigned unit_4 = unit/4;                                                      \
    uint32_t bf[16], bv[16];                                                       \
    for(unsigned i=0;i<unit_4;i++){                                                \
        uint32_t *lo = poly+i*16;                                                  \
        uint32_t *hi = poly+(unit_4+i)*16;                                         \
        for(int j=0;j<16;j++) hi[j] ^= lo[j];                                      \
        BASE_MUL(bf, hi);                                                         \
        VAR_MUL(bv, hi);                                                          \
        for(int j=0;j<16;j++) bf[j] ^= bv[j];                                      \
        for(int j=0;j<16;j++) lo[j] ^= bf[j];                                      \
    }                                                                              \
}

#define DEFINE_BTFY_S0_NOVAR(FN)                                                   \
static inline __attribute__((always_inline)) void FN(uint32_t *poly){              \
    uint32_t bf[16], buffer2[16], temp[32]={0};                                    \
    for(int i=0;i<32;i++) temp[i] = poly[i]&0xFFFF;                                \
    btfy_mul_s0(bf, poly+16);                                                      \
    gf216v_mul_0x2(buffer2, temp+16);                                              \
    for(int j=0;j<16;j++){                                                         \
        poly[j] ^= bf[j]^buffer2[j];                                               \
        poly[16+j] ^= poly[j];                                                     \
    }                                                                              \
}

#define DEFINE_BTFY_S0_VAR(FN, VAR_MUL)                                            \
static inline __attribute__((always_inline)) void FN(uint32_t *poly){              \
    uint32_t bf[16], bv[16], buffer2[16], temp[32]={0};                            \
    for(int i=0;i<32;i++) temp[i] = poly[i]&0xFFFF;                                \
    btfy_mul_s0(bf, poly+16);                                                      \
    VAR_MUL(bv, poly+16);                                                          \
    for(int j=0;j<16;j++) bf[j] ^= bv[j];                                          \
    gf216v_mul_0x2(buffer2, temp+16);                                              \
    for(int j=0;j<16;j++){                                                         \
        poly[j] ^= bf[j]^buffer2[j];                                               \
        poly[16+j] ^= poly[j];                                                     \
    }                                                                              \
}

#define DEFINE_IBTFY_S0_NOVAR(FN)                                                  \
static inline __attribute__((always_inline)) void FN(uint32_t *poly){              \
    uint32_t bf[16], buffer2[16], temp[32]={0};                                    \
    for(int j=0;j<16;j++) poly[16+j] ^= poly[j];                                   \
    for(int i=0;i<32;i++) temp[i] = poly[i]&0xFFFF;                                \
    btfy_mul_s0(bf, poly+16);                                                      \
    gf216v_mul_0x2(buffer2, temp+16);                                              \
    for(int j=0;j<16;j++) poly[j] ^= bf[j]^buffer2[j];                             \
}

#define DEFINE_IBTFY_S0_VAR(FN, VAR_MUL)                                           \
static inline __attribute__((always_inline)) void FN(uint32_t *poly){              \
    uint32_t bf[16], bv[16], buffer2[16], temp[32]={0};                            \
    for(int j=0;j<16;j++) poly[16+j] ^= poly[j];                                   \
    for(int i=0;i<32;i++) temp[i] = poly[i]&0xFFFF;                                \
    btfy_mul_s0(bf, poly+16);                                                      \
    VAR_MUL(bv, poly+16);                                                          \
    for(int j=0;j<16;j++) bf[j] ^= bv[j];                                          \
    gf216v_mul_0x2(buffer2, temp+16);                                              \
    for(int j=0;j<16;j++) poly[j] ^= bf[j]^buffer2[j];                             \
}

#define STAGE_SET(BASE, NAME, IDX, VAR_MUL)                                   \
DEFINE_BTFY_STAGE_VAR(butterfly_u16x2_##NAME##_##IDX, BASE, VAR_MUL)                \
DEFINE_IBTFY_STAGE_VAR(ibutterfly_u16x2_##NAME##_##IDX, BASE, VAR_MUL)

#define STAGE_ZERO(BASE, NAME)                                                \
DEFINE_BTFY_STAGE_NOVAR(butterfly_u16x2_##NAME##_0, BASE)                          \
DEFINE_IBTFY_STAGE_NOVAR(ibutterfly_u16x2_##NAME##_0, BASE)

STAGE_ZERO(btfy_mul_s5, s5)
STAGE_SET(btfy_mul_s5, s5, 1, gf216v_mul_0x2)
STAGE_ZERO(btfy_mul_s4, s4)
STAGE_SET(btfy_mul_s4, s4, 1, gf216v_mul_0x2)
STAGE_SET(btfy_mul_s4, s4, 2, gf216v_mul_0x4)
STAGE_SET(btfy_mul_s4, s4, 3, gf216v_mul_0x6)
STAGE_ZERO(btfy_mul_s3, s3)
STAGE_SET(btfy_mul_s3, s3, 1, gf216v_mul_0x2)
STAGE_SET(btfy_mul_s3, s3, 2, gf216v_mul_0x4)
STAGE_SET(btfy_mul_s3, s3, 3, gf216v_mul_0x6)
STAGE_SET(btfy_mul_s3, s3, 4, gf216v_mul_0xa)
STAGE_SET(btfy_mul_s3, s3, 5, gf216v_mul_0x8)
STAGE_SET(btfy_mul_s3, s3, 6, gf216v_mul_0xe)
STAGE_SET(btfy_mul_s3, s3, 7, gf216v_mul_0xc)
STAGE_ZERO(btfy_mul_s2, s2)
STAGE_SET(btfy_mul_s2, s2, 1, gf216v_mul_0x2)
STAGE_SET(btfy_mul_s2, s2, 2, gf216v_mul_0x4)
STAGE_SET(btfy_mul_s2, s2, 3, gf216v_mul_0x6)
STAGE_SET(btfy_mul_s2, s2, 4, gf216v_mul_0xa)
STAGE_SET(btfy_mul_s2, s2, 5, gf216v_mul_0x8)
STAGE_SET(btfy_mul_s2, s2, 6, gf216v_mul_0xe)
STAGE_SET(btfy_mul_s2, s2, 7, gf216v_mul_0xc)
STAGE_SET(btfy_mul_s2, s2, 8, gf216v_mul_0x14)
STAGE_SET(btfy_mul_s2, s2, 9, gf216v_mul_0x16)
STAGE_SET(btfy_mul_s2, s2, 10, gf216v_mul_0x10)
STAGE_SET(btfy_mul_s2, s2, 11, gf216v_mul_0x12)
STAGE_SET(btfy_mul_s2, s2, 12, gf216v_mul_0x1e)
STAGE_SET(btfy_mul_s2, s2, 13, gf216v_mul_0x1c)
STAGE_SET(btfy_mul_s2, s2, 14, gf216v_mul_0x1a)
STAGE_SET(btfy_mul_s2, s2, 15, gf216v_mul_0x18)
STAGE_ZERO(btfy_mul_s1, s1)
STAGE_SET(btfy_mul_s1, s1, 1, gf216v_mul_0x2)
STAGE_SET(btfy_mul_s1, s1, 2, gf216v_mul_0x4)
STAGE_SET(btfy_mul_s1, s1, 3, gf216v_mul_0x6)
STAGE_SET(btfy_mul_s1, s1, 4, gf216v_mul_0xa)
STAGE_SET(btfy_mul_s1, s1, 5, gf216v_mul_0x8)
STAGE_SET(btfy_mul_s1, s1, 6, gf216v_mul_0xe)
STAGE_SET(btfy_mul_s1, s1, 7, gf216v_mul_0xc)
STAGE_SET(btfy_mul_s1, s1, 8, gf216v_mul_0x14)
STAGE_SET(btfy_mul_s1, s1, 9, gf216v_mul_0x16)
STAGE_SET(btfy_mul_s1, s1, 10, gf216v_mul_0x10)
STAGE_SET(btfy_mul_s1, s1, 11, gf216v_mul_0x12)
STAGE_SET(btfy_mul_s1, s1, 12, gf216v_mul_0x1e)
STAGE_SET(btfy_mul_s1, s1, 13, gf216v_mul_0x1c)
STAGE_SET(btfy_mul_s1, s1, 14, gf216v_mul_0x1a)
STAGE_SET(btfy_mul_s1, s1, 15, gf216v_mul_0x18)
STAGE_SET(btfy_mul_s1, s1, 16, gf216v_mul_0x20)
STAGE_SET(btfy_mul_s1, s1, 17, gf216v_mul_0x22)
STAGE_SET(btfy_mul_s1, s1, 18, gf216v_mul_0x24)
STAGE_SET(btfy_mul_s1, s1, 19, gf216v_mul_0x26)
STAGE_SET(btfy_mul_s1, s1, 20, gf216v_mul_0x2a)
STAGE_SET(btfy_mul_s1, s1, 21, gf216v_mul_0x28)
STAGE_SET(btfy_mul_s1, s1, 22, gf216v_mul_0x2e)
STAGE_SET(btfy_mul_s1, s1, 23, gf216v_mul_0x2c)
STAGE_SET(btfy_mul_s1, s1, 24, gf216v_mul_0x34)
STAGE_SET(btfy_mul_s1, s1, 25, gf216v_mul_0x36)
STAGE_SET(btfy_mul_s1, s1, 26, gf216v_mul_0x30)
STAGE_SET(btfy_mul_s1, s1, 27, gf216v_mul_0x32)
STAGE_SET(btfy_mul_s1, s1, 28, gf216v_mul_0x3e)
STAGE_SET(btfy_mul_s1, s1, 29, gf216v_mul_0x3c)
STAGE_SET(btfy_mul_s1, s1, 30, gf216v_mul_0x3a)
STAGE_SET(btfy_mul_s1, s1, 31, gf216v_mul_0x38)

DEFINE_BTFY_S0_NOVAR(butterfly_u16x2scalar_s0_0)
DEFINE_IBTFY_S0_NOVAR(ibutterfly_u16x2scalar_s0_0)
#define S0_SET(IDX, VAR_MUL)                                                  \
DEFINE_BTFY_S0_VAR(butterfly_u16x2scalar_s0_##IDX, VAR_MUL)                        \
DEFINE_IBTFY_S0_VAR(ibutterfly_u16x2scalar_s0_##IDX, VAR_MUL)
S0_SET(1, gf216v_mul_0x4)
S0_SET(2, gf216v_mul_0xa)
S0_SET(3, gf216v_mul_0xe)
S0_SET(4, gf216v_mul_0x14)
S0_SET(5, gf216v_mul_0x10)
S0_SET(6, gf216v_mul_0x1e)
S0_SET(7, gf216v_mul_0x1a)
S0_SET(8, gf216v_mul_0x20)
S0_SET(9, gf216v_mul_0x24)
S0_SET(10, gf216v_mul_0x2a)
S0_SET(11, gf216v_mul_0x2e)
S0_SET(12, gf216v_mul_0x34)
S0_SET(13, gf216v_mul_0x30)
S0_SET(14, gf216v_mul_0x3e)
S0_SET(15, gf216v_mul_0x3a)
S0_SET(16, gf216v_mul_0x4c)
S0_SET(17, gf216v_mul_0x48)
S0_SET(18, gf216v_mul_0x46)
S0_SET(19, gf216v_mul_0x42)
S0_SET(20, gf216v_mul_0x58)
S0_SET(21, gf216v_mul_0x5c)
S0_SET(22, gf216v_mul_0x52)
S0_SET(23, gf216v_mul_0x56)
S0_SET(24, gf216v_mul_0x6c)
S0_SET(25, gf216v_mul_0x68)
S0_SET(26, gf216v_mul_0x66)
S0_SET(27, gf216v_mul_0x62)
S0_SET(28, gf216v_mul_0x78)
S0_SET(29, gf216v_mul_0x7c)
S0_SET(30, gf216v_mul_0x72)
S0_SET(31, gf216v_mul_0x76)

#endif
