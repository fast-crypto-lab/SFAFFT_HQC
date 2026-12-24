
#ifndef _RINGMUL_H_
#define _RINGMUL_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif

/// @brief transform an input polynomial in F2[x]/mp65536 into its evaluated values in GF(2^16)
///        mp65536 = x^65536 + ....
/// @param a_values [out] evaluated values of the input polynomial in GF(2^16). size: 65536 bits = 8192 byte
/// @param a_poly [in] F2 polynomial of 36864 bits = (4096+512) bytes
void ringmul_mp65536_input_4608U8( uint32_t * a_values , const uint8_t * a_poly );

///
/// @brief c in F2[x]/mp65536 = a_fft * b_fft
///
/// @param c [out] size : 65536 bits = 8192 byte
/// @param a_fft [in] size : 65536 bits = 8192 byte
/// @param b_fft [in] size : 65536 bits = 8192 byte
void ringmul_mp65536_mul( uint32_t * c , const uint32_t * a_fft , const uint32_t * b_fft );

/// @brief multiply two polynomials in F2[x]/x^8192
/// @param c [out] gf2 polynomail of size 1024 bytes
/// @param a [in] gf2 polynomial of size 1024 bytes
/// @param b [in] gf2 polynomial of size 1024 bytes
void ringmul_mul_1024( uint8_t * c , const uint8_t * a , const uint8_t * b );


/// @brief reverse CRT map from ( F2[x]/mp65536 , F2[x]/x^8192 ) to F2[x]/mp65536 * x^8192
/// @param c [out] gf2 polynomail of size 9216 bytes
/// @param r_fft [in] gf2 polynomial of size 8192 bytes, which is a ring element in F2[x]/mp65536
/// @param r_8192 [in] gf2 polynomial of size 1024 bytes, which is a ring element in F2[x]/x^8192
void icrt_rmp65536_r8192( uint8_t * c , const uint32_t * r_fft , const uint8_t * r_8192 );


#ifdef  __cplusplus
}
#endif


#endif
