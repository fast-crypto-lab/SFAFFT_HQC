
#include "stdint.h"
#include "string.h"

#include "ringmul.h"


static inline
void mul32_ref( uint32_t * c0 , uint32_t * c1 , uint32_t a , uint32_t b )
{
    uint32_t a0 = a&0x11111111;
    uint32_t a1 = (a>>1)&0x11111111;
    uint32_t a2 = (a>>2)&0x11111111;
    uint32_t a3 = (a>>3)&0x11111111;
    uint32_t b0 = b&0x11111111;
    uint32_t b1 = (b>>1)&0x11111111;
    uint32_t b2 = (b>>2)&0x11111111;
    uint32_t b3 = (b>>3)&0x11111111;

    uint64_t ab0, ab1, ab2, ab3;
    ab0 = ((uint64_t)a0) * b0; ab0 &= 0x1111111111111111ULL;
    ab1 = ((uint64_t)a0) * b1; ab1 &= 0x1111111111111111ULL;
    ab2 = ((uint64_t)a0) * b2; ab2 &= 0x1111111111111111ULL;
    ab3 = ((uint64_t)a0) * b3; ab3 &= 0x1111111111111111ULL;
    ab1 += ((uint64_t)a1) * b0; ab1 &= 0x1111111111111111ULL;
    ab2 += ((uint64_t)a1) * b1; ab2 &= 0x1111111111111111ULL;
    ab3 += ((uint64_t)a1) * b2; ab3 &= 0x1111111111111111ULL;
    ab0 += (((uint64_t)a1) * b3)<<4; ab0 &= 0x1111111111111111ULL;
    ab2 += ((uint64_t)a2) * b0; ab2 &= 0x1111111111111111ULL;
    ab3 += ((uint64_t)a2) * b1; ab3 &= 0x1111111111111111ULL;
    ab0 += (((uint64_t)a2) * b2)<<4; ab0 &= 0x1111111111111111ULL;
    ab1 += (((uint64_t)a2) * b3)<<4; ab1 &= 0x1111111111111111ULL;
    ab3 += ((uint64_t)a3) * b0; ab3 &= 0x1111111111111111ULL;
    ab0 += (((uint64_t)a3) * b1)<<4; ab0 &= 0x1111111111111111ULL;
    ab1 += (((uint64_t)a3) * b2)<<4; ab1 &= 0x1111111111111111ULL;
    ab2 += (((uint64_t)a3) * b3)<<4; ab2 &= 0x1111111111111111ULL;

    ab0 |= (ab1<<1) | (ab2<<2) | (ab3<<3);
    c0[0] = ab0&0xffffffff;
    c1[0] = ab0>>32;
}


static inline void _mull_64( uint64_t * c0 , uint64_t * c1 , uint64_t a , uint64_t b )
{
#if 1
    uint32_t a0 = a&0xffffffff;
    uint32_t a1 = (a>>32);
    uint32_t b0 = b&0xffffffff;
    uint32_t b1 = (b>>32);

    uint32_t c32_0, c32_1, c32_2, c32_3;

    mul32_ref(&c32_0, &c32_1, a0, b0);
    mul32_ref(&c32_2, &c32_3, a1, b1);
    uint32_t t0, t1;
    mul32_ref(&t0, &t1, a0^a1, b0^b1);
    t0 ^= c32_0 ^ c32_2;
    t1 ^= c32_1 ^ c32_3;
    c32_1 ^= t0;
    c32_2 ^= t1;

    c0[0] = c32_0 | ((uint64_t)c32_1<<32);
    c1[0] = c32_2 | ((uint64_t)c32_3<<32);
#else
    uint64_t r0 = a & (-(b&1));
    uint64_t r1 = 0;
    for(int i=1;i<64;i++){
        uint64_t mask = -((b>>i)&1);
        uint64_t t0 = a<<i;
        uint64_t t1 = a>>(64-i);
        r0 ^= (t0&mask);
        r1 ^= (t1&mask);
    }
    c0[0] = r0;
    c1[0] = r1;
#endif
}


// 128x128
static inline void karat_mult_128( uint64_t *C, const uint64_t *A, const uint64_t *B) {
    uint64_t a0 = A[0];
    uint64_t a1 = A[1];
    uint64_t b0 = B[0];
    uint64_t b1 = B[1];

    uint64_t a0a1 = a0^a1;
    uint64_t b0b1 = b0^b1;

    uint64_t t0,t1;
    _mull_64(&t0, &t1, a0a1, b0b1);

    uint64_t c0, c1, c2, c3;
    _mull_64(&c0, &c1, a0, b0);
    _mull_64(&c2, &c3, a1, b1);
    t0 ^= c0 ^ c2;
    t1 ^= c1 ^ c3;
    c1 ^= t0;
    c2 ^= t1;

    C[0] = c0;
    C[1] = c1;
    C[2] = c2;
    C[3] = c3;
}

// 256x256
static inline void karat_mult_256( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (4)
#define HALF (LEN/2)
    uint64_t t0[LEN], a0a1[HALF], b0b1[HALF];

    for(int i=0;i<HALF;i++) { a0a1[i] = A[i]^A[HALF+i]; }
    for(int i=0;i<HALF;i++) { b0b1[i] = B[i]^B[HALF+i]; }

    karat_mult_128(t0, a0a1, b0b1);

    karat_mult_128(C, A, B);
    karat_mult_128(C+LEN, A+HALF, B+HALF);

    for(int i=0;i<LEN;i++) { t0[i] ^= C[i] ^ C[LEN+i]; }
    for(int i=0;i<LEN;i++) { C[i+HALF] ^= t0[i]; }
#undef LEN
#undef HALF
}

// 256x256->256
static inline void karat_mult_256_256( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (4)
#define HALF (LEN/2)
    uint64_t a0b1[LEN], b0a1[LEN];
    karat_mult_128(C, A, B);
    karat_mult_128(a0b1, A, B+HALF);
    karat_mult_128(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}


// 512x512
static inline void karat_mult_512( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (8)
#define HALF (LEN/2)
    uint64_t t0[LEN], a0a1[HALF], b0b1[HALF];

    for(int i=0;i<HALF;i++) { a0a1[i] = A[i]^A[HALF+i]; }
    for(int i=0;i<HALF;i++) { b0b1[i] = B[i]^B[HALF+i]; }

    karat_mult_256(t0, a0a1, b0b1);

    karat_mult_256(C, A, B);
    karat_mult_256(C+LEN, A+HALF, B+HALF);

    for(int i=0;i<LEN;i++) { t0[i] ^= C[i] ^ C[LEN+i]; }
    for(int i=0;i<LEN;i++) { C[i+HALF] ^= t0[i]; }
#undef LEN
#undef HALF
}

// 512x512->512
static inline void karat_mult_512_512( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (8)
#define HALF (LEN/2)
    uint64_t a0b1[HALF], b0a1[HALF];
    karat_mult_256(C, A, B);
    karat_mult_256_256(a0b1, A, B+HALF);
    karat_mult_256_256(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}


// 1024x1024
static inline void karat_mult_1024( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (16)
#define HALF (LEN/2)
    uint64_t t0[LEN], a0a1[HALF], b0b1[HALF];

    for(int i=0;i<HALF;i++) { a0a1[i] = A[i]^A[HALF+i]; }
    for(int i=0;i<HALF;i++) { b0b1[i] = B[i]^B[HALF+i]; }

    karat_mult_512(t0, a0a1, b0b1);

    karat_mult_512(C, A, B);
    karat_mult_512(C+LEN, A+HALF, B+HALF);

    for(int i=0;i<LEN;i++) { t0[i] ^= C[i] ^ C[LEN+i]; }
    for(int i=0;i<LEN;i++) { C[i+HALF] ^= t0[i]; }
#undef LEN
#undef HALF
}

// 1024x1024->1024
static inline void karat_mult_1024_1024( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (16)
#define HALF (LEN/2)
    uint64_t a0b1[HALF], b0a1[HALF];
    karat_mult_512(C, A, B);
    karat_mult_512_512(a0b1, A, B+HALF);
    karat_mult_512_512(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}


// 2048x2048
static inline void karat_mult_2048( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (32)
#define HALF (LEN/2)
    uint64_t t0[LEN], a0a1[HALF], b0b1[HALF];

    for(int i=0;i<HALF;i++) { a0a1[i] = A[i]^A[HALF+i]; }
    for(int i=0;i<HALF;i++) { b0b1[i] = B[i]^B[HALF+i]; }

    karat_mult_1024(t0, a0a1, b0b1);

    karat_mult_1024(C, A, B);
    karat_mult_1024(C+LEN, A+HALF, B+HALF);

    for(int i=0;i<LEN;i++) { t0[i] ^= C[i] ^ C[LEN+i]; }
    for(int i=0;i<LEN;i++) { C[i+HALF] ^= t0[i]; }
#undef LEN
#undef HALF
}

// 2048x2048->2048
static inline void karat_mult_2048_2048( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (32)
#define HALF (LEN/2)
    uint64_t a0b1[HALF], b0a1[HALF];
    karat_mult_1024(C, A, B);
    karat_mult_1024_1024(a0b1, A, B+HALF);
    karat_mult_1024_1024(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}


// 4096x4096
static inline void karat_mult_4096( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (64)
#define HALF (LEN/2)
    uint64_t t0[LEN], a0a1[HALF], b0b1[HALF];

    for(int i=0;i<HALF;i++) { a0a1[i] = A[i]^A[HALF+i]; }
    for(int i=0;i<HALF;i++) { b0b1[i] = B[i]^B[HALF+i]; }

    karat_mult_2048(t0, a0a1, b0b1);

    karat_mult_2048(C, A, B);
    karat_mult_2048(C+LEN, A+HALF, B+HALF);

    for(int i=0;i<LEN;i++) { t0[i] ^= C[i] ^ C[LEN+i]; }
    for(int i=0;i<LEN;i++) { C[i+HALF] ^= t0[i]; }
#undef LEN
#undef HALF
}

// 4096x4096->4096
static inline void karat_mult_4096_4096( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (64)
#define HALF (LEN/2)
    uint64_t a0b1[HALF], b0a1[HALF];
    karat_mult_2048(C, A, B);
    karat_mult_2048_2048(a0b1, A, B+HALF);
    karat_mult_2048_2048(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}

// 8192x8192->8192
static inline void karat_mult_8192_8192( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (128)
#define HALF (LEN/2)
    uint64_t a0b1[HALF], b0a1[HALF];
    karat_mult_4096(C, A, B);
    karat_mult_4096_4096(a0b1, A, B+HALF);
    karat_mult_4096_4096(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}


/////////////////////////////////////////////////////

/// @brief multiply two polynomials in F2[x]/x^8192
/// @param c [out] gf2 polynomail of size 1024 bytes
/// @param a [in] gf2 polynomial of size 1024 bytes
/// @param b [in] gf2 polynomial of size 1024 bytes
void ringmul_mul_1024( uint8_t * c , const uint8_t * a , const uint8_t * b )
{
    uint64_t A[128];
    uint64_t B[128];
    uint64_t C[128];
    memcpy((uint8_t *)A,a,1024);
    memcpy((uint8_t *)B,b,1024);
    karat_mult_8192_8192(C,A,B);
    memcpy(c,(uint8_t *)C,1024);
}

/////////////////////////////////////////////////////


////////////////////////////////////


#if 0


static inline
void div_mp65536_8192( uint32_t k[256] , const uint32_t c[256] )
{
    k[0] = c[0];
    k[1] = c[1] ^ k[0];
    k[2] = c[2] ^ k[1] ^ k[0];
    k[3] = c[3] ^ k[2] ^ k[1];
    k[4] = c[4] ^ k[3] ^ k[2];
    k[5] = c[5] ^ k[4] ^ k[3];
    k[6] = c[6] ^ k[5] ^ k[4];
    k[7] = c[7] ^ k[6] ^ k[5] ^ k[0];
    for(int i = 8; i < 256; i++) {
        k[i] = c[i] ^ k[i-1] ^ k[i-2] ^ k[i-7] ^ k[i-8];
    }
}

#elif 1

// -------------------- Cortex-M4 oriented version --------------------------
// Rolling 8-word window kept in registers, unrolled by 8 so the window
// rotation is pure register renaming (no MOVs). At the top of each block,
// w0..w7 = k[i-8..i-1]. Step j overwrites w_j (= k[i+j-8], dead after use):
//     w_j ^= c[i+j] ^ w_{j-1} ^ w_{j-2} ^ w_{j+1}          (indices mod 8)
// which is exactly k[i+j] = c[i+j] ^ k[i+j-1] ^ k[i+j-2] ^ k[i+j-7] ^ k[i+j-8].
// Per output word: 1 LDR + 4 EOR + 1 STR.
static inline
void div_mp65536_8192( uint32_t k[256] , const uint32_t c[256] )
{
    uint32_t w0, w1, w2, w3, w4, w5, w6, w7;
    w0 = c[0];                          k[0] = w0;
    w1 = c[1] ^ w0;                     k[1] = w1;
    w2 = c[2] ^ w1 ^ w0;                k[2] = w2;
    w3 = c[3] ^ w2 ^ w1;                k[3] = w3;
    w4 = c[4] ^ w3 ^ w2;                k[4] = w4;
    w5 = c[5] ^ w4 ^ w3;                k[5] = w5;
    w6 = c[6] ^ w5 ^ w4;                k[6] = w6;
    w7 = c[7] ^ w6 ^ w5 ^ w0;           k[7] = w7;
    for(int i = 8; i < 256; i += 8) {
        w0 ^= c[i+0] ^ w7 ^ w6 ^ w1;    k[i+0] = w0;
        w1 ^= c[i+1] ^ w0 ^ w7 ^ w2;    k[i+1] = w1;
        w2 ^= c[i+2] ^ w1 ^ w0 ^ w3;    k[i+2] = w2;
        w3 ^= c[i+3] ^ w2 ^ w1 ^ w4;    k[i+3] = w3;
        w4 ^= c[i+4] ^ w3 ^ w2 ^ w5;    k[i+4] = w4;
        w5 ^= c[i+5] ^ w4 ^ w3 ^ w6;    k[i+5] = w5;
        w6 ^= c[i+6] ^ w5 ^ w4 ^ w7;    k[i+6] = w6;
        w7 ^= c[i+7] ^ w6 ^ w5 ^ w0;    k[i+7] = w7;
    }
}

#else

// mp65536^-1 mod r8192
//static const uint16_t I_mp65536[129] = {
//8160, 7904, 7872, 7840, 7808, 7776, 7744, 7648, 7584, 7488, 7424, 7392, 7328, 7264, 7232, 7200, 7168, 7136, 7008, 6944, 6912, 6816, 6656, 6592, 6464, 6368, 6272, 6208, 6144, 6080, 5984, 5952, 5856, 5792, 5760, 5728, 5664, 5536, 5504, 5472, 5408, 5376, 5280, 5248, 5216, 5184, 5152, 5088, 5056, 4992, 4768, 4576, 4512, 4480, 4448, 4416, 4352, 4320, 4288, 4224, 4192, 4160, 4128, 3968, 3872, 3840, 3808, 3744, 3680, 3648, 3520, 3488, 3456, 3424, 3328, 3296, 3232, 3200, 3136, 3104, 3072, 3040, 3008, 2976, 2944, 2912, 2848, 2784, 2720, 2688, 2656, 2560, 2528, 2496, 2400, 2304, 2272, 2208, 2144, 1984, 1952, 1888, 1856, 1824, 1632, 1600, 1440, 1408, 1376, 1248, 1216, 1120, 1088, 960, 832, 800, 736, 640, 608, 576, 544, 480, 384, 256, 192, 128, 96, 32, 0
//};

static const uint16_t I_mp65536_sr5[129] = {
255, 247, 246, 245, 244, 243, 242, 239, 237, 234, 232, 231, 229, 227, 226, 225,
224, 223, 219, 217, 216, 213, 208, 206, 202, 199, 196, 194, 192, 190, 187, 186,
183, 181, 180, 179, 177, 173, 172, 171, 169, 168, 165, 164, 163, 162, 161, 159,
158, 156, 149, 143, 141, 140, 139, 138, 136, 135, 134, 132, 131, 130, 129, 124,
121, 120, 119, 117, 115, 114, 110, 109, 108, 107, 104, 103, 101, 100, 98, 97,
96, 95, 94, 93, 92, 91, 89, 87, 85, 84, 83, 80, 79, 78, 75, 72,
71, 69, 67, 62, 61, 59, 58, 57, 51, 50, 45, 44, 43, 39, 38, 35,
34, 30, 26, 25, 23, 20, 19, 18, 17, 15, 12, 8, 6, 4, 3, 1,
0
};

static inline
void div_mp65536_8192( uint32_t k[256] , const uint32_t pc_mix[256] )
{
#define U32LEN_K  (256)
#define POLY_NAME I_mp65536_sr5
    // process the constant (last) term
    for(int i=0;i<U32LEN_K;i++){ k[i] = pc_mix[i]; }
    for(int i = 0; i < ((sizeof(POLY_NAME)/sizeof(uint16_t))-1);i++){ // omit the constant (last) term
        //uint16_t offset = POLY_NAME[i]>>5;
        uint16_t offset = POLY_NAME[i];
        for(int j=offset;j<U32LEN_K;j++){
            k[j] ^= pc_mix[j-offset];
        }
    }
#undef POLY_NAME
#undef U32LEN_K
}

#endif

#if 1

#include <stdint.h>
#include <stddef.h>

//
// Specialized product-scanning version of
//     tmp[0..2303] ^= mp65536_sr5 * k[0..255]      (GF(2)[x], u32-word granularity)
// for Cortex-M4.
//
// sp_0 = {0,1,2,7,8, 256,262, 512,517, 772, 1027, 1282, 1537, 1792, 2048}
//
// Destination segment structure (offset sets contributing to each dest word):
//     0..  7   ramp-up            1..4 terms   (scalar, fully specialized)
//     8..255   {0,1,2,7,8}        5 terms      (sliding 8-word window, 1 new load/word)
//   256..265   transition         2..5 terms   (scalar, fully specialized)
//   266..511   {256,262}          2 streams    (3-word blocks, 246 = 82*3)
//   512..517   transition         2..3 terms   (scalar)
//   518..767   {512,517}          2 streams    (3-word blocks, 250 words)
//   768..772   tail of o=517      1..2 terms   (scalar)
//   773..2303  chain of single-stream 254/255/256-word blocks with
//              1-point overlaps at 1027,1282,1537,1792 (merged into one RMW each)

// ---------------------------------------------------------------------------
// helpers: dest[i] ^= s0[i] (^ s1[i]),  unrolled by 3 words
// -> on M4 each block compiles nicely to LDMIA (3x src / 3x dest) + STMIA
// s0/s1 may overlap each other (read-only); dest must not overlap the sources.
// ---------------------------------------------------------------------------
static inline
void xor_acc1(uint32_t *restrict d, const uint32_t *s, unsigned n)
{
    unsigned i = 0;
    const unsigned full = n - n % 3;
    for (; i < full; i += 3) {
        uint32_t a0 = s[i], a1 = s[i+1], a2 = s[i+2];
        uint32_t d0 = d[i], d1 = d[i+1], d2 = d[i+2];
        d[i]   = d0 ^ a0;
        d[i+1] = d1 ^ a1;
        d[i+2] = d2 ^ a2;
    }
    for (; i < n; i++) d[i] ^= s[i];
}

static inline
void xor_acc2(uint32_t *restrict d, const uint32_t *s0, const uint32_t *s1, unsigned n)
{
    unsigned i = 0;
    const unsigned full = n - n % 3;
    for (; i < full; i += 3) {
        uint32_t a0 = s0[i], a1 = s0[i+1], a2 = s0[i+2];
        uint32_t b0 = s1[i], b1 = s1[i+1], b2 = s1[i+2];
        uint32_t d0 = d[i],  d1 = d[i+1],  d2 = d[i+2];
        d[i]   = d0 ^ a0 ^ b0;
        d[i+1] = d1 ^ a1 ^ b1;
        d[i+2] = d2 ^ a2 ^ b2;
    }
    for (; i < n; i++) d[i] ^= s0[i] ^ s1[i];
}

// ---------------------------------------------------------------------------
// product-scanning madd, specialized for mp65536_sr5
// ---------------------------------------------------------------------------
static inline
void madd_k_mp65536(uint32_t tmp[(1024+128)*2], const uint32_t k[256])
{
    // ---- d = 0..7 : ramp-up of {0,1,2,7,8} ----
    tmp[0] ^= k[0];
    tmp[1] ^= k[1] ^ k[0];
    tmp[2] ^= k[2] ^ k[1] ^ k[0];
    tmp[3] ^= k[3] ^ k[2] ^ k[1];
    tmp[4] ^= k[4] ^ k[3] ^ k[2];
    tmp[5] ^= k[5] ^ k[4] ^ k[3];
    tmp[6] ^= k[6] ^ k[5] ^ k[4];
    tmp[7] ^= k[7] ^ k[6] ^ k[5] ^ k[0];

    // ---- d = 8..255 : tmp[d] ^= k[d]^k[d-1]^k[d-2]^k[d-7]^k[d-8] ----
    // sliding window v0..v7 = k[d-8 .. d-1]; 1 new source load per dest word.
    // ~13 live registers: fits r0-r12/lr on M4.
    {
        uint32_t v0 = k[0], v1 = k[1], v2 = k[2], v3 = k[3];
        uint32_t v4 = k[4], v5 = k[5], v6 = k[6], v7 = k[7];
        for (int d = 8; d < 256; d += 8) {
            uint32_t n;
            n = k[d+0]; tmp[d+0] ^= n ^ v7 ^ v6 ^ v1 ^ v0; v0 = n;
            n = k[d+1]; tmp[d+1] ^= n ^ v0 ^ v7 ^ v2 ^ v1; v1 = n;
            n = k[d+2]; tmp[d+2] ^= n ^ v1 ^ v0 ^ v3 ^ v2; v2 = n;
            n = k[d+3]; tmp[d+3] ^= n ^ v2 ^ v1 ^ v4 ^ v3; v3 = n;
            n = k[d+4]; tmp[d+4] ^= n ^ v3 ^ v2 ^ v5 ^ v4; v4 = n;
            n = k[d+5]; tmp[d+5] ^= n ^ v4 ^ v3 ^ v6 ^ v5; v5 = n;
            n = k[d+6]; tmp[d+6] ^= n ^ v5 ^ v4 ^ v7 ^ v6; v6 = n;
            n = k[d+7]; tmp[d+7] ^= n ^ v6 ^ v5 ^ v0 ^ v7; v7 = n;
        }
    }

    // ---- d = 256..265 : transition {0,1,2,7,8} -> {256,262} ----
    tmp[256] ^= k[255] ^ k[254] ^ k[249] ^ k[248] ^ k[0];  // {1,2,7,8,256}
    tmp[257] ^= k[255] ^ k[250] ^ k[249] ^ k[1];           // {2,7,8,256}
    tmp[258] ^= k[251] ^ k[250] ^ k[2];                    // {7,8,256}
    tmp[259] ^= k[252] ^ k[251] ^ k[3];
    tmp[260] ^= k[253] ^ k[252] ^ k[4];
    tmp[261] ^= k[254] ^ k[253] ^ k[5];
    tmp[262] ^= k[255] ^ k[254] ^ k[6] ^ k[0];             // {7,8,256,262}
    tmp[263] ^= k[255] ^ k[7]   ^ k[1];                    // {8,256,262}
    tmp[264] ^= k[8] ^ k[2];                               // {256,262}
    tmp[265] ^= k[9] ^ k[3];

    // ---- d = 266..511 : {256,262}, 246 = 82*3 words, 2 streams ----
    xor_acc2(tmp + 266, k + 10, k + 4, 246);

    // ---- d = 512..517 : transition {262} -> {512,517} ----
    tmp[512] ^= k[250] ^ k[0];                             // {262,512}
    tmp[513] ^= k[251] ^ k[1];
    tmp[514] ^= k[252] ^ k[2];
    tmp[515] ^= k[253] ^ k[3];
    tmp[516] ^= k[254] ^ k[4];
    tmp[517] ^= k[255] ^ k[5] ^ k[0];                      // {262,512,517}

    // ---- d = 518..767 : {512,517}, 250 words, 2 streams ----
    xor_acc2(tmp + 518, k + 6, k + 1, 250);

    // ---- d = 768..772 : tail of o=517, joint with o=772 ----
    tmp[768] ^= k[251];
    tmp[769] ^= k[252];
    tmp[770] ^= k[253];
    tmp[771] ^= k[254];
    tmp[772] ^= k[255] ^ k[0];                             // {517,772}

    // ---- d = 773..2303 : single-stream blocks, 1-point overlaps merged ----
    xor_acc1(tmp +  773, k + 1, 254);                      // o=772   body
    tmp[1027] ^= k[255] ^ k[0];                            // {772,1027}
    xor_acc1(tmp + 1028, k + 1, 254);                      // o=1027  body
    tmp[1282] ^= k[255] ^ k[0];                            // {1027,1282}
    xor_acc1(tmp + 1283, k + 1, 254);                      // o=1282  body
    tmp[1537] ^= k[255] ^ k[0];                            // {1282,1537}
    xor_acc1(tmp + 1538, k + 1, 254);                      // o=1537  body
    tmp[1792] ^= k[255] ^ k[0];                            // {1537,1792}
    xor_acc1(tmp + 1793, k + 1, 255);                      // o=1792  body (no overlap with 2048)
    xor_acc1(tmp + 2048, k + 0, 256);                      // o=2048  full block
}

#elif 1

// v2 of the product-scanning madd for mp65536_sr5, Cortex-M4.
// Changes vs v1:
//   (1) the two 2-stream segments are rewritten as self-shifted single streams
//         266..511 : tmp[266+i] ^= k[4+i] ^ k[10+i]  =  s[i]^s[i+6], s=k+4, n=246
//         518..767 : tmp[518+i] ^= k[1+i] ^ k[ 6+i]  =  s[i]^s[i+5], s=k+1, n=250
//       using ping-pong sliding windows (two register sets alternate as the
//       "old" window), so each source word is loaded exactly once and no
//       per-step register moves are needed.
//   (2) single-stream helper unrolled by 5 (5 src + 5 dest data registers).

#include <stdint.h>

// ---------------------------------------------------------------------------
// dest[i] ^= s[i],  unrolled by 5
// ---------------------------------------------------------------------------
static inline
void xor_acc1_u5(uint32_t *restrict d, const uint32_t *s, unsigned n)
{
    unsigned i = 0;
    const unsigned full = n - n % 5;
    for (; i < full; i += 5) {
        uint32_t a0 = s[i], a1 = s[i+1], a2 = s[i+2], a3 = s[i+3], a4 = s[i+4];
        uint32_t d0 = d[i], d1 = d[i+1], d2 = d[i+2], d3 = d[i+3], d4 = d[i+4];
        d[i]   = d0 ^ a0;
        d[i+1] = d1 ^ a1;
        d[i+2] = d2 ^ a2;
        d[i+3] = d3 ^ a3;
        d[i+4] = d4 ^ a4;
    }
    for (; i < n; i++) d[i] ^= s[i];
}

// ---------------------------------------------------------------------------
// dest[i] ^= s[i] ^ s[i+5]   for i = 0..n-1
// requires n >= 5; reads s[0 .. n+4].
// ping-pong window: a/b alternate as the trailing (i) values, so every
// source word is loaded exactly once (as part of a 5-word contiguous load)
// and reused 5 iterations later without register moves.
// ---------------------------------------------------------------------------
static inline
void xor_self_s5(uint32_t *restrict d, const uint32_t *s, unsigned n)
{
    uint32_t a0 = s[0], a1 = s[1], a2 = s[2], a3 = s[3], a4 = s[4];
    unsigned i = 0;
    const unsigned full = n - n % 10;
    for (; i < full; i += 10) {
        // first half: old = a (= s[i..i+4]), new = b (= s[i+5..i+9])
        uint32_t b0 = s[i+5], b1 = s[i+6], b2 = s[i+7], b3 = s[i+8], b4 = s[i+9];
        {
            uint32_t d0 = d[i], d1 = d[i+1], d2 = d[i+2], d3 = d[i+3], d4 = d[i+4];
            d[i]   = d0 ^ a0 ^ b0;
            d[i+1] = d1 ^ a1 ^ b1;
            d[i+2] = d2 ^ a2 ^ b2;
            d[i+3] = d3 ^ a3 ^ b3;
            d[i+4] = d4 ^ a4 ^ b4;
        }
        // second half: old = b, new = a (= s[i+10..i+14], <= s[n+4]: in bounds)
        a0 = s[i+10]; a1 = s[i+11]; a2 = s[i+12]; a3 = s[i+13]; a4 = s[i+14];
        {
            uint32_t d0 = d[i+5], d1 = d[i+6], d2 = d[i+7], d3 = d[i+8], d4 = d[i+9];
            d[i+5] = d0 ^ b0 ^ a0;
            d[i+6] = d1 ^ b1 ^ a1;
            d[i+7] = d2 ^ b2 ^ a2;
            d[i+8] = d3 ^ b3 ^ a3;
            d[i+9] = d4 ^ b4 ^ a4;
        }
    }
    for (; i < n; i++) d[i] ^= s[i] ^ s[i+5];
}

// ---------------------------------------------------------------------------
// dest[i] ^= s[i] ^ s[i+6]   for i = 0..n-1
// requires n >= 6; reads s[0 .. n+5].
// same ping-pong scheme, window width 6, main step 12; one trailing 6-block
// (n = 246 = 20*12 + 6 at the call site).
// ---------------------------------------------------------------------------
static inline
void xor_self_s6(uint32_t *restrict d, const uint32_t *s, unsigned n)
{
    uint32_t a0 = s[0], a1 = s[1], a2 = s[2], a3 = s[3], a4 = s[4], a5 = s[5];
    unsigned i = 0;
    const unsigned full = n - n % 12;
    for (; i < full; i += 12) {
        uint32_t b0 = s[i+6], b1 = s[i+7], b2 = s[i+8],
                 b3 = s[i+9], b4 = s[i+10], b5 = s[i+11];
        {
            uint32_t d0 = d[i],   d1 = d[i+1], d2 = d[i+2],
                     d3 = d[i+3], d4 = d[i+4], d5 = d[i+5];
            d[i]   = d0 ^ a0 ^ b0;
            d[i+1] = d1 ^ a1 ^ b1;
            d[i+2] = d2 ^ a2 ^ b2;
            d[i+3] = d3 ^ a3 ^ b3;
            d[i+4] = d4 ^ a4 ^ b4;
            d[i+5] = d5 ^ a5 ^ b5;
        }
        a0 = s[i+12]; a1 = s[i+13]; a2 = s[i+14];   // <= s[n+5]: in bounds
        a3 = s[i+15]; a4 = s[i+16]; a5 = s[i+17];
        {
            uint32_t d0 = d[i+6], d1 = d[i+7],  d2 = d[i+8],
                     d3 = d[i+9], d4 = d[i+10], d5 = d[i+11];
            d[i+6]  = d0 ^ b0 ^ a0;
            d[i+7]  = d1 ^ b1 ^ a1;
            d[i+8]  = d2 ^ b2 ^ a2;
            d[i+9]  = d3 ^ b3 ^ a3;
            d[i+10] = d4 ^ b4 ^ a4;
            d[i+11] = d5 ^ b5 ^ a5;
        }
    }
    if (n - i >= 6) {   // trailing half-block, old window = a
        uint32_t b0 = s[i+6], b1 = s[i+7], b2 = s[i+8],
                 b3 = s[i+9], b4 = s[i+10], b5 = s[i+11];
        uint32_t d0 = d[i],   d1 = d[i+1], d2 = d[i+2],
                 d3 = d[i+3], d4 = d[i+4], d5 = d[i+5];
        d[i]   = d0 ^ a0 ^ b0;
        d[i+1] = d1 ^ a1 ^ b1;
        d[i+2] = d2 ^ a2 ^ b2;
        d[i+3] = d3 ^ a3 ^ b3;
        d[i+4] = d4 ^ a4 ^ b4;
        d[i+5] = d5 ^ a5 ^ b5;
        i += 6;
    }
    for (; i < n; i++) d[i] ^= s[i] ^ s[i+6];
}

// ---------------------------------------------------------------------------
// product-scanning madd, specialized for mp65536_sr5  (v2)
// ---------------------------------------------------------------------------
void madd_k_mp65536(uint32_t tmp[(1024+128)*2], const uint32_t k[256])
{
    // ---- d = 0..7 : ramp-up of {0,1,2,7,8} ----
    tmp[0] ^= k[0];
    tmp[1] ^= k[1] ^ k[0];
    tmp[2] ^= k[2] ^ k[1] ^ k[0];
    tmp[3] ^= k[3] ^ k[2] ^ k[1];
    tmp[4] ^= k[4] ^ k[3] ^ k[2];
    tmp[5] ^= k[5] ^ k[4] ^ k[3];
    tmp[6] ^= k[6] ^ k[5] ^ k[4];
    tmp[7] ^= k[7] ^ k[6] ^ k[5] ^ k[0];

    // ---- d = 8..255 : tmp[d] ^= k[d]^k[d-1]^k[d-2]^k[d-7]^k[d-8] ----
    {
        uint32_t v0 = k[0], v1 = k[1], v2 = k[2], v3 = k[3];
        uint32_t v4 = k[4], v5 = k[5], v6 = k[6], v7 = k[7];
        for (int d = 8; d < 256; d += 8) {
            uint32_t n;
            n = k[d+0]; tmp[d+0] ^= n ^ v7 ^ v6 ^ v1 ^ v0; v0 = n;
            n = k[d+1]; tmp[d+1] ^= n ^ v0 ^ v7 ^ v2 ^ v1; v1 = n;
            n = k[d+2]; tmp[d+2] ^= n ^ v1 ^ v0 ^ v3 ^ v2; v2 = n;
            n = k[d+3]; tmp[d+3] ^= n ^ v2 ^ v1 ^ v4 ^ v3; v3 = n;
            n = k[d+4]; tmp[d+4] ^= n ^ v3 ^ v2 ^ v5 ^ v4; v4 = n;
            n = k[d+5]; tmp[d+5] ^= n ^ v4 ^ v3 ^ v6 ^ v5; v5 = n;
            n = k[d+6]; tmp[d+6] ^= n ^ v5 ^ v4 ^ v7 ^ v6; v6 = n;
            n = k[d+7]; tmp[d+7] ^= n ^ v6 ^ v5 ^ v0 ^ v7; v7 = n;
        }
    }

    // ---- d = 256..265 : transition {0,1,2,7,8} -> {256,262} ----
    tmp[256] ^= k[255] ^ k[254] ^ k[249] ^ k[248] ^ k[0];  // {1,2,7,8,256}
    tmp[257] ^= k[255] ^ k[250] ^ k[249] ^ k[1];           // {2,7,8,256}
    tmp[258] ^= k[251] ^ k[250] ^ k[2];                    // {7,8,256}
    tmp[259] ^= k[252] ^ k[251] ^ k[3];
    tmp[260] ^= k[253] ^ k[252] ^ k[4];
    tmp[261] ^= k[254] ^ k[253] ^ k[5];
    tmp[262] ^= k[255] ^ k[254] ^ k[6] ^ k[0];             // {7,8,256,262}
    tmp[263] ^= k[255] ^ k[7]   ^ k[1];                    // {8,256,262}
    tmp[264] ^= k[8] ^ k[2];                               // {256,262}
    tmp[265] ^= k[9] ^ k[3];

    // ---- d = 266..511 : {256,262} == s[i]^s[i+6], s=k+4, 246 words ----
    xor_self_s6(tmp + 266, k + 4, 246);

    // ---- d = 512..517 : transition {262} -> {512,517} ----
    tmp[512] ^= k[250] ^ k[0];                             // {262,512}
    tmp[513] ^= k[251] ^ k[1];
    tmp[514] ^= k[252] ^ k[2];
    tmp[515] ^= k[253] ^ k[3];
    tmp[516] ^= k[254] ^ k[4];
    tmp[517] ^= k[255] ^ k[5] ^ k[0];                      // {262,512,517}

    // ---- d = 518..767 : {512,517} == s[i]^s[i+5], s=k+1, 250 words ----
    xor_self_s5(tmp + 518, k + 1, 250);

    // ---- d = 768..772 : tail of o=517, joint with o=772 ----
    tmp[768] ^= k[251];
    tmp[769] ^= k[252];
    tmp[770] ^= k[253];
    tmp[771] ^= k[254];
    tmp[772] ^= k[255] ^ k[0];                             // {517,772}

    // ---- d = 773..2303 : single-stream blocks, 1-point overlaps merged ----
    xor_acc1_u5(tmp +  773, k + 1, 254);                   // o=772   body
    tmp[1027] ^= k[255] ^ k[0];                            // {772,1027}
    xor_acc1_u5(tmp + 1028, k + 1, 254);                   // o=1027  body
    tmp[1282] ^= k[255] ^ k[0];                            // {1027,1282}
    xor_acc1_u5(tmp + 1283, k + 1, 254);                   // o=1282  body
    tmp[1537] ^= k[255] ^ k[0];                            // {1282,1537}
    xor_acc1_u5(tmp + 1538, k + 1, 254);                   // o=1537  body
    tmp[1792] ^= k[255] ^ k[0];                            // {1537,1792}
    xor_acc1_u5(tmp + 1793, k + 1, 255);                   // o=1792  body (51*5)
    xor_acc1_u5(tmp + 2048, k + 0, 256);                   // o=2048  full block
}

#else

//static const uint32_t mp65536_sp_poly[15] = {    
//65536,
//57344, 49184, 41024, 32864, 24704, 16544, 16384, 8384, 8192, 256, 224, 64, 32, 0
//};

static const uint16_t mp65536_sr5[15] = {
2048, 1792, 1537, 1282, 1027, 772, 517, 512, 262, 256, 8, 7, 2, 1, 0
};

static inline
void madd_k_mp65536( uint32_t tmp[(1024+128)*2] , const uint32_t k[256] )
{
    // processing: k * mp65536
#define U32LEN_K  (256)
#define POLY_NAME mp65536_sr5
    for(int i=0;i<(sizeof(POLY_NAME)/sizeof(uint16_t));i++){
        uint16_t offset = POLY_NAME[i];
        for(int j=0;j<U32LEN_K;j++){
            tmp[offset+j] ^= k[j];
        }
    }
#undef POLY_NAME
#undef U32LEN_K
}

#endif

/// @brief reverse CRT map from ( F2[x]/mp65536 , F2[x]/x^8192 ) to F2[x]/mp65536 * x^8192
/// @param c [out] gf2 polynomail of size 9216 bytes
/// @param r_fft [in] gf2 polynomial of size 8192 bytes, which is a ring element in F2[x]/mp65536
/// @param r_8192 [in] gf2 polynomial of size 1024 bytes, which is a ring element in F2[x]/x^8192
void icrt_rmp65536_r8192( uint8_t * c , const uint32_t * r_fft , const uint8_t * r_8192 )
{
    uint32_t pc_mp65536[(1024+128)*2]; memcpy( (uint8_t *)pc_mp65536 , r_fft , 8192 );
    uint32_t pc_mix[128*2];      memcpy( (uint8_t *)pc_mix , r_8192 , 1024 );
    for(int i=0;i<128*2;i++){ pc_mix[i] ^= pc_mp65536[i]; }

    uint32_t k[128*2];
    div_mp65536_8192( k , pc_mix );

    memset( pc_mp65536 + 1024*2 , 0 , 128*2*sizeof(uint32_t) );
    madd_k_mp65536( pc_mp65536 , k );

    memcpy( c , (uint8_t *)pc_mp65536 , (1024+128)*8 );
}
