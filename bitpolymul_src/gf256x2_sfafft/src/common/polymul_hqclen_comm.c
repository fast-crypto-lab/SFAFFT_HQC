
#include "stdint.h"
#include "string.h"

#include "polymul_hqclen.h"

#include "ringmul.h"

///
/// @brief input transform for multiplying two bit-polynomials of size < (2048+192) byte
///
/// @param a_fft [out] size : transformed values of the partial input polynomial: 2048 byte -> 4096 bytes
/// @param a [in] a bit-polynomial of size < 2048+192 bytes
void polymul_2240U8_input( uint8_t * a_fft , const uint8_t * a )
{
    ringmul_mp32768_input_2240U8( a_fft , a );
}

///
/// @brief compute c = a * b. a and b are bit-polynomials of size < (2048+192) bytes.
///
/// @param c [out] product bit-polynomials of size < (4096+384) bytes
/// @param a [in] the input bit-polynomial. size : < 2240 bytes
/// @param b [in] the input bit-polynomial. size : < 2240 bytes
/// @param a_fft [in] a transformed partial bit-polynomial. size : 4096 bytes
/// @param b_fft [in] a transformed partial bit-polynomial. size : 4096 bytes
void polymul_2240U8_mul( uint8_t * c , const uint8_t * a , const uint8_t * b , const uint8_t * a_fft , const uint8_t * b_fft )
{
    uint64_t temp[512];
    ringmul_mp32768_mul( temp , a_fft , b_fft );
    uint8_t temp_c[384];
    ringmul_mul_384( temp_c , a , b );
    icrt_rmp32768_r3072( c , temp , temp_c );
}

// //////////////////////////////////////////////////////////////////////


///
/// @brief input transform for multiplying two bit-polynomials of size < (4096+512) byte
///
/// @param a_fft [out] size : transformed values of the partial input polynomial: 4096 byte -> 8192 bytes
/// @param a [in] a bit-polynomial of size < 4096+512 bytes
void polymul_4608U8_input( uint8_t * a_fft , const uint8_t * a )
{
    ringmul_mp65536_input_4608U8( a_fft , a );
}

///
/// @brief compute c = a * b. a and b are bit-polynomials of size < (4096+512) bits.
///
/// @param c [out] product bit-polynomials of size < (8192+1024) bytes
/// @param a [in] the input bit-polynomial. size : < 4608 bytes
/// @param b [in] the input bit-polynomial. size : < 4608 bytes
/// @param a_fft [in] a transformed partial bit-polynomial. size : 8192 bytes
/// @param b_fft [in] a transformed partial bit-polynomial. size : 8192 bytes
void polymul_4608U8_mul( uint8_t * c , const uint8_t * a , const uint8_t * b , const uint8_t * a_fft , const uint8_t* b_fft )
{
    uint64_t temp[1024];
    ringmul_mp65536_mul( (uint8_t*)temp , a_fft , b_fft );
    uint8_t temp_c[1024];
    ringmul_mul_1024( temp_c , a , b );
    icrt_rmp65536_r8192( c , (uint8_t*)temp , temp_c );
}



