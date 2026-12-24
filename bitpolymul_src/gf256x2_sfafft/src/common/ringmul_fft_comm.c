#include "stdint.h"
#include "string.h"
#include "stdio.h"

#include "ringmul.h"
#include "gf256.h"



#include "bc_16.h"
#include "bc_32.h"
// #include "bc_8_hqc.h"
#include "dencoder_gf256x2.h"
#include "btfy_gf256x2_batch.h"
#include "polyring_gf256x2_mul.h"
#include "bc_hqc.h"

static inline
unsigned log_floor(unsigned a)
{
    for(unsigned i=0;i<32;i++){
        if(0==a) return i-1;
        a &=  ~(1<<i);
    }
    return 32;
}
/// @brief transform an input polynomial in F2[x]/mp32768 into its evaluated values in GF(2^64)
///        mp32768 = x^32768 + ....
/// @param a_values [out] evaluated values of the input polynomial in GF(2^64). size: 32768 bits = 4096 byte
/// @param a_poly [in] F2 polynomial of 17920 bits = (2048+192) bytes
void ringmul_mp32768_input_2240U8( uint8_t * a_values , const uint8_t * a_poly )
{
    uint16_t buffer[2048];

    unsigned n_bytes = 2048;
    unsigned n_u16 = n_bytes/2;
    unsigned fafft_bitlen = n_u16*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    // a_poly holds 2048+192 bytes, per the doc comment above; buffer is 4096.
    // The original copied n*2, i.e. all of buffer, reading 1856 bytes past the
    // end of the input. Copy what is there and zero-pad the rest.
    const unsigned a_poly_bytes = n_bytes + 192;
    memcpy( buffer , a_poly , a_poly_bytes );
    memset( ((uint8_t*)buffer) + a_poly_bytes , 0 , sizeof(buffer) - a_poly_bytes );

    bc_16_1024_plus_128( buffer);
    uint8_t * gfv0 = a_values;
    uint8_t * gfv1 = gfv0 + gfm_btfy_len*16;
    encode_gf256x2_b16( gfv0 , gfv1 , gfm_btfy_len , buffer , 9 );
    btfy_gf256x2_batch16( gfv0, gfv1, gfm_btfy_stage , si_a );
}


/// @brief transform an input polynomial in F2[x]/mp65536 into its evaluated values in GF(2^64)
///        mp65536 = x^65536 + ....
/// @param a_values [out] evaluated values of the input polynomial in GF(2^64). size: 65536 bits = 8192 byte
/// @param a_poly [in] F2 polynomial of 36864 bits = (4096+512) bytes
void ringmul_mp65536_input_4608U8( uint8_t * a_values , const uint8_t * a_poly )
{
    uint32_t buffer[2048];

    unsigned n_bytes = 4096;
    unsigned n_u32 = n_bytes/4;
    unsigned fafft_bitlen = n_u32*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    // a_poly holds 4096+512 bytes, buffer is 8192.
    const unsigned a_poly_bytes = n_bytes + 512;
    memcpy( buffer , a_poly , a_poly_bytes );
    memset( ((uint8_t*)buffer) + a_poly_bytes , 0 , sizeof(buffer) - a_poly_bytes );

    // bc_32( buffer , n_u32*2 );
    bc_32_1024_plus_128(buffer);
    uint8_t * gfv0 = a_values;
    uint8_t * gfv1 = gfv0 + gfm_btfy_len*32;
    encode_gf256x2_b32( gfv0 , gfv1 , gfm_btfy_len , buffer , 9);
    btfy_gf256x2_batch32( gfv0, gfv1, gfm_btfy_stage , si_a );
}



////////////////////////////////////////////////////


///
/// @brief c in F2[x]/mp32768 = a_fft * b_fft
///
/// @param c [out] size : 32768 bits = 4096 byte
/// @param a_fft [in] size : 3278 bits = 4096 byte
/// @param b_fft [in] size : 32768 bits = 4096 byte
void ringmul_mp32768_mul( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft )
{

    uint8_t c0[4096];
    uint8_t c1[4096];

    unsigned n_bytes = 2048;
    unsigned n_u16 = n_bytes/2;
    unsigned fafft_bitlen = n_u16*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    uint8_t * a0 = (uint8_t *)a_fft;
    uint8_t * a1 = a0 + gfm_btfy_len*16;
    uint8_t * b0 = (uint8_t *)b_fft;
    uint8_t * b1 = b0 + gfm_btfy_len*16;

    polyring_d16_mul_batch( c0, c1, a0, a1, b0, b1, gfm_btfy_len , si_a[0] );

    ibtfy_gf256x2_batch16( c0, c1, gfm_btfy_stage , si_a );
    uint16_t buffer[2048];
    decode_gf256x2_b16( buffer  , c0, c1, gfm_btfy_len );
    ibc_16( buffer , n_u16*2 );
    memcpy( c , buffer , n_bytes*2 );
}

 

///
/// @brief c in F2[x]/mp65536 = a_fft * b_fft
///
/// @param c [out] size : 65536 bits = 8192 byte
/// @param a_fft [in] size : 65536 bits = 8192 byte
/// @param b_fft [in] size : 65536 bits = 8192 byte
void ringmul_mp65536_mul( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft )
{
    uint8_t c0[8192];
    uint8_t c1[8192];

    unsigned n_bytes = 4096;
    unsigned n_u32 = n_bytes/4;
    unsigned fafft_bitlen = n_u32*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    uint8_t * a0 = (uint8_t *)a_fft;
    uint8_t * a1 = a0 + gfm_btfy_len*32;
    uint8_t * b0 = (uint8_t *)b_fft;
    uint8_t * b1 = b0 + gfm_btfy_len*32;
    polyring_d32_mul_batch( c0, c1, a0, a1, b0, b1, gfm_btfy_len , si_a[0] );

    ibtfy_gf256x2_batch32( c0, c1, gfm_btfy_stage , si_a );
    uint32_t buffer[2048];
    decode_gf256x2_b32( buffer  , c0, c1, gfm_btfy_len );  
    ibc_32( buffer , n_u32*2 );
    memcpy( c , buffer , n_bytes*2 );
}


