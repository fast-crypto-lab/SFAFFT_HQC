
#include "stdint.h"
#include "string.h"

#include "ringmul.h"

#include <arm_neon.h>

static inline poly128_t vmull64_a72(const uint64_t a_64, const uint64_t b_64)
{
    const poly8x8_t a = vreinterpret_p8_u64(vdup_n_u64(a_64));

    const poly8x8_t b = vreinterpret_p8_u64(vdup_n_u64(b_64));

    poly8x8_t a_1 = vext_p8(a, a, 1);
    poly8x8_t a_2 = vext_p8(a, a, 2);
    poly8x8_t a_3 = vext_p8(a, a, 3);
    poly8x8_t b_1 = vext_p8(b, b, 1);
    poly8x8_t b_2 = vext_p8(b, b, 2);
    poly8x8_t b_3 = vext_p8(b, b, 3);
    poly8x8_t b_4 = vext_p8(b, b, 4);
    poly16x8_t d = vmull_p8(a, b);
    uint64_t k_48 = 0x0000FFFFFFFFFFFF;
    poly16x8_t L = vaddq_p16(vmull_p8(a, b_1), vmull_p8(a_1, b));
    poly16x4_t result_high = vget_high_p16(L);
    poly16x4_t result_low = vget_low_p16(L);
    result_low = vadd_p16(result_high, result_low);
    result_high = vreinterpret_p16_u16(vand_u16(vreinterpret_u16_p16(result_high), vreinterpret_u16_u64(vdup_n_u64(k_48))));
    result_low = vadd_p16(result_high, result_low);
    poly8x16_t temp_result = vreinterpretq_p8_p16(vcombine_p16(result_low, result_high));
    temp_result = vextq_p8(temp_result, temp_result, 15);


    poly16x8_t result = vaddq_p16( d, vreinterpretq_p16_p8(temp_result));


    poly16x8_t M = vaddq_p16(vmull_p8(a, b_2), vmull_p8(a_2, b));
    uint64_t k_32 = 0x00000000FFFFFFFF;
    result_high = vget_high_p16(M);
    result_low = vget_low_p16(M);
    result_low = vadd_p16(result_high, result_low);
    result_high = vreinterpret_p16_u16(vand_u16(vreinterpret_u16_p16(result_high), vreinterpret_u16_u64(vdup_n_u64(k_32))));
    result_low = vadd_p16(result_high, result_low);
    temp_result = vreinterpretq_p8_p16(vcombine_p16(result_low, result_high));
    temp_result = vextq_p8(temp_result, temp_result, 14);
    result = vaddq_p16(result, vreinterpretq_p16_p8(temp_result));

    poly16x8_t N = vaddq_p16(vmull_p8(a, b_3), vmull_p8(a_3, b));
    uint64_t k_16 = 0x000000000000FFFF;
    result_high = vget_high_p16(N);
    result_low = vget_low_p16(N);
    result_low = vadd_p16(result_high, result_low);
    result_high = vreinterpret_p16_u16(vand_u16(vreinterpret_u16_p16(result_high), vreinterpret_u16_u64(vdup_n_u64(k_16))));
    result_low = vadd_p16(result_high, result_low);
    temp_result = vreinterpretq_p8_p16(vcombine_p16(result_low, result_high));
    temp_result = vextq_p8(temp_result, temp_result, 13);
    result = vaddq_p16(result, vreinterpretq_p16_p8(temp_result));

    poly16x8_t K = vmull_p8(a, b_4);
    result_high = vget_high_p16(K);
    result_low = vget_low_p16(K);
    result_low = vadd_p16(result_high, result_low);
    result_high = vdup_n_p16(0);
    temp_result = vreinterpretq_p8_p16(vcombine_p16(result_low, result_high));
    temp_result = vextq_p8(temp_result, temp_result, 12);
    result = vaddq_p16(result, vreinterpretq_p16_p8(temp_result));
    return vreinterpretq_p128_p16(result);
}


static inline void _mull_64( uint64_t * c0 , uint64_t * c1 , uint64_t a , uint64_t b )
{
    // poly128_t	vmull_p64	(poly64_t a, poly64_t b)
    //uint64x2_t cc = vreinterpretq_u64_p128(vmull_p64(vcreate_p64(a),vcreate_p64(b)));
    uint64x2_t cc = vreinterpretq_u64_p128(vmull64_a72(a,b));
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





static const uint16_t P_sp[100] = {
  3040,2992,2976,2928,2896,2880,2864,2832,2768,2752,2736,2704,2688,2640,2624,
  2608,2592,2576,2544,2528,2496,2384,2288,2256,2240,2224,2208,2176,2160,2144,
  2112,2096,2080,2064,1984,1936,1920,1904,1872,1840,1824,1760,1744,1728,1712,
  1664,1648,1616,1600,1568,1552,1536,1520,1504,1488,1472,1456,1424,1392,1360,
  1344,1328,1280,1264,1248,1200,1152,1136,1104,1072,992,976,944,928,912,816,
  800,720,704,688,624,608,560,544,480,416,400,368,320,304,288,272,240,192,128,
  96,64,48,16,0
};

// mp32768
static const uint16_t mp32768_sp_poly[15] = {  
32768, 28672, 24592, 20512, 16432, 12352, 8272, 8192, 4192, 4096, 128, 112, 32, 16, 0
};

static const int MP32768_POS16[15] = {
    0, 1, 2, 7, 8, 256, 262, 512, 517, 772, 1027, 1282, 1537, 1792, 2048,
};

void mullo_sparse(uint64_t out[48], const uint64_t k[48]){
    uint16_t *o=(uint16_t*)out; const uint16_t *k16=(const uint16_t*)k;
    for(unsigned t=0;t<100;t++){
        int p=P_sp[t]/16, L=192-p, j=0;
        for(; j+32<=L; j+=32){                    /* ldp/stp friendly */
            uint16x8x4_t a=vld1q_u16_x4(o+p+j), b=vld1q_u16_x4(k16+j);
            a.val[0]=veorq_u16(a.val[0],b.val[0]); a.val[1]=veorq_u16(a.val[1],b.val[1]);
            a.val[2]=veorq_u16(a.val[2],b.val[2]); a.val[3]=veorq_u16(a.val[3],b.val[3]);
            vst1q_u16_x4(o+p+j, a);
        }
        for(; j+8<=L; j+=8)
            vst1q_u16(o+p+j, veorq_u16(vld1q_u16(o+p+j), vld1q_u16(k16+j)));
        for(; j<L; j++) o[p+j]^=k16[j];
    }
}

static inline
void madd_k_mp32768( uint64_t tmp[512+48] , const uint64_t * k )
{
    uint16_t       *t  = (uint16_t*)tmp;   /* 2304 個 uint32 輸出 */
    const uint16_t *kk = (const uint16_t*)k;  /* 256 個 uint32     */
    for (int x = 0; x < 15; x++) {
        int p = MP32768_POS16[x];
        /* 256 / 4 = 64 個向量,整除無 tail */
        for (int j = 0; j < 192; j += 8) {
            uint16x8_t a = vld1q_u16(t + p + j);
            uint16x8_t b = vld1q_u16(kk + j);
            vst1q_u16(t + p + j, veorq_u16(a, b));
        }
    }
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

    uint64_t k[48] = {0};
    mullo_sparse( k , pc_mix);

    memset( pc_mp32768 + 512 , 0 , 48*sizeof(uint64_t) );
    madd_k_mp32768( pc_mp32768 , k );

    memcpy( c , (uint8_t *)pc_mp32768 , (512+48)*8 );
}




static const uint16_t P_sp_8192[129] = {
    8160, 7904, 7872, 7840, 7808, 7776, 7744, 7648,
    7584, 7488, 7424, 7392, 7328, 7264, 7232, 7200,
    7168, 7136, 7008, 6944, 6912, 6816, 6656, 6592,
    6464, 6368, 6272, 6208, 6144, 6080, 5984, 5952,
    5856, 5792, 5760, 5728, 5664, 5536, 5504, 5472,
    5408, 5376, 5280, 5248, 5216, 5184, 5152, 5088,
    5056, 4992, 4768, 4576, 4512, 4480, 4448, 4416,
    4352, 4320, 4288, 4224, 4192, 4160, 4128, 3968,
    3872, 3840, 3808, 3744, 3680, 3648, 3520, 3488,
    3456, 3424, 3328, 3296, 3232, 3200, 3136, 3104,
    3072, 3040, 3008, 2976, 2944, 2912, 2848, 2784,
    2720, 2688, 2656, 2560, 2528, 2496, 2400, 2304,
    2272, 2208, 2144, 1984, 1952, 1888, 1856, 1824,
    1632, 1600, 1440, 1408, 1376, 1248, 1216, 1120,
    1088, 960, 832, 800, 736, 640, 608, 576,
    544, 480, 384, 256, 192, 128, 96, 32,
    0
};

static const uint32_t mp65536_sp_poly[15] = {    
65536, 57344, 49184, 41024, 32864, 24704, 16544, 16384, 8384, 8192, 256, 224, 64, 32, 0
};


void madd_k_mp65536(uint64_t tmp[1024+128], const uint64_t *k)
{
    uint32_t       *t  = (uint32_t*)tmp;   /* 2304 個 uint32 輸出 */
    const uint32_t *kk = (const uint32_t*)k;  /* 256 個 uint32     */
    for (int x = 0; x < 15; x++) {
        int p = MP32768_POS16[x];
        for (int j = 0; j < 256; j += 4) {
            uint32x4_t a = vld1q_u32(t + p + j);
            uint32x4_t b = vld1q_u32(kk + j);
            vst1q_u32(t + p + j, veorq_u32(a, b));
        }
    }
}

void mullo_sparse_8192(uint64_t out_64[128], const uint64_t k_64[128]){
    uint32_t *out=(uint32_t*)out_64; const uint32_t *k=(const uint32_t*)k_64;

    for (unsigned t = 0; t < 129; t++) {
        int p = P_sp_8192[t] >> 5;      // divide by 32
        int L = 256 - p;
        int j = 0;

        for (; j + 16 <= L; j += 16) {
            uint32x4x4_t a = vld1q_u32_x4(out + p + j);
            uint32x4x4_t b = vld1q_u32_x4(k + j);

            a.val[0] = veorq_u32(a.val[0], b.val[0]);
            a.val[1] = veorq_u32(a.val[1], b.val[1]);
            a.val[2] = veorq_u32(a.val[2], b.val[2]);
            a.val[3] = veorq_u32(a.val[3], b.val[3]);

            vst1q_u32_x4(out + p + j, a);
        }

        for (; j + 4 <= L; j += 4) {
            uint32x4_t a = vld1q_u32(out + p + j);
            uint32x4_t b = vld1q_u32(k + j);
            vst1q_u32(out + p + j, veorq_u32(a, b));
        }

        for (; j < L; j++) {
            out[p + j] ^= k[j];
        }
    }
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

    uint64_t k[128] = {0};
    mullo_sparse_8192( k , pc_mix );

    memset( pc_mp65536 + 1024 , 0 , 128*sizeof(uint64_t) );
    madd_k_mp65536( pc_mp65536 , k );

    memcpy( c , (uint8_t *)pc_mp65536 , (1024+128)*8 );
}



