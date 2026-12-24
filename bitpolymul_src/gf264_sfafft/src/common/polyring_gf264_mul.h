
#ifndef _POLYRING_GF264_MUL_H_
#define _POLYRING_GF264_MUL_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif


///
/// @brief polynomial multiplication in GF(2^64)[x]/< x^8 + (cidx_offset+[0...n_batch-1]) >  <-- mod x^8 + cidx_offset , ... , mod x^8 + cidx_offset+n_batch-1
///
/// @param c0 [out] byte0 of gf256x2 polynomials of degree 15
/// @param a0 [in]  byte0 of gf256x2 polynomials of degree 15
/// @param b0 [in]  byte0 of gf256x2 polynomials of degree 15
/// @param n_batch [in]  number of batches, which should be multple of 32
/// @param offset_gf [in]  offset in polynomial gf form
void polyring_d8_mul_batch( uint64_t * c0 , const uint64_t * a0 , const uint64_t * b0 , unsigned n_batch , uint64_t offset_gf );




#ifdef  __cplusplus
}
#endif


#endif

