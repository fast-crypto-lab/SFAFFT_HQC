/**
 * \file gf2x.c
 * \brief Implementation of multiplication of two polynomials
 */

#include "gf2x.h"

#include "string.h"

#include "parameters.h"

#include "polymul.h"
#include "polymul_hqclen.h"

#if 17669 == PARAM_N
// 280
#define N_PAD_U64  (17920/64)
#define N_MOD_64   (5)
#elif 35851 == PARAM_N
// 576
#define N_PAD_U64  (36864/64)
#define N_MOD_64   (11)
#elif 57637 == PARAM_N
#define N_PAD_U64  (1024)
#define N_MOD_64   (37)
#else
error here.
#endif

///
/// Boundary between the word-oriented HQC code and the byte-oriented
/// gf256x2_sfafft library.
///
/// Everything above (hqc.c, vector.c, code.c) works in uint64_t. The polymul_*
/// entry points below take uint8_t*, but their internals reinterpret those
/// buffers as uint32_t* (see e.g. the "might cause UB" note in
/// gf256_addfft_ref.c), so they need at least 4-byte alignment despite the byte
/// pointer type. Every buffer handed to them here is a local uint64_t array, so
/// that holds. Keep it that way: passing a uint8_t array to polymul_* would
/// build fine and then fault on ARMv7.
///

static inline
void ring_reduce(uint64_t * _c , const uint64_t *temp_c)
{
    uint64_t c[VEC_N_SIZE_64];
    for(int i=0;i<VEC_N_SIZE_64;i++) {
        c[i] = temp_c[i] ^ ((temp_c[VEC_N_SIZE_64-1+i]>>N_MOD_64) | (temp_c[VEC_N_SIZE_64+i]<<(64-N_MOD_64)));
    }
    c[VEC_N_SIZE_64-1] &= BITMASK(PARAM_N, 64);
    memcpy( _c , c , VEC_N_SIZE_64*8 );
}

void ring_mul( uint64_t *c, const uint64_t *a, const uint64_t *b )
{
#if 17669 == PARAM_N
    uint64_t aa[N_PAD_U64 + 10] = {0};
    uint64_t bb[N_PAD_U64 + 10] = {0};
    uint64_t a_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t b_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t c1[N_PAD_U64*2 + 10] = {0};
    memcpy( aa , a , VEC_N_SIZE_BYTES );
    memcpy( bb , b , VEC_N_SIZE_BYTES );
    polymul_2240U8_input( (uint8_t*)a_fft , (uint8_t*)aa );
    polymul_2240U8_input( (uint8_t*)b_fft , (uint8_t*)bb );
    polymul_2240U8_mul( (uint8_t*)c1 , (uint8_t*)aa , (uint8_t*)bb , (uint8_t*)a_fft , (uint8_t*)b_fft );
    ring_reduce(c, c1);
#elif 35851 == PARAM_N
    uint64_t aa[N_PAD_U64 + 10] = {0};
    uint64_t bb[N_PAD_U64 + 10] = {0};
    uint64_t a_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t b_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t c1[N_PAD_U64*2 + 10] = {0};
    for(int i=VEC_N_SIZE_BYTES/8;i<N_PAD_U64;i++) { aa[i] = 0; bb[i] = 0; }
    memcpy( aa , a , VEC_N_SIZE_BYTES );
    memcpy( bb , b , VEC_N_SIZE_BYTES );
    polymul_4608U8_input( (uint8_t*)a_fft , (uint8_t*)aa );
    polymul_4608U8_input( (uint8_t*)b_fft , (uint8_t*)bb );
    polymul_4608U8_mul( (uint8_t*)c1 , (uint8_t*)aa , (uint8_t*)bb , (uint8_t*)a_fft , (uint8_t*)b_fft );
    ring_reduce(c, c1);
#elif 57637 == PARAM_N
    uint64_t aa[N_PAD_U64];
    uint64_t bb[N_PAD_U64];
    uint64_t a1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t b1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t c0[POLYMUL_MAX_INPUT_U64*2];
    for(int i=VEC_N_SIZE_BYTES/8;i<N_PAD_U64;i++) { aa[i] = 0; bb[i] = 0; }
    memcpy( aa , a , VEC_N_SIZE_BYTES );
    memcpy( bb , b , VEC_N_SIZE_BYTES );
    polymul_input_transform((uint8_t*)a1,(uint8_t*)aa,N_PAD_U64*8);
    polymul_input_transform((uint8_t*)b1,(uint8_t*)bb,N_PAD_U64*8);
    polymul_output((uint8_t*)c0,(uint8_t*)a1,(uint8_t*)b1,N_PAD_U64*8);
    ring_reduce(c, c0);
#else
error -- no matched implementation for PARAM_N 
#endif
}

void ring_mul_x2( uint64_t * c1 , uint64_t * c2 , const uint64_t * a , const uint64_t * b1 , const uint64_t * b2 )
{
#if 17669 == PARAM_N
    uint64_t aa[N_PAD_U64 + 10] = {0};
    uint64_t bb1[N_PAD_U64 + 10] = {0};
    uint64_t bb2[N_PAD_U64 + 10] = {0};
    uint64_t a_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t b1_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t b2_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t temp_c1[N_PAD_U64*2 + 10] = {0};
    uint64_t temp_c2[N_PAD_U64*2 + 10] = {0};
    memcpy( aa  , a  , VEC_N_SIZE_BYTES );
    memcpy( bb1 , b1 , VEC_N_SIZE_BYTES );
    memcpy( bb2 , b2 , VEC_N_SIZE_BYTES );
    polymul_2240U8_input( (uint8_t*)a_fft  , (uint8_t*)aa  );
    polymul_2240U8_input( (uint8_t*)b1_fft , (uint8_t*)bb1 );
    polymul_2240U8_input( (uint8_t*)b2_fft , (uint8_t*)bb2 );
    polymul_2240U8_mul( (uint8_t*)temp_c1 , (uint8_t*)aa , (uint8_t*)bb1 , (uint8_t*)a_fft , (uint8_t*)b1_fft );
    polymul_2240U8_mul( (uint8_t*)temp_c2 , (uint8_t*)aa , (uint8_t*)bb2 , (uint8_t*)a_fft , (uint8_t*)b2_fft );
    ring_reduce(c1, temp_c1);
    ring_reduce(c2, temp_c2);
#elif 35851 == PARAM_N
    uint64_t aa[N_PAD_U64 + 10] = {0};
    uint64_t bb1[N_PAD_U64 + 10] = {0};
    uint64_t bb2[N_PAD_U64 + 10] = {0};
    uint64_t a_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t b1_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t b2_fft[R_FFTFORM_BYTES/8 + 10] = {0};
    uint64_t temp_c1[N_PAD_U64*2 + 10] = {0};
    uint64_t temp_c2[N_PAD_U64*2 + 10] = {0};
    memcpy( aa  , a  , VEC_N_SIZE_BYTES );
    memcpy( bb1 , b1 , VEC_N_SIZE_BYTES );
    memcpy( bb2 , b2 , VEC_N_SIZE_BYTES );
    polymul_4608U8_input( (uint8_t*)a_fft  , (uint8_t*)aa  );
    polymul_4608U8_input( (uint8_t*)b1_fft , (uint8_t*)bb1 );
    polymul_4608U8_input( (uint8_t*)b2_fft , (uint8_t*)bb2 );
    polymul_4608U8_mul( (uint8_t*)temp_c1 , (uint8_t*)aa , (uint8_t*)bb1 , (uint8_t*)a_fft , (uint8_t*)b1_fft );
    polymul_4608U8_mul( (uint8_t*)temp_c2 , (uint8_t*)aa , (uint8_t*)bb2 , (uint8_t*)a_fft , (uint8_t*)b2_fft );
    ring_reduce(c1, temp_c1);
    ring_reduce(c2, temp_c2);
#elif 57637 == PARAM_N
    uint64_t aa[N_PAD_U64];
    uint64_t bb1[N_PAD_U64];
    uint64_t bb2[N_PAD_U64];
    uint64_t a_fft[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t b1_fft[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t b2_fft[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t temp_c1[POLYMUL_MAX_INPUT_U64*2];
    uint64_t temp_c2[POLYMUL_MAX_INPUT_U64*2];
    for(int i=VEC_N_SIZE_BYTES/8;i<N_PAD_U64;i++) { aa[i] = 0; bb1[i] = 0; bb2[i] = 0; }
    memcpy( aa  , a  , VEC_N_SIZE_BYTES );
    memcpy( bb1 , b1 , VEC_N_SIZE_BYTES );
    memcpy( bb2 , b2 , VEC_N_SIZE_BYTES );
    polymul_input_transform((uint8_t*)a_fft ,(uint8_t*)aa ,N_PAD_U64*8);
    polymul_input_transform((uint8_t*)b1_fft,(uint8_t*)bb1,N_PAD_U64*8);
    polymul_input_transform((uint8_t*)b2_fft,(uint8_t*)bb2,N_PAD_U64*8);
    polymul_output((uint8_t*)temp_c1,(uint8_t*)a_fft,(uint8_t*)b1_fft,N_PAD_U64*8);
    polymul_output((uint8_t*)temp_c2,(uint8_t*)a_fft,(uint8_t*)b2_fft,N_PAD_U64*8);
    ring_reduce(c1, temp_c1);
    ring_reduce(c2, temp_c2);
#else
error -- no matched implementation for PARAM_N 
#endif
}

void vect_mul(uint64_t *o, const uint64_t *v1, const uint64_t *v2) { ring_mul(o,v1,v2); }


