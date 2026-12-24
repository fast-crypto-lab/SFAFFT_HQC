
#ifndef _BC_64_H_
#define _BC_64_H_

#include <stdint.h>

//
// libaray for basis conversion
// computation unit: 64 bits
//

/**
 * Basis conversion (forward) in 64-bit units.
 *
 * @param poly  alignof(uint32_t)(4 bytes)
 * @param n_64  length of poly, a 2-powered number
 *
 * @pre ((uintptr_t)poly) % sizeof(uint32_t) == 0
 * @pre (n_64 & (n_64 - 1)) == 0
 */
void bc_64( void *poly , unsigned n_64 );

/**
 * Basis conversion (forward) in 64-bit units.
 *
 * @param poly  alignof(uint32_t)(4 bytes)
 * @param n_64  length of poly, a 2-powered number
 *
 * @pre ((uintptr_t)poly) % sizeof(uint32_t) == 0
 * @pre (n_64 & (n_64 - 1)) == 0
 */
void ibc_64( void *poly , unsigned n_64 );


#endif
