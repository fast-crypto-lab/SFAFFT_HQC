// public domain

#ifndef GFV_TOWER_ASM_H_
#define GFV_TOWER_ASM_H_

#include <stdint.h>

typedef uint32_t sto_t;

void gf216v_mul_asm( sto_t *c, const sto_t *a , const sto_t *b );

#endif
