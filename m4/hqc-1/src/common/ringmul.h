
#ifndef _RINGMUL_H_
#define _RINGMUL_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif

/// @brief transform an input polynomial in F2[x]/mp32768 into its evaluated values in GF(2^16)
///        mp32768 = x^32768 + ....
/// @param a_values [out] evaluated values of the input polynomial in GF(2^16). size: 32768 bits = 4096 byte
/// @param a_poly [in] F2 polynomial of 17920 bits = (2048+192) bytes
void ringmul_mp32768_input_2240U8( uint32_t * a_values , const uint8_t * a_poly );

///
/// @brief c in F2[x]/mp32768 = a_fft * b_fft
///
/// @param c [out] size : 32768 bits = 4096 byte
/// @param a_fft [in] size : 3278 bits = 4096 byte
/// @param b_fft [in] size : 32768 bits = 4096 byte
void ringmul_mp32768_mul( uint32_t * c , const uint32_t * a_fft , const uint32_t * b_fft );

/// @brief multiply two polynomials in F2[x]/x^3072
/// @param c [out] gf2 polynomail of size 384 bytes
/// @param a [in] gf2 polynomial of size 384 bytes
/// @param b [in] gf2 polynomial of size 384 bytes
void ringmul_mul_384( uint8_t * c , const uint8_t * a , const uint8_t * b );


/// @brief reverse CRT map from ( F2[x]/mp32768 , F2[x]/x^3072 ) to F2[x]/mp32768 * x^3072
/// @param c [out] gf2 polynomail of size 4480 bytes
/// @param r_fft [in] gf2 polynomial of size 4096 bytes, which is a ring element in F2[x]/mp32768
/// @param r_3072 [in] gf2 polynomial of size 384 bytes, which is a ring element in F2[x]/x^3072
void icrt_rmp32768_r3072( uint8_t * c , const uint32_t * r_fft , const uint8_t * r_3072 );


#ifdef  __cplusplus
}
#endif


#endif
