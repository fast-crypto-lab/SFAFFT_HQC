#include "stdint.h"
#include "string.h"

#include "ringmul.h"
#include "gfv_tower.h"
#include "parameters.h"


#include "bc_32.h"
#include "bc_hqc3.h"
//#include "dencoder_hqc.h"
#include "dencoder_gf2t16.h"
#include "btfy_gf2t16.h"
#include "polyring_mul.h"

///////////////////////////////////////////////////////



/// @brief transform an input polynomial in F2[x]/mp65536 into its evaluated values in GF(2^64)
///        mp65536 = x^65536 + ....
/// @param a_values [out] evaluated values of the input polynomial in GF(2^64). size: 65536 bits = 8192 byte
/// @param a_poly [in] F2 polynomial of 36864 bits = (4096+512) bytes
void ringmul_mp65536_input_4608U8( uint32_t * a_values , const uint8_t * a_poly )
{
#define LEN (8192)
// 2048
#define N_U32 (LEN/4)
// 4096
#define N_U16 (LEN/2)
#define LOGLEN (7)
#define LEN_INP (4608)

    uint32_t fft_basis[N_U32];

    memcpy( fft_basis , a_poly , LEN_INP );
    memset( ((uint8_t *)fft_basis)+LEN_INP , 0 , LEN - LEN_INP );
    bc_32_1024_plus_128( fft_basis );

    encode_gf2t16_hqc3(a_values, fft_basis);

    btfy_gf2t16_batch32(a_values);

#undef LEN
#undef N_U32
#undef N_U16
#undef LOGLEN
#undef LEN_INP
}


///
/// @brief c in F2[x]/mp65536 = a_fft * b_fft
///
/// @param c [out] size : 65536 bits = 8192 byte
/// @param a_fft [in] size : 65536 bits = 8192 byte
/// @param b_fft [in] size : 65536 bits = 8192 byte
void ringmul_mp65536_mul( uint32_t * c , const uint32_t * a_fft , const uint32_t * b_fft )
{
#define LEN (8192)
// 2048
#define N_U32 (LEN/4)
// 4096
#define N_U16 (LEN/2)
#define LOGLEN (7)

    uint32_t temp[N_U32];

    polyring_d32_mul_x32(temp, a_fft, b_fft);
    ibtfy_gf2t16_batch32(temp);

    decode_gf2t16_hqc3(c, temp);

    ibc_32( c , N_U32 );

#undef LEN
#undef N_U32
#undef N_U16
#undef LOGLEN
}
