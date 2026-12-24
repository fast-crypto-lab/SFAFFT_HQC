
#ifndef _DENCODE_GF2T16_H_
#define _DENCODE_GF2T16_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif

void encode_gf2t16_hqc1(uint32_t *gfv32, const uint32_t *bitvec);
void decode_gf2t16_hqc1(uint32_t *bitvec, const uint32_t *gfv);

#ifdef  __cplusplus
}
#endif


#endif
