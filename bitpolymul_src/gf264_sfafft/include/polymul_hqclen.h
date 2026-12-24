
#ifndef _POLYMUL_HQCLEN_H_
#define _POLYMUL_HQCLEN_H_


#include <stdint.h>

#include "polymul.h"


#ifdef  __cplusplus
extern  "C" {
#endif



// target : 17669 bits
#define POLYMUL_2240U8_FFTSIZE_BYTES  (4096)

///
/// @brief input transform for multiplying two bit-polynomials of size < (2048+192) byte
///
/// @param a_fft [out] size : transformed values of the partial input polynomial: 2048 byte -> 4096 bytes
/// @param a [in] a bit-polynomial of size < 2048+192 bytes
void polymul_2240U8_input( uint64_t * a_fft , const uint8_t * a );

///
/// @brief compute c = a * b. a and b are bit-polynomials of size < (2048+192) bytes.
///
/// @param c [out] product bit-polynomials of size < (4096+384) bytes
/// @param a [in] the input bit-polynomial. size : < 2240 bytes
/// @param b [in] the input bit-polynomial. size : < 2240 bytes
/// @param a_fft [in] a transformed partial bit-polynomial. size : 4096 bytes
/// @param b_fft [in] a transformed partial bit-polynomial. size : 4096 bytes
void polymul_2240U8_mul( uint8_t * c , const uint8_t * a , const uint8_t * b , const uint64_t * a_fft , const uint64_t * b_fft );


// target : 35851 bits
#define POLYMUL_4608U8_FFTSIZE_BYTES  (8192)

///
/// @brief input transform for multiplying two bit-polynomials of size < (4096+512) byte
///
/// @param a_fft [out] size : transformed values of the partial input polynomial: 4096 byte -> 8192 bytes
/// @param a [in] a bit-polynomial of size < 4096+512 bytes
void polymul_4608U8_input( uint64_t * a_fft , const uint8_t * a );

///
/// @brief compute c = a * b. a and b are bit-polynomials of size < (4096+512) bytes.
///
/// @param c [out] product bit-polynomials of size < (8192+1024) bytes
/// @param a [in] the input bit-polynomial. size : < 4608 bytes
/// @param b [in] the input bit-polynomial. size : < 4608 bytes
/// @param a_fft [in] a transformed partial bit-polynomial. size : 8192 bytes
/// @param b_fft [in] a transformed partial bit-polynomial. size : 8192 bytes
void polymul_4608U8_mul( uint8_t * c , const uint8_t * a , const uint8_t * b , const uint64_t * a_fft , const uint64_t * b_fft );
    

#ifdef  __cplusplus
}
#endif


#endif

