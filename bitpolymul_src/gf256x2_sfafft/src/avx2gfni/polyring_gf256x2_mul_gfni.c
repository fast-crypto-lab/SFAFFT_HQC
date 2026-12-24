
#include <string.h>

#include "polyring_gf256x2_mul.h"
#include "cidx_to_gf256x2.h"
#include "gf256.h"
#include "bc_128.h"
#include "bc_256.h"
#include "btfy_gf256x2_batch.h"

#include "gf256x2_gfni.h"
#include "cidx_to_gf256x2_gfni.h"

#include <immintrin.h>
#include <stdint.h>


static inline
void transpose_16x16_sse(uint8_t* out, const uint8_t* in) {
    __m128i r[16], t[16];

    for (int i = 0; i < 16; ++i)
        r[i] = _mm_loadu_si128((const __m128i*)(in + i * 16));

    t[ 0] = _mm_unpacklo_epi8(r[ 0], r[ 1]);
    t[ 1] = _mm_unpackhi_epi8(r[ 0], r[ 1]);
    t[ 2] = _mm_unpacklo_epi8(r[ 2], r[ 3]);
    t[ 3] = _mm_unpackhi_epi8(r[ 2], r[ 3]);
    t[ 4] = _mm_unpacklo_epi8(r[ 4], r[ 5]);
    t[ 5] = _mm_unpackhi_epi8(r[ 4], r[ 5]);
    t[ 6] = _mm_unpacklo_epi8(r[ 6], r[ 7]);
    t[ 7] = _mm_unpackhi_epi8(r[ 6], r[ 7]);
    t[ 8] = _mm_unpacklo_epi8(r[ 8], r[ 9]);
    t[ 9] = _mm_unpackhi_epi8(r[ 8], r[ 9]);
    t[10] = _mm_unpacklo_epi8(r[10], r[11]);
    t[11] = _mm_unpackhi_epi8(r[10], r[11]);
    t[12] = _mm_unpacklo_epi8(r[12], r[13]);
    t[13] = _mm_unpackhi_epi8(r[12], r[13]);
    t[14] = _mm_unpacklo_epi8(r[14], r[15]);
    t[15] = _mm_unpackhi_epi8(r[14], r[15]);

    r[ 0] = _mm_unpacklo_epi16(t[ 0], t[ 2]);
    r[ 1] = _mm_unpackhi_epi16(t[ 0], t[ 2]);
    r[ 2] = _mm_unpacklo_epi16(t[ 1], t[ 3]);
    r[ 3] = _mm_unpackhi_epi16(t[ 1], t[ 3]);
    r[ 4] = _mm_unpacklo_epi16(t[ 4], t[ 6]);
    r[ 5] = _mm_unpackhi_epi16(t[ 4], t[ 6]);
    r[ 6] = _mm_unpacklo_epi16(t[ 5], t[ 7]);
    r[ 7] = _mm_unpackhi_epi16(t[ 5], t[ 7]);
    r[ 8] = _mm_unpacklo_epi16(t[ 8], t[10]);
    r[ 9] = _mm_unpackhi_epi16(t[ 8], t[10]);
    r[10] = _mm_unpacklo_epi16(t[ 9], t[11]);
    r[11] = _mm_unpackhi_epi16(t[ 9], t[11]);
    r[12] = _mm_unpacklo_epi16(t[12], t[14]);
    r[13] = _mm_unpackhi_epi16(t[12], t[14]);
    r[14] = _mm_unpacklo_epi16(t[13], t[15]);
    r[15] = _mm_unpackhi_epi16(t[13], t[15]);

    t[ 0] = _mm_unpacklo_epi32(r[ 0], r[ 4]);
    t[ 1] = _mm_unpackhi_epi32(r[ 0], r[ 4]);
    t[ 2] = _mm_unpacklo_epi32(r[ 1], r[ 5]);
    t[ 3] = _mm_unpackhi_epi32(r[ 1], r[ 5]);
    t[ 4] = _mm_unpacklo_epi32(r[ 2], r[ 6]);
    t[ 5] = _mm_unpackhi_epi32(r[ 2], r[ 6]);
    t[ 6] = _mm_unpacklo_epi32(r[ 3], r[ 7]);
    t[ 7] = _mm_unpackhi_epi32(r[ 3], r[ 7]);
    t[ 8] = _mm_unpacklo_epi32(r[ 8], r[12]);
    t[ 9] = _mm_unpackhi_epi32(r[ 8], r[12]);
    t[10] = _mm_unpacklo_epi32(r[ 9], r[13]);
    t[11] = _mm_unpackhi_epi32(r[ 9], r[13]);
    t[12] = _mm_unpacklo_epi32(r[10], r[14]);
    t[13] = _mm_unpackhi_epi32(r[10], r[14]);
    t[14] = _mm_unpacklo_epi32(r[11], r[15]);
    t[15] = _mm_unpackhi_epi32(r[11], r[15]);

    r[ 0] = _mm_unpacklo_epi64(t[ 0], t[ 8]);
    r[ 1] = _mm_unpackhi_epi64(t[ 0], t[ 8]);
    r[ 2] = _mm_unpacklo_epi64(t[ 1], t[ 9]);
    r[ 3] = _mm_unpackhi_epi64(t[ 1], t[ 9]);
    r[ 4] = _mm_unpacklo_epi64(t[ 2], t[10]);
    r[ 5] = _mm_unpackhi_epi64(t[ 2], t[10]);
    r[ 6] = _mm_unpacklo_epi64(t[ 3], t[11]);
    r[ 7] = _mm_unpackhi_epi64(t[ 3], t[11]);
    r[ 8] = _mm_unpacklo_epi64(t[ 4], t[12]);
    r[ 9] = _mm_unpackhi_epi64(t[ 4], t[12]);
    r[10] = _mm_unpacklo_epi64(t[ 5], t[13]);
    r[11] = _mm_unpackhi_epi64(t[ 5], t[13]);
    r[12] = _mm_unpacklo_epi64(t[ 6], t[14]);
    r[13] = _mm_unpackhi_epi64(t[ 6], t[14]);
    r[14] = _mm_unpacklo_epi64(t[ 7], t[15]);
    r[15] = _mm_unpackhi_epi64(t[ 7], t[15]);

    for (int i = 0; i < 16; ++i)
        _mm_storeu_si128((__m128i*)(out + i * 16), r[i]);
}


#define TRANSPOSE_16X16X2() do {\
    t[ 0] = _mm256_unpacklo_epi8(r[ 0], r[ 1]);\
    t[ 1] = _mm256_unpackhi_epi8(r[ 0], r[ 1]);\
    t[ 2] = _mm256_unpacklo_epi8(r[ 2], r[ 3]);\
    t[ 3] = _mm256_unpackhi_epi8(r[ 2], r[ 3]);\
    t[ 4] = _mm256_unpacklo_epi8(r[ 4], r[ 5]);\
    t[ 5] = _mm256_unpackhi_epi8(r[ 4], r[ 5]);\
    t[ 6] = _mm256_unpacklo_epi8(r[ 6], r[ 7]);\
    t[ 7] = _mm256_unpackhi_epi8(r[ 6], r[ 7]);\
    t[ 8] = _mm256_unpacklo_epi8(r[ 8], r[ 9]);\
    t[ 9] = _mm256_unpackhi_epi8(r[ 8], r[ 9]);\
    t[10] = _mm256_unpacklo_epi8(r[10], r[11]);\
    t[11] = _mm256_unpackhi_epi8(r[10], r[11]);\
    t[12] = _mm256_unpacklo_epi8(r[12], r[13]);\
    t[13] = _mm256_unpackhi_epi8(r[12], r[13]);\
    t[14] = _mm256_unpacklo_epi8(r[14], r[15]);\
    t[15] = _mm256_unpackhi_epi8(r[14], r[15]);\
    r[ 0] = _mm256_unpacklo_epi16(t[ 0], t[ 2]);\
    r[ 1] = _mm256_unpackhi_epi16(t[ 0], t[ 2]);\
    r[ 2] = _mm256_unpacklo_epi16(t[ 1], t[ 3]);\
    r[ 3] = _mm256_unpackhi_epi16(t[ 1], t[ 3]);\
    r[ 4] = _mm256_unpacklo_epi16(t[ 4], t[ 6]);\
    r[ 5] = _mm256_unpackhi_epi16(t[ 4], t[ 6]);\
    r[ 6] = _mm256_unpacklo_epi16(t[ 5], t[ 7]);\
    r[ 7] = _mm256_unpackhi_epi16(t[ 5], t[ 7]);\
    r[ 8] = _mm256_unpacklo_epi16(t[ 8], t[10]);\
    r[ 9] = _mm256_unpackhi_epi16(t[ 8], t[10]);\
    r[10] = _mm256_unpacklo_epi16(t[ 9], t[11]);\
    r[11] = _mm256_unpackhi_epi16(t[ 9], t[11]);\
    r[12] = _mm256_unpacklo_epi16(t[12], t[14]);\
    r[13] = _mm256_unpackhi_epi16(t[12], t[14]);\
    r[14] = _mm256_unpacklo_epi16(t[13], t[15]);\
    r[15] = _mm256_unpackhi_epi16(t[13], t[15]);\
    t[ 0] = _mm256_unpacklo_epi32(r[ 0], r[ 4]);\
    t[ 1] = _mm256_unpackhi_epi32(r[ 0], r[ 4]);\
    t[ 2] = _mm256_unpacklo_epi32(r[ 1], r[ 5]);\
    t[ 3] = _mm256_unpackhi_epi32(r[ 1], r[ 5]);\
    t[ 4] = _mm256_unpacklo_epi32(r[ 2], r[ 6]);\
    t[ 5] = _mm256_unpackhi_epi32(r[ 2], r[ 6]);\
    t[ 6] = _mm256_unpacklo_epi32(r[ 3], r[ 7]);\
    t[ 7] = _mm256_unpackhi_epi32(r[ 3], r[ 7]);\
    t[ 8] = _mm256_unpacklo_epi32(r[ 8], r[12]);\
    t[ 9] = _mm256_unpackhi_epi32(r[ 8], r[12]);\
    t[10] = _mm256_unpacklo_epi32(r[ 9], r[13]);\
    t[11] = _mm256_unpackhi_epi32(r[ 9], r[13]);\
    t[12] = _mm256_unpacklo_epi32(r[10], r[14]);\
    t[13] = _mm256_unpackhi_epi32(r[10], r[14]);\
    t[14] = _mm256_unpacklo_epi32(r[11], r[15]);\
    t[15] = _mm256_unpackhi_epi32(r[11], r[15]);\
    r[ 0] = _mm256_unpacklo_epi64(t[ 0], t[ 8]);\
    r[ 1] = _mm256_unpackhi_epi64(t[ 0], t[ 8]);\
    r[ 2] = _mm256_unpacklo_epi64(t[ 1], t[ 9]);\
    r[ 3] = _mm256_unpackhi_epi64(t[ 1], t[ 9]);\
    r[ 4] = _mm256_unpacklo_epi64(t[ 2], t[10]);\
    r[ 5] = _mm256_unpackhi_epi64(t[ 2], t[10]);\
    r[ 6] = _mm256_unpacklo_epi64(t[ 3], t[11]);\
    r[ 7] = _mm256_unpackhi_epi64(t[ 3], t[11]);\
    r[ 8] = _mm256_unpacklo_epi64(t[ 4], t[12]);\
    r[ 9] = _mm256_unpackhi_epi64(t[ 4], t[12]);\
    r[10] = _mm256_unpacklo_epi64(t[ 5], t[13]);\
    r[11] = _mm256_unpackhi_epi64(t[ 5], t[13]);\
    r[12] = _mm256_unpacklo_epi64(t[ 6], t[14]);\
    r[13] = _mm256_unpackhi_epi64(t[ 6], t[14]);\
    r[14] = _mm256_unpacklo_epi64(t[ 7], t[15]);\
    r[15] = _mm256_unpackhi_epi64(t[ 7], t[15]);\
} while(0)



static inline
void transpose_16x16_x2_avx2(uint8_t* out0, uint8_t * out1, const uint8_t* in0 , const uint8_t * in1) {
    __m256i r[16], t[16];

    for (int i = 0; i < 16; ++i) {
        r[i] = _mm256_set_m128i( _mm_loadu_si128((const __m128i*)(in1 + i * 16)), _mm_loadu_si128((const __m128i*)(in0 + i * 16)) );
    }

    TRANSPOSE_16X16X2();

    for (int i = 0; i < 16; ++i) {
        _mm_storeu_si128((__m128i*)(out0 + i * 16), _mm256_castsi256_si128(r[i]));
        _mm_storeu_si128((__m128i*)(out1 + i * 16), _mm256_extracti128_si256(r[i],1));
    }
}



static inline
void transpose_16x16_avx2(uint8_t* out, const uint8_t* in) {
    __m256i r[8], t[8];

    // ── Load ──────────────────────────────────────────────────────────────
    // r[i] lo lane = row i,    r[i] hi lane = row i+8    (i = 0..7)
    for (int i = 0; i < 8; ++i)
        r[i] = _mm256_set_m128i(
                   _mm_loadu_si128((const __m128i*)(in + (i+8) * 16)),  // hi
                   _mm_loadu_si128((const __m128i*)(in + (i  ) * 16))); // lo

    // ── Phase 1: byte interleave ───────────────────────────────────────────
    t[0] = _mm256_unpacklo_epi8(r[0], r[1]);
    t[1] = _mm256_unpackhi_epi8(r[0], r[1]);
    t[2] = _mm256_unpacklo_epi8(r[2], r[3]);
    t[3] = _mm256_unpackhi_epi8(r[2], r[3]);
    t[4] = _mm256_unpacklo_epi8(r[4], r[5]);
    t[5] = _mm256_unpackhi_epi8(r[4], r[5]);
    t[6] = _mm256_unpacklo_epi8(r[6], r[7]);
    t[7] = _mm256_unpackhi_epi8(r[6], r[7]);

    // ── Phase 2: 16-bit interleave ─────────────────────────────────────────
    r[0] = _mm256_unpacklo_epi16(t[0], t[2]);
    r[1] = _mm256_unpackhi_epi16(t[0], t[2]);
    r[2] = _mm256_unpacklo_epi16(t[1], t[3]);
    r[3] = _mm256_unpackhi_epi16(t[1], t[3]);
    r[4] = _mm256_unpacklo_epi16(t[4], t[6]);
    r[5] = _mm256_unpackhi_epi16(t[4], t[6]);
    r[6] = _mm256_unpacklo_epi16(t[5], t[7]);
    r[7] = _mm256_unpackhi_epi16(t[5], t[7]);

    // ── Phase 3: 32-bit interleave ─────────────────────────────────────────
    t[0] = _mm256_unpacklo_epi32(r[0], r[4]);
    t[1] = _mm256_unpackhi_epi32(r[0], r[4]);
    t[2] = _mm256_unpacklo_epi32(r[1], r[5]);
    t[3] = _mm256_unpackhi_epi32(r[1], r[5]);
    t[4] = _mm256_unpacklo_epi32(r[2], r[6]);
    t[5] = _mm256_unpackhi_epi32(r[2], r[6]);
    t[6] = _mm256_unpacklo_epi32(r[3], r[7]);
    t[7] = _mm256_unpackhi_epi32(r[3], r[7]);

    // ── Phase 4: cross-lane shuffle to assemble complete output rows ───────
    // permute4x64 imm=0xD8 = 0b_11_01_10_00 → slot order [0,2,1,3]
    // lo128 becomes output row (2i), hi128 becomes output row (2i+1).
    for (int i = 0; i < 8; ++i)
        t[i] = _mm256_permute4x64_epi64(t[i], 0xD8);

    // ── Store: each 256-bit store writes two consecutive output rows ────────
    for (int i = 0; i < 8; ++i)
        _mm256_storeu_si256((__m256i*)(out + i * 32), t[i]);
}

static inline
void transpose_16x16( uint8_t * mat1 , const uint8_t * mat0) { transpose_16x16_avx2( mat1 , mat0 ); }


////////////////////

static inline
void transpose_32x32_avx2( uint8_t * mat1 , const uint8_t * mat0)
{
    __m256i r[16], t[16];

    for (int i = 0; i < 16; ++i) {
        r[i] = _mm256_set_m128i( _mm_loadu_si128((const __m128i*)(mat0 + i*32+16*32)), _mm_loadu_si128((const __m128i*)(mat0 + i*32)) );
    }

    TRANSPOSE_16X16X2();

    for (int i = 0; i < 16; ++i) {
        _mm256_storeu_si256((__m256i*)(mat1 + i * 32), r[i]);
    }

    for (int i = 0; i < 16; ++i) {
        r[i] = _mm256_set_m128i( _mm_loadu_si128((const __m128i*)(mat0 + i*32+16*32+16)), _mm_loadu_si128((const __m128i*)(mat0 + i*32+16)) );
    }

    TRANSPOSE_16X16X2();

    for (int i = 0; i < 16; ++i) {
        _mm256_storeu_si256((__m256i*)(mat1 + i*32+16*32), r[i]);
    }
}


static inline
void transpose_32x32( uint8_t * mat1 , const uint8_t * mat0) { transpose_32x32_avx2(mat1, mat0); }


////////////////////

// static inline
// void transpose_16x32_ref( uint8_t * mat1 , const uint8_t * mat0)
// {
//     for(int i=0;i<16;i++) {
//         for(int j=0;j<32;j++) {
//             mat1[i*32+j] = mat0[j*16+i];
//         }
//     }
// }

static inline
void transpose_16x32_avx2( uint8_t * mat1 , const uint8_t * mat0)
{
    __m256i r[16], t[16];

    for (int i = 0; i < 16; ++i) {
        r[i] = _mm256_set_m128i( _mm_loadu_si128((const __m128i*)(mat0 + i*16+16*16)), _mm_loadu_si128((const __m128i*)(mat0 + i*16)) );
    }
    TRANSPOSE_16X16X2();
    for (int i = 0; i < 16; ++i) {
        _mm256_storeu_si256((__m256i*)(mat1 + i*32), r[i]);
    }
}

static inline
void transpose_16x32( uint8_t * mat1 , const uint8_t * mat0) { transpose_16x32_avx2(mat1,mat0); }

// static inline
// void transpose_32x16_ref( uint8_t * mat1 , const uint8_t * mat0)
// {
//     for(int i=0;i<32;i++) {
//         for(int j=0;j<16;j++) {
//             mat1[i*16+j] = mat0[j*32+i];
//         }
//     }
// }

static inline
void transpose_32x16_avx2( uint8_t * mat1 , const uint8_t * mat0)
{
    __m256i r[16], t[16];

    for (int i = 0; i < 16; ++i) {
        r[i] = _mm256_loadu_si256((__m256i*)(mat0 + i*32));
    }
    TRANSPOSE_16X16X2();

    for (int i = 0; i < 16; i+=4) {
        __m256i o0 = _mm256_permute2x128_si256( r[i+0], r[i+1], 0x20 );
        __m256i o1 = _mm256_permute2x128_si256( r[i+2], r[i+3], 0x20 );
        __m256i o2 = _mm256_permute2x128_si256( r[i+0], r[i+1], 0x31 );
        __m256i o3 = _mm256_permute2x128_si256( r[i+2], r[i+3], 0x31 );

        int i_2 = i/2;
        _mm256_storeu_si256((__m256i*)(mat1 + i_2    *32), o0 );
        _mm256_storeu_si256((__m256i*)(mat1 + (i_2+1)*32), o1 );
        _mm256_storeu_si256((__m256i*)(mat1 + (i_2+8)*32), o2 );
        _mm256_storeu_si256((__m256i*)(mat1 + (i_2+9)*32), o3 );

    }
}

static inline
void transpose_32x16( uint8_t * mat1 , const uint8_t * mat0) { transpose_32x16_avx2(mat1,mat0); }


////////////////////////////////////////////////

#define _KARATSUBA_

#if defined(_KARATSUBA_)

#include "karatsuba_polymul_gfni.h"


#else

static void _fft_polymul_16( uint8_t * c0 , uint8_t * c1 , uint8_t * a0 , uint8_t * a1 , uint8_t * b0 , uint8_t * b1 )
{
    // basis conversion
    bc_256( a0,16 ); memcpy( a0+32*16 , a0 , 32*16 );
    bc_256( a1,16 ); memcpy( a1+32*16 , a1 , 32*16 );
    bc_256( b0,16 ); memcpy( b0+32*16 , b0 , 32*16 );
    bc_256( b1,16 ); memcpy( b1+32*16 , b1 , 32*16 );

    btfy_gf256x2_batch32( a0 , a1 , 4 , 0 );
    btfy_gf256x2_batch32( a0+32*16 , a1+32*16 , 4 , 16 );
    btfy_gf256x2_batch32( b0 , b1 , 4 , 0 );
    btfy_gf256x2_batch32( b0+32*16 , b1+32*16 , 4 , 16 );

    // point-wise multiplication
    gf256x2v_mul( c0 , c1 , a0 , a1 , b0 , b1 , 32*16*2 );

    ibtfy_gf256x2_batch32( c0 , c1 , 5 , 0 );
    ibc_256( c0 , 32 );
    ibc_256( c1 , 32 );
}



static void _fft_polymul_32( uint8_t * c0 , uint8_t * c1 , uint8_t * a0 , uint8_t * a1 , uint8_t * b0 , uint8_t * b1 )
{
    // basis conversion
    bc_256( a0,32 ); memcpy( a0+32*32 , a0 , 32*32 );
    bc_256( a1,32 ); memcpy( a1+32*32 , a1 , 32*32 );
    bc_256( b0,32 ); memcpy( b0+32*32 , b0 , 32*32 );
    bc_256( b1,32 ); memcpy( b1+32*32 , b1 , 32*32 );

    btfy_gf256x2_batch32( a0 , a1 , 5 , 0 );
    btfy_gf256x2_batch32( a0+32*32 , a1+32*32 , 5 , 32 );
    btfy_gf256x2_batch32( b0 , b1 , 5 , 0 );
    btfy_gf256x2_batch32( b0+32*32 , b1+32*32 , 5 , 32 );

    // point-wise multiplication
    gf256x2v_mul( c0 , c1 , a0 , a1 , b0 , b1 , 32*32*2 );

    ibtfy_gf256x2_batch32( c0 , c1 , 6 , 0 );
    ibc_256( c0 , 64 );
    ibc_256( c1 , 64 );
}



static void _fft_polymul_64( uint8_t * c0 , uint8_t * c1 , uint8_t * a0 , uint8_t * a1 , uint8_t * b0 , uint8_t * b1 )
{
    // basis conversion
    bc_256( a0,64 ); memcpy( a0+32*64 , a0 , 32*64 );
    bc_256( a1,64 ); memcpy( a1+32*64 , a1 , 32*64 );
    bc_256( b0,64 ); memcpy( b0+32*64 , b0 , 32*64 );
    bc_256( b1,64 ); memcpy( b1+32*64 , b1 , 32*64 );

    btfy_gf256x2_batch32( a0 , a1 , 6 , 0 );
    btfy_gf256x2_batch32( a0+32*64 , a1+32*64 , 6 , 64 );
    btfy_gf256x2_batch32( b0 , b1 , 6 , 0 );
    btfy_gf256x2_batch32( b0+32*64 , b1+32*64 , 6 , 64 );

    // point-wise multiplication
    gf256x2v_mul( c0 , c1 , a0 , a1 , b0 , b1 , 32*128 );

    ibtfy_gf256x2_batch32( c0 , c1 , 7 , 0 );
    ibc_256( c0 , 128 );
    ibc_256( c1 , 128 );
}

#endif


static
void polyring_d16_mul_x32( uint8_t * polyring_c0_d16 , uint8_t * polyring_c1_d16
    , const uint8_t * polyring_a0_d16 , const uint8_t * polyring_a1_d16 
    , const uint8_t * polyring_b0_d16 , const uint8_t * polyring_b1_d16 , __m256i idx0 , __m256i idx1 , __m256i idx1_0x20 , int offset )
{
    __m256i _a0[32];
    __m256i _a1[32];
    __m256i _b0[32];
    __m256i _b1[32];
    __m256i _c0[32];
    __m256i _c1[32];
    uint8_t *a0 = (uint8_t*)_a0;
    uint8_t *a1 = (uint8_t*)_a1;
    uint8_t *b0 = (uint8_t*)_b0;
    uint8_t *b1 = (uint8_t*)_b1;
    uint8_t *c0 = (uint8_t*)_c0;
    uint8_t *c1 = (uint8_t*)_c1;

    transpose_16x32( a0 , polyring_a0_d16 );
    transpose_16x32( a1 , polyring_a1_d16 );
    transpose_16x32( b0 , polyring_b0_d16 );
    transpose_16x32( b1 , polyring_b1_d16 );

#if defined(_KARATSUBA_)
    _kara_polymul_16( _c0 , _c1 , _a0 , _a1 , _b0 , _b1 );
#else
    _fft_polymul_16( c0 , c1 , a0 , a1 , b0 , b1 );
#endif

    idx0 ^= _mm256_load_si256((const __m256i*)&_cidx_to_gf256[offset]);
    __m256i idx0_idx1 = idx0 ^ idx1;
    // reduce
    for(int i=0;i<15;i++) {
        __m256i rr2 = _mm256_gf2p8mul_epi8(_c1[16+i], idx1_0x20 );
        __m256i rr0 = _mm256_gf2p8mul_epi8(_c0[16+i], idx0 );
        __m256i rr1 = _mm256_gf2p8mul_epi8(_c0[16+i]^_c1[16+i], idx0_idx1 );
        _c0[i] ^= rr0^rr2;
        _c1[i] ^= rr1^rr0;
    }

    transpose_32x16( polyring_c0_d16 , c0 );
    transpose_32x16( polyring_c1_d16 , c1 );
}

///
/// @brief polynomial multiplication in GF(2^16)[x]/< x^16 + (cidx_offset+[0...n_batch-1]) >  <-- mod x^16 + cidx_offset , ... , mod x^16 + cidx_offset+n_batch-1
///
/// @param c0 [out] byte0 of gf256x2 polynomials of degree 15
/// @param c1 [out] byte1 of gf256x2 polynomials of degree 15
/// @param a0 [in]  byte0 of gf256x2 polynomials of degree 15
/// @param a1 [in]  byte1 of gf256x2 polynomials of degree 15
/// @param b0 [in]  byte0 of gf256x2 polynomials of degree 15
/// @param b1 [in]  byte1 of gf256x2 polynomials of degree 15
/// @param n_batch [in]  number of batches, which should be multple of 32
/// @param reduce_gf [in]  reduce_gf
void polyring_d16_mul_batch( uint8_t * c0 , uint8_t * c1
    , const uint8_t * a0 , const uint8_t * a1
    , const uint8_t * b0 , const uint8_t * b1
    , unsigned n_batch , uint16_t reduce_gf )
{
    __m256i idx0 = _mm256_set1_epi8(reduce_gf&0xff);
    __m256i idx1 = _mm256_set1_epi8(reduce_gf>>8);
    __m256i idx1_0x20 = _mm256_gf2p8mul_epi8(idx1,_mm256_set1_epi8(0x20));
    for(unsigned i=0;i<n_batch;i+=32) {
        polyring_d16_mul_x32( c0+i*16 , c1+i*16 , a0+i*16, a1+i*16, b0+i*16, b1+i*16, idx0 , idx1 , idx1_0x20 , i );
    }
}


//////////////////////////////////////



static
void polyring_d32_mul_x32( uint8_t * polyring_c0_x32 , uint8_t * polyring_c1_x32
    , const uint8_t * polyring_a0_x32 , const uint8_t * polyring_a1_x32 
    , const uint8_t * polyring_b0_x32 , const uint8_t * polyring_b1_x32 , __m256i idx0 , __m256i idx1 , __m256i idx1_0x20 , int offset )
{
    __m256i _a0[64];
    __m256i _a1[64];
    __m256i _b0[64];
    __m256i _b1[64];
    __m256i _c0[64];
    __m256i _c1[64];
    uint8_t *a0 = (uint8_t*)_a0;
    uint8_t *a1 = (uint8_t*)_a1;
    uint8_t *b0 = (uint8_t*)_b0;
    uint8_t *b1 = (uint8_t*)_b1;
    uint8_t *c0 = (uint8_t*)_c0;
    uint8_t *c1 = (uint8_t*)_c1;

    transpose_32x32( a0 , polyring_a0_x32 );
    transpose_32x32( a1 , polyring_a1_x32 );
    transpose_32x32( b0 , polyring_b0_x32 );
    transpose_32x32( b1 , polyring_b1_x32 );

#if defined(_KARATSUBA_)
    _kara_polymul_32( _c0 , _c1 , _a0 , _a1 , _b0 , _b1 );
#else
    _fft_polymul_32( c0 , c1 , a0 , a1 , b0 , b1 );
#endif

    idx0 ^= _mm256_load_si256((const __m256i*)&_cidx_to_gf256[offset]);
    __m256i idx0_idx1 = idx0 ^ idx1;
    // reduce
    for(int i=0;i<31;i++) {
        __m256i rr2 = _mm256_gf2p8mul_epi8(_c1[32+i], idx1_0x20 );
        __m256i rr0 = _mm256_gf2p8mul_epi8(_c0[32+i], idx0 );
        __m256i rr1 = _mm256_gf2p8mul_epi8(_c0[32+i]^_c1[32+i], idx0_idx1 );
        _c0[i] ^= rr0^rr2;
        _c1[i] ^= rr1^rr0;
    }

    transpose_32x32( polyring_c0_x32 , c0 );
    transpose_32x32( polyring_c1_x32 , c1 );
}

///
/// @brief polynomial multiplication in GF(2^16)[x]/< x^32 + (cidx_offset+[0...n_batch-1]) >  <-- mod x^32 + cidx_offset , ... , mod x^32 + cidx_offset+n_batch-1
///
/// @param c0 [out] byte0 of gf256x2 polynomials of degree 31
/// @param c1 [out] byte1 of gf256x2 polynomials of degree 31
/// @param a0 [in]  byte0 of gf256x2 polynomials of degree 31
/// @param a1 [in]  byte1 of gf256x2 polynomials of degree 31
/// @param b0 [in]  byte0 of gf256x2 polynomials of degree 31
/// @param b1 [in]  byte1 of gf256x2 polynomials of degree 31
/// @param n_batch [in]  number of batches, which should be multple of 32
/// @param reduce_gf [in]  reduce_gf
void polyring_d32_mul_batch( uint8_t * c0 , uint8_t * c1
    , const uint8_t * a0 , const uint8_t * a1
    , const uint8_t * b0 , const uint8_t * b1
    , unsigned n_batch , uint16_t reduce_gf )
{
    __m256i idx0 = _mm256_set1_epi8(reduce_gf&0xff);
    __m256i idx1 = _mm256_set1_epi8(reduce_gf>>8);
    __m256i idx1_0x20 = _mm256_gf2p8mul_epi8(idx1,_mm256_set1_epi8(0x20));
    for(unsigned i=0;i<n_batch;i+=32) {
        polyring_d32_mul_x32( c0+i*32 , c1+i*32 , a0+i*32, a1+i*32, b0+i*32, b1+i*32, idx0 , idx1 , idx1_0x20 , i );
    }
}


////////////////////////////////////////////

#include "gf256_addfft.h"

static inline
void polyring_d64_mul_x2( uint8_t * polyring_c0_d64 , uint8_t * polyring_c1_d64
    , const uint8_t * polyring_a0_d64 , const uint8_t * polyring_a1_d64 
    , const uint8_t * polyring_b0_d64 , const uint8_t * polyring_b1_d64 , __m256i _idx0 , __m256i idx1 , __m256i idx1_0x20 , int offset )
{
    uint8_t a0fft[256] __attribute__((aligned(32)));
    uint8_t a1fft[256] __attribute__((aligned(32)));
    uint8_t b0fft[256] __attribute__((aligned(32)));
    uint8_t b1fft[256] __attribute__((aligned(32)));
    uint8_t c0fft[256] __attribute__((aligned(32)));
    uint8_t c1fft[256] __attribute__((aligned(32)));

    addfft_forward_gf256x128_deg64_x2( a0fft , polyring_a0_d64 );
    addfft_forward_gf256x128_deg64_x2( a1fft , polyring_a1_d64 );
    addfft_forward_gf256x128_deg64_x2( b0fft , polyring_b0_d64 );
    addfft_forward_gf256x128_deg64_x2( b1fft , polyring_b1_d64 );

    gf256x2v_mul( c0fft , c1fft , a0fft , a1fft , b0fft , b1fft , 256 );

    addfft_inverse_gf256x128_x2( a0fft , c0fft );
    addfft_inverse_gf256x128_x2( a1fft , c1fft );

    // reduce
    __m256i idx0 = _mm256_set1_epi8(_cidx_to_gf256[offset])^_idx0;
    __m256i idx0_idx1 = idx0 ^ idx1;
    __m256i ymm_c0_0,ymm_c0_1,ymm_c0_2,ymm_c0_3;
    __m256i ymm_c1_0,ymm_c1_1,ymm_c1_2,ymm_c1_3;
    __m256i rr0,rr1,rr2;

    ymm_c0_0 = _mm256_load_si256( (__m256i*)( a0fft+ 0 ) );
    ymm_c0_1 = _mm256_load_si256( (__m256i*)( a0fft+32 ) );
    ymm_c0_2 = _mm256_load_si256( (__m256i*)( a0fft+64 ) );
    ymm_c0_3 = _mm256_load_si256( (__m256i*)( a0fft+96 ) );
    ymm_c1_0 = _mm256_load_si256( (__m256i*)( a1fft+ 0 ) );
    ymm_c1_1 = _mm256_load_si256( (__m256i*)( a1fft+32 ) );
    ymm_c1_2 = _mm256_load_si256( (__m256i*)( a1fft+64 ) );
    ymm_c1_3 = _mm256_load_si256( (__m256i*)( a1fft+96 ) );

    rr0 = _mm256_gf2p8mul_epi8(ymm_c0_3, idx0);
    rr2 = _mm256_gf2p8mul_epi8(ymm_c1_3, idx1_0x20);
    rr1 = _mm256_gf2p8mul_epi8(ymm_c0_3^ymm_c1_3, idx0_idx1);
    ymm_c0_1 ^= rr0 ^ rr2;
    ymm_c1_1 ^= rr1 ^ rr0;
    rr0 = _mm256_gf2p8mul_epi8(ymm_c0_2, idx0);
    rr2 = _mm256_gf2p8mul_epi8(ymm_c1_2, idx1_0x20);
    rr1 = _mm256_gf2p8mul_epi8(ymm_c0_2^ymm_c1_2, idx0_idx1);
    ymm_c0_0 ^= rr0 ^ rr2;
    ymm_c1_0 ^= rr1 ^ rr0;

    _mm256_storeu_si256( (__m256i*)(polyring_c0_d64+0)  , ymm_c0_0 );
    _mm256_storeu_si256( (__m256i*)(polyring_c0_d64+32) , ymm_c0_1 );
    _mm256_storeu_si256( (__m256i*)(polyring_c1_d64+0)  , ymm_c1_0 );
    _mm256_storeu_si256( (__m256i*)(polyring_c1_d64+32) , ymm_c1_1 );

    ymm_c0_0 = _mm256_load_si256( (__m256i*)( a0fft+128+ 0 ) );
    ymm_c0_1 = _mm256_load_si256( (__m256i*)( a0fft+128+32 ) );
    ymm_c0_2 = _mm256_load_si256( (__m256i*)( a0fft+128+64 ) );
    ymm_c0_3 = _mm256_load_si256( (__m256i*)( a0fft+128+96 ) );
    ymm_c1_0 = _mm256_load_si256( (__m256i*)( a1fft+128+ 0 ) );
    ymm_c1_1 = _mm256_load_si256( (__m256i*)( a1fft+128+32 ) );
    ymm_c1_2 = _mm256_load_si256( (__m256i*)( a1fft+128+64 ) );
    ymm_c1_3 = _mm256_load_si256( (__m256i*)( a1fft+128+96 ) );

    idx0 ^= _mm256_set1_epi8(1);
    idx0_idx1 ^= _mm256_set1_epi8(1);

    rr0 = _mm256_gf2p8mul_epi8(ymm_c0_3, idx0);
    rr2 = _mm256_gf2p8mul_epi8(ymm_c1_3, idx1_0x20);
    rr1 = _mm256_gf2p8mul_epi8(ymm_c0_3^ymm_c1_3, idx0_idx1);
    ymm_c0_1 ^= rr0 ^ rr2;
    ymm_c1_1 ^= rr1 ^ rr0;
    rr0 = _mm256_gf2p8mul_epi8(ymm_c0_2, idx0);
    rr2 = _mm256_gf2p8mul_epi8(ymm_c1_2, idx1_0x20);
    rr1 = _mm256_gf2p8mul_epi8(ymm_c0_2^ymm_c1_2, idx0_idx1);
    ymm_c0_0 ^= rr0 ^ rr2;
    ymm_c1_0 ^= rr1 ^ rr0;

    _mm256_storeu_si256( (__m256i*)(polyring_c0_d64+64+0)  , ymm_c0_0 );
    _mm256_storeu_si256( (__m256i*)(polyring_c0_d64+64+32) , ymm_c0_1 );
    _mm256_storeu_si256( (__m256i*)(polyring_c1_d64+64+0)  , ymm_c1_0 );
    _mm256_storeu_si256( (__m256i*)(polyring_c1_d64+64+32) , ymm_c1_1 );
}

///
/// @brief polynomial multiplication in GF(2^16)[x]/< x^64 + (cidx_offset+[0...n_batch-1]) >  <-- mod x^64 + cidx_offset , ... , mod x^64 + cidx_offset+n_batch-1
///
/// @param c0 [out] byte0 of gf256x2 polynomials of degree 63
/// @param c1 [out] byte1 of gf256x2 polynomials of degree 63
/// @param a0 [in]  byte0 of gf256x2 polynomials of degree 63
/// @param a1 [in]  byte1 of gf256x2 polynomials of degree 63
/// @param b0 [in]  byte0 of gf256x2 polynomials of degree 63
/// @param b1 [in]  byte1 of gf256x2 polynomials of degree 63
/// @param n_batch [in]  number of batches, which should be multple of 32
/// @param reduce_gf [in]  reduce_gf
void polyring_d64_mul_batch( uint8_t * c0 , uint8_t * c1
    , const uint8_t * a0 , const uint8_t * a1
    , const uint8_t * b0 , const uint8_t * b1
    , unsigned n_batch , uint16_t reduce_gf )
{
    __m256i idx0 = _mm256_set1_epi8(reduce_gf&0xff);
    __m256i idx1 = _mm256_set1_epi8(reduce_gf>>8);
    __m256i idx1_0x20 = _mm256_gf2p8mul_epi8(idx1,_mm256_set1_epi8(0x20));
    for(unsigned i=0;i<n_batch;i+=2) {
        polyring_d64_mul_x2( c0+i*64 , c1+i*64 , a0+i*64, a1+i*64, b0+i*64, b1+i*64, idx0 , idx1 , idx1_0x20 , i );
    }
}


