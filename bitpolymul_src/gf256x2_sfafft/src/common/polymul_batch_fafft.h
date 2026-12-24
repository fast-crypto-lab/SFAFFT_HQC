
#ifndef _POLYMUL_BATCH_FAFFT_H_
#define _POLYMUL_BATCH_FAFFT_H_


#include <stdint.h>
#include "polymul.h"

#ifdef  __cplusplus
extern  "C" {
#endif

#define MAX_POLYMUL_BATCH16_INPUT_BYTES 2048

// @brief polymul_input_transform() transforms the input bit polynomial a into the FFT domain, which is stored in a_fft. The size of a_fft is POLYMUL_EXP_RATIO times of a, and the size of a is n_bytes bytes. The output a_fft is used for the subsequent polymul_fafft_mul_batch32() or polymul_fafft_mul_batch64() function.
// @param a_fft [out] the output of the FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param a [in] the input bit polynomial a, which is of size n_bytes bytes
// @param n_bytes [in] the size of the input bit polynomial a, which is in bytes
void polymul_fafft_transform_batch16( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes );

// @brief Multiply two bit polynomials in the FFT domain, where a_fft and b_fft are the FFT transform of the input bit polynomials a and b, respectively. The output c is the bit polynomial of degree < 2*n_bytes*8, which is the result of polymul(a,b).
// @param c [out] c = a_fft * b_fft, which is a bit polynomial of degree < 2*n_bytes*8
// @param a_fft [in] FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param b_fft [in] FFT transform of the input bit polynomial b, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param n_bytes [input] size of the bit polynomial a
void polymul_fafft_mul_batch16( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft , unsigned n_bytes );

//////////////////

#define MAX_POLYMUL_BATCH32_INPUT_BYTES 4096

// @brief polymul_input_transform() transforms the input bit polynomial a into the FFT domain, which is stored in a_fft. The size of a_fft is POLYMUL_EXP_RATIO times of a, and the size of a is n_bytes bytes. The output a_fft is used for the subsequent polymul_fafft_mul_batch32() or polymul_fafft_mul_batch64() function.
// @param a_fft [out] the output of the FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param a [in] the input bit polynomial a, which is of size n_bytes bytes
// @param n_bytes [in] the size of the input bit polynomial a, which is in bytes
void polymul_fafft_transform_batch32( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes );

// @brief Multiply two bit polynomials in the FFT domain, where a_fft and b_fft are the FFT transform of the input bit polynomials a and b, respectively. The output c is the bit polynomial of degree < 2*n_bytes*8, which is the result of polymul(a,b).
// @param c [out] c = a_fft * b_fft, which is a bit polynomial of degree < 2*n_bytes*8
// @param a_fft [in] FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param b_fft [in] FFT transform of the input bit polynomial b, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param n_bytes [input] size of the bit polynomial a
void polymul_fafft_mul_batch32( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft , unsigned n_bytes );

//////////////////

#define MAX_POLYMUL_BATCH64_INPUT_BYTES 8192

// @brief polymul_input_transform() transforms the input bit polynomial a into the FFT domain, which is stored in a_fft. The size of a_fft is POLYMUL_EXP_RATIO times of a, and the size of a is n_bytes bytes. The output a_fft is used for the subsequent polymul_fafft_mul_batch32() or polymul_fafft_mul_batch64() function.
// @param a_fft [out] the output of the FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param a [in] the input bit polynomial a, which is of size n_bytes bytes
// @param n_bytes [in] the size of the input bit polynomial a, which is in bytes
void polymul_fafft_transform_batch64( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes );

// @brief Multiply two bit polynomials in the FFT domain, where a_fft and b_fft are the FFT transform of the input bit polynomials a and b, respectively. The output c is the bit polynomial of degree < 2*n_bytes*8, which is the result of polymul(a,b).
// @param c [out] c = a_fft * b_fft, which is a bit polynomial of degree < 2*n_bytes*8
// @param a_fft [in] FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param b_fft [in] FFT transform of the input bit polynomial b, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param n_bytes [input] size of the bit polynomial a
void polymul_fafft_mul_batch64( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft , unsigned n_bytes );


#ifdef  __cplusplus
}
#endif

#include "polymul_hqclen.h"

#endif

