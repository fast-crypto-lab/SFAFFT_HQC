
#ifndef _BTFY_GF2T16_H_
#define _BTFY_GF2T16_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif

/// @brief (32-batched) butterfly operation of additive FFT.
/// @param vec [in,out] 32xbatch of gf2t16 bitslice vector (of length 1<<n_stage).
void btfy_gf2t16_batch32( uint32_t * vec );
void btfy_gf2t16_batch64_7stage( uint32_t * vec0, uint32_t * vec1 );

/// @brief (32-batched) inverse butterfly operation of additive FFT.
/// @param vec [in,out] 32xbatch of gf2t16 bitslice vector (of length 1<<n_stage).
void ibtfy_gf2t16_batch32( uint32_t * vec );
void ibtfy_gf2t16_batch64_7stage( uint32_t * vec0, uint32_t * vec1 );

#ifdef  __cplusplus
}
#endif


#endif
