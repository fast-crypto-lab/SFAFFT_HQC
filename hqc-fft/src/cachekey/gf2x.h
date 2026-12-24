/**
 * \file gf2x.h
 * \brief Header file for gf2x.c
 */

#ifndef HQC_GF2X_H
#define HQC_GF2X_H


#include "parameters.h"

#include "polymul.h"

#if 17669 == PARAM_N
#define R_FFTFORM_BYTES  POLYMUL_2240U8_FFTSIZE_BYTES
#define R_FFTFORM_RLONLY_BYTES  (POLYMUL_2240U8_FFTSIZE_BYTES)
#elif 35851 == PARAM_N
#define R_FFTFORM_BYTES  POLYMUL_4608U8_FFTSIZE_BYTES
#define R_FFTFORM_RLONLY_BYTES  (POLYMUL_4608U8_FFTSIZE_BYTES)
#elif 57637 == PARAM_N
#define R_FFTFORM_BYTES  (8192*POLYMUL_EXP_RATIO)
#define R_FFTFORM_RLONLY_BYTES  (R_FFTFORM_BYTES)
#else
error here.
#endif


#include "stdint.h"

///
/// Arithmetic operations for the quotient ring :=  gf2[x]/(x^N-1)
///

void ring_to_fftform( uint8_t *v_fft , const uint8_t *v );

void ring_to_fftform_rlonly( uint8_t *v_fft , const uint8_t *v );

void ring_mul_fftformx2( uint8_t *c, const uint8_t *a_fft, const uint8_t *b_fft );

void ring_mul_fftform( uint8_t *c, const uint8_t *a, const uint8_t *b_fft );

/// These two take uint64_t*, matching the rest of the HQC code (vect_add,
/// vect_truncate, code_encode, ...). The gf256x2_sfafft library underneath is
/// byte-oriented and takes uint8_t*, so gf2x.c is the single place where that
/// conversion happens -- see the note at the top of gf2x.c. Keeping the casts
/// there rather than at every call site is what stops callers from having to
/// hand a uint8_t buffer to something that will read it 64 bits at a time,
/// which faults on ARMv7.

void ring_mul( uint64_t *c, const uint64_t *a, const uint64_t *b );

void ring_mul_x2( uint64_t * c1 , uint64_t * c2 , const uint64_t * a , const uint64_t * b1 , const uint64_t * b2 );

//void ring_mul_x2_fftform( uint8_t * c1 , uint8_t * c2 , const uint8_t * a , const uint8_t * b1_fft , const uint8_t * b2_fft );
// assert( sizeof( s ) ==  VEC_N_SIZE_BYTES )
void ring_mul_x2_fftform( uint8_t * c1 , uint8_t * c2 , const uint8_t * a , const uint8_t * b1_fft , const uint8_t * s_fft , const uint8_t * s );


void vect_mul(uint64_t *o, const uint64_t *v1, const uint64_t *v2);


#endif

