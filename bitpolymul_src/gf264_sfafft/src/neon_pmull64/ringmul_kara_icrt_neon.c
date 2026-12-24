
#include "stdint.h"
#include "string.h"

#include "ringmul.h"

#include <arm_neon.h>




static inline void _mull_64( uint64_t * c0 , uint64_t * c1 , uint64_t a , uint64_t b )
{
    // poly128_t	vmull_p64	(poly64_t a, poly64_t b)
    //uint64x2_t cc = vreinterpretq_u64_p128(vmull_p64(vcreate_p64(a),vcreate_p64(b)));
    uint64x2_t cc = vreinterpretq_u64_p128(vmull_p64((poly64_t)(a),(poly64_t)(b)));
    c0[0] = vgetq_lane_u64(cc, 0);;
    c1[0] = vgetq_lane_u64(cc, 1);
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





// mp32768^-1 mod r3072
static const uint64_t I_mp32768[48] = {
0x10000000101, 0x10101010000, 0x1010100010000, 0x10100000000, 0x101010000000001, 0x100000100000100, 0x1000100010000, 0x10100000100,
0x101010100, 0x1000001000000, 0x1010101010100, 0x101000101000100, 0x100010000010100, 0x100010101010101, 0x10101000001, 0x10000000100,
0x1000000, 0x1000000, 0x101000000010001, 0x101010000000101, 0x101010000, 0x100000100010001, 0x100010101000001, 0x10001000001,
0x100000001010101, 0x101010001000000, 0x1000000000001, 0x101010100000001, 0x101000101000001, 0x10100010001, 0x1010101000000, 0x1010101010001,
0x100000100000001, 0x100010100, 0x100000000010001, 0x100010100, 0x101010101010101, 0x10100010001, 0x10100010001, 0x1000001010001,
0x1010000000101, 0x1000000, 0x101010101000101, 0x101000001000101, 0x100000101010000, 0x100010000010001, 0x101000101000000, 0x1010001000100
};

// mp32768
static const uint16_t mp32768_sp_poly[35] = {  
32768, 6144, 5120, 4352, 4160, 4112, 4104, 3072, 2304, 2112, 2048, 1536, 1152, 1056, 1040, 1024, 768, 576, 528, 384, 288, 272, 256, 192, 144, 128, 96, 80, 64, 48, 32, 24, 16, 8, 0
};


static inline
void madd_k_mp32768_1( uint64_t tmp[512+48] , const uint64_t * k )
{
    // processing: k * mp32768
#define U64LEN_K  (sizeof(I_mp32768)/sizeof(uint64_t))
    for(int i=0;i<(sizeof(mp32768_sp_poly)/sizeof(uint16_t));i++){
        uint16_t shift = mp32768_sp_poly[i]&0x3f; // mod 64
        uint16_t offset = mp32768_sp_poly[i]>>6;
        if( 0 == shift ){
            for(int j=0;j<U64LEN_K;j++){
                tmp[offset+j] ^= k[j];
            }
        }else{
            uint64_t rem = 0;
            for(int j=0;j<U64LEN_K;j++){
                tmp[offset+j] ^= (k[j]<<shift) ^ rem;
                rem = k[j]>>(64-shift);
            }
            tmp[offset+U64LEN_K] ^= rem;
        }
    }
#undef U64LEN_K
}

static inline poly128_t clmul64(uint64_t a, uint64_t b){ return vmull_p64((poly64_t)a,(poly64_t)b); }

// tmp ^= k * mp32768  (GF(2)).  35 terms -> 22 word-groups. PMULL_THRESHOLD=2
static inline void madd_k_mp32768(uint64_t tmp[512+48], const uint64_t *k)
{
#define U64LEN_K  (sizeof(I_mp32768)/sizeof(uint64_t))
    const int n = U64LEN_K;

    { const poly64_t c=(poly64_t)0x0001000101010101ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[0+j]^=vgetq_lane_u64(v,0); tmp[0+j+1]^=vgetq_lane_u64(v,1); } }  // off 0, shifts [0, 8, 16, 24, 32, 48]  PMULL

    { const poly64_t c=(poly64_t)0x0000000100010001ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[1+j]^=vgetq_lane_u64(v,0); tmp[1+j+1]^=vgetq_lane_u64(v,1); } }  // off 1, shifts [0, 16, 32]  PMULL

    { const poly64_t c=(poly64_t)0x0000000000010001ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[2+j]^=vgetq_lane_u64(v,0); tmp[2+j+1]^=vgetq_lane_u64(v,1); } }  // off 2, shifts [0, 16]  PMULL

    for (int j=0;j<n;j++) tmp[3+j] ^= k[j];  // off 3, shifts [0]

    { const poly64_t c=(poly64_t)0x0000000100010001ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[4+j]^=vgetq_lane_u64(v,0); tmp[4+j+1]^=vgetq_lane_u64(v,1); } }  // off 4, shifts [0, 16, 32]  PMULL

    for (int j=0;j<n;j++) tmp[6+j] ^= k[j];  // off 6, shifts [0]

    { uint64_t r=0; for (int j=0;j<n;j++){ tmp[8+j]^=(k[j]<<16)^r; r=k[j]>>48; } tmp[8+n]^=r; }  // off 8, shifts [16]

    for (int j=0;j<n;j++) tmp[9+j] ^= k[j];  // off 9, shifts [0]

    for (int j=0;j<n;j++) tmp[12+j] ^= k[j];  // off 12, shifts [0]

    { const poly64_t c=(poly64_t)0x0000000100010001ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[16+j]^=vgetq_lane_u64(v,0); tmp[16+j+1]^=vgetq_lane_u64(v,1); } }  // off 16, shifts [0, 16, 32]  PMULL

    for (int j=0;j<n;j++) tmp[18+j] ^= k[j];  // off 18, shifts [0]

    for (int j=0;j<n;j++) tmp[24+j] ^= k[j];  // off 24, shifts [0]

    for (int j=0;j<n;j++) tmp[32+j] ^= k[j];  // off 32, shifts [0]

    for (int j=0;j<n;j++) tmp[33+j] ^= k[j];  // off 33, shifts [0]

    for (int j=0;j<n;j++) tmp[36+j] ^= k[j];  // off 36, shifts [0]

    for (int j=0;j<n;j++) tmp[48+j] ^= k[j];  // off 48, shifts [0]

    { const poly64_t c=(poly64_t)0x0000000000010100ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[64+j]^=vgetq_lane_u64(v,0); tmp[64+j+1]^=vgetq_lane_u64(v,1); } }  // off 64, shifts [8, 16]  PMULL

    for (int j=0;j<n;j++) tmp[65+j] ^= k[j];  // off 65, shifts [0]

    for (int j=0;j<n;j++) tmp[68+j] ^= k[j];  // off 68, shifts [0]

    for (int j=0;j<n;j++) tmp[80+j] ^= k[j];  // off 80, shifts [0]

    for (int j=0;j<n;j++) tmp[96+j] ^= k[j];  // off 96, shifts [0]

    for (int j=0;j<n;j++) tmp[512+j] ^= k[j];  // off 512, shifts [0]
#undef U64LEN_K
}

/// @brief reverse CRT map from ( F2[x]/mp32768 , F2[x]/x^3072 ) to F2[x]/mp32768 * x^3072
/// @param c [out] gf2 polynomail of size 4480 bytes
/// @param r_fft [in] gf2 polynomial of size 4096 bytes, which is a ring element in F2[x]/mp32768
/// @param r_3072 [in] gf2 polynomial of size 384 bytes, which is a ring element in F2[x]/x^3072
void icrt_rmp32768_r3072( uint8_t * c , const uint64_t * r_fft , const uint8_t * r_3072 )
{
    uint64_t pc_mp32768[512+48]; memcpy( (uint8_t *)pc_mp32768 , r_fft , 512*8 );
    uint64_t pc_mix[48];      memcpy( (uint8_t *)pc_mix , r_3072 , 48*8 );
    for(int i=0;i<48;i++){ pc_mix[i] ^= pc_mp32768[i]; }

    uint64_t k[48];
    karat_mult_3072_3072( k , pc_mix , I_mp32768 );

    memset( pc_mp32768 + 512 , 0 , 48*sizeof(uint64_t) );
    madd_k_mp32768( pc_mp32768 , k );

    memcpy( c , (uint8_t *)pc_mp32768 , (512+48)*8 );
}




// mp65536^-1 mod r8192
static const uint64_t I_mp65536[128] = {
0x1010000010101, 0x101000100, 0x10101010101, 0x1010000010001, 0x101010100000100, 0x100000101010101, 0x101000101000101, 0x101000101,
0x101010001010100, 0x100010000010100, 0x100010001000100, 0x100010100000100, 0x1000101000000, 0x1000100000000, 0x1000101010100, 0x1010100010001,
0x100000101000001, 0x101000000010000, 0x1000100000000, 0x1010101000101, 0x1010000010100, 0x1010100010101, 0x101010100010100, 0x10101,
0x100000101000100, 0x101000000000001, 0x100000100, 0x101000001010100, 0x101000001000101, 0x101000000010101, 0x100000001000001, 0x10000010001,
0x100010001010000, 0x101010100000000, 0x100010001000101, 0x10000000101, 0x101010000, 0x101000001000101, 0x10000, 0x1010001000000,
0x1010100, 0x1000001000101, 0x1010100010001, 0x1010000000001, 0x101010100, 0x101010100000001, 0x1010001010101, 0x100,
0x1010001010000, 0x100010000010000, 0x10100010000, 0x10100010001, 0x100010100000001, 0x1010001000101, 0x101000001000000, 0x10001010000,
0x1000101000100, 0x10001000101, 0x1010101010101, 0x10100010100, 0x101010100010101, 0x100000001000100, 0x100000100010001, 0x100010101000100,
0x1000001010100, 0x1000001010001, 0x100000000000101, 0x101010000000000, 0x101010000000000, 0x10001000000, 0x101010101000100, 0x101000100010001,
0x10001010001, 0x101000101010001, 0x101010001010001, 0x100010101010000, 0x1010100010100, 0x100010000000001, 0x101010100, 0x1000100000000,
0x10000010100, 0x100010100000000, 0x1010101000100, 0x1010100000101, 0x100010001, 0x101010101000001, 0x1010100010001, 0x101000100000101,
0x1000001010100, 0x10000, 0x1010001000101, 0x101000100010000, 0x100000100, 0x1010000010100, 0x101000101000001, 0x1010101000100,
0x100010000000101, 0x100000100010101, 0x101000100010100, 0x100000101000100, 0x100010101010100, 0x101010000000100, 0x1000100000000, 0x100010101000100,
0x1000000010100, 0x1010001010100, 0x1010100000100, 0x10101000000, 0x100010101010101, 0x101000000010000, 0x1000100000100, 0x100010000010000,
0x101010100000001, 0x1000000000100, 0x1000000010100, 0x100, 0x100010001010100, 0x1010001000000, 0x101010100000100, 0x10100000001,
0x100010001000000, 0x0, 0x1000001000100, 0x10001010100, 0x100010101, 0x10101010000, 0x1, 0x1000000010001
};


static const uint32_t mp65536_sp_poly[29] = {    
65536, 32768, 12288, 9216, 8704, 8448, 8320, 8256, 8224, 8200, 8192, 6144, 4128, 4104, 2064, 2048, 1056, 544, 288, 256, 160, 128, 96, 64, 40, 32, 24, 8, 0
};


// mp65536
static inline
void madd_k_mp65536_1( uint64_t tmp[1024+128] , const uint64_t * k )
{
    // processing: k * mp65536
#define U64LEN_K  (sizeof(I_mp65536)/sizeof(uint64_t))
    for(int i=0;i<(sizeof(mp65536_sp_poly)/sizeof(uint32_t));i++){
        uint16_t shift = mp65536_sp_poly[i]&0x3f; // mod 64
        uint16_t offset = mp65536_sp_poly[i]>>6;
        if( 0 == shift ){
            for(int j=0;j<U64LEN_K;j++){
                tmp[offset+j] ^= k[j];
            }
        }else{
            uint64_t rem = 0;
            for(int j=0;j<U64LEN_K;j++){
                tmp[offset+j] ^= (k[j]<<shift) ^ rem;
                rem = k[j]>>(64-shift);
            }
            tmp[offset+U64LEN_K] ^= rem;
        }
    }
#undef U64LEN_K
}

// tmp ^= k * mp65536  (GF(2)).  29 terms -> 18 word-groups. PMULL_THRESHOLD=2
static inline void madd_k_mp65536(uint64_t tmp[1024+128], const uint64_t *k)
{
#define U64LEN_K  (sizeof(I_mp65536)/sizeof(uint64_t))
    const int n = U64LEN_K;

    { const poly64_t c=(poly64_t)0x0000010101000101ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[0+j]^=vgetq_lane_u64(v,0); tmp[0+j+1]^=vgetq_lane_u64(v,1); } }  // off 0, shifts [0, 8, 24, 32, 40]  PMULL

    { const poly64_t c=(poly64_t)0x0000000100000001ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[1+j]^=vgetq_lane_u64(v,0); tmp[1+j+1]^=vgetq_lane_u64(v,1); } }  // off 1, shifts [0, 32]  PMULL

    { const poly64_t c=(poly64_t)0x0000000100000001ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[2+j]^=vgetq_lane_u64(v,0); tmp[2+j+1]^=vgetq_lane_u64(v,1); } }  // off 2, shifts [0, 32]  PMULL

    { const poly64_t c=(poly64_t)0x0000000100000001ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[4+j]^=vgetq_lane_u64(v,0); tmp[4+j+1]^=vgetq_lane_u64(v,1); } }  // off 4, shifts [0, 32]  PMULL

    { uint64_t r=0; for (int j=0;j<n;j++){ tmp[8+j]^=(k[j]<<32)^r; r=k[j]>>32; } tmp[8+n]^=r; }  // off 8, shifts [32]

    { uint64_t r=0; for (int j=0;j<n;j++){ tmp[16+j]^=(k[j]<<32)^r; r=k[j]>>32; } tmp[16+n]^=r; }  // off 16, shifts [32]

    { const poly64_t c=(poly64_t)0x0000000000010001ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[32+j]^=vgetq_lane_u64(v,0); tmp[32+j+1]^=vgetq_lane_u64(v,1); } }  // off 32, shifts [0, 16]  PMULL

    { const poly64_t c=(poly64_t)0x0000000100000100ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[64+j]^=vgetq_lane_u64(v,0); tmp[64+j+1]^=vgetq_lane_u64(v,1); } }  // off 64, shifts [8, 32]  PMULL

    for (int j=0;j<n;j++) tmp[96+j] ^= k[j];  // off 96, shifts [0]

    { const poly64_t c=(poly64_t)0x0000000100000101ULL;
      for (int j=0;j<n;j++){ uint64x2_t v=vreinterpretq_u64_p128(clmul64(k[j],(uint64_t)c));
        tmp[128+j]^=vgetq_lane_u64(v,0); tmp[128+j+1]^=vgetq_lane_u64(v,1); } }  // off 128, shifts [0, 8, 32]  PMULL

    for (int j=0;j<n;j++) tmp[129+j] ^= k[j];  // off 129, shifts [0]

    for (int j=0;j<n;j++) tmp[130+j] ^= k[j];  // off 130, shifts [0]

    for (int j=0;j<n;j++) tmp[132+j] ^= k[j];  // off 132, shifts [0]

    for (int j=0;j<n;j++) tmp[136+j] ^= k[j];  // off 136, shifts [0]

    for (int j=0;j<n;j++) tmp[144+j] ^= k[j];  // off 144, shifts [0]

    for (int j=0;j<n;j++) tmp[192+j] ^= k[j];  // off 192, shifts [0]

    for (int j=0;j<n;j++) tmp[512+j] ^= k[j];  // off 512, shifts [0]

    for (int j=0;j<n;j++) tmp[1024+j] ^= k[j];  // off 1024, shifts [0]
#undef U64LEN_K
}




/// @brief reverse CRT map from ( F2[x]/mp65536 , F2[x]/x^8192 ) to F2[x]/mp65536 * x^8192
/// @param c [out] gf2 polynomail of size 9216 bytes
/// @param r_fft [in] gf2 polynomial of size 8192 bytes, which is a ring element in F2[x]/mp65536
/// @param r_8192 [in] gf2 polynomial of size 1024 bytes, which is a ring element in F2[x]/x^8192
void icrt_rmp65536_r8192( uint8_t * c , const uint64_t * r_fft , const uint8_t * r_8192 )
{
    uint64_t pc_mp65536[1024+128]; memcpy( (uint8_t *)pc_mp65536 , r_fft , 8192 );
    uint64_t pc_mix[128];      memcpy( (uint8_t *)pc_mix , r_8192 , 1024 );
    for(int i=0;i<128;i++){ pc_mix[i] ^= pc_mp65536[i]; }

    uint64_t k[128];
    karat_mult_8192_8192( k , pc_mix , I_mp65536 );

    memset( pc_mp65536 + 1024 , 0 , 128*sizeof(uint64_t) );
    madd_k_mp65536( pc_mp65536 , k );

    memcpy( c , (uint8_t *)pc_mp65536 , (1024+128)*8 );
}



