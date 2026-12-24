
#include <string.h>

#include "polyring_gf256x2_mul.h"
#include "cidx_to_gf256x2.h"
#include "gf256.h"
#include "bc_128.h"
#include "bc_256.h"
#include "btfy_gf256x2_batch.h"

#include "gf256v_neon.h"
#include "cidx_to_gf256x2_neon.h"

#include <arm_neon.h>
#include <stdint.h>


#define TRN_8(a, b, t1, t2) do { \
    t1 = vtrn1q_u8(a, b); \
    t2 = vtrn2q_u8(a, b); \
} while(0)

#define TRN_16(a, b, t1, t2) do { \
    t1 = vreinterpretq_u8_u16(vtrn1q_u16(vreinterpretq_u16_u8(a), vreinterpretq_u16_u8(b))); \
    t2 = vreinterpretq_u8_u16(vtrn2q_u16(vreinterpretq_u16_u8(a), vreinterpretq_u16_u8(b))); \
} while(0)

#define TRN_32(a, b, t1, t2) do { \
    t1 = vreinterpretq_u8_u32(vtrn1q_u32(vreinterpretq_u32_u8(a), vreinterpretq_u32_u8(b))); \
    t2 = vreinterpretq_u8_u32(vtrn2q_u32(vreinterpretq_u32_u8(a), vreinterpretq_u32_u8(b))); \
} while(0)

#define TRN_64(a, b, t1, t2) do { \
    t1 = vreinterpretq_u8_u64(vtrn1q_u64(vreinterpretq_u64_u8(a), vreinterpretq_u64_u8(b))); \
    t2 = vreinterpretq_u8_u64(vtrn2q_u64(vreinterpretq_u64_u8(a), vreinterpretq_u64_u8(b))); \
} while(0)

#define TRANSPOSE_16X16() do {\
    TRN_8(r[ 0], r[ 1], t[ 0], t[ 1]);\
    TRN_8(r[ 2], r[ 3], t[ 2], t[ 3]);\
    TRN_8(r[ 4], r[ 5], t[ 4], t[ 5]);\
    TRN_8(r[ 6], r[ 7], t[ 6], t[ 7]);\
    TRN_8(r[ 8], r[ 9], t[ 8], t[ 9]);\
    TRN_8(r[10], r[11], t[10], t[11]);\
    TRN_8(r[12], r[13], t[12], t[13]);\
    TRN_8(r[14], r[15], t[14], t[15]);\
    TRN_16(t[ 0], t[ 2], r[ 0], r[ 2]);\
    TRN_16(t[ 1], t[ 3], r[ 1], r[ 3]);\
    TRN_16(t[ 4], t[ 6], r[ 4], r[ 6]);\
    TRN_16(t[ 5], t[ 7], r[ 5], r[ 7]);\
    TRN_16(t[ 8], t[10], r[ 8], r[10]);\
    TRN_16(t[ 9], t[11], r[ 9], r[11]);\
    TRN_16(t[12], t[14], r[12], r[14]);\
    TRN_16(t[13], t[15], r[13], r[15]);\
    TRN_32(r[ 0], r[ 4], t[ 0], t[ 4]);\
    TRN_32(r[ 1], r[ 5], t[ 1], t[ 5]);\
    TRN_32(r[ 2], r[ 6], t[ 2], t[ 6]);\
    TRN_32(r[ 3], r[ 7], t[ 3], t[ 7]);\
    TRN_32(r[ 8], r[12], t[ 8], t[12]);\
    TRN_32(r[ 9], r[13], t[ 9], t[13]);\
    TRN_32(r[10], r[14], t[10], t[14]);\
    TRN_32(r[11], r[15], t[11], t[15]);\
    TRN_64(t[ 0], t[ 8], r[ 0], r[ 8]);\
    TRN_64(t[ 1], t[ 9], r[ 1], r[ 9]);\
    TRN_64(t[ 2], t[10], r[ 2], r[10]);\
    TRN_64(t[ 3], t[11], r[ 3], r[11]);\
    TRN_64(t[ 4], t[12], r[ 4], r[12]);\
    TRN_64(t[ 5], t[13], r[ 5], r[13]);\
    TRN_64(t[ 6], t[14], r[ 6], r[14]);\
    TRN_64(t[ 7], t[15], r[ 7], r[15]);\
} while(0)


static inline
void transpose_16x16_neon(uint8_t* out, const uint8_t* in) {
    uint8x16_t r[16], t[16];

    for (int i = 0; i < 16; ++i)
        r[i] = vld1q_u8(in + i * 16);

    TRANSPOSE_16X16();

    for (int i = 0; i < 16; ++i)
        vst1q_u8(out + i * 16, r[i]);
}

// static inline
// void transpose_16x16_ref( uint8_t * mat1 , const uint8_t * mat0)
// {
//     for(int i=0;i<16;i++) {
//         for(int j=0;j<16;j++) {
//             mat1[i*16+j] = mat0[j*16+i];
//         }
//     }
// }

static inline
void transpose_16x16( uint8_t * mat1 , const uint8_t * mat0) { transpose_16x16_neon( mat1 , mat0 ); }


////////////////////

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
void transpose_32x16_neon(uint8_t* out, const uint8_t* in) {
    uint8x16_t r[16], t[16];

    for (int i = 0; i < 16; ++i)
        r[i] = vld1q_u8(in + i * 32);

    TRANSPOSE_16X16();

    for (int i = 0; i < 16; ++i)
        vst1q_u8(out + i * 16, r[i]);

    out += 16*16;
    for (int i = 0; i < 16; ++i)
        r[i] = vld1q_u8(in + i * 32 + 16);

    TRANSPOSE_16X16();

    for (int i = 0; i < 16; ++i)
        vst1q_u8(out + i * 16, r[i]);
}

static inline
void transpose_32x16( uint8_t * mat1 , const uint8_t * mat0) { transpose_32x16_neon(mat1,mat0); }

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
void transpose_16x32_neon(uint8_t* out, const uint8_t* in) {
    uint8x16_t r[16], t[16];

    for (int i = 0; i < 16; ++i)
        r[i] = vld1q_u8(in + i * 16);

    TRANSPOSE_16X16();

    for (int i = 0; i < 16; ++i)
        vst1q_u8(out + i * 32, r[i]);

    in += 16*16;
    for (int i = 0; i < 16; ++i)
        r[i] = vld1q_u8(in + i * 16);

    TRANSPOSE_16X16();

    for (int i = 0; i < 16; ++i)
        vst1q_u8(out + i * 32 + 16, r[i]);
}

static inline
void transpose_16x32( uint8_t * mat1 , const uint8_t * mat0) { transpose_16x32_neon(mat1,mat0); }


////////////////////////////////////////////////




#define _KARATSUBA_

#if defined(_KARATSUBA_)

#include "karatsuba_polymul_neon.h"

#else

// batch 16
static void _fft_polymul_16( uint8_t * c0 , uint8_t * c1 , uint8_t * a0 , uint8_t * a1 , uint8_t * b0 , uint8_t * b1 )
{
    // basis conversion
    bc_128( a0,16 ); memcpy( a0+16*16 , a0 , 16*16 );
    bc_128( a1,16 ); memcpy( a1+16*16 , a1 , 16*16 );
    bc_128( b0,16 ); memcpy( b0+16*16 , b0 , 16*16 );
    bc_128( b1,16 ); memcpy( b1+16*16 , b1 , 16*16 );

    btfy_gf256x2_batch16( a0 , a1 , 4 , 0 );
    btfy_gf256x2_batch16( a0+16*16 , a1+16*16 , 4 , 16 );
    btfy_gf256x2_batch16( b0 , b1 , 4 , 0 );
    btfy_gf256x2_batch16( b0+16*16 , b1+16*16 , 4 , 16 );

    // point-wise multiplication
    gf256x2v_mul( c0 , c1 , a0 , a1 , b0 , b1 , 16*16*2 );

    ibtfy_gf256x2_batch16( c0 , c1 , 5 , 0 );
    ibc_128( c0 , 32 );
    ibc_128( c1 , 32 );
}

// batch 16
static void _fft_polymul_32( uint8_t * c0 , uint8_t * c1 , uint8_t * a0 , uint8_t * a1 , uint8_t * b0 , uint8_t * b1 )
{
    // basis conversion
    bc_128( a0,32 ); memcpy( a0+16*32 , a0 , 16*32 );
    bc_128( a1,32 ); memcpy( a1+16*32 , a1 , 16*32 );
    bc_128( b0,32 ); memcpy( b0+16*32 , b0 , 16*32 );
    bc_128( b1,32 ); memcpy( b1+16*32 , b1 , 16*32 );

    btfy_gf256x2_batch16( a0 , a1 , 5 , 0 );
    btfy_gf256x2_batch16( a0+16*32 , a1+16*32 , 5 , 32 );
    btfy_gf256x2_batch16( b0 , b1 , 5 , 0 );
    btfy_gf256x2_batch16( b0+16*32 , b1+16*32 , 5 , 32 );

    // point-wise multiplication
    gf256x2v_mul( c0 , c1 , a0 , a1 , b0 , b1 , 16*32*2 );

    ibtfy_gf256x2_batch16( c0 , c1 , 6 , 0 );
    ibc_128( c0 , 64 );
    ibc_128( c1 , 64 );
}

// batch 16
static void _fft_polymul_64( uint8_t * c0 , uint8_t * c1 , uint8_t * a0 , uint8_t * a1 , uint8_t * b0 , uint8_t * b1 )
{
    // basis conversion
    bc_128( a0,64 ); memcpy( a0+16*64 , a0 , 16*64 );
    bc_128( a1,64 ); memcpy( a1+16*64 , a1 , 16*64 );
    bc_128( b0,64 ); memcpy( b0+16*64 , b0 , 16*64 );
    bc_128( b1,64 ); memcpy( b1+16*64 , b1 , 16*64 );

    btfy_gf256x2_batch16( a0 , a1 , 6 , 0 );
    btfy_gf256x2_batch16( a0+16*64 , a1+16*64 , 6 , 64 );
    btfy_gf256x2_batch16( b0 , b1 , 6 , 0 );
    btfy_gf256x2_batch16( b0+16*64 , b1+16*64 , 6 , 64 );

    // point-wise multiplication
    gf256x2v_mul( c0 , c1 , a0 , a1 , b0 , b1 , 16*64*2 );

    ibtfy_gf256x2_batch16( c0 , c1 , 7 , 0 );
    ibc_128( c0 , 128 );
    ibc_128( c1 , 128 );
}

#endif

static
void polyring_d16_mul_x16( uint8_t * polyring_c0_d16 , uint8_t * polyring_c1_d16
    , const uint8_t * polyring_a0_d16 , const uint8_t * polyring_a1_d16 
    , const uint8_t * polyring_b0_d16 , const uint8_t * polyring_b1_d16 , uint8x16_t idx0 , uint8x16_t idx1 , int offset )
{
#if defined(_KARATSUBA_)
    uint8x16_t _a0[16];
    uint8x16_t _a1[16];
    uint8x16_t _b0[16];
    uint8x16_t _b1[16];
    uint8x16_t _c0[32];
    uint8x16_t _c1[32];
#else
    uint8x16_t _a0[32];
    uint8x16_t _a1[32];
    uint8x16_t _b0[32];
    uint8x16_t _b1[32];
    uint8x16_t _c0[32];
    uint8x16_t _c1[32];
#endif
    uint8_t *a0 = (uint8_t*)_a0;
    uint8_t *a1 = (uint8_t*)_a1;
    uint8_t *b0 = (uint8_t*)_b0;
    uint8_t *b1 = (uint8_t*)_b1;
    uint8_t *c0 = (uint8_t*)_c0;
    uint8_t *c1 = (uint8_t*)_c1;

    transpose_16x16( a0 , polyring_a0_d16 );
    transpose_16x16( a1 , polyring_a1_d16 );
    transpose_16x16( b0 , polyring_b0_d16 );
    transpose_16x16( b1 , polyring_b1_d16 );

#if defined(_KARATSUBA_)
    _kara_polymul_16( _c0 , _c1 , _a0 , _a1 , _b0 , _b1 );
#else
    _fft_polymul_16( c0 , c1 , a0 , a1 , b0 , b1 );
#endif
    idx0 ^= vld1q_u8((const uint8_t*)&_cidx_to_gf256[offset]);
    // reduce
    for(int i=0;i<15;i++) {
        uint8x16x2_t rr0 = _gf256x2v_mul( _c0[16+i] , _c1[16+i] , idx0 , idx1 );;
        _c0[i] ^= rr0.val[0];
        _c1[i] ^= rr0.val[1];
    }

    transpose_16x16( polyring_c0_d16 , c0 );
    transpose_16x16( polyring_c1_d16 , c1 );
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
    uint8x16_t idx0 = vdupq_n_u8(reduce_gf&0xff);
    uint8x16_t idx1 = vdupq_n_u8(reduce_gf>>8);
    for(unsigned i=0;i<n_batch;i+=16) {
        polyring_d16_mul_x16( c0+i*16 , c1+i*16 , a0+i*16, a1+i*16, b0+i*16, b1+i*16, idx0 , idx1 , i );
    }
}


//////////////////////////////////////


static
void polyring_d32_mul_x16( uint8_t * polyring_c0_d32 , uint8_t * polyring_c1_d32
    , const uint8_t * polyring_a0_d32 , const uint8_t * polyring_a1_d32 
    , const uint8_t * polyring_b0_d32 , const uint8_t * polyring_b1_d32 , uint8x16_t idx0 , uint8x16_t idx1 , int offset )
{
#if defined(_KARATSUBA_)
    uint8x16_t _a0[32];
    uint8x16_t _a1[32];
    uint8x16_t _b0[32];
    uint8x16_t _b1[32];
    uint8x16_t _c0[64];
    uint8x16_t _c1[64];
#else
    uint8x16_t _a0[64];
    uint8x16_t _a1[64];
    uint8x16_t _b0[64];
    uint8x16_t _b1[64];
    uint8x16_t _c0[64];
    uint8x16_t _c1[64];
#endif
    uint8_t *a0 = (uint8_t*)_a0;
    uint8_t *a1 = (uint8_t*)_a1;
    uint8_t *b0 = (uint8_t*)_b0;
    uint8_t *b1 = (uint8_t*)_b1;
    uint8_t *c0 = (uint8_t*)_c0;
    uint8_t *c1 = (uint8_t*)_c1;

    transpose_32x16( a0 , polyring_a0_d32 );
    transpose_32x16( a1 , polyring_a1_d32 );
    transpose_32x16( b0 , polyring_b0_d32 );
    transpose_32x16( b1 , polyring_b1_d32 );

#if defined(_KARATSUBA_)
    _kara_polymul_32( _c0 , _c1 , _a0 , _a1 , _b0 , _b1 );
#else
    _fft_polymul_32( c0 , c1 , a0 , a1 , b0 , b1 );
#endif
    idx0 ^= vld1q_u8((const uint8_t*)&_cidx_to_gf256[offset]);
    // reduce
    for(int i=0;i<31;i++) {
        uint8x16x2_t rr0 = _gf256x2v_mul( _c0[32+i] , _c1[32+i] , idx0 , idx1 );;
        _c0[i] ^= rr0.val[0];
        _c1[i] ^= rr0.val[1];
    }

    transpose_16x32( polyring_c0_d32 , c0 );
    transpose_16x32( polyring_c1_d32 , c1 );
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
    uint8x16_t idx0 = vdupq_n_u8(reduce_gf&0xff);
    uint8x16_t idx1 = vdupq_n_u8(reduce_gf>>8);
    for(unsigned i=0;i<n_batch;i+=16) {
        polyring_d32_mul_x16( c0+i*32 , c1+i*32 , a0+i*32, a1+i*32, b0+i*32, b1+i*32, idx0 , idx1 , i );
    }
}

////////////////////////////////////////////


#include "gf256_addfft.h"

static inline
void polyring_d64_mul_x2( uint8_t * polyring_c0_d64 , uint8_t * polyring_c1_d64
    , const uint8_t * polyring_a0_d64 , const uint8_t * polyring_a1_d64 
    , const uint8_t * polyring_b0_d64 , const uint8_t * polyring_b1_d64 , uint8x16_t _idx0 , uint8x16_t idx1 , int offset )
{
    uint8_t a0fft[256];
    uint8_t a1fft[256];
    uint8_t b0fft[256];
    uint8_t b1fft[256];
    uint8_t c0fft[256];
    uint8_t c1fft[256];

    addfft_forward_gf256x128_deg64_x2( a0fft , polyring_a0_d64 );
    addfft_forward_gf256x128_deg64_x2( a1fft , polyring_a1_d64 );
    addfft_forward_gf256x128_deg64_x2( b0fft , polyring_b0_d64 );
    addfft_forward_gf256x128_deg64_x2( b1fft , polyring_b1_d64 );

    gf256x2v_mul( c0fft , c1fft , a0fft , a1fft , b0fft , b1fft , 256 );

    addfft_inverse_gf256x128_x2( a0fft , c0fft );
    addfft_inverse_gf256x128_x2( a1fft , c1fft );

    // reduce
    uint8x16_t idx0 = _idx0 ^ vdupq_n_u8(_cidx_to_gf256[offset]);
    uint8x16_t c0[8];
    uint8x16_t c1[8];
    uint8x16x2_t rr0;
    for(int j=0;j<8;j++) { c0[j] = vld1q_u8((const uint8_t*)(a0fft+16*j)); }
    for(int j=0;j<8;j++) { c1[j] = vld1q_u8((const uint8_t*)(a1fft+16*j)); }
    rr0 = _gf256x2v_mul( c0[7] , c1[7] , idx0 , idx1 );
    c0[3] ^= rr0.val[0];
    c1[3] ^= rr0.val[1];
    rr0 = _gf256x2v_mul( c0[6] , c1[6] , idx0 , idx1 );
    c0[2] ^= rr0.val[0];
    c1[2] ^= rr0.val[1];
    rr0 = _gf256x2v_mul( c0[5] , c1[5] , idx0 , idx1 );
    c0[1] ^= rr0.val[0];
    c1[1] ^= rr0.val[1];
    rr0 = _gf256x2v_mul( c0[4] , c1[4] , idx0 , idx1 );
    c0[0] ^= rr0.val[0];
    c1[0] ^= rr0.val[1];
    for(int j=0;j<4;j++) { vst1q_u8(polyring_c0_d64+16*j , c0[j]); }
    for(int j=0;j<4;j++) { vst1q_u8(polyring_c1_d64+16*j , c1[j]); }

    idx0 ^= vdupq_n_u8(1); // assert(_cidx_to_gf256[1]==1)
    for(int j=0;j<8;j++) { c0[j] = vld1q_u8((const uint8_t*)(a0fft+128+16*j)); }
    for(int j=0;j<8;j++) { c1[j] = vld1q_u8((const uint8_t*)(a1fft+128+16*j)); }
    rr0 = _gf256x2v_mul( c0[7] , c1[7] , idx0 , idx1 );
    c0[3] ^= rr0.val[0];
    c1[3] ^= rr0.val[1];
    rr0 = _gf256x2v_mul( c0[6] , c1[6] , idx0 , idx1 );
    c0[2] ^= rr0.val[0];
    c1[2] ^= rr0.val[1];
    rr0 = _gf256x2v_mul( c0[5] , c1[5] , idx0 , idx1 );
    c0[1] ^= rr0.val[0];
    c1[1] ^= rr0.val[1];
    rr0 = _gf256x2v_mul( c0[4] , c1[4] , idx0 , idx1 );
    c0[0] ^= rr0.val[0];
    c1[0] ^= rr0.val[1];
    for(int j=0;j<4;j++) { vst1q_u8(polyring_c0_d64+64+16*j , c0[j]); }
    for(int j=0;j<4;j++) { vst1q_u8(polyring_c1_d64+64+16*j , c1[j]); }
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
    uint8x16_t idx0 = vdupq_n_u8(reduce_gf&0xff);
    uint8x16_t idx1 = vdupq_n_u8(reduce_gf>>8);
    for(unsigned i=0;i<n_batch;i+=2) {
        polyring_d64_mul_x2( c0+i*64 , c1+i*64 , a0+i*64, a1+i*64, b0+i*64, b1+i*64, idx0 , idx1 , i );
    }
}

