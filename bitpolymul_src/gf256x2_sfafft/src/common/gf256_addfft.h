
#ifndef _GF256_ADDFFT_H_
#define _GF256_ADDFFT_H_


#include <stdint.h>
#include "gf256.h"

#ifdef  __cplusplus
extern  "C" {
#endif

//
// a:     input,  pointing to an array of size 64
// a_fft: output, pointing to an array of size 128
//
void addfft_forward_gf256x128_deg64( uint8_t * a_fft , const uint8_t * a );

//
// a_fft: input,  pointing to an array of size 128
// a:     output, pointing to an array of size 128
//
void addfft_inverse_gf256x128( uint8_t * a , const uint8_t * a_fft );


//
// a:     input,  pointing to an array of size 64x2
// a_fft: output, pointing to an array of size 128x2
//
void addfft_forward_gf256x128_deg64_x2( uint8_t * a_fft , const uint8_t * a );

//
// a_fft: input,  pointing to an array of size 128x2
// a:     output, pointing to an array of size 128x2
//
void addfft_inverse_gf256x128_x2( uint8_t * a , const uint8_t * a_fft );



#ifdef  __cplusplus
}
#endif


#endif

