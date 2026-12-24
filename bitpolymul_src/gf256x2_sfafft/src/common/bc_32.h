
#ifndef _BC_32_H_
#define _BC_32_H_

#include <stdint.h>

//
// libaray for basis conversion
// computation unit: 32 bits
//


/**
 * Basis conversion (forward) in 16-bit units.
 *
 * @param poly  alignof(uint32_t)(4 bytes)
 * @param n_32  length of poly, a 2-powered number
 *
 * @pre ((uintptr_t)poly) % sizeof(uint32_t) == 0
 * @pre (n_32 & (n_32 - 1)) == 0
 */
void bc_32( void *poly , unsigned n_32 );

/**
 * Basis conversion (forward) in 16-bit units.
 *
 * @param poly  alignof(uint32_t)(4 bytes)
 * @param n_32  length of poly, a 2-powered number
 *
 * @pre ((uintptr_t)poly) % sizeof(uint32_t) == 0
 * @pre (n_32 & (n_32 - 1)) == 0
 */
void ibc_32( void *poly , unsigned n_32 );


#endif
