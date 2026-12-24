
#ifndef _POLYRING_GF256X2_MUL_H_
#define _POLYRING_GF256X2_MUL_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif


///
/// @brief polynomial multiplication in GF(2^16)[x]/< x^16 + (reduce_gf+[0...n_batch-1]) >  <-- mod x^16 + reduce_gf , ... , mod x^16 + reduce_gf+n_batch-1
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
    , unsigned n_batch , uint16_t reduce_gf );


///
/// @brief polynomial multiplication in GF(2^16)[x]/< x^32 + (reduce_gf+[0...n_batch-1]) >  <-- mod x^32 + reduce_gf , ... , mod x^32 + reduce_gf+n_batch-1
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
    , unsigned n_batch , uint16_t reduce_gf );

///
/// @brief polynomial multiplication in GF(2^16)[x]/< x^64 + (reduce_gf+[0...n_batch-1]) >  <-- mod x^64 + reduce_gf , ... , mod x^64 + reduce_gf+n_batch-1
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
    , unsigned n_batch , uint16_t reduce_gf );




#ifdef  __cplusplus
}
#endif


#endif

