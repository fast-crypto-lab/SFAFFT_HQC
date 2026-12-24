
#ifndef _POLYMUL_H_
#define _POLYMUL_H_


#include <stdint.h>

#ifdef  __cplusplus
extern  "C" {
#endif

#define POLYMUL_MAX_INPUT_U64   (1024)
#define POLYMUL_MAX_INPUT_BYTES   (POLYMUL_MAX_INPUT_U64*8)
#define POLYMUL_EXP_RATIO  (2)

// sizeof a_fft = sizeof a * POLYMUL_EXP_RATIO
// n_bytes: size of the bit polynomial a
void polymul_input_transform( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes );

// c = a_fft * b_fft
// n_bytes: size of the bit polynomial a
void polymul_output( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft , unsigned n_bytes );

// c = a * b
// n_bytes: size of the bit polynomial a
void polymul_fafft( uint8_t * c , const uint8_t * a , const uint8_t * b, unsigned n_bytes );


#ifdef  __cplusplus
}
#endif

#include "polymul_hqclen.h"

#endif

