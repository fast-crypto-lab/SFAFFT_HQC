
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


// 1536x1536
static inline void karat_mult_1536( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (24)
#define HALF (8)
    uint64_t a0a1[HALF], a1a2[HALF], a0a2[HALF], b0b1[HALF], b1b2[HALF], b0b2[HALF];

    for(int i=0;i<HALF;i++) { a0a1[i] = A[i]^A[HALF+i]; }
    for(int i=0;i<HALF;i++) { a1a2[i] = A[i+HALF]^A[2*HALF+i]; }
    for(int i=0;i<HALF;i++) { a0a2[i] = A[i]^A[2*HALF+i]; }

    for(int i=0;i<HALF;i++) { b0b1[i] = B[i]^B[HALF+i]; }
    for(int i=0;i<HALF;i++) { b1b2[i] = B[i+HALF]^B[2*HALF+i]; }
    for(int i=0;i<HALF;i++) { b0b2[i] = B[i]^B[2*HALF+i]; }

    uint64_t D0[2*HALF], D1[2*HALF], D2[2*HALF], D3[2*HALF], D4[2*HALF], D5[2*HALF];

	karat_mult_512(D0, A, B);
	karat_mult_512(D1, A+HALF, B+HALF);
	karat_mult_512(D2, A+2*HALF, B+2*HALF);

	karat_mult_512(D3, a0a1, b0b1);
	karat_mult_512(D4, a0a2, b0b2);
	karat_mult_512(D5, a1a2, b1b2);

    for(int i=0;i<HALF;i++) {
        int j = i + HALF;
        uint64_t middle0 = D0[i] ^ D1[i] ^ D0[j];
        C[i] = D0[i];
        C[j] = D3[i] ^ middle0;
        C[j + HALF] = D4[i] ^ D2[i] ^ D3[j] ^ D1[j] ^ middle0;
        middle0 = D1[j] ^ D2[i] ^ D2[j];
        C[j + HALF*2] = D5[i] ^ D4[j] ^ D0[j] ^ D1[i] ^ middle0;
        C[i + HALF*4] = D5[j] ^ middle0;
        C[j + HALF*4] = D2[j];
    }
#undef LEN
#undef HALF
}

// 1536x1536->1536
static inline void karat_mult_1536_1536( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (24)
#define HALF (8)
    uint64_t a0a1[HALF], a0a2[HALF], b0b1[HALF], b0b2[HALF]; //, a1a2[HALF], b1b2[HALF];

    for(int i=0;i<HALF;i++) { a0a1[i] = A[i]^A[HALF+i]; }
    for(int i=0;i<HALF;i++) { a0a2[i] = A[i]^A[2*HALF+i]; }

    for(int i=0;i<HALF;i++) { b0b1[i] = B[i]^B[HALF+i]; }
    for(int i=0;i<HALF;i++) { b0b2[i] = B[i]^B[2*HALF+i]; }

    //for(int i=0;i<HALF;i++) { a1a2[i] = A[i+HALF]^A[2*HALF+i]; }
    //for(int i=0;i<HALF;i++) { b1b2[i] = B[i+HALF]^B[2*HALF+i]; }

    uint64_t D0[2*HALF], D1[2*HALF], D2[2*HALF], D3[2*HALF], D4[2*HALF]; //, D5[2*HALF];

	karat_mult_512(D0, A, B);
	karat_mult_512(D1, A+HALF, B+HALF);
	karat_mult_512(D2, A+2*HALF, B+2*HALF);

	karat_mult_512(D3, a0a1, b0b1);
	karat_mult_512(D4, a0a2, b0b2);
	//karat_mult_512(D5, a1a2, b1b2);

    for(int i=0;i<HALF;i++) {
        int j = i + HALF;
        uint64_t middle0 = D0[i] ^ D1[i] ^ D0[j];
        C[i] = D0[i];
        C[j] = D3[i] ^ middle0;
        C[j + HALF] = D4[i] ^ D2[i] ^ D3[j] ^ D1[j] ^ middle0;
        //middle0 = D1[j] ^ D2[i] ^ D2[j];
        //C[j + HALF*2] = D5[i] ^ D4[j] ^ D0[j] ^ D1[i] ^ middle0;
        //C[i + HALF*4] = D5[j] ^ middle0;
        //C[j + HALF*4] = D2[j];
    }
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

// 3072x3072->3072
static inline void karat_mult_3072_3072( uint64_t *C, const uint64_t *A, const uint64_t *B) {
#define LEN  (48)
#define HALF (LEN/2)
    uint64_t a0b1[HALF], b0a1[HALF];
    karat_mult_1536(C, A, B);
    karat_mult_1536_1536(a0b1, A, B+HALF);
    karat_mult_1536_1536(b0a1, A+HALF, B);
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

/// @brief multiply two polynomials in F2[x]/x^3072
/// @param c [out] gf2 polynomail of size 384 bytes
/// @param a [in] gf2 polynomial of size 384 bytes
/// @param b [in] gf2 polynomial of size 384 bytes
void ringmul_mul_384( uint8_t * c , const uint8_t * a , const uint8_t * b )
{
    uint64_t A[48];
    uint64_t B[48];
    uint64_t C[48];
    memcpy((uint8_t *)A,a,384);
    memcpy((uint8_t *)B,b,384);
    karat_mult_3072_3072(C,A,B);
    memcpy(c,(uint8_t *)C,384);
}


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

#if 1

// ---------------------------------------------------------------------------
// k = I_mp32768 * c  (mod x^3072, bit-level GF(2)[x], 96 x uint32_t)
// computed by DIVISION instead of multiplication.
//
// P(x) = mp32768 mod x^3072 = 1 + x^16 + x^32 + x^112 + x^128
//      = Q(x^16) with Q(y) = 1 + y + y^2 + y^7 + y^8   (same pentanomial as
//        the mp65536 case, at 16-bit instead of 32-bit granularity).
// k = I*c mod x^3072  <=>  P*k == c (mod x^3072); since p0 = 1, forward
// substitution solves it low-to-high. Per 32-bit word j:
//
//   k[j] = c[j] ^ (k[j]<<16 ^ k[j-1]>>16)   // x^16  tap (halfword-aligned)
//               ^  k[j-1]                    // x^32  tap (word-aligned)
//               ^ (k[j-3]<<16 ^ k[j-4]>>16)  // x^112 tap (halfword-aligned)
//               ^  k[j-4]                    // x^128 tap (word-aligned)
//
// The x^16 tap makes word j depend on its own low half. Collect the known
// part t (everything except k[j]<<16); then k[j] = t ^ (k[j]<<16) solves to
//   k[j] = t ^ (t<<16)
// i.e. an in-word multiply by (1+x^16)^-1 mod x^32 = (1+x^16).
//
// Cost: 6 EOR + 4 shifts per word; on ARM every shift folds into the EOR via
// the barrel shifter -> 1 LDR + 6 EOR + 1 STR per word, 96 words.
// Fixed schedule, constant time. All variants work IN PLACE (k == c).
// ---------------------------------------------------------------------------

static inline
uint32_t div_mp32768_step( uint32_t c, uint32_t k1, uint32_t k3, uint32_t k4 )
{
    uint32_t t = c ^ k1 ^ (k1>>16) ^ k4 ^ (k4>>16) ^ (k3<<16);
    return t ^ (t<<16);
}

// ----------------------- simple / readable version ------------------------
static inline
void div_mp32768_3072( uint32_t k[96] , const uint32_t c[96] )
{
    k[0] = div_mp32768_step( c[0] , 0     , 0    , 0 );
    k[1] = div_mp32768_step( c[1] , k[0]  , 0    , 0 );
    k[2] = div_mp32768_step( c[2] , k[1]  , 0    , 0 );
    k[3] = div_mp32768_step( c[3] , k[2]  , k[0] , 0 );
    for(int j = 4; j < 96; j++) {
        k[j] = div_mp32768_step( c[j] , k[j-1] , k[j-3] , k[j-4] );
    }
}

// Reinterpreting the 3072 bits as 192 halfwords, P is exactly the pentanomial
// 1 + y + y^2 + y^7 + y^8 in halfword units -> the identical recurrence as
// the mp65536/word case. Half the throughput of the u32 version; kept as an
// obviously-correct reference. Uses local copies to avoid aliasing issues.
static inline
void div_mp32768_3072_u16ref( uint32_t k[96] , const uint32_t c[96] )
{
    uint16_t h[192];
    for(int j = 0; j < 96; j++) {
        uint32_t w = c[j];
        h[2*j]   = (uint16_t)( w        & 0xffff );
        h[2*j+1] = (uint16_t)((w >> 16) & 0xffff );
    }
    for(int i = 0; i < 192; i++) {
        uint16_t v = h[i];                    // c halfword
        if( i >= 1 ) v ^= h[i-1];
        if( i >= 2 ) v ^= h[i-2];
        if( i >= 7 ) v ^= h[i-7];
        if( i >= 8 ) v ^= h[i-8];
        h[i] = v;                             // in-place: past entries are k
    }
    for(int j = 0; j < 96; j++) {
        k[j] = (uint32_t)h[2*j] | ((uint32_t)h[2*j+1] << 16);
    }
}


#elif 1

static inline
uint32_t div_mp32768_step( uint32_t c, uint32_t k1, uint32_t k3, uint32_t k4 )
{
    uint32_t t = c ^ k1 ^ (k1>>16) ^ k4 ^ (k4>>16) ^ (k3<<16);
    return t ^ (t<<16);
}

// -------------------- Cortex-M4 oriented version --------------------------
// Rolling 4-word window in registers, unrolled by 4 so the rotation is pure
// register renaming. At block top: w0..w3 = k[j-4..j-1]. Step s overwrites
// w_s (= k[j+s-4], dead after use) with lag1 = w_{(s+3)%4}, lag3 = w_{(s+1)%4},
// lag4 = w_s.
static inline
void div_mp32768_3072( uint32_t k[96] , const uint32_t c[96] )
{
    uint32_t w0, w1, w2, w3;
    w0 = div_mp32768_step( c[0] , 0  , 0  , 0 );  k[0] = w0;
    w1 = div_mp32768_step( c[1] , w0 , 0  , 0 );  k[1] = w1;
    w2 = div_mp32768_step( c[2] , w1 , 0  , 0 );  k[2] = w2;
    w3 = div_mp32768_step( c[3] , w2 , w0 , 0 );  k[3] = w3;
    for(int j = 4; j < 96; j += 4) {
        w0 = div_mp32768_step( c[j+0] , w3 , w1 , w0 );  k[j+0] = w0;
        w1 = div_mp32768_step( c[j+1] , w0 , w2 , w1 );  k[j+1] = w1;
        w2 = div_mp32768_step( c[j+2] , w1 , w3 , w2 );  k[j+2] = w2;
        w3 = div_mp32768_step( c[j+3] , w2 , w0 , w3 );  k[j+3] = w3;
    }
}

// --------------- halfword reference version (for clarity/tests) -----------


#else

// mp32768
//static const uint16_t mp32768_sp_poly[15] = {
//32768, 28672, 24592, 20512, 16432, 12352, 8272, 8192, 4192, 4096, 128, 112, 32, 16, 0
//};

// mp32768^-1 mod r3072
static const uint16_t I_mp32768[100] = {
3040, 2992, 2976, 2928, 2896, 2880, 2864, 2832, 2768, 2752, 2736, 2704, 2688, 2640, 2624, 2608, 2592, 2576, 2544, 2528, 2496, 2384, 2288, 2256, 2240, 2224, 2208, 2176, 2160, 2144, 2112, 2096, 2080, 2064, 1984, 1936, 1920, 1904, 1872, 1840, 1824, 1760, 1744, 1728, 1712, 1664, 1648, 1616, 1600, 1568, 1552, 1536, 1520, 1504, 1488, 1472, 1456, 1424, 1392, 1360, 1344, 1328, 1280, 1264, 1248, 1200, 1152, 1136, 1104, 1072, 992, 976, 944, 928, 912, 816, 800, 720, 704, 688, 624, 608, 560, 544, 480, 416, 400, 368, 320, 304, 288, 272, 240, 192, 128, 96, 64, 48, 16, 0
};


static inline
void div_mp32768_3072( uint32_t k[96] , const uint32_t pc_mix[96] )
{
#define U32LEN_K  (96)
#define POLY_NAME I_mp32768
    // process the constant (last) term
    for(int i=0;i<U32LEN_K;i++){ k[i] = pc_mix[i]; }
    for(int i = 0; i < ((sizeof(POLY_NAME)/sizeof(uint16_t))-1);i++){ // omit the constant (last) term
        uint16_t shift = POLY_NAME[i]&0x1f; // mod 32
        uint16_t offset = POLY_NAME[i]>>5;
        if( 0 == shift ){
            for(int j=offset;j<U32LEN_K;j++){
                k[j] ^= pc_mix[j-offset];
            }
        }else{
            uint32_t rem = 0;
            for(int j=offset;j<U32LEN_K;j++){
                k[j] ^= (pc_mix[j-offset]<<shift) ^ rem;
                rem = pc_mix[j-offset]>>(32-shift);
            }
        }
    }
#undef POLY_NAME
#undef U32LEN_K
}

#endif


#if 0

//
// madd_mp32768_product_scanning
//
// Product-scanning version of
//     tmp[0..1119] ^= mp32768 * k[0..95]     (GF(2)[x], Cortex-M4)
// where mp32768 has two kinds of sparse terms:
//   u32-aligned word offsets  sr5 = {0,1,4,128,131,256,386,641,896,1024}
//     -> tmp[o+j]  ^= k[j]                       , j = 0..95
//   u16-aligned terms sr4 = {1,7,517,1027,1537} (half-word units, all odd),
//   i.e. word offsets w = h>>1 in {0,3,258,513,768} with a 16-bit shift
//     -> tmp[w+j]  ^= (k[j]<<16) ^ (k[j-1]>>16)  , j = 0..96 (k[-1]=k[96]=0)
//
// Per-destination-word contributor map (from the python analysis):
//
//      0..   0   u32 {0}         u16 {0}
//      1..   2   u32 {0,1}       u16 {0}
//      3..   3   u32 {0,1}       u16 {0,3}
//      4..  95   u32 {0,1,4}     u16 {0,3}      <- 5-term steady head
//     96..  96   u32 {1,4}       u16 {0,3}
//     97..  99   u32 {4}         u16 {3}
//    100.. 127   (empty)
//    128.. 130   u32 {128}
//    131.. 223   u32 {128,131}                  <- self-shift-3 pair
//    224.. 226   u32 {131}
//    227.. 255   (empty)
//    256.. 257   u32 {256}
//    258.. 351   u32 {256}       u16 {258}      <- mixed 1+1 steady
//    352.. 354                   u16 {258}
//    355.. 385   (empty)
//    386.. 481   u32 {386}                      <- isolated u32 block
//    482.. 512   (empty)
//    513.. 609                   u16 {513}      <- isolated u16 stream
//    610.. 640   (empty)
//    641.. 736   u32 {641}
//    737.. 767   (empty)
//    768.. 864                   u16 {768}
//    865.. 895   (empty)
//    896.. 991   u32 {896}
//    992..1023   (empty)
//   1024..1119   u32 {1024}
//
// Empty gaps (244 words total) are never touched.  Every touched dest word
// gets exactly one read-modify-write.
//
// u16 streams use the identity  (a^b)>>16 = (a>>16)^(b>>16), and on M4 the
// barrel shifter is free in EOR operands (eor rD,rA,rB,lsl #16 = 1 cycle),
// so folding the 16-bit shift into the accumulation costs no extra cycles.

#include <stdint.h>

// ---------------------------------------------------------------------------
// helper: dest[i] ^= s[i], unrolled by 5 (isolated u32 blocks; 96 = 19*5 + 1)
// ---------------------------------------------------------------------------
static inline
void xor_acc1_u5(uint32_t *restrict d, const uint32_t *s, unsigned n)
{
    unsigned i = 0;
    for (; i + 5 <= n; i += 5) {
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
// helper: isolated u16 stream over n source words (touches n+1 dest words)
//   d[0]   ^= s[0]<<16
//   d[j]   ^= (s[j]<<16) ^ (s[j-1]>>16)   j = 1..n-1   (steady: 95 = 19*5)
//   d[n]   ^= s[n-1]>>16
// strategy: carry `prev` across iterations -> 1 source load per dest word;
// shifts fold into the EORs for free on M4.
// ---------------------------------------------------------------------------
static inline
void xor_acc16_u5(uint32_t *restrict d, const uint32_t *s, int n)
{
    uint32_t prev = s[0];
    d[0] ^= prev << 16;
    int j = 1;
    for (; j + 5 <= n; j += 5) {
        uint32_t a0 = s[j], a1 = s[j+1], a2 = s[j+2], a3 = s[j+3], a4 = s[j+4];
        uint32_t d0 = d[j], d1 = d[j+1], d2 = d[j+2], d3 = d[j+3], d4 = d[j+4];
        d[j]   = d0 ^ (a0 << 16) ^ (prev >> 16);
        d[j+1] = d1 ^ (a1 << 16) ^ (a0 >> 16);
        d[j+2] = d2 ^ (a2 << 16) ^ (a1 >> 16);
        d[j+3] = d3 ^ (a3 << 16) ^ (a2 >> 16);
        d[j+4] = d4 ^ (a4 << 16) ^ (a3 >> 16);
        prev = a4;
    }
    {   // counted remainder loop (formulated this way to avoid a GCC
        // -Waggressive-loop-optimizations false positive after constprop)
        int r = n - j;
        for (int t = 0; t < r; t++) {
            uint32_t c = s[j + t];
            d[j + t] ^= (c << 16) ^ (prev >> 16);
            prev = c;
        }
    }
    d[n] ^= prev >> 16;
}

// ---------------------------------------------------------------------------
// helper: dest[i] ^= s[i] ^ s[i+3]  (self-shift-3 u32 pair, region 131..223)
// requires n >= 3; reads s[0..n+2].
// ping-pong window of width 3, main step 6: a/b register sets alternate as
// the trailing values, every source word loaded exactly once, no moves.
// n = 93 at the call site: 15 main iterations + one trailing 3-block.
// ---------------------------------------------------------------------------
static inline
void xor_self_s3(uint32_t *restrict d, const uint32_t *s, unsigned n)
{
    uint32_t a0 = s[0], a1 = s[1], a2 = s[2];
    unsigned i = 0;
    for (; i + 6 <= n; i += 6) {
        uint32_t b0 = s[i+3], b1 = s[i+4], b2 = s[i+5];
        {
            uint32_t d0 = d[i], d1 = d[i+1], d2 = d[i+2];
            d[i]   = d0 ^ a0 ^ b0;
            d[i+1] = d1 ^ a1 ^ b1;
            d[i+2] = d2 ^ a2 ^ b2;
        }
        a0 = s[i+6]; a1 = s[i+7]; a2 = s[i+8];        // <= s[n+2]: in bounds
        {
            uint32_t d0 = d[i+3], d1 = d[i+4], d2 = d[i+5];
            d[i+3] = d0 ^ b0 ^ a0;
            d[i+4] = d1 ^ b1 ^ a1;
            d[i+5] = d2 ^ b2 ^ a2;
        }
    }
    if (i + 3 <= n) {                                 // trailing half-block
        uint32_t b0 = s[i+3], b1 = s[i+4], b2 = s[i+5];
        uint32_t d0 = d[i],   d1 = d[i+1], d2 = d[i+2];
        d[i]   = d0 ^ a0 ^ b0;
        d[i+1] = d1 ^ a1 ^ b1;
        d[i+2] = d2 ^ a2 ^ b2;
        i += 3;
    }
    for (; i < n; i++) d[i] ^= s[i] ^ s[i+3];
}

// ---------------------------------------------------------------------------
// product-scanning madd, specialized for mp32768
// ---------------------------------------------------------------------------
static inline
void madd_k_mp32768(uint32_t tmp[(512+48)*2], const uint32_t k[96])
{
    // =======================================================================
    // Region 0..99 : the 5-term head, u32 {0,1,4} + u16 {0,3}
    //
    // steady formula (d = 4..95, all indices in range):
    //   A_d   = k[d] ^ k[d-1] ^ k[d-4]        (u32 part)
    //   U_d   = k[d] ^ k[d-3]                 (unshifted u16 stream sum)
    //   tmp[d] ^= A_d ^ (U_d << 16) ^ (U_{d-1} >> 16)
    // identity:  A_d = k[d] ^ U_{d-1}   (since U_{d-1} = k[d-1]^k[d-4]),
    // and U_{d-1} is last iteration's U -> carry it in `up`.
    // window w0..w2 = k[d-3..d-1] supplies k[d-3]; 1 new load per word;
    // unroll 3 = window depth, so all renaming is static.
    // per word: 1 ldr(src) + 4 eor (2 with free shift) + dest ldr/eor/str.
    // =======================================================================

    // ramp-up d = 0..3 (offsets activate one by one; u16 j=0 has no prev)
    tmp[0] ^= k[0] ^ (k[0] << 16);
    tmp[1] ^= k[1] ^ k[0] ^ (k[1] << 16) ^ (k[0] >> 16);
    tmp[2] ^= k[2] ^ k[1] ^ (k[2] << 16) ^ (k[1] >> 16);
    tmp[3] ^= k[3] ^ k[2] ^ (k[3] << 16) ^ (k[2] >> 16) ^ (k[0] << 16); // + u16 w=3, j=0

    {   // steady d = 4..93  (90 = 30*3)
        uint32_t w0 = k[1], w1 = k[2], w2 = k[3];     // k[d-3..d-1] for d=4
        uint32_t up = k[3] ^ k[0];                    // U_3
        for (int d = 4; d < 94; d += 3) {
            uint32_t n, u;
            n = k[d];   u = n ^ w0; tmp[d]   ^= (n ^ up) ^ (u << 16) ^ (up >> 16); w0 = n; up = u;
            n = k[d+1]; u = n ^ w1; tmp[d+1] ^= (n ^ up) ^ (u << 16) ^ (up >> 16); w1 = n; up = u;
            n = k[d+2]; u = n ^ w2; tmp[d+2] ^= (n ^ up) ^ (u << 16) ^ (up >> 16); w2 = n; up = u;
        }
    }

    // ramp-down d = 94..99 (k[96]=0 from d=96 on; offsets retire one by one).
    // (a^b)>>16 == (a>>16)^(b>>16) is used to share shifts.
    tmp[94] ^= k[94] ^ k[93] ^ k[90] ^ ((k[94] ^ k[91]) << 16) ^ ((k[93] ^ k[90]) >> 16);
    tmp[95] ^= k[95] ^ k[94] ^ k[91] ^ ((k[95] ^ k[92]) << 16) ^ ((k[94] ^ k[91]) >> 16);
    tmp[96] ^= k[95] ^ k[92]         ^ ( k[93]          << 16) ^ ((k[95] ^ k[92]) >> 16);
    tmp[97] ^= k[93] ^ (k[94] << 16) ^ (k[93] >> 16);
    tmp[98] ^= k[94] ^ (k[95] << 16) ^ (k[94] >> 16);
    tmp[99] ^= k[95] ^                 (k[95] >> 16);

    // ---- 100..127 : empty, untouched ----

    // =======================================================================
    // Region 128..226 : pure u32 pair {128,131}
    // steady part 131..223 is tmp[131+i] ^= k[i] ^ k[i+3]  (i = 0..92),
    // i.e. a self-shift-3 single stream -> ping-pong window helper.
    // 3-word ramps on both sides are fully specialized scalars.
    // =======================================================================
    tmp[128] ^= k[0];
    tmp[129] ^= k[1];
    tmp[130] ^= k[2];
    xor_self_s3(tmp + 131, k, 93);
    tmp[224] ^= k[93];
    tmp[225] ^= k[94];
    tmp[226] ^= k[95];

    // ---- 227..255 : empty, untouched ----

    // =======================================================================
    // Region 256..354 : mixed u32 {256} + u16 {258}
    //
    // steady formula (d = 260..351, j = d-256 = 4..95):
    //   tmp[d] ^= k[j] ^ (k[j-2] << 16) ^ (k[j-3] >> 16)
    // window w0..w2 = k[j-3..j-1] (contiguous depth 3; w slot j-1 is only
    // carried for sliding), 1 new load per word, unroll 3 for static renaming.
    // per word: 1 ldr(src) + 3 eor (2 with free shift) + dest ldr/eor/str.
    // =======================================================================
    tmp[256] ^= k[0];
    tmp[257] ^= k[1];
    tmp[258] ^= k[2] ^ (k[0] << 16);                     // u16 j=0: no prev half
    tmp[259] ^= k[3] ^ (k[1] << 16) ^ (k[0] >> 16);

    {   // steady d = 260..349  (90 = 30*3)
        uint32_t w0 = k[1], w1 = k[2], w2 = k[3];        // k[j-3..j-1] for j=4
        for (int d = 260; d < 350; d += 3) {
            uint32_t n;
            n = k[d-256]; tmp[d]   ^= n ^ (w1 << 16) ^ (w0 >> 16); w0 = n;
            n = k[d-255]; tmp[d+1] ^= n ^ (w2 << 16) ^ (w1 >> 16); w1 = n;
            n = k[d-254]; tmp[d+2] ^= n ^ (w0 << 16) ^ (w2 >> 16); w2 = n;
        }
    }
    tmp[350] ^= k[94] ^ (k[92] << 16) ^ (k[91] >> 16);   // j = 94, 95
    tmp[351] ^= k[95] ^ (k[93] << 16) ^ (k[92] >> 16);
    tmp[352] ^=          (k[94] << 16) ^ (k[93] >> 16);  // u16-only tail, j16 = 94..96
    tmp[353] ^=          (k[95] << 16) ^ (k[94] >> 16);
    tmp[354] ^=                          (k[95] >> 16);

    // ---- 355..385 : empty, untouched ----

    // =======================================================================
    // Isolated blocks: no overlaps anywhere (gaps of 28..32 empty words
    // between them), so product scanning == source scanning here; just use
    // the unrolled single-stream helpers.
    //   u32 blocks (96 words) : offsets 386, 641, 896, 1024
    //   u16 streams (97 words): word offsets 513, 768
    // =======================================================================
    xor_acc1_u5 (tmp +  386, k, 96);
    xor_acc16_u5(tmp +  513, k, 96);
    xor_acc1_u5 (tmp +  641, k, 96);
    xor_acc16_u5(tmp +  768, k, 96);
    xor_acc1_u5 (tmp +  896, k, 96);
    xor_acc1_u5 (tmp + 1024, k, 96);
}


#else


// mp32768
//static const uint16_t mp32768_sp_poly[15] = {
//32768, 28672, 24592, 20512, 16432, 12352, 8272, 8192, 4192, 4096, 128, 112, 32, 16, 0
//};

static const uint16_t mp32768_sr5[10] = {1024, 896, 641, 386, 256, 131, 128, 4, 1, 0};

static const uint16_t mp32768_sr4[5] = {1537, 1027, 517, 7, 1};

static inline
void madd_k_mp32768( uint32_t tmp[(512+48)*2] , const uint32_t k[96] )
{
    // processing: k * mp32768
#define U32LEN_K  (96)
#define POLY_NAME mp32768_sr5
    for(unsigned i=0;i<(sizeof(POLY_NAME)/sizeof(uint16_t));i++){
        uint16_t offset = POLY_NAME[i];
        for(int j=0;j<U32LEN_K;j++){ tmp[offset+j] ^= k[j]; }
    }
#undef POLY_NAME
#define POLY_NAME mp32768_sr4
    for(unsigned i=0;i<(sizeof(POLY_NAME)/sizeof(uint16_t));i++){
        uint16_t offset = POLY_NAME[i]>>1;
        uint32_t rem = 0;
        for(int j=0;j<U32LEN_K;j++){
            tmp[offset+j] ^= (k[j]<<16) ^ rem;
            rem = k[j]>>(16);
        }
        tmp[offset+U32LEN_K] ^= rem;
    }
#undef POLY_NAME
#undef U32LEN_K
}

#endif


/// @brief reverse CRT map from ( F2[x]/mp32768 , F2[x]/x^3072 ) to F2[x]/mp32768 * x^3072
/// @param c [out] gf2 polynomail of size 4480 bytes
/// @param r_fft [in] gf2 polynomial of size 4096 bytes, which is a ring element in F2[x]/mp32768
/// @param r_3072 [in] gf2 polynomial of size 384 bytes, which is a ring element in F2[x]/x^3072
void icrt_rmp32768_r3072( uint8_t * c , const uint64_t * _r_fft , const uint8_t * r_3072 )
{
    const uint32_t * r_fft = (const uint32_t *)_r_fft;
    uint32_t pc_mp32768[(512+48)*2]; memcpy( (uint8_t *)pc_mp32768 , r_fft , 512*8 );
    uint32_t pc_mix[48*2];      memcpy( (uint8_t *)pc_mix , r_3072 , 48*8 );
    for(int i=0;i<48*2;i++){ pc_mix[i] ^= pc_mp32768[i]; }

    uint32_t k[48*2];
    div_mp32768_3072( k , pc_mix );

    memset( pc_mp32768 + 512*2 , 0 , 48*2*sizeof(uint32_t) );
    madd_k_mp32768( pc_mp32768 , k );

    memcpy( c , (uint8_t *)pc_mp32768 , (512+48)*8 );
}


////////////////////////////////////


#if 1


static inline
void div_mp65536_8192( uint32_t k[256] , const uint32_t c[256] )
//void div_mp65536_8192( uint32_t k[256] , const uint32_t c[256] )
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

#if 0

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
    for (; i + 3 <= n; i += 3) {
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
    for (; i + 3 <= n; i += 3) {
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

#elif 0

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
    for (; i + 5 <= n; i += 5) {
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
    for (; i + 10 <= n; i += 10) {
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
    for (; i + 12 <= n; i += 12) {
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
    if (i + 6 <= n) {   // trailing half-block, old window = a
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
    for(unsigned i=0;i<(sizeof(POLY_NAME)/sizeof(uint16_t));i++){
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
void icrt_rmp65536_r8192( uint8_t * c , const uint64_t * _r_fft , const uint8_t * r_8192 )
{
    const uint32_t * r_fft = (const uint32_t*) _r_fft;
    uint32_t pc_mp65536[(1024+128)*2]; memcpy( (uint8_t *)pc_mp65536 , r_fft , 8192 );
    uint32_t pc_mix[128*2];      memcpy( (uint8_t *)pc_mix , r_8192 , 1024 );
    for(int i=0;i<128*2;i++){ pc_mix[i] ^= pc_mp65536[i]; }

    uint32_t k[128*2];
    div_mp65536_8192( k , pc_mix );

    memset( pc_mp65536 + 1024*2 , 0 , 128*2*sizeof(uint32_t) );
    madd_k_mp65536( pc_mp65536 , k );

    memcpy( c , (uint8_t *)pc_mp65536 , (1024+128)*8 );
}






