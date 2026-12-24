
#ifndef _BC_8_H_
#define _BC_8_H_

#include <stdint.h>

//
// libaray for basis conversion
// computation unit: 1 byte
//


/**
 * Basis conversion (forward) in 8-bit units.
 *
 * @param poly  alignof(uint32_t)(4 bytes)
 * @param n     length of poly, a 2-powered number
 *
 * @pre ((uintptr_t)poly) % sizeof(uint32_t) == 0
 * @pre (n & (n - 1)) == 0
 */
void bc_8( uint8_t *poly , unsigned n );

/**
 * Basis conversion (backward) in 8-bit units.
 *
 * @param poly  alignof(uint32_t)(4 bytes)
 * @param n     length of poly, a 2-powered number
 *
 * @pre ((uintptr_t)poly) % sizeof(uint32_t) == 0
 * @pre (n & (n - 1)) == 0
 */
void ibc_8( uint8_t *poly , unsigned n );


#endif
