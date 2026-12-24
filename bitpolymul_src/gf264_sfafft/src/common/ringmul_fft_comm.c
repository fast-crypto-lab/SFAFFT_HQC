#include "stdint.h"
#include "string.h"

#include "ringmul.h"
#include "gf264.h"



#include "bc_8.h"
#include "bc_8_hqc.h"
#include "dencoder_hqc.h"
#include "btfy_gf264_batch.h"
#include "polyring_gf264_mul.h"


/// @brief transform an input polynomial in F2[x]/mp32768 into its evaluated values in GF(2^64)
///        mp32768 = x^32768 + ....
/// @param a_values [out] evaluated values of the input polynomial in GF(2^64). size: 32768 bits = 4096 byte
/// @param a_poly [in] F2 polynomial of 17920 bits = (2048+192) bytes
void ringmul_mp32768_input_2240U8( uint64_t * a_values , const uint8_t * a_poly )
{
#define LEN (4096)
#define N_U64 (512)
#define BTFY_LEN (64)
#define LOGLEN (6)
#define LEN_INP (2240)

    uint64_t fft_basis[N_U64];
    uint64_t si_a[LOGLEN]; for(int i=0;i<LOGLEN;i++) { si_a[i] = fafft_hqc_enc_s_negative_i_beta[LOGLEN-i]; }

    memcpy( fft_basis , a_poly , LEN_INP );
    memset( ((uint8_t *)fft_basis)+LEN_INP , 0 , LEN - LEN_INP );
    bc_8_2048_plus_256( (uint8_t*)fft_basis );
    //bc_8( (uint8_t*)fft_basis , LEN );
    encode_gf264_b8_hqc(a_values,BTFY_LEN,fft_basis,36);
    btfy_gf264_x8(a_values,LOGLEN,si_a);

#undef LEN
#undef N_U64
#undef BTFY_LEN
#undef LOGLEN
#undef LEN_INP
}


/// @brief transform an input polynomial in F2[x]/mp65536 into its evaluated values in GF(2^64)
///        mp65536 = x^65536 + ....
/// @param a_values [out] evaluated values of the input polynomial in GF(2^64). size: 65536 bits = 8192 byte
/// @param a_poly [in] F2 polynomial of 36864 bits = (4096+512) bytes
void ringmul_mp65536_input_4608U8( uint64_t * a_values , const uint8_t * a_poly )
{
#define LEN (8192)
#define N_U64 (1024)
#define BTFY_LEN (128)
#define LOGLEN (7)
#define LEN_INP (4608)

    uint64_t fft_basis[N_U64];
    uint64_t si_a[LOGLEN]; for(int i=0;i<LOGLEN;i++) { si_a[i] = fafft_hqc_enc_s_negative_i_beta[LOGLEN-i]; }

    memcpy( fft_basis , a_poly , LEN_INP );
    memset( ((uint8_t *)fft_basis)+LEN_INP , 0 , LEN - LEN_INP );
    bc_8_4096_plus_512( (uint8_t*)fft_basis );
    //bc_8( (uint8_t*)fft_basis , LEN );
    encode_gf264_b8_hqc(a_values,BTFY_LEN,fft_basis,36);
    btfy_gf264_x8(a_values,LOGLEN,si_a);

#undef LEN
#undef N_U64
#undef BTFY_LEN
#undef LOGLEN
#undef LEN_INP
}



////////////////////////////////////////////////////


///
/// @brief c in F2[x]/mp32768 = a_fft * b_fft
///
/// @param c [out] size : 32768 bits = 4096 byte
/// @param a_fft [in] size : 3278 bits = 4096 byte
/// @param b_fft [in] size : 32768 bits = 4096 byte
void ringmul_mp32768_mul( uint64_t * c , const uint64_t * a_fft , const uint64_t * b_fft )
{

#define LEN (4096)
#define N_U64 (512)
#define BTFY_LEN (64)
#define LOGLEN (6)

    uint64_t temp[N_U64];
    uint64_t si_a[LOGLEN]; for(int i=0;i<LOGLEN;i++) { si_a[i] = fafft_hqc_enc_s_negative_i_beta[LOGLEN-i]; }

    polyring_d8_mul_batch( temp , a_fft , b_fft , BTFY_LEN , si_a[0] );
    // output transform
    ibtfy_gf264_x8(temp,LOGLEN,si_a);
    decode_gf264_b8_hqc( c , temp , BTFY_LEN );
    ibc_8( c , LEN );

#undef LEN
#undef N_U64
#undef BTFY_LEN
#undef LOGLEN
}



///
/// @brief c in F2[x]/mp65536 = a_fft * b_fft
///
/// @param c [out] size : 65536 bits = 8192 byte
/// @param a_fft [in] size : 65536 bits = 8192 byte
/// @param b_fft [in] size : 65536 bits = 8192 byte
void ringmul_mp65536_mul( uint64_t * c , const uint64_t * a_fft , const uint64_t * b_fft )
{

#define LEN (8192)
#define N_U64 (1024)
#define BTFY_LEN (128)
#define LOGLEN (7)

    uint64_t temp[N_U64];
    uint64_t si_a[LOGLEN]; for(int i=0;i<LOGLEN;i++) { si_a[i] = fafft_hqc_enc_s_negative_i_beta[LOGLEN-i]; }
    polyring_d8_mul_batch( temp , a_fft , b_fft , BTFY_LEN , si_a[0] );
    // output transform
    ibtfy_gf264_x8(temp,LOGLEN,si_a);
    decode_gf264_b8_hqc( c , temp , BTFY_LEN );
    ibc_8( c , LEN );

#undef LEN
#undef N_U64
#undef BTFY_LEN
#undef LOGLEN
}


