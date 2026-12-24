#include "polyring_mul.h"
#include "parameters.h"
#include "gfv_tower.h"
#include "bc_32.h"

#if defined(_M4_ASM_)
void transpose_32x32_asm(uint32_t *mat);
#define TRANSPOSE_32X32 transpose_32x32_asm
#else
static void transpose_32x32( uint32_t * mat )
{
    for(int i=0;i<16;i++) {
        uint32_t v0 = mat[i];
        uint32_t v1 = mat[i+16];
        uint32_t t = (v0^(v1<<16))&0xffff0000;;
        v0 ^= t;
        v1 ^= t>>16;
        mat[i] = v0;
        mat[i+16] = v1;
    }
    for(int d=0;d<32;d+=16) {
        for(int i=0;i<8;i++) {
            uint32_t v0 = mat[d+i];
            uint32_t v1 = mat[d+i+8];
            uint32_t t = (v0^(v1<<8))&0xff00ff00;
            v0 ^= t;
            v1 ^= t>>8;
            mat[d+i] = v0;
            mat[d+i+8] = v1;
        }
    }
    for(int d=0;d<32;d+=8) {
        for(int i=0;i<4;i++) {
            uint32_t v0 = mat[d+i];
            uint32_t v1 = mat[d+i+4];
            uint32_t t = (v0^(v1<<4))&0xf0f0f0f0;
            v0 ^= t;
            v1 ^= t>>4;
            mat[d+i] = v0;
            mat[d+i+4] = v1;
        }
    }
    for(int d=0;d<32;d+=4) {
        for(int i=0;i<2;i++) {
            uint32_t v0 = mat[d+i];
            uint32_t v1 = mat[d+i+2];
            uint32_t t = (v0^(v1<<2))&0xcccccccc;
            v0 ^= t;
            v1 ^= t>>2;
            mat[d+i] = v0;
            mat[d+i+2] = v1;
        }
    }
    for(int d=0;d<32;d+=2) {
        for(int i=0;i<1;i++) {
            uint32_t v0 = mat[d+i];
            uint32_t v1 = mat[d+i+1];
            uint32_t t = (v0^(v1<<1))&0xaaaaaaaa;
            v0 ^= t;
            v1 ^= t>>1;
            mat[d+i] = v0;
            mat[d+i+1] = v1;
        }
    }
}
#define TRANSPOSE_32X32 transpose_32x32
#endif

// 0 ... 31
static const uint32_t gf256_bitslice[8] = {
0xaaaaaaaa,
0x33cc33cc,
0xf0ff0f0,
0xff00ff00,
0xffff0000,
0x0,
0x0,
0x0,
};

#if defined(_M4_ASM_)
void gf216v_madd_0xbccc_batch64_asm(uint32_t *out, const uint32_t *in, unsigned count);
void gf216v_madd_0xbcec_batch64_asm(uint32_t *out, const uint32_t *in, unsigned count);
void gf216v_madd_0xbc80_batch64_asm(uint32_t *out, const uint32_t *in, unsigned count);
void gf216v_madd_0xbca0_batch64_asm(uint32_t *out, const uint32_t *in, unsigned count);

#define gf216v_mul_0xbccc gf216v_madd_0xbccc_batch64_asm
#define gf216v_mul_0xbcec gf216v_madd_0xbcec_batch64_asm
#define gf216v_mul_0xbc80 gf216v_madd_0xbc80_batch64_asm
#define gf216v_mul_0xbca0 gf216v_madd_0xbca0_batch64_asm
#else
static inline void gf216v_mul_0xbccc(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[2]^=x[7];x[0]^=x[3];x[3]^=x[2];x[11]^=x[0];
    x[3]^=x[4];x[4]^=x[13];x[8]^=x[4];x[7]^=x[14];
    x[14]^=x[15];x[15]^=x[3];x[4]^=x[15];out[7]=x[4];x[7]^=x[8];
    x[15]^=x[0];x[13]^=x[2];x[14]^=x[6];x[6]^=x[1];
    x[1]^=x[12];x[2]^=x[10];x[0]^=x[9];x[8]^=x[2];out[0]=x[8];
    x[5]^=x[15];x[10]^=x[12];x[12]^=x[14];x[10]^=x[0];out[9]=x[10];
    x[15]^=x[7];x[13]^=x[12];out[6]=x[13];x[7]^=x[11];out[14]=x[7];x[12]^=x[11];
    x[0]^=x[2];x[2]^=x[11];x[11]^=x[6];x[6]^=x[4];
    x[1]^=x[3];out[5]=x[1];x[0]^=x[6];out[3]=x[0];x[6]^=x[5];x[14]^=x[11];
    x[12]^=x[8];out[12]=x[12];x[9]^=x[15];x[9]^=x[14];out[8]=x[9];x[11]^=x[0];out[11]=x[11];
    x[3]^=x[6];out[4]=x[3];x[5]^=x[9];out[13]=x[5];x[15]^=x[10];out[10]=x[15];x[6]^=x[15];out[15]=x[6];
    x[2]^=x[15];out[2]=x[2];x[14]^=x[6];out[1]=x[14];
}

static inline void gf216v_mul_0xbcec(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[2]^=x[8];x[9]^=x[2];x[10]^=x[9];x[11]^=x[3];
    x[1]^=x[13];x[15]^=x[12];x[12]^=x[10];x[14]^=x[10];
    x[10]^=x[4];x[0]^=x[2];x[2]^=x[12];x[4]^=x[8];
    x[4]^=x[11];x[13]^=x[7];x[7]^=x[9];x[9]^=x[6];
    x[7]^=x[15];x[11]^=x[15];x[9]^=x[0];x[15]^=x[14];
    x[0]^=x[1];x[1]^=x[11];x[8]^=x[15];x[15]^=x[6];out[15]=x[15];
    x[6]^=x[5];x[5]^=x[10];x[11]^=x[13];x[10]^=x[13];out[0]=x[10];
    x[13]^=x[2];x[2]^=x[3];out[9]=x[2];x[11]^=x[7];out[8]=x[11];x[3]^=x[7];out[7]=x[3];
    x[14]^=x[4];x[7]^=x[6];x[6]^=x[12];x[6]^=x[4];out[1]=x[6];
    x[1]^=x[2];out[11]=x[1];x[14]^=x[10];out[14]=x[14];x[8]^=x[0];out[10]=x[8];x[12]^=x[9];
    x[13]^=x[15];out[6]=x[13];x[12]^=x[13];out[2]=x[12];x[7]^=x[8];out[4]=x[7];x[9]^=x[1];out[3]=x[9];
    x[4]^=x[12];out[12]=x[4];x[5]^=x[9];out[13]=x[5];x[0]^=x[4];out[5]=x[0];
}

static inline void gf216v_mul_0xbc80(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[13]^=x[5];x[8]^=x[11];x[10]^=x[8];x[1]^=x[6];
    x[11]^=x[7];x[14]^=x[6];x[11]^=x[2];x[5]^=x[7];
    x[6]^=x[4];x[2]^=x[3];x[1]^=x[9];x[7]^=x[0];
    x[0]^=x[8];x[4]^=x[9];x[2]^=x[6];x[3]^=x[5];
    x[2]^=x[13];x[4]^=x[11];out[0]=x[4];x[9]^=x[13];x[9]^=x[0];out[8]=x[9];
    x[13]^=x[11];x[11]^=x[10];x[7]^=x[10];out[2]=x[7];x[8]^=x[14];
    x[10]^=x[6];x[8]^=x[2];out[14]=x[8];x[0]^=x[1];out[3]=x[0];x[14]^=x[12];
    x[12]^=x[0];x[14]^=x[11];out[6]=x[14];x[11]^=x[3];x[3]^=x[15];
    x[15]^=x[14];x[2]^=x[1];x[5]^=x[2];out[5]=x[5];x[3]^=x[9];out[13]=x[3];
    x[2]^=x[15];out[10]=x[2];x[10]^=x[12];out[9]=x[10];x[6]^=x[11];out[1]=x[6];x[12]^=x[13];out[4]=x[12];
    x[15]^=x[4];x[15]^=x[5];out[12]=x[15];x[11]^=x[3];out[11]=x[11];x[1]^=x[15];out[7]=x[1];
    x[13]^=x[1];out[15]=x[13];
}

static inline void gf216v_mul_0xbca0(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[15-i];
    x[8]^=x[0];x[10]^=x[12];x[3]^=x[15];x[14]^=x[3];
    x[3]^=x[6];x[12]^=x[3];x[6]^=x[1];x[3]^=x[11];
    x[11]^=x[4];x[0]^=x[7];x[7]^=x[2];x[0]^=x[9];out[2]=x[0];
    x[9]^=x[4];x[9]^=x[1];x[4]^=x[15];x[2]^=x[5];
    x[15]^=x[6];x[5]^=x[8];x[5]^=x[11];x[6]^=x[8];out[3]=x[6];
    x[8]^=x[14];x[14]^=x[7];x[7]^=x[11];out[0]=x[7];x[11]^=x[13];
    x[13]^=x[9];x[9]^=x[10];out[9]=x[9];x[10]^=x[12];x[1]^=x[4];
    x[4]^=x[2];x[14]^=x[10];out[6]=x[14];x[10]^=x[4];out[1]=x[10];x[4]^=x[11];
    x[2]^=x[15];x[11]^=x[0];x[3]^=x[14];out[7]=x[3];x[5]^=x[13];out[8]=x[5];
    x[2]^=x[5];out[13]=x[2];x[15]^=x[11];x[12]^=x[5];x[12]^=x[3];out[4]=x[12];
    x[4]^=x[8];out[14]=x[4];x[8]^=x[9];out[15]=x[8];x[15]^=x[10];out[11]=x[15];x[11]^=x[8];out[12]=x[11];
    x[13]^=x[3];out[5]=x[13];x[1]^=x[12];out[10]=x[1];
}
#endif

#define GF256_PLANES 8
#define GF256_FFT_SIZE 128

typedef void (*gf256_fixed_mul_fn)(uint32_t *, const uint32_t *);

/* Optimized fixed XOR circuits for the upper Cantor indices. */

/* 12 XORs. */
static inline void gf256v_mul_0x40(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2;
    t0 = a[3]^a[7];
    t1 = a[4]^a[6];
    t2 = a[5]^a[7];
    c[0] = t1^t2;
    c[1] = t1;
    c[2] = a[5]^a[6];
    c[3] = a[4]^t2;
    c[4] = t0;
    c[5] = a[2]^a[6]^t0;
    c[6] = a[0]^a[2]^t1;
    c[7] = a[1]^a[5]^t0;
}

/* 13 XORs. */
static inline void gf256v_mul_0x42(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6;
    t0 = a[3]^a[5];
    t1 = a[7]^t0;
    t2 = a[4]^t1;
    t3 = a[2]^t2;
    t4 = a[6]^t0;
    t5 = a[1]^t4;
    t6 = t2^t5;
    c[0] = a[5]^t6;
    c[1] = a[0]^a[7]^t6;
    c[2] = t4;
    c[3] = t3;
    c[4] = t1;
    c[5] = a[6]^t3;
    c[6] = a[0]^t3^t4;
    c[7] = t5;
}

/* 12 XORs. */
static inline void gf256v_mul_0x44(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3;
    t0 = a[3]^a[4];
    t1 = a[0]^a[2];
    t2 = a[5]^a[6];
    t3 = a[7]^t0;
    c[0] = t2^t3;
    c[1] = a[2]^a[6]^t0;
    c[2] = t1^t2;
    c[3] = a[1]^a[5]^t3;
    c[4] = a[3];
    c[5] = a[2]^a[3];
    c[6] = t1;
    c[7] = a[1]^a[3];
}

/* 14 XORs. */
static inline void gf256v_mul_0x46(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8;
    t0 = a[3]^a[5];
    t1 = a[0]^a[2];
    t2 = a[1]^a[6];
    t3 = a[3]^t2;
    t4 = a[7]^t3;
    t5 = a[2]^t0;
    t6 = a[4]^t4;
    t7 = a[6]^t5;
    t8 = a[7]^t1;
    c[0] = a[5]^t6;
    c[1] = t6^t8;
    c[2] = a[0]^t7;
    c[3] = t6^t7;
    c[4] = t0;
    c[5] = a[4]^t5;
    c[6] = t8;
    c[7] = t4;
}

/* 13 XORs. */
static inline void gf256v_mul_0x48(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6;
    t0 = a[2]^a[4];
    t1 = a[3]^a[6];
    t2 = a[5]^a[7];
    t3 = a[1]^t1;
    t4 = a[6]^t0;
    t5 = t2^t4;
    t6 = a[0]^t5;
    c[0] = a[3]^t5;
    c[1] = t4;
    c[2] = a[5]^t3;
    c[3] = t3^t6;
    c[4] = t1;
    c[5] = a[2]^a[3]^a[7];
    c[6] = t6;
    c[7] = a[4]^t3;
}

/* 16 XORs. */
static inline void gf256v_mul_0x4a(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6;
    t0 = a[1]^a[4];
    t1 = a[5]^a[6];
    t2 = a[7]^t0;
    t3 = a[3]^t2;
    t4 = a[2]^t1;
    t5 = a[0]^a[5];
    t6 = t3^t4;
    c[0] = t6;
    c[1] = t0^t4^t5;
    c[2] = a[1]^t1;
    c[3] = t2^t5;
    c[4] = a[3]^t1;
    c[5] = a[1]^a[6]^t6;
    c[6] = a[0]^a[4]^t4;
    c[7] = t3;
}

/* 16 XORs. */
static inline void gf256v_mul_0x4e(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[2]^a[5];
    t1 = a[1]^a[6];
    t2 = a[3]^a[5];
    t3 = a[4]^t2;
    t4 = a[0]^t0;
    t5 = a[2]^t3;
    t6 = t1^t4;
    t7 = a[0]^a[7];
    c[0] = a[4]^t6^t7;
    c[1] = t5^t6;
    c[2] = t6;
    c[3] = t3^t7;
    c[4] = a[6]^a[7]^t2;
    c[5] = a[6]^t5;
    c[6] = t4;
    c[7] = a[1]^t3;
}

/* 9 XORs. */
static inline void gf256v_mul_0x50(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2;
    t0 = a[0]^a[4];
    t1 = a[1]^a[5];
    t2 = a[3]^a[7];
    c[0] = a[4]^a[5];
    c[1] = a[4];
    c[2] = a[6]^a[7];
    c[3] = a[6];
    c[4] = t0^t2;
    c[5] = a[2]^a[6]^t1^t2;
    c[6] = t0;
    c[7] = t1;
}

/* 14 XORs. */
static inline void gf256v_mul_0x52(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5;
    t0 = a[0]^a[4];
    t1 = a[3]^a[6];
    t2 = a[1]^a[4];
    t3 = a[7]^t0;
    t4 = a[7]^t1;
    t5 = a[3]^a[5];
    c[0] = a[5]^t2;
    c[1] = a[1]^t0;
    c[2] = t4;
    c[3] = a[2]^t1;
    c[4] = t3^t5;
    c[5] = a[2]^t2^t4;
    c[6] = t3;
    c[7] = a[1]^t4^t5;
}

/* 12 XORs. */
static inline void gf256v_mul_0x54(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2;
    t0 = a[3]^a[4];
    t1 = a[0]^a[6];
    t2 = a[1]^a[3];
    c[0] = a[5]^t0;
    c[1] = a[2]^t0;
    c[2] = a[2]^a[7]^t1;
    c[3] = a[6]^t2;
    c[4] = a[0]^t0;
    c[5] = a[2]^a[5]^t2;
    c[6] = t1;
    c[7] = a[1]^a[7];
}

/* 13 XORs. */
static inline void gf256v_mul_0x56(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5;
    t0 = a[3]^a[4];
    t1 = a[1]^a[2];
    t2 = a[0]^a[6];
    t3 = a[5]^t0;
    t4 = a[7]^t2;
    t5 = t0^t1;
    c[0] = a[1]^t3;
    c[1] = a[0]^t5;
    c[2] = a[2]^a[3]^t4;
    c[3] = a[6]^t1;
    c[4] = a[0]^t3;
    c[5] = t5;
    c[6] = t4;
    c[7] = a[1]^a[6];
}

/* 15 XORs. */
static inline void gf256v_mul_0x58(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[1]^a[7];
    t1 = a[3]^a[6];
    t2 = a[0]^a[4];
    t3 = a[2]^a[4];
    t4 = a[3]^a[5];
    t5 = t1^t2;
    t6 = a[4]^t0;
    t7 = t3^t4;
    c[0] = t7;
    c[1] = t3;
    c[2] = t0^t1;
    c[3] = a[1]^t3^t5;
    c[4] = t5;
    c[5] = t6^t7;
    c[6] = a[5]^a[7]^t2;
    c[7] = a[6]^t6;
}

/* 13 XORs. */
static inline void gf256v_mul_0x5a(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5;
    t0 = a[1]^a[4];
    t1 = a[2]^t0;
    t2 = a[0]^a[4];
    t3 = a[1]^a[6];
    t4 = a[3]^t1;
    t5 = a[5]^t2;
    c[0] = a[5]^t4;
    c[1] = a[0]^t1;
    c[2] = a[7]^t3;
    c[3] = a[0]^t3;
    c[4] = a[3]^a[6]^t5;
    c[5] = a[7]^t4;
    c[6] = t5;
    c[7] = t0;
}

/* 14 XORs. */
static inline void gf256v_mul_0x5c(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[0]^a[6];
    t1 = a[7]^t0;
    t2 = a[1]^a[6];
    t3 = a[3]^a[4];
    t4 = a[4]^a[5];
    t5 = a[2]^t4;
    t6 = a[5]^t1;
    t7 = t3^t5;
    c[0] = t5;
    c[1] = t3;
    c[2] = a[1]^t6^t7;
    c[3] = a[2]^t0;
    c[4] = t1^t3;
    c[5] = t2^t7;
    c[6] = t6;
    c[7] = t2^t4;
}

/* 15 XORs. */
static inline void gf256v_mul_0x5e(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[0]^a[6];
    t1 = a[1]^a[4];
    t2 = a[2]^t1;
    t3 = a[3]^t0;
    t4 = a[4]^a[7];
    t5 = a[5]^t4;
    t6 = a[0]^a[3];
    t7 = t0^t2;
    c[0] = a[5]^t2;
    c[1] = t1^t6;
    c[2] = t4^t7;
    c[3] = t3;
    c[4] = t3^t5;
    c[5] = t6^t7;
    c[6] = a[5]^t0;
    c[7] = a[1]^t5;
}

/* 14 XORs. */
static inline void gf256v_mul_0x60(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5;
    t0 = a[4]^a[7];
    t1 = a[1]^a[5];
    t2 = a[2]^a[6];
    t3 = a[0]^a[3];
    t4 = t0^t2;
    t5 = t3^t4;
    c[0] = a[5]^t0;
    c[1] = a[6]^t0;
    c[2] = t0;
    c[3] = a[5]^a[6]^a[7];
    c[4] = a[3]^a[7]^t1;
    c[5] = t1^t5;
    c[6] = t5;
    c[7] = t1^t2;
}

/* 15 XORs. */
static inline void gf256v_mul_0x62(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6;
    t0 = a[1]^a[7];
    t1 = a[0]^a[6];
    t2 = a[3]^t0;
    t3 = a[2]^t2;
    t4 = a[4]^t0;
    t5 = a[5]^t3;
    t6 = t1^t3;
    c[0] = a[5]^t4;
    c[1] = t1^t4;
    c[2] = a[3]^a[4]^a[7];
    c[3] = a[1]^a[6]^t5;
    c[4] = t2;
    c[5] = t6;
    c[6] = t4^t6;
    c[7] = a[3]^t5;
}

/* 15 XORs. */
static inline void gf256v_mul_0x64(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6;
    t0 = a[2]^a[7];
    t1 = a[3]^a[5];
    t2 = a[1]^t1;
    t3 = a[0]^t0;
    t4 = a[4]^t3;
    t5 = a[6]^t0;
    t6 = a[7]^t2;
    c[0] = a[4]^a[7]^t1;
    c[1] = a[3]^a[4]^t5;
    c[2] = t4;
    c[3] = a[6]^t6;
    c[4] = t2;
    c[5] = t4^t6;
    c[6] = a[3]^t3;
    c[7] = a[1]^t5;
}

/* 14 XORs. */
static inline void gf256v_mul_0x66(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5;
    t0 = a[0]^a[2];
    t1 = a[1]^a[3];
    t2 = a[4]^a[7];
    t3 = a[1]^a[2];
    t4 = a[3]^t0;
    t5 = a[1]^t4;
    c[0] = a[5]^t1^t2;
    c[1] = a[6]^t2^t5;
    c[2] = t2^t4;
    c[3] = a[5]^a[6]^a[7]^t3;
    c[4] = t1;
    c[5] = t5;
    c[6] = t4;
    c[7] = t3;
}

/* 14 XORs. */
static inline void gf256v_mul_0x68(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[2]^a[4];
    t1 = a[7]^t0;
    t2 = a[1]^t1;
    t3 = a[3]^t2;
    t4 = a[5]^t3;
    t5 = a[0]^t4;
    t6 = a[6]^t1;
    t7 = a[6]^t5;
    c[0] = a[1]^t4;
    c[1] = t6;
    c[2] = a[2]^t3;
    c[3] = a[4]^t7;
    c[4] = t4^t6;
    c[5] = t5;
    c[6] = a[1]^a[7]^t7;
    c[7] = t2;
}

/* 15 XORs. */
static inline void gf256v_mul_0x6a(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8;
    t0 = a[0]^a[7];
    t1 = a[1]^a[4];
    t2 = a[2]^t1;
    t3 = a[1]^a[6];
    t4 = a[3]^t2;
    t5 = a[6]^t2;
    t6 = t0^t4;
    t7 = a[5]^t6;
    t8 = t3^t7;
    c[0] = a[0]^t7;
    c[1] = t0^t5;
    c[2] = a[7]^t1;
    c[3] = t4^t8;
    c[4] = a[3]^t3;
    c[5] = a[4]^t6;
    c[6] = t8;
    c[7] = t5;
}

/* 16 XORs. */
static inline void gf256v_mul_0x6c(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[2]^a[5];
    t1 = a[0]^a[3];
    t2 = a[4]^t0;
    t3 = a[1]^t2;
    t4 = a[6]^a[7];
    t5 = a[3]^t4;
    t6 = t0^t1;
    t7 = t1^t3;
    c[0] = a[7]^t2;
    c[1] = a[4]^t5;
    c[2] = a[5]^a[7]^t7;
    c[3] = t5^t6;
    c[4] = a[1]^a[5]^t5;
    c[5] = a[6]^t7;
    c[6] = t6;
    c[7] = t3;
}

/* 15 XORs. */
static inline void gf256v_mul_0x6e(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8;
    t0 = a[2]^a[7];
    t1 = a[1]^t0;
    t2 = a[6]^a[7];
    t3 = a[3]^t2;
    t4 = a[0]^t3;
    t5 = a[4]^t1;
    t6 = a[5]^t4;
    t7 = a[5]^t5;
    t8 = t0^t6;
    c[0] = t7;
    c[1] = t7^t8;
    c[2] = a[0]^t5;
    c[3] = t6;
    c[4] = a[1]^t3;
    c[5] = t1^t4;
    c[6] = t2^t8;
    c[7] = a[6]^t7;
}

/* 12 XORs. */
static inline void gf256v_mul_0x70(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4;
    t0 = a[4]^a[7];
    t1 = a[3]^t0;
    t2 = a[0]^t1;
    t3 = a[4]^a[5];
    t4 = a[2]^a[6];
    c[0] = a[6]^t3;
    c[1] = t0;
    c[2] = t3;
    c[3] = a[4];
    c[4] = a[1]^a[5]^t2;
    c[5] = t2^t4;
    c[6] = t2;
    c[7] = a[1]^t1^t3^t4;
}

/* 13 XORs. */
static inline void gf256v_mul_0x72(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[3]^a[4];
    t1 = a[0]^a[7];
    t2 = a[1]^a[4];
    t3 = a[2]^t0;
    t4 = a[5]^t2;
    t5 = a[6]^t4;
    t6 = t1^t2;
    t7 = a[3]^t6;
    c[0] = t5;
    c[1] = t6;
    c[2] = a[5]^t0;
    c[3] = t3;
    c[4] = t7;
    c[5] = a[2]^t5^t7;
    c[6] = a[0]^t0;
    c[7] = t3^t4;
}

/* 14 XORs. */
static inline void gf256v_mul_0x74(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[3]^a[4];
    t1 = a[1]^t0;
    t2 = a[2]^t0;
    t3 = a[0]^t2;
    t4 = a[0]^t1;
    t5 = a[3]^t3;
    t6 = a[6]^t5;
    t7 = a[7]^t2;
    c[0] = a[5]^a[6]^t0;
    c[1] = t7;
    c[2] = a[5]^t5;
    c[3] = t1;
    c[4] = a[5]^t4;
    c[5] = t3;
    c[6] = t6^t7;
    c[7] = t4^t6;
}

/* 14 XORs. */
static inline void gf256v_mul_0x76(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5;
    t0 = a[0]^a[3];
    t1 = a[1]^a[2];
    t2 = a[4]^t1;
    t3 = t0^t2;
    t4 = a[2]^t3;
    t5 = a[5]^t4;
    c[0] = a[0]^a[6]^t5;
    c[1] = a[7]^t3;
    c[2] = t1^t5;
    c[3] = t2;
    c[4] = t4;
    c[5] = t2^t5;
    c[6] = a[6]^t0;
    c[7] = a[3]^a[7]^t1;
}

/* 14 XORs. */
static inline void gf256v_mul_0x78(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5;
    t0 = a[3]^a[4];
    t1 = a[2]^t0;
    t2 = a[5]^t0;
    t3 = a[0]^a[1];
    t4 = a[6]^t2;
    t5 = a[7]^t1;
    c[0] = a[2]^t4;
    c[1] = a[3]^t5;
    c[2] = a[1]^t2;
    c[3] = t1^t3;
    c[4] = t3^t4;
    c[5] = a[0]^t5;
    c[6] = a[0]^t2;
    c[7] = a[1]^t1;
}

/* 14 XORs. */
static inline void gf256v_mul_0x7a(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8;
    t0 = a[1]^a[4];
    t1 = a[0]^t0;
    t2 = a[5]^t0;
    t3 = a[7]^t1;
    t4 = a[2]^t3;
    t5 = a[3]^t4;
    t6 = t2^t5;
    t7 = a[6]^t1;
    t8 = t6^t7;
    c[0] = a[7]^t8;
    c[1] = t4;
    c[2] = t2;
    c[3] = t1;
    c[4] = a[3]^t7;
    c[5] = t6;
    c[6] = a[2]^a[4]^t6;
    c[7] = a[5]^t8;
}

/* 15 XORs. */
static inline void gf256v_mul_0x7c(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6;
    t0 = a[2]^a[4];
    t1 = a[0]^t0;
    t2 = a[3]^t1;
    t3 = a[5]^t2;
    t4 = a[1]^t3;
    t5 = a[6]^t0;
    t6 = a[4]^a[7];
    c[0] = a[5]^t5;
    c[1] = a[3]^t6;
    c[2] = t4;
    c[3] = t1;
    c[4] = t4^t5^t6;
    c[5] = a[6]^t2;
    c[6] = t3^t5;
    c[7] = a[0]^a[7]^t4;
}

/* 12 XORs. */
static inline void gf256v_mul_0x7e(uint32_t *c, const uint32_t *a)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8;
    t0 = a[0]^a[3];
    t1 = a[4]^t0;
    t2 = a[1]^t1;
    t3 = a[6]^t0;
    t4 = a[5]^t3;
    t5 = a[2]^t4;
    t6 = t2^t5;
    t7 = a[3]^t6;
    t8 = a[7]^t2;
    c[0] = t6;
    c[1] = t8;
    c[2] = t3^t7;
    c[3] = t1;
    c[4] = a[6]^t8;
    c[5] = t5;
    c[6] = a[7]^t4;
    c[7] = t7;
}

/* Complete Cantor-index multiplier for each butterfly group. */
static const gf256_fixed_mul_fn gf256_fft_mul[64] = {
    0, gf256v_mul_0x2, gf256v_mul_0x4, gf256v_mul_0x6,
    gf256v_mul_0xa, gf256v_mul_0x8, gf256v_mul_0xe, gf256v_mul_0xc,
    gf256v_mul_0x14, gf256v_mul_0x16, gf256v_mul_0x10, gf256v_mul_0x12,
    gf256v_mul_0x1e, gf256v_mul_0x1c, gf256v_mul_0x1a, gf256v_mul_0x18,
    gf256v_mul_0x20, gf256v_mul_0x22, gf256v_mul_0x24, gf256v_mul_0x26,
    gf256v_mul_0x2a, gf256v_mul_0x28, gf256v_mul_0x2e, gf256v_mul_0x2c,
    gf256v_mul_0x34, gf256v_mul_0x36, gf256v_mul_0x30, gf256v_mul_0x32,
    gf256v_mul_0x3e, gf256v_mul_0x3c, gf256v_mul_0x3a, gf256v_mul_0x38,
    gf256v_mul_0x4c, gf256v_mul_0x4e, gf256v_mul_0x48, gf256v_mul_0x4a,
    gf256v_mul_0x46, gf256v_mul_0x44, gf256v_mul_0x42, gf256v_mul_0x40,
    gf256v_mul_0x58, gf256v_mul_0x5a, gf256v_mul_0x5c, gf256v_mul_0x5e,
    gf256v_mul_0x52, gf256v_mul_0x50, gf256v_mul_0x56, gf256v_mul_0x54,
    gf256v_mul_0x6c, gf256v_mul_0x6e, gf256v_mul_0x68, gf256v_mul_0x6a,
    gf256v_mul_0x66, gf256v_mul_0x64, gf256v_mul_0x62, gf256v_mul_0x60,
    gf256v_mul_0x78, gf256v_mul_0x7a, gf256v_mul_0x7c, gf256v_mul_0x7e,
    gf256v_mul_0x72, gf256v_mul_0x70, gf256v_mul_0x76, gf256v_mul_0x74
};

static inline void gf256_btfy_group(uint32_t *v0, uint32_t *v1,
    unsigned half, gf256_fixed_mul_fn mul)
{
    for(unsigned i=0;i<half;i++) {
        uint32_t product[GF256_PLANES];
        mul(product, v1+i*GF256_PLANES);
        for(int p=0;p<GF256_PLANES;p++) {
            v0[i*GF256_PLANES+p] ^= product[p];
            v1[i*GF256_PLANES+p] ^= v0[i*GF256_PLANES+p];
        }
    }
}

static inline void gf256_ibtfy_group(uint32_t *v0, uint32_t *v1,
    unsigned half, gf256_fixed_mul_fn mul)
{
    for(unsigned i=0;i<half;i++) {
        uint32_t product[GF256_PLANES];
        for(int p=0;p<GF256_PLANES;p++) {
            v1[i*GF256_PLANES+p] ^= v0[i*GF256_PLANES+p];
        }
        mul(product, v1+i*GF256_PLANES);
        for(int p=0;p<GF256_PLANES;p++) {
            v0[i*GF256_PLANES+p] ^= product[p];
        }
    }
}

static inline void gf256_btfy_group_0(uint32_t *v0, uint32_t *v1,
    unsigned half)
{
    for(unsigned i=0;i<half;i++) {
        for(int p=0;p<GF256_PLANES;p++) {
            v1[i*GF256_PLANES+p] ^= v0[i*GF256_PLANES+p];
        }
    }
}

static void addfft_forward_gf256x128_deg64_bs(uint32_t *out,
    const uint32_t *in, unsigned stride)
{
    uint32_t plane[64];

    for(int p=0;p<GF256_PLANES;p++) {
        for(int i=0;i<64;i++) plane[i] = in[i*stride+p];
        bc_32(plane, 64);
        for(int i=0;i<64;i++) {
            out[i*GF256_PLANES+p] = plane[i];
            out[(i+64)*GF256_PLANES+p] = plane[i];
        }
    }

    for(int stage=5;stage>=0;stage--) {
        unsigned unit = 1U << (stage+1);
        unsigned half = unit >> 1;
        unsigned groups = GF256_FFT_SIZE / unit;

        gf256_btfy_group_0(out, out+half*GF256_PLANES, half);
        for(unsigned group=1;group<groups;group++) {
            uint32_t *v0 = out + group*unit*GF256_PLANES;
            uint32_t *v1 = v0 + half*GF256_PLANES;
            gf256_btfy_group(v0, v1, half, gf256_fft_mul[group]);
        }
    }
}

static void addfft_inverse_gf256x128_bs(uint32_t *out, unsigned stride,
    uint32_t *eval)
{
    uint32_t plane[GF256_FFT_SIZE];

    for(int stage=0;stage<7;stage++) {
        unsigned unit = 1U << (stage+1);
        unsigned half = unit >> 1;
        unsigned groups = GF256_FFT_SIZE / unit;

        gf256_btfy_group_0(eval, eval+half*GF256_PLANES, half);
        for(unsigned group=1;group<groups;group++) {
            uint32_t *v0 = eval + group*unit*GF256_PLANES;
            uint32_t *v1 = v0 + half*GF256_PLANES;
            gf256_ibtfy_group(v0, v1, half, gf256_fft_mul[group]);
        }
    }

    for(int p=0;p<GF256_PLANES;p++) {
        for(int i=0;i<GF256_FFT_SIZE;i++) plane[i] = eval[i*GF256_PLANES+p];
        ibc_32(plane, GF256_FFT_SIZE);
        for(int i=0;i<GF256_FFT_SIZE;i++) out[i*stride+p] = plane[i];
    }
}

static void _fft_polymul_64_gf256x2(uint32_t *c, const uint32_t *a,
    const uint32_t *b)
{
    uint32_t a0_eval[GF256_FFT_SIZE*GF256_PLANES];
    uint32_t a1_eval[GF256_FFT_SIZE*GF256_PLANES];
    uint32_t b0_eval[GF256_FFT_SIZE*GF256_PLANES];
    uint32_t b1_eval[GF256_FFT_SIZE*GF256_PLANES];

    addfft_forward_gf256x128_deg64_bs(a0_eval, a, 16);
    addfft_forward_gf256x128_deg64_bs(a1_eval, a+8, 16);
    addfft_forward_gf256x128_deg64_bs(b0_eval, b, 16);
    addfft_forward_gf256x128_deg64_bs(b1_eval, b+8, 16);

    for(int i=0;i<GF256_FFT_SIZE;i++) {
        uint32_t p0[GF256_PLANES];
        uint32_t p1[GF256_PLANES];
        uint32_t p2[GF256_PLANES];
        uint32_t a01[GF256_PLANES];
        uint32_t b01[GF256_PLANES];
        uint32_t p2_scaled[GF256_PLANES];
        uint32_t *a0 = a0_eval+i*GF256_PLANES;
        uint32_t *a1 = a1_eval+i*GF256_PLANES;
        uint32_t *b0 = b0_eval+i*GF256_PLANES;
        uint32_t *b1 = b1_eval+i*GF256_PLANES;

        for(int p=0;p<GF256_PLANES;p++) {
            a01[p] = a0[p]^a1[p];
            b01[p] = b0[p]^b1[p];
        }
        gf256v_mul(p0, a0, b0);
        gf256v_mul(p1, a01, b01);
        gf256v_mul(p2, a1, b1);
        gf256v_mul_0x80(p2_scaled, p2);
        for(int p=0;p<GF256_PLANES;p++) {
            a0[p] = p0[p]^p2_scaled[p];
            a1[p] = p1[p]^p0[p];
        }
    }

    addfft_inverse_gf256x128_bs(c, 16, a0_eval);
    addfft_inverse_gf256x128_bs(c+8, 16, a1_eval);
}

#undef GF256_FFT_SIZE
#undef GF256_PLANES

#define POLYRING_D64_MUL(c, a, b) _fft_polymul_64_gf256x2((c), (a), (b))

#if defined(_M4_ASM_)
#define POLYRING_D64_REDUCE(MULFN)                                        \
    MULFN(c, c+64*16, 63);                                                \
    for(int i=0;i<63;i++) {                                               \
        uint32_t *src_gf = c+64*16+i*16;                                  \
        gf216v_mul_gf256(b, src_gf, gf256_bitslice);                      \
        for(int j=0;j<16;j++) c[i*16+j] ^= b[j];                          \
    }
#else
#define POLYRING_D64_REDUCE(MULFN)                                        \
    for(int i=0;i<63;i++) {                                               \
        uint32_t *src_gf = c+64*16+i*16;                                  \
        MULFN(a, src_gf);                                                 \
        gf216v_mul_gf256(b, src_gf, gf256_bitslice);                      \
        for(int j=0;j<16;j++) c[i*16+j] ^= a[j]^b[j];                     \
    }
#endif

#define POLYRING_D64_FAST_BODY(MULFN)                                      \
    uint32_t a[64*16];                                                     \
    uint32_t b[64*16];                                                     \
    uint32_t c[128*16];                                                    \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) { c[j] = polyring_a0_x32[j*16+i]; }          \
        TRANSPOSE_32X32( c );                                              \
        for(int j=0;j<32;j++) { a[j*16+i] = c[j]; }                       \
    }                                                                      \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) { c[j] = polyring_a1_x32[j*16+i]; }          \
        TRANSPOSE_32X32( c );                                              \
        for(int j=0;j<32;j++) { a[32*16+j*16+i] = c[j]; }                 \
    }                                                                      \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) { c[j] = polyring_b0_x32[j*16+i]; }          \
        TRANSPOSE_32X32( c );                                              \
        for(int j=0;j<32;j++) { b[j*16+i] = c[j]; }                       \
    }                                                                      \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) { c[j] = polyring_b1_x32[j*16+i]; }          \
        TRANSPOSE_32X32( c );                                              \
        for(int j=0;j<32;j++) { b[32*16+j*16+i] = c[j]; }                 \
    }                                                                      \
    POLYRING_D64_MUL(c, a, b);                                             \
    POLYRING_D64_REDUCE(MULFN)                                             \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) { a[j] = c[j*16+i]; }                       \
        TRANSPOSE_32X32( a );                                              \
        for(int j=0;j<32;j++) { polyring_c0_x32[j*16+i] = a[j]; }         \
    }                                                                      \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) { a[j] = c[32*16+j*16+i]; }                 \
        TRANSPOSE_32X32( a );                                              \
        for(int j=0;j<32;j++) { polyring_c1_x32[j*16+i] = a[j]; }         \
    }

void polyring_d64_mul_x32_bccc( uint32_t * polyring_c0_x32 , uint32_t * polyring_c1_x32 ,
    const uint32_t * polyring_a0_x32 , const uint32_t * polyring_a1_x32 , const uint32_t * polyring_b0_x32 , const uint32_t * polyring_b1_x32 )
{
    POLYRING_D64_FAST_BODY(gf216v_mul_0xbccc)
}

void polyring_d64_mul_x32_bcec( uint32_t * polyring_c0_x32 , uint32_t * polyring_c1_x32 ,
    const uint32_t * polyring_a0_x32 , const uint32_t * polyring_a1_x32 , const uint32_t * polyring_b0_x32 , const uint32_t * polyring_b1_x32 )
{
    POLYRING_D64_FAST_BODY(gf216v_mul_0xbcec)
}

void polyring_d64_mul_x32_bc80( uint32_t * polyring_c0_x32 , uint32_t * polyring_c1_x32 ,
    const uint32_t * polyring_a0_x32 , const uint32_t * polyring_a1_x32 , const uint32_t * polyring_b0_x32 , const uint32_t * polyring_b1_x32 )
{
    POLYRING_D64_FAST_BODY(gf216v_mul_0xbc80)
}

void polyring_d64_mul_x32_bca0( uint32_t * polyring_c0_x32 , uint32_t * polyring_c1_x32 ,
    const uint32_t * polyring_a0_x32 , const uint32_t * polyring_a1_x32 , const uint32_t * polyring_b0_x32 , const uint32_t * polyring_b1_x32 )
{
    POLYRING_D64_FAST_BODY(gf216v_mul_0xbca0)
}

#undef POLYRING_D64_FAST_BODY
#undef POLYRING_D64_REDUCE
#undef POLYRING_D64_MUL
