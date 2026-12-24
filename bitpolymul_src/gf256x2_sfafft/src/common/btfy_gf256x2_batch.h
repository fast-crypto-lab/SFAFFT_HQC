
#ifndef _BTFY_GF256X2_H_
#define _BTFY_GF256X2_H_


#include <stdint.h>

#include "cidx_to_gf256x2.h"


#ifdef  __cplusplus
extern  "C" {
#endif

void btfy_gf256x2_batch16( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a );

void ibtfy_gf256x2_batch16( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a );

void btfy_gf256x2_batch32( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a );

void ibtfy_gf256x2_batch32( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a );

void btfy_gf256x2_batch64( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a );

void ibtfy_gf256x2_batch64( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a );


/////////

static inline
void btfy_gf256x2_b16_cidx( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , uint16_t cidx ) {
    uint16_t si_a[16]; for(unsigned i=0;i<n_stage;i++) si_a[i] = cidx_to_gf256x2(cidx>>i);
    btfy_gf256x2_batch16( gfv0, gfv1, n_stage , si_a );
}

static inline
void ibtfy_gf256x2_b16_cidx( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , uint16_t cidx ) {
    uint16_t si_a[16]; for(unsigned i=0;i<n_stage;i++) si_a[i] = cidx_to_gf256x2(cidx>>i);
    ibtfy_gf256x2_batch16( gfv0, gfv1, n_stage , si_a );
}


static inline
void btfy_gf256x2_b32_cidx( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , uint16_t cidx ) {
    uint16_t si_a[16]; for(unsigned i=0;i<n_stage;i++) si_a[i] = cidx_to_gf256x2(cidx>>i);
    btfy_gf256x2_batch32( gfv0, gfv1, n_stage , si_a );
}

static inline
void ibtfy_gf256x2_b32_cidx( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , uint16_t cidx ) {
    uint16_t si_a[16]; for(unsigned i=0;i<n_stage;i++) si_a[i] = cidx_to_gf256x2(cidx>>i);
    ibtfy_gf256x2_batch32( gfv0, gfv1, n_stage , si_a );
}


static inline
void btfy_gf256x2_b64_cidx( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , uint16_t cidx ) {
    uint16_t si_a[16]; for(unsigned i=0;i<n_stage;i++) si_a[i] = cidx_to_gf256x2(cidx>>i);
    btfy_gf256x2_batch64( gfv0, gfv1, n_stage , si_a );
}

static inline
void ibtfy_gf256x2_b64_cidx( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , uint16_t cidx ) {
    uint16_t si_a[16]; for(unsigned i=0;i<n_stage;i++) si_a[i] = cidx_to_gf256x2(cidx>>i);
    ibtfy_gf256x2_batch64( gfv0, gfv1, n_stage , si_a );
}

#ifdef  __cplusplus
}
#endif


#endif

