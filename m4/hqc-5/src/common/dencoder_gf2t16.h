
#ifndef _DENCODE_GF2T16_H_
#define _DENCODE_GF2T16_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif

/// @brief Encode an HQC-5 bit-vector into two 32-batched gf2t16 vectors.
/// @param gfv0 [out] first gf2t16 vector
/// @param gfv1 [out] second gf2t16 vector
/// @param bitvec [in] HQC-5 bit-vector
void encode_gf2t16_hqc5( uint32_t * gfv0, uint32_t * gfv1, const uint64_t * bitvec );

/// @brief Reverse operation of encode_gf2t16_hqc5.
/// @param bitvec [out] HQC-5 bit-vector
/// @param gfv0 [in] first gf2t16 vector
/// @param gfv1 [in] second gf2t16 vector
void decode_gf2t16_hqc5( uint64_t * bitvec , const uint32_t * gfv0, const uint32_t * gfv1 );

#ifdef  __cplusplus
}
#endif


#endif
