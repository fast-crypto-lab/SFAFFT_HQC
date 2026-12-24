
#include <string.h>

#include "polyring_gf256x2_mul.h"
#include "cidx_to_gf256x2.h"
#include "gf256.h"
#include "bc_128.h"
#include "bc_256.h"
#include "btfy_gf256x2_batch.h"

static void transpose_16x16( uint8_t * mat1 , const uint8_t * mat0)
{
    for(int i=0;i<16;i++) {
        for(int j=0;j<16;j++) {
            mat1[i*16+j] = mat0[j*16+i];
        }
    }
}

static void _fft_polymul_16( uint8_t * c0 , uint8_t * c1 , uint8_t * a0 , uint8_t * a1 , uint8_t * b0 , uint8_t * b1 )
{
    // basis conversion
    bc_128( a0,16 ); memcpy( a0+16*16 , a0 , 16*16 );
    bc_128( a1,16 ); memcpy( a1+16*16 , a1 , 16*16 );
    bc_128( b0,16 ); memcpy( b0+16*16 , b0 , 16*16 );
    bc_128( b1,16 ); memcpy( b1+16*16 , b1 , 16*16 );

    uint16_t si_a0[5] = {0};
    uint16_t si_a1[4] = { cidx_to_gf256x2(16), cidx_to_gf256x2(8), cidx_to_gf256x2(4), cidx_to_gf256x2(2) };

    btfy_gf256x2_batch16( a0 , a1 , 4 , si_a0 );
    btfy_gf256x2_batch16( a0+16*16 , a1+16*16 , 4 , si_a1 );
    btfy_gf256x2_batch16( b0 , b1 , 4 , si_a0 );
    btfy_gf256x2_batch16( b0+16*16 , b1+16*16 , 4 , si_a1 );

    // point-wise multiplication
    gf256x2v_mul( c0 , c1 , a0 , a1 , b0 , b1 , 16*16*2 );

    ibtfy_gf256x2_batch16( c0 , c1 , 5 , si_a0 );
    ibc_128( c0 , 32 );
    ibc_128( c1 , 32 );
}


static
void polyring_d16_mul_x16( uint8_t * polyring_c0_x16 , uint8_t * polyring_c1_x16
    , const uint8_t * polyring_a0_x16 , const uint8_t * polyring_a1_x16 
    , const uint8_t * polyring_b0_x16 , const uint8_t * polyring_b1_x16 , uint16_t a_gf256x2 )
{
    uint8_t a0[16*16*2];
    uint8_t a1[16*16*2];
    uint8_t b0[16*16*2];
    uint8_t b1[16*16*2];
    uint8_t c0[16*16*2];
    uint8_t c1[16*16*2];

    transpose_16x16( a0 , polyring_a0_x16 );
    transpose_16x16( a1 , polyring_a1_x16 );
    transpose_16x16( b0 , polyring_b0_x16 );
    transpose_16x16( b1 , polyring_b1_x16 );

    _fft_polymul_16( c0 , c1 , a0 , a1 , b0 , b1 );

    uint8_t off0[16];
    uint8_t off1[16];
    for(int i=0;i<16;i++) { off0[i] = a_gf256x2 & 0xff; off1[i] = a_gf256x2 >> 8; }
    // reduce
    for(int i=0;i<15;i++) {
        uint8_t * c0_h = c0 + 16*(16+i);
        uint8_t * c1_h = c1 + 16*(16+i);
        gf256x2v_mul( a0 , a1 , c0_h , c1_h , off0 , off1 , 16 );
        gf256v_mul( b0 , c0_h , _cidx_to_gf256 , 16 );
        gf256v_mul( b1 , c1_h , _cidx_to_gf256 , 16 );
        gf256v_add( b0 , b0 , a0 , 16 );
        gf256v_add( b1 , b1 , a1 , 16 );
        gf256v_add( c0 + 16*i , c0 + 16*i , b0 , 16 );
        gf256v_add( c1 + 16*i , c1 + 16*i , b1 , 16 );
    }

    transpose_16x16( polyring_c0_x16 , c0 );
    transpose_16x16( polyring_c1_x16 , c1 );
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
    for(unsigned i=0;i<n_batch;i+=16) {
        polyring_d16_mul_x16( c0+i*16 , c1+i*16 , a0+i*16, a1+i*16, b0+i*16, b1+i*16, reduce_gf^cidx_to_gf256x2(i) );
    }
}


//////////////////////////////////////

static void transpose_32x32( uint8_t * mat1 , const uint8_t * mat0)
{
    for(int i=0;i<32;i++) {
        for(int j=0;j<32;j++) {
            mat1[i*32+j] = mat0[j*32+i];
        }
    }
}

static void _fft_polymul_32( uint8_t * c0 , uint8_t * c1 , uint8_t * a0 , uint8_t * a1 , uint8_t * b0 , uint8_t * b1 )
{
    // basis conversion
    bc_256( a0,32 ); memcpy( a0+32*32 , a0 , 32*32 );
    bc_256( a1,32 ); memcpy( a1+32*32 , a1 , 32*32 );
    bc_256( b0,32 ); memcpy( b0+32*32 , b0 , 32*32 );
    bc_256( b1,32 ); memcpy( b1+32*32 , b1 , 32*32 );

    uint16_t si_a0[6] = {0};
    uint16_t si_a1[5] = { cidx_to_gf256x2(32), cidx_to_gf256x2(16), cidx_to_gf256x2(8), cidx_to_gf256x2(4), cidx_to_gf256x2(2) };

    btfy_gf256x2_batch32( a0 , a1 , 5 , si_a0 );
    btfy_gf256x2_batch32( a0+32*32 , a1+32*32 , 5 , si_a1 );
    btfy_gf256x2_batch32( b0 , b1 , 5 , si_a0 );
    btfy_gf256x2_batch32( b0+32*32 , b1+32*32 , 5 , si_a1 );

    // point-wise multiplication
    gf256x2v_mul( c0 , c1 , a0 , a1 , b0 , b1 , 32*32*2 );

    ibtfy_gf256x2_batch32( c0 , c1 , 6 , si_a0 );
    ibc_256( c0 , 64 );
    ibc_256( c1 , 64 );
}


static
void polyring_d32_mul_x32( uint8_t * polyring_c0_x32 , uint8_t * polyring_c1_x32
    , const uint8_t * polyring_a0_x32 , const uint8_t * polyring_a1_x32 
    , const uint8_t * polyring_b0_x32 , const uint8_t * polyring_b1_x32 , uint16_t a_gf256x2 )
{
    uint8_t a0[32*32*2];
    uint8_t a1[32*32*2];
    uint8_t b0[32*32*2];
    uint8_t b1[32*32*2];
    uint8_t c0[32*32*2];
    uint8_t c1[32*32*2];

    transpose_32x32( a0 , polyring_a0_x32 );
    transpose_32x32( a1 , polyring_a1_x32 );
    transpose_32x32( b0 , polyring_b0_x32 );
    transpose_32x32( b1 , polyring_b1_x32 );

    _fft_polymul_32( c0 , c1 , a0 , a1 , b0 , b1 );

    uint8_t off0[32];
    uint8_t off1[32];
    for(int i=0;i<32;i++) { off0[i] = a_gf256x2 & 0xff; off1[i] = a_gf256x2 >> 8; }
    // reduce
    for(int i=0;i<31;i++) {
        uint8_t * c0_h = c0 + 32*(32+i);
        uint8_t * c1_h = c1 + 32*(32+i);
        gf256x2v_mul( a0 , a1 , c0_h , c1_h , off0 , off1 , 32 );
        gf256v_mul( b0 , c0_h , _cidx_to_gf256 , 32 );
        gf256v_mul( b1 , c1_h , _cidx_to_gf256 , 32 );
        gf256v_add( b0 , b0 , a0 , 32 );
        gf256v_add( b1 , b1 , a1 , 32 );
        gf256v_add( c0 + 32*i , c0 + 32*i , b0 , 32 );
        gf256v_add( c1 + 32*i , c1 + 32*i , b1 , 32 );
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
    for(unsigned i=0;i<n_batch;i+=32) {
        polyring_d32_mul_x32( c0+i*32 , c1+i*32 , a0+i*32, a1+i*32, b0+i*32, b1+i*32, reduce_gf^cidx_to_gf256x2(i) );
    }
}


////////////////////////////////////////////

#include "gf256_addfft.h"

static
void polyring_d64_mul_x32( uint8_t * polyring_c0_x32 , uint8_t * polyring_c1_x32
    , const uint8_t * polyring_a0_x32 , const uint8_t * polyring_a1_x32 
    , const uint8_t * polyring_b0_x32 , const uint8_t * polyring_b1_x32 , uint16_t a_gf256x2 )
{
    uint8_t off1[64];
    for(int i=0;i<64;i++) { off1[i] = a_gf256x2 >> 8; }

    for(int i=0;i<32;i++) {
        uint8_t a0fft[128];
        uint8_t a1fft[128];
        uint8_t b0fft[128];
        uint8_t b1fft[128];
        uint8_t c0fft[128];
        uint8_t c1fft[128];

        addfft_forward_gf256x128_deg64( a0fft , polyring_a0_x32 );
        addfft_forward_gf256x128_deg64( a1fft , polyring_a1_x32 );
        addfft_forward_gf256x128_deg64( b0fft , polyring_b0_x32 );
        addfft_forward_gf256x128_deg64( b1fft , polyring_b1_x32 );

        gf256x2v_mul( c0fft , c1fft , a0fft , a1fft , b0fft , b1fft , 128 );

        addfft_inverse_gf256x128( a0fft , c0fft );
        addfft_inverse_gf256x128( a1fft , c1fft );

        // reduce
        uint8_t off0[64];
        for(int j=0;j<64;j++) { off0[j] = (a_gf256x2&0xff)^_cidx_to_gf256[i]; }

        gf256x2v_mul( polyring_c0_x32 , polyring_c1_x32 , a0fft+64 , a1fft+64 , off0 , off1 , 64 );
        gf256v_add( polyring_c0_x32 , polyring_c0_x32 , a0fft , 64 );
        gf256v_add( polyring_c1_x32 , polyring_c1_x32 , a1fft , 64 );

        polyring_a0_x32 += 64;
        polyring_a1_x32 += 64;
        polyring_b0_x32 += 64;
        polyring_b1_x32 += 64;
        polyring_c0_x32 += 64;
        polyring_c1_x32 += 64;
    }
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
    for(unsigned i=0;i<n_batch;i+=32) {
        polyring_d64_mul_x32( c0+i*64 , c1+i*64 , a0+i*64, a1+i*64, b0+i*64, b1+i*64, reduce_gf^cidx_to_gf256x2(i) );
    }
}

