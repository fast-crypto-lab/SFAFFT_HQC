
#ifndef _BTFY_GF2T16_H_
#define _BTFY_GF2T16_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif

/// @brief (32-batched) butterfly operation of additive FFT.
/// @param vec [in,out] 32xbatch of gf2t16 bitslice vector (of length 1<<n_stage).
/// @param n_stage [in] number of (32x) butterfly stages
/// @param btfy_si_offset [in] extra butterfly offset (in gf form) for butterfly stages.
/// @pre 'n_stage' >= _BTFY_MIN_STAGES_ and <= _BTFY_MAX_STAGES_
void btfy_gf2t16_batch32( uint32_t * vec );

/// @brief (32-batched) inverse butterfly operation of additive FFT.
/// @param vec [in,out] 32xbatch of gf2t16 bitslice vector (of length 1<<n_stage).
/// @param n_stage [in] number of (32x) butterfly stages
/// @param btfy_si_offset [in] extra butterfly offset (in gf form) for butterfly stages.
/// @pre 'n_stage' >= _BTFY_MIN_STAGES_ and <= _BTFY_MAX_STAGES_
void ibtfy_gf2t16_batch32( uint32_t * vec );

#ifdef  __cplusplus
}
#endif


#endif
