
#ifndef _BTFY_GF264_BATCH_H_
#define _BTFY_GF264_BATCH_H_


#include <stdint.h>
#include "cantor_to_gf264.h"

#ifdef  __cplusplus
extern  "C" {
#endif


/// @brief Forward Buttery transform core for GF(2^64) polynomials
///
/// Performs an in-place forward Buttery (butterfly) transform on a polynomial
/// over GF(2^64) using precomputed scalar values. This is the core implementation
/// used by polynomial multiplication algorithms.
///
/// @param[in,out] poly          Pointer to the polynomial coefficients (64-bit elements)
/// @param[in]     log_polylen   Logarithm base 2 of the polynomial length, also known as number of btfy stages
/// @param[in]     scalars       Pointer to array of precomputed gf elements w.r.t. btfy stages (si(a) for i = 0, ..., log_polylen-1))
///
/// @note The polynomial is modified in-place
/// @see ibtfy_gf264_x8_with_scalars() for the inverse transform
/// @see btfy_gf264_x8() for the wrapper function
void btfy_gf264_x8( uint64_t * poly , unsigned log_polylen , const uint64_t * scalars );

/// @brief Inverse Buttery transform core for GF(2^64) polynomials
///
/// Performs an in-place inverse Buttery (butterfly) transform on a polynomial
/// over GF(2^64) using precomputed scalar values. This reverses the operation
/// performed by btfy_gf264_x8_with_scalars().
///
/// @param[in,out] poly          Pointer to the polynomial coefficients (64-bit elements)
/// @param[in]     log_polylen   Logarithm base 2 of the polynomial length, also known as number of btfy stages
/// @param[in]     scalars       Pointer to array of precomputed gf elements w.r.t. btfy stages (si(a) for i = 0, ..., log_polylen-1))
///
/// @note The polynomial is modified in-place
/// @see btfy_gf264_x8_with_scalars() for the forward transform
/// @see ibtfy_gf264_x8() for the wrapper function
void ibtfy_gf264_x8( uint64_t * poly , unsigned log_polylen , const uint64_t * scalars );

/////////////////////////////////////////////////////

/// @brief Forward Buttery transform for GF(2^64) polynomials
///
/// Performs an in-place forward Buttery (butterfly) transform on a polynomial
/// over GF(2^64). This is typically used as part of polynomial multiplication
/// algorithms.
///
/// @param[in,out] poly          Pointer to the polynomial coefficients (64-bit elements)
/// @param[in]     log_polylen   Logarithm base 2 of the polynomial length, also known as number of stages in the transform
/// @param[in]     cidx          Scalar parameter for in cantor basis the transform operation
///
/// @note The polynomial is modified in-place
/// @see ibtfy_gf264_x8() for the inverse transform
static inline void btfy_gf264_x8_cidx( uint64_t * poly , unsigned log_polylen , uint64_t cidx )
{
	if( 0 == log_polylen ) return;
	uint64_t scalars[32];
	for(unsigned i=0;i<log_polylen;i++) { scalars[i] = cantor_to_gf264(cidx>>(1)); }

	btfy_gf264_x8( poly , log_polylen , scalars );
}

/// @brief Inverse Buttery transform for GF(2^64) polynomials
///
/// Performs an in-place inverse Buttery (butterfly) transform on a polynomial
/// over GF(2^64). This reverses the operation performed by btfy_gf264_x8().
///
/// @param[in,out] poly          Pointer to the polynomial coefficients (64-bit elements)
/// @param[in]     log_polylen   Logarithm base 2 of the polynomial length, also known as number of stages in the transform
/// @param[in]     cidx          Scalar parameter in cantor basis for the transform operation
///
/// @note The polynomial is modified in-place
/// @see btfy_gf264_x8() for the forward transform
static inline void ibtfy_gf264_x8_cidx( uint64_t * poly , unsigned log_polylen , uint64_t cidx )
{
	if( 0 == log_polylen ) return;
	uint64_t scalars[32];
	for(unsigned i=0;i<log_polylen;i++) { scalars[i] = cantor_to_gf264(cidx>>i); }

	ibtfy_gf264_x8( poly , log_polylen , scalars );
}


#ifdef  __cplusplus
}
#endif


#endif

