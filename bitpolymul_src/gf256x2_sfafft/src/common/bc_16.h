
#ifndef _BC_16_H_
#define _BC_16_H_

#include <stdint.h>

//
// libaray for basis conversion
// computation unit: 16 bits
//


/**
 * Basis conversion (forward) in 16-bit units.
 *
 * @param poly  alignof(uint32_t)(4 bytes)
 * @param n_16  length of poly, a 2-powered number
 *
 * @pre ((uintptr_t)poly) % sizeof(uint32_t) == 0
 * @pre (n_16 & (n_16 - 1)) == 0
 */
void bc_16( void *poly , unsigned n_16 );

/**
 * Basis conversion (backward) in 16-bit units.
 *
 * @param poly  alignof(uint32_t)(4 bytes)
 * @param n_16  length of poly, a 2-powered number
 *
 * @pre ((uintptr_t)poly) % sizeof(uint32_t) == 0
 * @pre (n_16 & (n_16 - 1)) == 0
 */
void ibc_16( void *poly , unsigned n_16 );


#endif
