#include "polyring_mul.h"
#include "parameters.h"
#include "gfv_tower.h"
#include "bc_32.h"

#if !defined(KARATSUBA)
#define FFT
#endif

#if defined(_M4_ASM_)
void transpose_32x32_asm(uint32_t *mat);
static void transpose_32x32(uint32_t *mat){transpose_32x32_asm(mat);}
#else
static void transpose_32x32(uint32_t *mat)
{
    for(int i=0;i<16;i++) {
        uint32_t v0 = mat[i];
        uint32_t v1 = mat[i+16];
        uint32_t t = (v0^(v1<<16))&0xffff0000;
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
        uint32_t v0 = mat[d];
        uint32_t v1 = mat[d+1];
        uint32_t t = (v0^(v1<<1))&0xaaaaaaaa;
        v0 ^= t;
        v1 ^= t>>1;
        mat[d] = v0;
        mat[d+1] = v1;
    }
}
#endif


static const uint32_t gf256_bitslice[8] = {
    0xaaaaaaaa,
    0x33cc33cc,
    0x0f0ff0f0,
    0xff00ff00,
    0xffff0000,
    0x0,
    0x0,
    0x0,
};


#if defined(_M4_ASM_)
void gf216v_mul_0xbccc_asm(uint32_t *out, const uint32_t *in);
void gf216v_mul_0xbcec_asm(uint32_t *out, const uint32_t *in);
void gf216v_mul_0xbc80_asm(uint32_t *out, const uint32_t *in);
void gf216v_mul_0xbca0_asm(uint32_t *out, const uint32_t *in);
static inline void gf216v_mul_0xbccc(uint32_t *out, const uint32_t *in){gf216v_mul_0xbccc_asm(out,in);}
static inline void gf216v_mul_0xbcec(uint32_t *out, const uint32_t *in){gf216v_mul_0xbcec_asm(out,in);}
static inline void gf216v_mul_0xbc80(uint32_t *out, const uint32_t *in){gf216v_mul_0xbc80_asm(out,in);}
static inline void gf216v_mul_0xbca0(uint32_t *out, const uint32_t *in){gf216v_mul_0xbca0_asm(out,in);}
#else
static inline void gf216v_mul_0xbccc(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[i];
    x[13]^=x[8];x[15]^=x[12];x[12]^=x[13];x[4]^=x[15];
    x[12]^=x[11];x[11]^=x[2];x[7]^=x[11];x[8]^=x[1];
    x[1]^=x[0];x[0]^=x[12];x[11]^=x[0];out[7]=x[11];x[8]^=x[7];
    x[0]^=x[15];x[2]^=x[13];x[1]^=x[9];x[9]^=x[14];
    x[14]^=x[3];x[13]^=x[5];x[15]^=x[6];x[7]^=x[13];out[0]=x[7];
    x[10]^=x[0];x[5]^=x[3];x[3]^=x[1];x[5]^=x[15];out[9]=x[5];
    x[0]^=x[8];x[2]^=x[3];out[6]=x[2];x[8]^=x[4];out[14]=x[8];x[3]^=x[4];
    x[15]^=x[13];x[13]^=x[4];x[4]^=x[9];x[9]^=x[11];
    x[14]^=x[12];out[5]=x[14];x[15]^=x[9];out[3]=x[15];x[9]^=x[10];x[1]^=x[4];
    x[3]^=x[7];out[12]=x[3];x[6]^=x[0];x[6]^=x[1];out[8]=x[6];x[4]^=x[15];out[11]=x[4];
    x[12]^=x[9];out[4]=x[12];x[10]^=x[6];out[13]=x[10];x[0]^=x[5];out[10]=x[0];x[9]^=x[0];out[15]=x[9];
    x[13]^=x[0];out[2]=x[13];x[1]^=x[9];out[1]=x[1];
}

static inline void gf216v_mul_0xbcec(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[i];
    x[13]^=x[7];x[6]^=x[13];x[5]^=x[6];x[4]^=x[12];
    x[14]^=x[2];x[0]^=x[3];x[3]^=x[5];x[1]^=x[5];
    x[5]^=x[11];x[15]^=x[13];x[13]^=x[3];x[11]^=x[7];
    x[11]^=x[4];x[2]^=x[8];x[8]^=x[6];x[6]^=x[9];
    x[8]^=x[0];x[4]^=x[0];x[6]^=x[15];x[0]^=x[1];
    x[15]^=x[14];x[14]^=x[4];x[7]^=x[0];x[0]^=x[9];out[15]=x[0];
    x[9]^=x[10];x[10]^=x[5];x[4]^=x[2];x[5]^=x[2];out[0]=x[5];
    x[2]^=x[13];x[13]^=x[12];out[9]=x[13];x[4]^=x[8];out[8]=x[4];x[12]^=x[8];out[7]=x[12];
    x[1]^=x[11];x[8]^=x[9];x[9]^=x[3];x[9]^=x[11];out[1]=x[9];
    x[14]^=x[13];out[11]=x[14];x[1]^=x[5];out[14]=x[1];x[7]^=x[15];out[10]=x[7];x[3]^=x[6];
    x[2]^=x[0];out[6]=x[2];x[3]^=x[2];out[2]=x[3];x[8]^=x[7];out[4]=x[8];x[6]^=x[14];out[3]=x[6];
    x[11]^=x[3];out[12]=x[11];x[10]^=x[6];out[13]=x[10];x[15]^=x[11];out[5]=x[15];
}

static inline void gf216v_mul_0xbc80(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[i];
    x[2]^=x[10];x[7]^=x[4];x[5]^=x[7];x[14]^=x[9];
    x[4]^=x[8];x[1]^=x[9];x[4]^=x[13];x[10]^=x[8];
    x[9]^=x[11];x[13]^=x[12];x[14]^=x[6];x[8]^=x[15];
    x[15]^=x[7];x[11]^=x[6];x[13]^=x[9];x[12]^=x[10];
    x[13]^=x[2];x[11]^=x[4];out[0]=x[11];x[6]^=x[2];x[6]^=x[15];out[8]=x[6];
    x[2]^=x[4];x[4]^=x[5];x[8]^=x[5];out[2]=x[8];x[7]^=x[1];
    x[5]^=x[9];x[7]^=x[13];out[14]=x[7];x[15]^=x[14];out[3]=x[15];x[1]^=x[3];
    x[3]^=x[15];x[1]^=x[4];out[6]=x[1];x[4]^=x[12];x[12]^=x[0];
    x[0]^=x[1];x[13]^=x[14];x[10]^=x[13];out[5]=x[10];x[12]^=x[6];out[13]=x[12];
    x[13]^=x[0];out[10]=x[13];x[5]^=x[3];out[9]=x[5];x[9]^=x[4];out[1]=x[9];x[3]^=x[2];out[4]=x[3];
    x[0]^=x[11];x[0]^=x[10];out[12]=x[0];x[4]^=x[12];out[11]=x[4];x[14]^=x[0];out[7]=x[14];
    x[2]^=x[14];out[15]=x[2];
}

static inline void gf216v_mul_0xbca0(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[i];
    x[7]^=x[15];x[5]^=x[3];x[12]^=x[0];x[1]^=x[12];
    x[12]^=x[9];x[3]^=x[12];x[9]^=x[14];x[12]^=x[4];
    x[4]^=x[11];x[15]^=x[8];x[8]^=x[13];x[15]^=x[6];out[2]=x[15];
    x[6]^=x[11];x[6]^=x[14];x[11]^=x[0];x[13]^=x[10];
    x[0]^=x[9];x[10]^=x[7];x[10]^=x[4];x[9]^=x[7];out[3]=x[9];
    x[7]^=x[1];x[1]^=x[8];x[8]^=x[4];out[0]=x[8];x[4]^=x[2];
    x[2]^=x[6];x[6]^=x[5];out[9]=x[6];x[5]^=x[3];x[14]^=x[11];
    x[11]^=x[13];x[1]^=x[5];out[6]=x[1];x[5]^=x[11];out[1]=x[5];x[11]^=x[4];
    x[13]^=x[0];x[4]^=x[15];x[12]^=x[1];out[7]=x[12];x[10]^=x[2];out[8]=x[10];
    x[13]^=x[10];out[13]=x[13];x[0]^=x[4];x[3]^=x[10];x[3]^=x[12];out[4]=x[3];
    x[11]^=x[7];out[14]=x[11];x[7]^=x[6];out[15]=x[7];x[0]^=x[5];out[11]=x[0];x[4]^=x[7];out[12]=x[4];
    x[2]^=x[12];out[5]=x[2];x[14]^=x[3];out[10]=x[14];
}
#endif

#if defined(FFT)

#define GF256_PLANES 8
#define GF256_FFT_SIZE 64

typedef void (*gf256_fixed_mul_fn)(uint32_t *, const uint32_t *);

/* Fixed Cantor-basis multipliers used by the six GF(256) FFT layers. */
static inline void gf256v_mul_0x4( uint32_t *c, const uint32_t *a ) {
    uint32_t t0=a[0]^a[2], t1=a[1]^a[3], t2=a[2]^a[3];
    uint32_t t3=a[4]^a[6], t4=a[5]^a[7], t5=a[6]^a[7];
    c[0]=a[3]; c[1]=t2; c[2]=t0; c[3]=t1;
    c[4]=a[7]; c[5]=t5; c[6]=t3; c[7]=t4;
}

static inline void gf256v_mul_0xa( uint32_t *c, const uint32_t *a ) {
    uint32_t t0=a[0]^a[1], t1=a[4]^a[5];
    uint32_t t2=a[2]^t0, t3=a[6]^t1;
    uint32_t t4=a[0]^a[3], t5=t2^t4;
    uint32_t t6=a[4]^a[7], t7=t3^t6;
    c[0]=t5; c[1]=t2; c[2]=a[1]; c[3]=t0;
    c[4]=t7; c[5]=t3; c[6]=a[5]; c[7]=t1;
}

static inline void gf256v_mul_0x14( uint32_t *c, const uint32_t *a ) {
    uint32_t t0=a[3]^a[6], t1=a[5]^a[7], t2=a[1]^t1;
    uint32_t t3=a[2]^a[4], t4=a[2]^t0, t5=a[3]^a[5];
    uint32_t t6=a[6]^t2, t7=a[7]^t0, t8=a[0]^a[2];
    uint32_t t9=t1^t8, t10=a[0]^a[4], t11=a[7]^t10;
    uint32_t t12=a[3]^a[4], t13=t6^t12;
    c[0]=t7; c[1]=t4; c[2]=t9; c[3]=t13;
    c[4]=t11; c[5]=t6; c[6]=t3; c[7]=t5;
}

static inline void gf256v_mul_0x20( uint32_t *c, const uint32_t *a ) {
    uint32_t t0=a[1]^a[5], t1=a[3]^a[7], t2=a[4]^a[6];
    uint32_t t3=a[0]^a[4], t4=t0^t3, t5=a[2]^a[6];
    uint32_t t6=t1^t5, t7=a[5]^a[7], t8=t2^t7;
    c[0]=a[6]; c[1]=a[7]; c[2]=t8; c[3]=t2;
    c[4]=t0; c[5]=t4; c[6]=t1; c[7]=t6;
}


/* Optimized fixed XOR circuits for the lower Cantor-index corrections. */
/* 10 XORs. */
static inline void gf256v_mul_0x6(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9;
    t0 = a[7]^a[5];
    t1 = a[3]^a[1];
    t2 = a[2]^a[0];
    t3 = a[6]^a[4];
    t4 = t3^a[7];
    t5 = t2^t1;
    t6 = t3^t0;
    t7 = t2^a[3];
    t8 = a[6]^a[5];
    t9 = a[2]^a[1];
    c[0] = t1;
    c[1] = t5;
    c[2] = t7;
    c[3] = t9;
    c[4] = t0;
    c[5] = t6;
    c[6] = t4;
    c[7] = t8;
}

/* 8 XORs. */
static inline void gf256v_mul_0x8(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[7]^a[6];
    t1 = a[3]^a[2];
    t2 = a[3]^a[1];
    t3 = a[7]^a[5];
    t4 = t2^a[0];
    t5 = t4^a[2];
    t6 = t0^a[5];
    t7 = t6^a[4];
    c[0] = t1;
    c[1] = a[2];
    c[2] = t2;
    c[3] = t5;
    c[4] = t0;
    c[5] = a[6];
    c[6] = t3;
    c[7] = t7;
}

/* 6 XORs. */
static inline void gf256v_mul_0xc(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5;
    t0 = a[6]^a[4];
    t1 = a[2]^a[0];
    t2 = a[3]^a[1];
    t3 = t2^t1;
    t4 = t0^a[7];
    t5 = t4^a[5];
    c[0] = a[2];
    c[1] = a[3];
    c[2] = t3;
    c[3] = t1;
    c[4] = a[6];
    c[5] = a[7];
    c[6] = t5;
    c[7] = t0;
}

/* 8 XORs. */
static inline void gf256v_mul_0xe(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[7]^a[4];
    t1 = a[3]^a[0];
    t2 = a[2]^a[1];
    t3 = a[6]^a[5];
    t4 = t3^a[4];
    t5 = t1^a[1];
    t6 = t2^a[0];
    t7 = t0^a[5];
    c[0] = t2;
    c[1] = t5;
    c[2] = t6;
    c[3] = t1;
    c[4] = t3;
    c[5] = t7;
    c[6] = t4;
    c[7] = t0;
}

/* 8 XORs. */
static inline void gf256v_mul_0x10(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7;
    t0 = a[7]^a[6];
    t1 = a[7]^a[3];
    t2 = a[4]^a[0];
    t3 = a[6]^a[2];
    t4 = a[7]^a[5];
    t5 = a[5]^a[1];
    t6 = t0^a[4];
    t7 = t6^a[5];
    c[0] = t0;
    c[1] = a[6];
    c[2] = t4;
    c[3] = t7;
    c[4] = t2;
    c[5] = t5;
    c[6] = t3;
    c[7] = t1;
}

/* 13 XORs. */
static inline void gf256v_mul_0x12(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12;
    t0 = a[7]^a[6];
    t1 = t0^a[2];
    t2 = a[5]^a[3];
    t3 = t0^a[1];
    t4 = t2^a[7];
    t5 = a[6]^a[3];
    t6 = a[4]^a[1];
    t7 = a[6]^a[0];
    t8 = t7^a[1];
    t9 = a[5]^a[4];
    t10 = t9^a[0];
    t11 = t9^a[3];
    t12 = t11^t1;
    c[0] = t3;
    c[1] = t8;
    c[2] = t4;
    c[3] = t12;
    c[4] = t10;
    c[5] = t6;
    c[6] = t1;
    c[7] = t5;
}

/* 15 XORs. */
static inline void gf256v_mul_0x16(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14;
    t0 = a[7]^a[4];
    t1 = a[6]^a[1];
    t2 = a[7]^a[3];
    t3 = t1^t0;
    t4 = t2^a[5];
    t5 = a[2]^a[0];
    t6 = t5^t4;
    t7 = t2^t1;
    t8 = t4^a[6];
    t9 = t0^a[2];
    t10 = t9^a[5];
    t11 = t10^t1;
    t12 = t10^t5;
    t13 = t5^a[7];
    t14 = t13^t7;
    c[0] = t7;
    c[1] = t14;
    c[2] = t6;
    c[3] = t11;
    c[4] = t12;
    c[5] = t3;
    c[6] = t9;
    c[7] = t8;
}

/* 15 XORs. */
static inline void gf256v_mul_0x18(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14;
    t0 = a[6]^a[2];
    t1 = t0^a[7];
    t2 = a[5]^a[1];
    t3 = t1^a[3];
    t4 = t3^t2;
    t5 = a[4]^a[0];
    t6 = t4^t0;
    t7 = t2^a[6];
    t8 = t5^t4;
    t9 = t1^a[5];
    t10 = t5^a[7];
    t11 = t10^a[6];
    t12 = t3^a[4];
    t13 = t9^a[6];
    t14 = t13^t12;
    c[0] = t3;
    c[1] = t0;
    c[2] = t6;
    c[3] = t8;
    c[4] = t11;
    c[5] = t7;
    c[6] = t9;
    c[7] = t14;
}

/* 14 XORs. */
static inline void gf256v_mul_0x1a(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[7]^a[5];
    t1 = a[6]^a[1];
    t2 = t0^a[4];
    t3 = t2^a[0];
    t4 = t1^a[2];
    t5 = t3^a[6];
    t6 = t2^a[3];
    t7 = t4^a[0];
    t8 = t3^t1;
    t9 = t0^a[1];
    t10 = t4^a[7];
    t11 = t10^a[3];
    t12 = t1^a[4];
    t13 = t10^t9;
    c[0] = t11;
    c[1] = t7;
    c[2] = t9;
    c[3] = t8;
    c[4] = t5;
    c[5] = t12;
    c[6] = t13;
    c[7] = t6;
}

/* 14 XORs. */
static inline void gf256v_mul_0x1c(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[7]^a[5];
    t1 = a[6]^a[4];
    t2 = t0^a[2];
    t3 = t1^a[0];
    t4 = t3^t2;
    t5 = t1^a[3];
    t6 = t2^a[4];
    t7 = t5^a[7];
    t8 = t0^a[1];
    t9 = a[6]^a[3];
    t10 = t5^a[1];
    t11 = t10^t4;
    t12 = t1^a[5];
    t13 = t12^t6;
    c[0] = t13;
    c[1] = t9;
    c[2] = t11;
    c[3] = t4;
    c[4] = t3;
    c[5] = t8;
    c[6] = t6;
    c[7] = t7;
}

/* 15 XORs. */
static inline void gf256v_mul_0x1e(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14;
    t0 = a[7]^a[1];
    t1 = a[5]^a[4];
    t2 = a[6]^a[0];
    t3 = t2^t1;
    t4 = t0^a[2];
    t5 = t4^a[6];
    t6 = t0^a[4];
    t7 = t1^a[2];
    t8 = a[4]^a[3];
    t9 = t3^a[3];
    t10 = t9^a[7];
    t11 = t4^a[5];
    t12 = t11^a[0];
    t13 = t10^t4;
    t14 = t13^t7;
    c[0] = t5;
    c[1] = t14;
    c[2] = t12;
    c[3] = t10;
    c[4] = t3;
    c[5] = t6;
    c[6] = t7;
    c[7] = t8;
}

/* 9 XORs. */
static inline void gf256v_mul_0x22(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8;
    t0 = a[1]^a[0];
    t1 = a[3]^a[2];
    t2 = a[6]^a[4];
    t3 = t0^a[7];
    t4 = t2^t1;
    t5 = a[6]^a[1];
    t6 = a[7]^a[5];
    t7 = t6^a[3];
    t8 = t7^t2;
    c[0] = t5;
    c[1] = t3;
    c[2] = t8;
    c[3] = t4;
    c[4] = a[1];
    c[5] = t0;
    c[6] = a[3];
    c[7] = t1;
}

/* 14 XORs. */
static inline void gf256v_mul_0x24(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[6]^a[3];
    t1 = a[7]^a[5];
    t2 = t0^a[4];
    t3 = t2^a[1];
    t4 = a[3]^a[2];
    t5 = t1^a[1];
    t6 = t2^a[7];
    t7 = t4^a[7];
    t8 = t7^t1;
    t9 = t8^a[6];
    t10 = t6^a[0];
    t11 = t10^t8;
    t12 = t11^a[1];
    t13 = t12^a[2];
    c[0] = t0;
    c[1] = t7;
    c[2] = t11;
    c[3] = t3;
    c[4] = t5;
    c[5] = t13;
    c[6] = t6;
    c[7] = t9;
}

/* 15 XORs. */
static inline void gf256v_mul_0x26(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14;
    t0 = a[7]^a[1];
    t1 = a[6]^a[3];
    t2 = t0^a[0];
    t3 = a[3]^a[2];
    t4 = t1^a[4];
    t5 = t4^a[1];
    t6 = t3^t2;
    t7 = t5^t3;
    t8 = t2^a[6];
    t9 = t1^a[1];
    t10 = t3^a[7];
    t11 = t10^a[5];
    t12 = t6^a[3];
    t13 = t5^a[5];
    t14 = t13^t12;
    c[0] = t9;
    c[1] = t6;
    c[2] = t14;
    c[3] = t7;
    c[4] = t0;
    c[5] = t8;
    c[6] = t4;
    c[7] = t11;
}

/* 14 XORs. */
static inline void gf256v_mul_0x28(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[6]^a[1];
    t1 = a[5]^a[3];
    t2 = t0^a[4];
    t3 = a[3]^a[2];
    t4 = t2^a[0];
    t5 = t4^t3;
    t6 = t3^a[6];
    t7 = t4^a[5];
    t8 = a[7]^a[2];
    t9 = a[5]^a[4];
    t10 = t2^a[7];
    t11 = t9^t3;
    t12 = t10^t9;
    t13 = t10^t1;
    c[0] = t6;
    c[1] = t8;
    c[2] = t13;
    c[3] = t5;
    c[4] = t12;
    c[5] = t7;
    c[6] = t1;
    c[7] = t11;
}

/* 14 XORs. */
static inline void gf256v_mul_0x2a(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[6]^a[1];
    t1 = a[7]^a[5];
    t2 = t0^a[0];
    t3 = t1^a[3];
    t4 = a[6]^a[2];
    t5 = t0^a[7];
    t6 = t2^a[4];
    t7 = t0^a[3];
    t8 = t3^a[4];
    t9 = t8^t7;
    t10 = t7^a[2];
    t11 = t8^t4;
    t12 = t5^t4;
    t13 = t12^a[0];
    c[0] = t10;
    c[1] = t13;
    c[2] = t9;
    c[3] = t6;
    c[4] = t5;
    c[5] = t2;
    c[6] = t3;
    c[7] = t11;
}

/* 14 XORs. */
static inline void gf256v_mul_0x2c(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[7]^a[3];
    t1 = a[6]^a[2];
    t2 = a[4]^a[0];
    t3 = a[5]^a[1];
    t4 = t2^t1;
    t5 = t3^a[6];
    t6 = t0^a[4];
    t7 = t6^a[2];
    t8 = t4^t3;
    t9 = t1^a[7];
    t10 = t8^t0;
    t11 = t9^t8;
    t12 = t9^t7;
    t13 = t12^a[5];
    c[0] = t1;
    c[1] = t0;
    c[2] = t10;
    c[3] = t4;
    c[4] = t5;
    c[5] = t11;
    c[6] = t13;
    c[7] = t7;
}

/* 13 XORs. */
static inline void gf256v_mul_0x2e(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12;
    t0 = a[6]^a[4];
    t1 = t0^a[3];
    t2 = a[1]^a[0];
    t3 = t2^a[7];
    t4 = a[6]^a[1];
    t5 = t4^a[2];
    t6 = t1^a[2];
    t7 = t3^a[3];
    t8 = t1^a[0];
    t9 = t7^a[5];
    t10 = t9^t6;
    t11 = t9^t0;
    t12 = t11^t2;
    c[0] = t5;
    c[1] = t7;
    c[2] = t10;
    c[3] = t8;
    c[4] = t4;
    c[5] = t3;
    c[6] = t12;
    c[7] = t6;
}

/* 9 XORs. */
static inline void gf256v_mul_0x30(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8;
    t0 = a[6]^a[2];
    t1 = a[4]^a[0];
    t2 = a[6]^a[4];
    t3 = a[7]^a[6];
    t4 = a[7]^a[5];
    t5 = t1^a[5];
    t6 = t5^a[1];
    t7 = t0^a[7];
    t8 = t7^a[3];
    c[0] = a[7];
    c[1] = t3;
    c[2] = t2;
    c[3] = t4;
    c[4] = t6;
    c[5] = t1;
    c[6] = t8;
    c[7] = t0;
}

/* 12 XORs. */
static inline void gf256v_mul_0x32(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11;
    t0 = a[7]^a[1];
    t1 = a[7]^a[2];
    t2 = a[6]^a[3];
    t3 = t2^a[2];
    t4 = t2^a[4];
    t5 = a[5]^a[0];
    t6 = a[6]^a[0];
    t7 = t6^t0;
    t8 = a[4]^a[1];
    t9 = t8^a[0];
    t10 = t1^a[5];
    t11 = t10^a[3];
    c[0] = t0;
    c[1] = t7;
    c[2] = t4;
    c[3] = t11;
    c[4] = t9;
    c[5] = t5;
    c[6] = t3;
    c[7] = t1;
}

/* 14 XORs. */
static inline void gf256v_mul_0x34(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[7]^a[3];
    t1 = a[6]^a[2];
    t2 = a[4]^a[0];
    t3 = a[7]^a[5];
    t4 = t3^a[1];
    t5 = t4^a[3];
    t6 = t3^t1;
    t7 = t2^t1;
    t8 = t4^t2;
    t9 = t1^t0;
    t10 = t7^a[2];
    t11 = t10^a[7];
    t12 = t9^a[0];
    t13 = t12^t10;
    c[0] = t0;
    c[1] = t9;
    c[2] = t7;
    c[3] = t5;
    c[4] = t8;
    c[5] = t11;
    c[6] = t13;
    c[7] = t6;
}

/* 13 XORs. */
static inline void gf256v_mul_0x36(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12;
    t0 = a[7]^a[1];
    t1 = a[3]^a[2];
    t2 = a[6]^a[0];
    t3 = t1^a[4];
    t4 = a[5]^a[2];
    t5 = t3^t2;
    t6 = t0^a[4];
    t7 = t6^t5;
    t8 = t4^t0;
    t9 = t0^a[3];
    t10 = t6^a[0];
    t11 = t2^a[5];
    t12 = t11^a[7];
    c[0] = t9;
    c[1] = t7;
    c[2] = t5;
    c[3] = t8;
    c[4] = t10;
    c[5] = t12;
    c[6] = t3;
    c[7] = t4;
}

/* 15 XORs. */
static inline void gf256v_mul_0x38(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14;
    t0 = a[7]^a[2];
    t1 = a[6]^a[4];
    t2 = t0^a[3];
    t3 = t1^a[0];
    t4 = t2^a[5];
    t5 = t0^a[6];
    t6 = t4^a[6];
    t7 = t1^a[3];
    t8 = t7^t6;
    t9 = t6^a[7];
    t10 = t7^a[1];
    t11 = t4^a[0];
    t12 = t11^a[1];
    t13 = t7^a[2];
    t14 = t13^t12;
    c[0] = t2;
    c[1] = t5;
    c[2] = t10;
    c[3] = t12;
    c[4] = t14;
    c[5] = t3;
    c[6] = t9;
    c[7] = t8;
}

/* 15 XORs. */
static inline void gf256v_mul_0x3a(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14;
    t0 = a[7]^a[1];
    t1 = a[6]^a[0];
    t2 = t0^a[2];
    t3 = t2^a[3];
    t4 = a[6]^a[1];
    t5 = t4^a[4];
    t6 = t5^a[7];
    t7 = t2^t1;
    t8 = t1^a[5];
    t9 = t8^t6;
    t10 = t9^t7;
    t11 = t6^a[0];
    t12 = t9^a[4];
    t13 = t4^t3;
    t14 = t13^a[5];
    c[0] = t3;
    c[1] = t7;
    c[2] = t5;
    c[3] = t12;
    c[4] = t11;
    c[5] = t8;
    c[6] = t14;
    c[7] = t10;
}

/* 14 XORs. */
static inline void gf256v_mul_0x3c(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[4]^a[2];
    t1 = a[7]^a[2];
    t2 = t1^a[0];
    t3 = t0^a[3];
    t4 = a[6]^a[1];
    t5 = t4^a[0];
    t6 = t5^t3;
    t7 = t2^t0;
    t8 = t3^a[5];
    t9 = t2^a[5];
    t10 = a[7]^a[6];
    t11 = t10^a[3];
    t12 = t5^a[5];
    t13 = t12^a[4];
    c[0] = t1;
    c[1] = t11;
    c[2] = t6;
    c[3] = t9;
    c[4] = t13;
    c[5] = t7;
    c[6] = t8;
    c[7] = t0;
}

/* 14 XORs. */
static inline void gf256v_mul_0x3e(uint32_t *c, const uint32_t *a) {
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13;
    t0 = a[7]^a[2];
    t1 = a[7]^a[0];
    t2 = a[6]^a[4];
    t3 = t1^a[5];
    t4 = t2^t0;
    t5 = t1^a[1];
    t6 = t5^t4;
    t7 = a[6]^a[3];
    t8 = t6^a[2];
    t9 = t7^t5;
    t10 = t0^a[1];
    t11 = t3^a[3];
    t12 = t7^a[5];
    t13 = t12^t4;
    c[0] = t10;
    c[1] = t9;
    c[2] = t6;
    c[3] = t11;
    c[4] = t8;
    c[5] = t3;
    c[6] = t13;
    c[7] = t4;
}

static const gf256_fixed_mul_fn gf256_fft_mul[32] = {
    0, gf256v_mul_0x2, gf256v_mul_0x4, gf256v_mul_0x6,
    gf256v_mul_0xa, gf256v_mul_0x8, gf256v_mul_0xe, gf256v_mul_0xc,
    gf256v_mul_0x14, gf256v_mul_0x16, gf256v_mul_0x10, gf256v_mul_0x12,
    gf256v_mul_0x1e, gf256v_mul_0x1c, gf256v_mul_0x1a, gf256v_mul_0x18,
    gf256v_mul_0x20, gf256v_mul_0x22, gf256v_mul_0x24, gf256v_mul_0x26,
    gf256v_mul_0x2a, gf256v_mul_0x28, gf256v_mul_0x2e, gf256v_mul_0x2c,
    gf256v_mul_0x34, gf256v_mul_0x36, gf256v_mul_0x30, gf256v_mul_0x32,
    gf256v_mul_0x3e, gf256v_mul_0x3c, gf256v_mul_0x3a, gf256v_mul_0x38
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

static void addfft_forward_gf256x64_deg32_bs(uint32_t *out,
    const uint32_t *in, unsigned stride)
{
    uint32_t plane[32];

    for(int p=0;p<GF256_PLANES;p++) {
        for(int i=0;i<32;i++) plane[i] = in[i*stride+p];
        bc_32(plane, 32);
        for(int i=0;i<32;i++) {
            out[i*GF256_PLANES+p] = plane[i];
            out[(i+32)*GF256_PLANES+p] = plane[i];
        }
    }

    for(int stage=4;stage>=0;stage--) {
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

static void addfft_inverse_gf256x64_bs(uint32_t *out, unsigned stride,
    uint32_t *eval)
{
    uint32_t plane[GF256_FFT_SIZE];

    for(int stage=0;stage<6;stage++) {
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

static void _fft_polymul_32_gf256x2(uint32_t *c, const uint32_t *a,
    const uint32_t *b)
{
    uint32_t a0_eval[GF256_FFT_SIZE*GF256_PLANES];
    uint32_t a1_eval[GF256_FFT_SIZE*GF256_PLANES];
    uint32_t b0_eval[GF256_FFT_SIZE*GF256_PLANES];
    uint32_t b1_eval[GF256_FFT_SIZE*GF256_PLANES];

    addfft_forward_gf256x64_deg32_bs(a0_eval, a, 16);
    addfft_forward_gf256x64_deg32_bs(a1_eval, a+8, 16);
    addfft_forward_gf256x64_deg32_bs(b0_eval, b, 16);
    addfft_forward_gf256x64_deg32_bs(b1_eval, b+8, 16);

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

    addfft_inverse_gf256x64_bs(c, 16, a0_eval);
    addfft_inverse_gf256x64_bs(c+8, 16, a1_eval);
}

#undef GF256_FFT_SIZE
#undef GF256_PLANES

#define POLYMUL_32 _fft_polymul_32_gf256x2

#elif defined(KARATSUBA)

static void _kara_polymul_2(uint32_t *c, const uint32_t *a, const uint32_t *b)
{
    uint32_t a0a1[16];
    uint32_t b0b1[16];
    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[16+j];
        b0b1[j] = b[j]^b[16+j];
    }
    gf216v_mul(c+16, a0a1, b0b1);
    gf216v_mul(c, a, b);
    gf216v_mul(c+32, a+16, b+16);

    for(int j=0;j<16;j++) c[16+j] ^= c[j]^c[32+j];
}

static void _kara_polymul_4(uint32_t *c, const uint32_t *a, const uint32_t *b)
{
    uint32_t c_mid[48];
    uint32_t a0a1[32];
    uint32_t b0b1[32];

    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[32+j];
        b0b1[j] = b[j]^b[32+j];
        a0a1[16+j] = a[16+j]^a[48+j];
        b0b1[16+j] = b[16+j]^b[48+j];
    }

    _kara_polymul_2(c_mid, a0a1, b0b1);
    _kara_polymul_2(c, a, b);
    _kara_polymul_2(c+64, a+32, b+32);

    for(int j=0;j<16;j++) {
        uint32_t c32 = c[32+j];
        uint32_t c64 = c[64+j];
        c[32+j] = c32^c_mid[j]^c[j]^c64;
        c[48+j] = c_mid[16+j]^c[16+j]^c[80+j];
        c[64+j] = c64^c_mid[32+j]^c32^c[96+j];
    }
}

static void _kara_polymul_8(uint32_t *c, const uint32_t *a, const uint32_t *b)
{
    uint32_t c_mid[112];
    uint32_t a0a1[64];
    uint32_t b0b1[64];

    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[64+j];
        b0b1[j] = b[j]^b[64+j];
        a0a1[16+j] = a[16+j]^a[80+j];
        b0b1[16+j] = b[16+j]^b[80+j];
        a0a1[32+j] = a[32+j]^a[96+j];
        b0b1[32+j] = b[32+j]^b[96+j];
        a0a1[48+j] = a[48+j]^a[112+j];
        b0b1[48+j] = b[48+j]^b[112+j];
    }

    _kara_polymul_4(c_mid, a0a1, b0b1);
    _kara_polymul_4(c, a, b);
    _kara_polymul_4(c+128, a+64, b+64);

    for(int j=0;j<16;j++) {
        uint32_t c64 = c[64+j];
        uint32_t c80 = c[80+j];
        uint32_t c96 = c[96+j];
        uint32_t c128 = c[128+j];
        uint32_t c144 = c[144+j];
        uint32_t c160 = c[160+j];
        uint32_t c192 = c[192+j];
        uint32_t c208 = c[208+j];
        uint32_t c224 = c[224+j];
        c[64+j]  = c64^c_mid[j]^c[j]^c128;
        c[80+j]  = c80^c_mid[16+j]^c[16+j]^c144;
        c[96+j]  = c96^c_mid[32+j]^c[32+j]^c160;
        c[112+j] = c_mid[48+j]^c[48+j]^c[176+j];
        c[128+j] = c128^c_mid[64+j]^c64^c192;
        c[144+j] = c144^c_mid[80+j]^c80^c208;
        c[160+j] = c160^c_mid[96+j]^c96^c224;
    }
}

static void _kara_polymul_16(uint32_t *c, const uint32_t *a, const uint32_t *b)
{
    uint32_t c_mid[240];
    uint32_t a0a1[128];
    uint32_t b0b1[128];

    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[128+j];
        b0b1[j] = b[j]^b[128+j];
        a0a1[16+j] = a[16+j]^a[144+j];
        b0b1[16+j] = b[16+j]^b[144+j];
        a0a1[32+j] = a[32+j]^a[160+j];
        b0b1[32+j] = b[32+j]^b[160+j];
        a0a1[48+j] = a[48+j]^a[176+j];
        b0b1[48+j] = b[48+j]^b[176+j];
        a0a1[64+j] = a[64+j]^a[192+j];
        b0b1[64+j] = b[64+j]^b[192+j];
        a0a1[80+j] = a[80+j]^a[208+j];
        b0b1[80+j] = b[80+j]^b[208+j];
        a0a1[96+j] = a[96+j]^a[224+j];
        b0b1[96+j] = b[96+j]^b[224+j];
        a0a1[112+j] = a[112+j]^a[240+j];
        b0b1[112+j] = b[112+j]^b[240+j];
    }

    _kara_polymul_8(c_mid, a0a1, b0b1);
    _kara_polymul_8(c, a, b);
    _kara_polymul_8(c+256, a+128, b+128);

    for(int j=0;j<16;j++) {
        uint32_t c128 = c[128+j];
        uint32_t c144 = c[144+j];
        uint32_t c160 = c[160+j];
        uint32_t c176 = c[176+j];
        uint32_t c192 = c[192+j];
        uint32_t c208 = c[208+j];
        uint32_t c224 = c[224+j];
        uint32_t c256 = c[256+j];
        uint32_t c272 = c[272+j];
        uint32_t c288 = c[288+j];
        uint32_t c304 = c[304+j];
        uint32_t c320 = c[320+j];
        uint32_t c336 = c[336+j];
        uint32_t c352 = c[352+j];

        c[128+j] = c128^c_mid[j]^c[j]^c256;
        c[144+j] = c144^c_mid[16+j]^c[16+j]^c272;
        c[160+j] = c160^c_mid[32+j]^c[32+j]^c288;
        c[176+j] = c176^c_mid[48+j]^c[48+j]^c304;
        c[192+j] = c192^c_mid[64+j]^c[64+j]^c320;
        c[208+j] = c208^c_mid[80+j]^c[80+j]^c336;
        c[224+j] = c224^c_mid[96+j]^c[96+j]^c352;
        c[240+j] = c_mid[112+j]^c[112+j]^c[368+j];
        c[256+j] = c256^c_mid[128+j]^c128^c[384+j];
        c[272+j] = c272^c_mid[144+j]^c144^c[400+j];
        c[288+j] = c288^c_mid[160+j]^c160^c[416+j];
        c[304+j] = c304^c_mid[176+j]^c176^c[432+j];
        c[320+j] = c320^c_mid[192+j]^c192^c[448+j];
        c[336+j] = c336^c_mid[208+j]^c208^c[464+j];
        c[352+j] = c352^c_mid[224+j]^c224^c[480+j];
    }
}

static void _kara_polymul_32(uint32_t *c, const uint32_t *a, const uint32_t *b)
{
    uint32_t c_mid[496];
    uint32_t a0a1[256];
    uint32_t b0b1[256];

    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[256+j];
        b0b1[j] = b[j]^b[256+j];
        a0a1[16+j] = a[16+j]^a[272+j];
        b0b1[16+j] = b[16+j]^b[272+j];
        a0a1[32+j] = a[32+j]^a[288+j];
        b0b1[32+j] = b[32+j]^b[288+j];
        a0a1[48+j] = a[48+j]^a[304+j];
        b0b1[48+j] = b[48+j]^b[304+j];
        a0a1[64+j] = a[64+j]^a[320+j];
        b0b1[64+j] = b[64+j]^b[320+j];
        a0a1[80+j] = a[80+j]^a[336+j];
        b0b1[80+j] = b[80+j]^b[336+j];
        a0a1[96+j] = a[96+j]^a[352+j];
        b0b1[96+j] = b[96+j]^b[352+j];
        a0a1[112+j] = a[112+j]^a[368+j];
        b0b1[112+j] = b[112+j]^b[368+j];
        a0a1[128+j] = a[128+j]^a[384+j];
        b0b1[128+j] = b[128+j]^b[384+j];
        a0a1[144+j] = a[144+j]^a[400+j];
        b0b1[144+j] = b[144+j]^b[400+j];
        a0a1[160+j] = a[160+j]^a[416+j];
        b0b1[160+j] = b[160+j]^b[416+j];
        a0a1[176+j] = a[176+j]^a[432+j];
        b0b1[176+j] = b[176+j]^b[432+j];
        a0a1[192+j] = a[192+j]^a[448+j];
        b0b1[192+j] = b[192+j]^b[448+j];
        a0a1[208+j] = a[208+j]^a[464+j];
        b0b1[208+j] = b[208+j]^b[464+j];
        a0a1[224+j] = a[224+j]^a[480+j];
        b0b1[224+j] = b[224+j]^b[480+j];
        a0a1[240+j] = a[240+j]^a[496+j];
        b0b1[240+j] = b[240+j]^b[496+j];
    }

    _kara_polymul_16(c_mid, a0a1, b0b1);
    _kara_polymul_16(c, a, b);
    _kara_polymul_16(c+512, a+256, b+256);

    for(int j=0;j<16;j++) {
        uint32_t c256 = c[256+j];
        uint32_t c272 = c[272+j];
        uint32_t c288 = c[288+j];
        uint32_t c304 = c[304+j];
        uint32_t c320 = c[320+j];
        uint32_t c336 = c[336+j];
        uint32_t c352 = c[352+j];
        uint32_t c368 = c[368+j];
        uint32_t c384 = c[384+j];
        uint32_t c400 = c[400+j];
        uint32_t c416 = c[416+j];
        uint32_t c432 = c[432+j];
        uint32_t c448 = c[448+j];
        uint32_t c208 = c[208+j];
        uint32_t c224 = c[224+j];
        uint32_t c464 = c[464+j];
        uint32_t c480 = c[480+j];
        uint32_t c512 = c[512+j];
        uint32_t c528 = c[528+j];
        uint32_t c544 = c[544+j];
        uint32_t c560 = c[560+j];
        uint32_t c576 = c[576+j];
        uint32_t c592 = c[592+j];
        uint32_t c608 = c[608+j];
        uint32_t c624 = c[624+j];
        uint32_t c640 = c[640+j];
        uint32_t c656 = c[656+j];
        uint32_t c672 = c[672+j];
        uint32_t c688 = c[688+j];
        uint32_t c704 = c[704+j];
        uint32_t c720 = c[720+j];
        uint32_t c736 = c[736+j];

        c[256+j] = c256^c_mid[j]^c[j]^c512;
        c[272+j] = c272^c_mid[16+j]^c[16+j]^c528;
        c[288+j] = c288^c_mid[32+j]^c[32+j]^c544;
        c[304+j] = c304^c_mid[48+j]^c[48+j]^c560;
        c[320+j] = c320^c_mid[64+j]^c[64+j]^c576;
        c[336+j] = c336^c_mid[80+j]^c[80+j]^c592;
        c[352+j] = c352^c_mid[96+j]^c[96+j]^c608;
        c[368+j] = c368^c_mid[112+j]^c[112+j]^c624;
        c[384+j] = c384^c_mid[128+j]^c[128+j]^c640;
        c[400+j] = c400^c_mid[144+j]^c[144+j]^c656;
        c[416+j] = c416^c_mid[160+j]^c[160+j]^c672;
        c[432+j] = c432^c_mid[176+j]^c[176+j]^c688;
        c[448+j] = c448^c_mid[192+j]^c[192+j]^c704;
        c[464+j] = c464^c_mid[208+j]^c208^c[720+j];
        c[480+j] = c480^c_mid[224+j]^c224^c[736+j];
        c[496+j] = c_mid[240+j]^c[240+j]^c[752+j];
        c[512+j] = c512^c_mid[256+j]^c256^c[768+j];
        c[528+j] = c528^c_mid[272+j]^c272^c[784+j];
        c[544+j] = c544^c_mid[288+j]^c288^c[800+j];
        c[560+j] = c560^c_mid[304+j]^c304^c[816+j];
        c[576+j] = c576^c_mid[320+j]^c320^c[832+j];
        c[592+j] = c592^c_mid[336+j]^c336^c[848+j];
        c[608+j] = c608^c_mid[352+j]^c352^c[864+j];
        c[624+j] = c624^c_mid[368+j]^c368^c[880+j];
        c[640+j] = c640^c_mid[384+j]^c384^c[896+j];
        c[656+j] = c656^c_mid[400+j]^c400^c[912+j];
        c[672+j] = c672^c_mid[416+j]^c416^c[928+j];
        c[688+j] = c688^c_mid[432+j]^c432^c[944+j];
        c[704+j] = c704^c_mid[448+j]^c448^c[960+j];
        c[720+j] = c720^c_mid[464+j]^c464^c[976+j];
        c[736+j] = c736^c_mid[480+j]^c480^c[992+j];
    }
}


#define POLYMUL_32 _kara_polymul_32

#else
#error "Define FFT or KARATSUBA"
#endif

#define POLYRING_D32_FAST_BODY(MULFN)                                      \
    uint32_t a[32*16];                                                     \
    uint32_t b[32*16];                                                     \
    uint32_t c[64*16];                                                     \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) c[j] = polyring_a_x32[j*16+i];               \
        transpose_32x32(c);                                                \
        for(int j=0;j<32;j++) a[j*16+i] = c[j];                            \
    }                                                                      \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) c[j] = polyring_b_x32[j*16+i];               \
        transpose_32x32(c);                                                \
        for(int j=0;j<32;j++) b[j*16+i] = c[j];                            \
    }                                                                      \
    POLYMUL_32(c, a, b);                                                   \
    for(int i=0;i<31;i++) {                                                \
        uint32_t *src_gf = c+32*16+i*16;                                   \
        MULFN(a, src_gf);                                                  \
        gf216v_mul_gf256(b, src_gf, gf256_bitslice);                       \
        for(int j=0;j<16;j++) c[i*16+j] ^= a[j]^b[j];                      \
    }                                                                      \
    for(int i=0;i<16;i++) {                                                \
        for(int j=0;j<32;j++) a[j] = c[j*16+i];                            \
        transpose_32x32(a);                                                \
        for(int j=0;j<32;j++) polyring_c_x32[j*16+i] = a[j];               \
    }

void polyring_d32_mul_x32_fast_bccc(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{POLYRING_D32_FAST_BODY(gf216v_mul_0xbccc)}

void polyring_d32_mul_x32_fast_bcec(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{POLYRING_D32_FAST_BODY(gf216v_mul_0xbcec)}

void polyring_d32_mul_x32_fast_bc80(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{POLYRING_D32_FAST_BODY(gf216v_mul_0xbc80)}

void polyring_d32_mul_x32_fast_bca0(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{POLYRING_D32_FAST_BODY(gf216v_mul_0xbca0)}

void polyring_d32_mul_x32(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{
    polyring_d32_mul_x32_fast_bccc(polyring_c_x32 +    0, polyring_a_x32 +    0, polyring_b_x32 +    0);
    polyring_d32_mul_x32_fast_bcec(polyring_c_x32 +  512, polyring_a_x32 +  512, polyring_b_x32 +  512);
    polyring_d32_mul_x32_fast_bc80(polyring_c_x32 + 1024, polyring_a_x32 + 1024, polyring_b_x32 + 1024);
    polyring_d32_mul_x32_fast_bca0(polyring_c_x32 + 1536, polyring_a_x32 + 1536, polyring_b_x32 + 1536);
}

#undef POLYRING_D32_FAST_BODY
#undef POLYMUL_32
