#include "stdint.h"
#include "string.h"

#include "ringmul.h"


#include <immintrin.h>



// mp32768^-1 mod r3072
static const uint64_t I_mp32768[48] = {
0x10000000101, 0x10101010000, 0x1010100010000, 0x10100000000, 0x101010000000001, 0x100000100000100, 0x1000100010000, 0x10100000100,
0x101010100, 0x1000001000000, 0x1010101010100, 0x101000101000100, 0x100010000010100, 0x100010101010101, 0x10101000001, 0x10000000100,
0x1000000, 0x1000000, 0x101000000010001, 0x101010000000101, 0x101010000, 0x100000100010001, 0x100010101000001, 0x10001000001,
0x100000001010101, 0x101010001000000, 0x1000000000001, 0x101010100000001, 0x101000101000001, 0x10100010001, 0x1010101000000, 0x1010101010001,
0x100000100000001, 0x100010100, 0x100000000010001, 0x100010100, 0x101010101010101, 0x10100010001, 0x10100010001, 0x1000001010001,
0x1010000000101, 0x1000000, 0x101010101000101, 0x101000001000101, 0x100000101010000, 0x100010000010001, 0x101000101000000, 0x1010001000100
};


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

// mp32768
static const uint16_t mp32768_sp_poly[35] = {  
32768, 6144, 5120, 4352, 4160, 4112, 4104, 3072, 2304, 2112, 2048, 1536, 1152, 1056, 1040, 1024, 768, 576, 528, 384, 288, 272, 256, 192, 144, 128, 96, 80, 64, 48, 32, 24, 16, 8, 0
};


static const uint32_t mp65536_sp_poly[29] = {    
65536, 32768, 12288, 9216, 8704, 8448, 8320, 8256, 8224, 8200, 8192, 6144, 4128, 4104, 2064, 2048, 1056, 544, 288, 256, 160, 128, 96, 64, 40, 32, 24, 8, 0
};



static inline void _mull_64( uint64_t * c0 , uint64_t * c1 , uint64_t a , uint64_t b )
{
    union{
        uint64_t u64[2];
        __m128i m128i;
    } ab;
    ab.u64[0] = a;
    ab.u64[1] = b;
    __m128i va = ab.m128i;

    __m128i result = _mm_clmulepi64_si128(va, va, 0x01);
    ab.m128i = result;
    c0[0] = ab.u64[0];
    c1[0] = ab.u64[1];
}



// 128x128
static inline void karat_mult_128(__m128i *C, __m128i *A, __m128i *B) {
	__m128i Al = _mm_load_si128(A);
	__m128i Bl = _mm_load_si128(B);

    __m128i a0b0 = _mm_clmulepi64_si128(Al, Bl, 0x00);
    __m128i a1b1 = _mm_clmulepi64_si128(Al, Bl, 0x11);
    __m128i ab1 = _mm_clmulepi64_si128(Al, Bl, 0x10) ^ _mm_clmulepi64_si128(Al, Bl, 0x01);

    a0b0 ^= _mm_slli_si128(ab1, 8);
    a1b1 ^= _mm_srli_si128(ab1, 8);

    C[0] = a0b0;
    C[1] = a1b1;
}

static inline void _mult_128(uint64_t *C, const uint64_t *A, const uint64_t *B) {
	__m128i Al = _mm_loadu_si128(A);
	__m128i Bl = _mm_loadu_si128(B);

    __m128i a0b0 = _mm_clmulepi64_si128(Al, Bl, 0x00);
    __m128i a1b1 = _mm_clmulepi64_si128(Al, Bl, 0x11);
    __m128i ab1 = _mm_clmulepi64_si128(Al, Bl, 0x10) ^ _mm_clmulepi64_si128(Al, Bl, 0x01);

    a0b0 ^= _mm_slli_si128(ab1, 8);
    a1b1 ^= _mm_srli_si128(ab1, 8);

    _mm_storeu_si128((__m128i *)C, a0b0);
    _mm_storeu_si128((__m128i *)(C + 2), a1b1);
}


// copy ymm code from hqc's opt implementation.

// 256x256
static inline void karat_mult_256(__m128i *C, __m128i *A, __m128i *B) {
	__m128i D1[2];
	__m128i D0[2], D2[2];
	__m128i Al = _mm_load_si128(A);
	__m128i Ah = _mm_load_si128(A + 1);
	__m128i Bl = _mm_load_si128(B);
	__m128i Bh = _mm_load_si128(B + 1);

	//	Compute Al.Bl=D0
	__m128i DD0 = _mm_clmulepi64_si128(Al, Bl, 0);
	__m128i DD2 = _mm_clmulepi64_si128(Al, Bl, 0x11);
	__m128i AAlpAAh = _mm_xor_si128(Al, _mm_shuffle_epi32(Al, 0x4e));
	__m128i BBlpBBh = _mm_xor_si128(Bl, _mm_shuffle_epi32(Bl, 0x4e));
	__m128i DD1 = _mm_xor_si128(_mm_xor_si128(DD0, DD2), _mm_clmulepi64_si128(AAlpAAh, BBlpBBh, 0));
	D0[0] = _mm_xor_si128(DD0, _mm_unpacklo_epi64(_mm_setzero_si128(), DD1));
	D0[1] = _mm_xor_si128(DD2, _mm_unpackhi_epi64(DD1, _mm_setzero_si128()));

	//	Compute Ah.Bh=D2
	DD0 = _mm_clmulepi64_si128(Ah, Bh, 0);
	DD2 = _mm_clmulepi64_si128(Ah, Bh, 0x11);
	AAlpAAh = _mm_xor_si128(Ah, _mm_shuffle_epi32(Ah, 0x4e));
	BBlpBBh = _mm_xor_si128(Bh, _mm_shuffle_epi32(Bh, 0x4e));
	DD1 = _mm_xor_si128(_mm_xor_si128(DD0, DD2), _mm_clmulepi64_si128(AAlpAAh, BBlpBBh, 0));
	D2[0] = _mm_xor_si128(DD0, _mm_unpacklo_epi64(_mm_setzero_si128(), DD1));
	D2[1] = _mm_xor_si128(DD2, _mm_unpackhi_epi64(DD1, _mm_setzero_si128()));

	// Compute AlpAh.BlpBh=D1
	// Initialisation of AlpAh and BlpBh
	__m128i AlpAh = _mm_xor_si128(Al,Ah);
	__m128i BlpBh = _mm_xor_si128(Bl,Bh);
	DD0 = _mm_clmulepi64_si128(AlpAh, BlpBh, 0);
	DD2 = _mm_clmulepi64_si128(AlpAh, BlpBh, 0x11);
	AAlpAAh = _mm_xor_si128(AlpAh, _mm_shuffle_epi32(AlpAh, 0x4e));
	BBlpBBh = _mm_xor_si128(BlpBh, _mm_shuffle_epi32(BlpBh, 0x4e));
	DD1 = _mm_xor_si128(_mm_xor_si128(DD0, DD2), _mm_clmulepi64_si128(AAlpAAh, BBlpBBh, 0));
	D1[0] = _mm_xor_si128(DD0, _mm_unpacklo_epi64(_mm_setzero_si128(), DD1));
	D1[1] = _mm_xor_si128(DD2, _mm_unpackhi_epi64(DD1, _mm_setzero_si128()));

	// Final comutation of C
	__m128i middle = _mm_xor_si128(D0[1], D2[0]);
	C[0] = D0[0];
	C[1] = middle ^ D0[0] ^ D1[0];
	C[2] = middle ^ D1[1] ^ D2[1];
	C[3] = D2[1];
}


// 256x256->256
static inline void karat_mult_256_256(__m128i *C, __m128i *A, __m128i *B) {
	__m128i Al = _mm_load_si128(A);
	__m128i Ah = _mm_load_si128(A + 1);
	__m128i Bl = _mm_load_si128(B);
	__m128i Bh = _mm_load_si128(B + 1);


    __m128i c0 = _mm_clmulepi64_si128(Al, Bl, 0x00);
    __m128i c1 = _mm_clmulepi64_si128(Al, Bl, 0x10) ^ _mm_clmulepi64_si128(Al, Bl, 0x01);
    __m128i c2 = _mm_clmulepi64_si128(Al, Bl, 0x11) ^ _mm_clmulepi64_si128(Ah, Bl, 0x00) ^ _mm_clmulepi64_si128(Al, Bh, 0x00);
    __m128i c3 = _mm_clmulepi64_si128(Ah, Bl, 0x01) ^ _mm_clmulepi64_si128(Ah, Bl, 0x10) ^ _mm_clmulepi64_si128(Al, Bh, 0x10) ^ _mm_clmulepi64_si128(Al, Bh, 0x01);

    C[0] = c0 ^ _mm_slli_si128(c1, 8);
	C[1] = c2 ^ _mm_srli_si128(c1, 8) ^ _mm_slli_si128(c3, 8);
}

// 512x512
static inline void karat_mult_512(__m256i *C, __m256i *A, __m256i *B) {
	__m256i D0[2], D1[2], D2[2], SAA, SBB;
	__m128i *A128 = (__m128i *)A, *B128 = (__m128i *)B;

	karat_mult_256((__m128i *) D0, A128, B128);
	karat_mult_256((__m128i *) D2, A128 + 2, B128 + 2);

	SAA = _mm256_xor_si256(A[0], A[1]);
	SBB = _mm256_xor_si256(B[0], B[1]);

	karat_mult_256((__m128i *) D1,(__m128i *) &SAA,(__m128i *) &SBB);
	__m256i middle = _mm256_xor_si256(D0[1], D2[0]);

	C[0] = D0[0];
	C[1] = middle ^ D0[0] ^ D1[0];
	C[2] = middle ^ D1[1] ^ D2[1];
	C[3] = D2[1];
}

// 512x512->512
static inline void karat_mult_512_512(__m256i *_C, __m256i *_A, __m256i *_B) {
    __m128i *C = (__m128i *)_C;
    __m128i *A = (__m128i *)_A;
    __m128i *B = (__m128i *)_B;

    __m128i a0b1[2], b0a1[2];
    karat_mult_256(C, A, B);
    karat_mult_256_256(a0b1, A, B+2);
    karat_mult_256_256(b0a1, A+2, B);
    C[2] = C[2] ^ a0b1[0] ^ b0a1[0];
    C[3] = C[3] ^ a0b1[1] ^ b0a1[1];
}

// 1024x1024
static inline void karat_mult_1024(__m256i *C, __m256i *A, __m256i *B) {
	__m256i D0[4], D1[4], D2[4], SAA[2], SBB[2];

	karat_mult_512(D0, A, B);
	karat_mult_512(D2, A + 2, B + 2);

	SAA[0] = A[0] ^ A[2];
	SBB[0] = B[0] ^ B[2];
	SAA[1] = A[1] ^ A[3];
	SBB[1] = B[1] ^ B[3];

	karat_mult_512( D1, SAA, SBB);

	__m256i middle0 = _mm256_xor_si256(D0[2], D2[0]);
	__m256i middle1 = _mm256_xor_si256(D0[3], D2[1]);

	C[0] = D0[0];
	C[1] = D0[1];
	C[2] = middle0 ^ D0[0] ^ D1[0];
	C[3] = middle1 ^ D0[1] ^ D1[1];
	C[4] = middle0 ^ D1[2] ^ D2[2];
	C[5] = middle1 ^ D1[3] ^ D2[3];
	C[6] = D2[2];
	C[7] = D2[3];
}

// 1024x1024->1024
static inline void karat_mult_1024_1024(__m256i *C, __m256i *A, __m256i *B) {
#define LEN  (4)
#define HALF (LEN/2)
    __m256i a0b1[HALF], b0a1[HALF];
    karat_mult_512(C, A, B);
    karat_mult_512_512(a0b1, A, B+HALF);
    karat_mult_512_512(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}


// 1536x1536
static inline void karat_mult_1536(__m256i *Out, __m256i *A, __m256i *B) {
	__m256i *a0, *b0, *a1, *b1, *a2, *b2;
	__m256i aa01[2], bb01[2], aa02[2], bb02[2], aa12[2], bb12[2];
	__m256i D0[4], D1[4], D2[4], D3[4], D4[4], D5[4];
	__m256i ro256[3 * 4];

	a0 = A;
	a1 = A + 2;
	a2 = A + 4;

	b0 = B;
	b1 = B + 2;
	b2 = B + 4;

	for(int32_t i = 0; i < 2; i++) {
		aa01[i] = a0[i] ^ a1[i];
		bb01[i] = b0[i] ^ b1[i];

		aa12[i] = a2[i] ^ a1[i];
		bb12[i] = b2[i] ^ b1[i];

		aa02[i] = a0[i] ^ a2[i];
		bb02[i] = b0[i] ^ b2[i];
	}

	karat_mult_512(D0, a0, b0);
	karat_mult_512(D1, a1, b1);
	karat_mult_512(D2, a2, b2);

	karat_mult_512(D3, aa01, bb01);
	karat_mult_512(D4, aa02, bb02);
	karat_mult_512(D5, aa12, bb12);

	for(int32_t i = 0; i < 2; i++) {
		int32_t j = i + 2;
		__m256i middle0 = D0[i] ^ D1[i] ^ D0[j];
		ro256[i] = D0[i];
		ro256[j] = D3[i] ^ middle0;
		ro256[j + 2] = D4[i] ^ D2[i] ^ D3[j] ^ D1[j] ^ middle0;
		middle0 = D1[j] ^ D2[i] ^ D2[j];
		ro256[j + 4] = D5[i] ^ D4[j] ^ D0[j] ^ D1[i] ^ middle0;
		ro256[i + 8] = D5[j] ^ middle0;
		ro256[j + 8] = D2[j];
	}

	for(int32_t i = 0; i < 12; i++) {
		Out[i] = ro256[i];
	}
}

// 1536x1536->1536
static inline void karat_mult_1536_1536(__m256i *C, const __m256i *A, const __m256i *B) {
#define LEN  (6)
#define HALF (2)
    __m256i a0a1[HALF], a0a2[HALF], b0b1[HALF], b0b2[HALF]; //, a1a2[HALF], b1b2[HALF];

    for(int i=0;i<HALF;i++) { a0a1[i] = A[i]^A[HALF+i]; }
    for(int i=0;i<HALF;i++) { a0a2[i] = A[i]^A[2*HALF+i]; }

    for(int i=0;i<HALF;i++) { b0b1[i] = B[i]^B[HALF+i]; }
    for(int i=0;i<HALF;i++) { b0b2[i] = B[i]^B[2*HALF+i]; }

    //for(int i=0;i<HALF;i++) { a1a2[i] = A[i+HALF]^A[2*HALF+i]; }
    //for(int i=0;i<HALF;i++) { b1b2[i] = B[i+HALF]^B[2*HALF+i]; }

    __m256i D0[2*HALF], D1[2*HALF], D2[2*HALF], D3[2*HALF], D4[2*HALF]; //, D5[2*HALF];

	karat_mult_512(D0, A, B);
	karat_mult_512(D1, A+HALF, B+HALF);
	karat_mult_512(D2, A+2*HALF, B+2*HALF);

	karat_mult_512(D3, a0a1, b0b1);
	karat_mult_512(D4, a0a2, b0b2);
	//karat_mult_512(D5, a1a2, b1b2);

    for(int i=0;i<HALF;i++) {
        int j = i + HALF;
        __m256i middle0 = D0[i] ^ D1[i] ^ D0[j];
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
static inline void karat_mult_2048(__m256i *C, __m256i *A, __m256i *B) {
	__m256i D0[8], D1[8], D2[8], SAA[4], SBB[4];

	karat_mult_1024(D0, A, B);
	karat_mult_1024(D2, A + 4, B + 4);

	for(int32_t i = 0; i < 4; i++) {
		int32_t is = i + 4;
		SAA[i] = A[i] ^ A[is];
		SBB[i] = B[i] ^ B[is];
	}

	karat_mult_1024(D1, SAA, SBB);

	for(int32_t i = 0; i < 4; i++) {
		int32_t is = i + 4;
		int32_t is2 = is + 4;
		int32_t is3 = is2 + 4;

		__m256i middle = _mm256_xor_si256(D0[is], D2[i]);

		C[i]   = D0[i];
		C[is]  = middle ^ D0[i] ^ D1[i];
		C[is2] = middle ^ D1[is] ^ D2[is];
		C[is3] = D2[is];
	}
}

// 2048x2048->2048
static inline void karat_mult_2048_2048(__m256i *C, __m256i *A, __m256i *B) {
#define LEN  (8)
#define HALF (LEN/2)
    __m256i a0b1[HALF], b0a1[HALF];
    karat_mult_1024(C, A, B);
    karat_mult_1024_1024(a0b1, A, B+HALF);
    karat_mult_1024_1024(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}

// 3072x3072->3072
static inline void karat_mult_3072_3072(__m256i *C, __m256i *A, __m256i *B) {
#define LEN  (12)
#define HALF (LEN/2)
    __m256i a0b1[HALF], b0a1[HALF];
    karat_mult_1536(C, A, B);
    karat_mult_1536_1536(a0b1, A, B+HALF);
    karat_mult_1536_1536(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}



// 4096x4096
static inline void karat_mult_4096(__m256i *C, __m256i *A, __m256i *B) {
	__m256i D0[16], D1[16], D2[16], SAA[8], SBB[8];

	karat_mult_2048(D0, A, B);
	karat_mult_2048(D2, A + 8, B + 8);

	for(int32_t i = 0; i < 8; i++) {
		int32_t is = i + 8;
		SAA[i] = A[i] ^ A[is];
		SBB[i] = B[i] ^ B[is];
	}

	karat_mult_2048(D1, SAA, SBB);

	for(int32_t i = 0; i < 8; i++) {
		int32_t is = i + 8;
		int32_t is2 = is + 8;
		int32_t is3 = is2 + 8;

		__m256i middle = _mm256_xor_si256(D0[is], D2[i]);

		C[i]   = D0[i];
		C[is]  = middle ^ D0[i] ^ D1[i];
		C[is2] = middle ^ D1[is] ^ D2[is];
		C[is3] = D2[is];
	}
}

// 4096x4096->4096
static inline void karat_mult_4096_4096(__m256i *C, __m256i *A, __m256i *B) {
#define LEN  (16)
#define HALF (LEN/2)
    __m256i a0b1[HALF], b0a1[HALF];
    karat_mult_2048(C, A, B);
    karat_mult_2048_2048(a0b1, A, B+HALF);
    karat_mult_2048_2048(b0a1, A+HALF, B);
    for(int i=0;i<HALF;i++) { C[i+HALF] ^= a0b1[i]^b0a1[i]; }
#undef LEN
#undef HALF
}


// 8192x8192->8192
static inline void karat_mult_8192_8192(__m256i *C, __m256i *A, __m256i *B) {
#define LEN  (32)
#define HALF (LEN/2)
    __m256i a0b1[HALF], b0a1[HALF];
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
    __m256i A[12];
    __m256i B[12];
    __m256i C[12];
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
    __m256i A[32];
    __m256i B[32];
    __m256i C[32];
    memcpy((uint8_t *)A,a,1024);
    memcpy((uint8_t *)B,b,1024);
    karat_mult_8192_8192(C,A,B);
    memcpy(c,(uint8_t *)C,1024);
}

/////////////////////////////////////////////////////


static const int P8_32768[35] = {
4096, 768, 640, 544, 520, 514, 513, 384, 288, 264, 256, 192, 144, 132, 130, 128, 96, 72, 66, 48, 36, 34, 32, 24, 18, 16, 12, 10, 8, 6, 4, 3, 2, 1, 0
};
static inline
void madd_k_mp32768( uint64_t tmp[512+48] , const uint64_t * k )
{
    // processing: k * mp32768
    uint8_t *o=(uint8_t*)tmp; const uint8_t *k8=(const uint8_t*)k;
    int L=8*48;                        // 48 limbs * 8 bytes
    for(int t=0;t<35;t++){
        int p=P8_32768[t], j=0;
        for(; j+32<=L; j+=32)
            _mm256_storeu_si256((__m256i*)(o+p+j),
              _mm256_xor_si256(_mm256_loadu_si256((__m256i*)(o+p+j)),
                               _mm256_loadu_si256((__m256i*)(k8+j))));
        for(; j<L; j++) o[p+j]^=k8[j];
    }
}


static const int P8[29] = {
8192, 4096, 1536, 1152, 1088, 1056, 1040, 1032, 1028, 1025, 1024, 768, 516, 513, 258, 256, 132, 68, 36, 32, 20, 16, 12, 8, 5, 4, 3, 1, 0
};
static inline
void madd_k_mp65536( uint64_t tmp[1024+128] , const uint64_t * k )
{
    // processing: k * mp65536
    uint8_t *o=(uint8_t*)tmp; const uint8_t *k8=(const uint8_t*)k;
    int L=8*128;                       // 128 limbs * 8 bytes
    for(int t=0;t<29;t++){
        int p=P8[t], j=0;
        for(; j+32<=L; j+=32)
            _mm256_storeu_si256((__m256i*)(o+p+j),
              _mm256_xor_si256(_mm256_loadu_si256((__m256i*)(o+p+j)),
                               _mm256_loadu_si256((__m256i*)(k8+j))));
        for(; j<L; j++) o[p+j]^=k8[j];
    }
}



/////////////////////////////////////////////////////



/// @brief reverse CRT map from ( F2[x]/mp32768 , F2[x]/x^3072 ) to F2[x]/mp32768 * x^3072
/// @param c [out] gf2 polynomail of size 4480 bytes
/// @param r_fft [in] gf2 polynomial of size 4096 bytes, which is a ring element in F2[x]/mp32768
/// @param r_3072 [in] gf2 polynomial of size 384 bytes, which is a ring element in F2[x]/x^3072
void icrt_rmp32768_r3072( uint8_t * c , const uint64_t * r_fft , const uint8_t * r_3072 )
{
    __m256i _pc_mp32768[(512+48)/4];
    __m256i _pc_mix[48/4];
    __m256i _k[48/4];
    uint64_t * pc_mp32768 = (uint64_t *)_pc_mp32768;
    uint64_t * pc_mix      = (uint64_t *)_pc_mix;
    uint64_t * k           = (uint64_t *)_k;

    memcpy( (uint8_t *)pc_mp32768 , r_fft , 512*8 );
    memcpy( (uint8_t *)pc_mix , r_3072 , 48*8 );
    for(int i=0;i<48;i++){ pc_mix[i] ^= pc_mp32768[i]; }

    karat_mult_3072_3072( k , pc_mix , I_mp32768 );

    memset( pc_mp32768 + 512 , 0 , 48*sizeof(uint64_t) );
    madd_k_mp32768( pc_mp32768 , k );

    memcpy( c , (uint8_t *)pc_mp32768 , (512+48)*8 );
}




/// @brief reverse CRT map from ( F2[x]/mp65536 , F2[x]/x^8192 ) to F2[x]/mp65536 * x^8192
/// @param c [out] gf2 polynomail of size 9216 bytes
/// @param r_fft [in] gf2 polynomial of size 8192 bytes, which is a ring element in F2[x]/mp65536
/// @param r_8192 [in] gf2 polynomial of size 1024 bytes, which is a ring element in F2[x]/x^8192
void icrt_rmp65536_r8192( uint8_t * c , const uint64_t * r_fft , const uint8_t * r_8192 )
{
    __m256i _pc_mp65536[(1024+128)/4];
    __m256i _pc_mix[128/4];
    __m256i _k[128/4];
    uint64_t * pc_mp65536 = (uint64_t *)_pc_mp65536;
    uint64_t * pc_mix      = (uint64_t *)_pc_mix;
    uint64_t * k           = (uint64_t *)_k;

    memcpy( (uint8_t *)pc_mp65536 , r_fft , 1024*8 );
    memcpy( (uint8_t *)pc_mix , r_8192 , 128*8 );
    for(int i=0;i<128;i++){ pc_mix[i] ^= pc_mp65536[i]; }

    karat_mult_8192_8192( k , pc_mix , I_mp65536 );

    memset( pc_mp65536 + 1024 , 0 , 128*sizeof(uint64_t) );
    madd_k_mp65536( pc_mp65536 , k );

    memcpy( c , (uint8_t *)pc_mp65536 , (1024+128)*8 );
}



