#ifndef _BC_HQC_H_
#define _BC_HQC_H_

#include "stdint.h"

#include "bc_16.h"
#include "bc_32.h"


/// for HQC ////

void bc_16_1024_plus_128(uint16_t *poly);
void bc_32_1024_plus_128(uint32_t *poly);



#endif
