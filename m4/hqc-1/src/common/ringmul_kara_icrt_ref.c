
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


/////////////////////////////////////////////////////

#define _USE_BATCH_16_   1

#if _USE_BATCH_16_ == 1

#if 0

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


#if 1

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
    const unsigned full = n - n % 6;
    for (; i < full; i += 6) {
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
    if (n - i >= 3) {                                 // trailing half-block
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
    for(int i=0;i<(sizeof(POLY_NAME)/sizeof(uint16_t));i++){
        uint16_t offset = POLY_NAME[i];
        for(int j=0;j<U32LEN_K;j++){ tmp[offset+j] ^= k[j]; }
    }
#undef POLY_NAME
#define POLY_NAME mp32768_sr4
    for(int i=0;i<(sizeof(POLY_NAME)/sizeof(uint16_t));i++){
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
void icrt_rmp32768_r3072( uint8_t * c , const uint32_t * r_fft , const uint8_t * r_3072 )
{
    uint32_t pc_mp32768[(512+48)*2]; memcpy( (uint8_t *)pc_mp32768 , r_fft , 512*8 );
    uint32_t pc_mix[48*2];      memcpy( (uint8_t *)pc_mix , r_3072 , 48*8 );
    for(int i=0;i<48*2;i++){ pc_mix[i] ^= pc_mp32768[i]; }

    uint32_t k[48*2];
    div_mp32768_3072( k , pc_mix );

    memset( pc_mp32768 + 512*2 , 0 , 48*2*sizeof(uint32_t) );
    madd_k_mp32768( pc_mp32768 , k );

    memcpy( c , (uint8_t *)pc_mp32768 , (512+48)*8 );
}


#else


// mp32768^-1 mod r3072
static const uint16_t I_mp32768[52] = {
3040, 2912, 2752, 2688, 2656, 2624, 2592, 2560, 2528, 2496, 2464, 2304, 2208, 2176, 2144, 2048, 1920, 1888, 1728, 1696, 1632, 1600, 1536, 1376, 1344, 1312, 1280, 1248, 1152, 1088, 1024, 960, 864, 800, 768, 672, 640, 576, 544, 512, 480, 384, 320, 288, 256, 192, 160, 128, 96, 64, 32, 0
};

static inline
void mul_I_mp32768_3072( uint32_t k[96] , const uint32_t *pc_mix )
{
#define U32LEN_K  (96)
#define POLY_NAME I_mp32768
    // process the constant (last) term
    for(int i=0;i<U32LEN_K;i++){ k[i] = pc_mix[i]; }
    for(int i = 0; i < ((sizeof(POLY_NAME)/sizeof(uint16_t))-1);i++){ // omit the constant (last) term
        //uint16_t shift = POLY_NAME[i]&0x1f; // mod 32
        uint16_t offset = POLY_NAME[i]>>5;
        //if( 0 == shift ){
            for(int j=offset;j<U32LEN_K;j++){
                k[j] ^= pc_mix[j-offset];
            }
        //}else{
        //    uint32_t rem = 0;
        //    for(int j=offset;j<U32LEN_K;j++){
        //        k[j] ^= (pc_mix[j-offset]<<shift) ^ rem;
        //        rem = pc_mix[j-offset]>>(32-shift);
        //    }
        //}
    }
#undef POLY_NAME
#undef U32LEN_K
}

// mp32768
static const uint16_t mp32768_sp_poly[47] = {
32768, 28672, 26624, 25600, 25088, 24832, 24704, 24640, 24608, 24576, 20512, 18464, 17440, 16928, 16672, 16544, 16480, 16448, 16416, 16384, 12352, 12288, 10304, 10240, 9280, 9216, 8768, 8704, 8512, 8448, 8384, 8288, 8224, 8192, 4192, 4128, 2144, 2080, 1120, 1056, 608, 544, 352, 288, 224, 32, 0
};

static inline
void madd_k_mp32768( uint32_t tmp[(512+48)*2] , const uint32_t k[96] )
{
    // processing: k * mp32768
#define U32LEN_K  (96)
#define POLY_NAME mp32768_sp_poly
    for(int i=0;i<(sizeof(POLY_NAME)/sizeof(uint16_t));i++){
        //uint16_t shift = POLY_NAME[i]&0x1f; // mod 32
        uint16_t offset = POLY_NAME[i]>>5;
        //if( 0 == shift ){
            for(int j=0;j<U32LEN_K;j++){
                tmp[offset+j] ^= k[j];
            }
        //}else{
        //    uint32_t rem = 0;
        //    for(int j=0;j<U32LEN_K;j++){
        //        tmp[offset+j] ^= (k[j]<<shift) ^ rem;
        //        rem = k[j]>>(32-shift);
        //    }
        //    tmp[offset+U32LEN_K] ^= rem;
        //}
    }
#undef POLY_NAME
#undef U32LEN_K
}


/// @brief reverse CRT map from ( F2[x]/mp32768 , F2[x]/x^3072 ) to F2[x]/mp32768 * x^3072
/// @param c [out] gf2 polynomail of size 4480 bytes
/// @param r_fft [in] gf2 polynomial of size 4096 bytes, which is a ring element in F2[x]/mp32768
/// @param r_3072 [in] gf2 polynomial of size 384 bytes, which is a ring element in F2[x]/x^3072
void icrt_rmp32768_r3072( uint8_t * c , const uint32_t * r_fft , const uint8_t * r_3072 )
{
    uint32_t pc_mp32768[(512+48)*2]; memcpy( (uint8_t *)pc_mp32768 , r_fft , 512*8 );
    uint32_t pc_mix[48*2];      memcpy( (uint8_t *)pc_mix , r_3072 , 48*8 );
    for(int i=0;i<48*2;i++){ pc_mix[i] ^= pc_mp32768[i]; }

    uint32_t k[48*2];
    mul_I_mp32768_3072( k , pc_mix );

    memset( pc_mp32768 + 512*2 , 0 , 48*2*sizeof(uint32_t) );
    madd_k_mp32768( pc_mp32768 , k );

    memcpy( c , (uint8_t *)pc_mp32768 , (512+48)*8 );
}

#endif
