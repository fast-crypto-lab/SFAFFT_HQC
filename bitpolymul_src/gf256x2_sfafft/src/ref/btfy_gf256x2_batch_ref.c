
#include <stdint.h>
#include <string.h>

#include "gf256.h"
#include "cidx_to_gf256x2.h"

#include "btfy_gf256x2_batch.h"

//////////////////////////////////

static inline
void bu_gf256x2_b16( uint8_t * v0 , uint8_t * v1 , unsigned unit ,  uint16_t a )
{
	unsigned unit_2= unit/2;
    uint8_t a0 = a&0xff;
    uint8_t a1 = a>>8;
	for(unsigned i=0;i<unit_2;i++) {
        for(unsigned j=0;j<16;j++) {
            uint16_t vh_i_x_a = gf256x2_mul( v0[(unit_2+i)*16+j] , v1[(unit_2+i)*16+j] , a0 , a1 );
            v0[i*16+j] ^= (vh_i_x_a&0xff);
            v1[i*16+j] ^= (vh_i_x_a>>8);
            v0[(unit_2+i)*16+j] ^= v0[i*16+j];
            v1[(unit_2+i)*16+j] ^= v1[i*16+j];
        }
    }
}

void btfy_gf256x2_batch16( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
	for(int si=(int)n_stage-1; si>=0; si--) {
		unsigned unit = (1<<(si+1));
		unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        uint16_t extra_a = si_a[si];
		for(unsigned j=0;j<num;j++) {
			uint16_t extra_a_j = extra_a ^ ( (num<128)? _cidx_to_gf256[j<<1]: cidx_to_gf256x2(j<<1) );
			bu_gf256x2_b16( gfv0 + j*unit*16 , gfv1 + j*unit*16 , unit , extra_a_j );
        }
    }
}

static inline
void ibu_gf256x2_b16( uint8_t * v0 , uint8_t * v1 , unsigned unit ,  uint16_t a )
{
	unsigned unit_2= unit/2;
    uint8_t a0 = a&0xff;
    uint8_t a1 = a>>8;
	for(unsigned i=0;i<unit_2;i++) {
        for(unsigned j=0;j<16;j++) {
            v0[(unit_2+i)*16+j] ^= v0[i*16+j];
            v1[(unit_2+i)*16+j] ^= v1[i*16+j];
            uint16_t vh_i_x_a = gf256x2_mul( v0[(unit_2+i)*16+j] , v1[(unit_2+i)*16+j] , a0 , a1 );
            v0[i*16+j] ^= (vh_i_x_a&0xff);
            v1[i*16+j] ^= (vh_i_x_a>>8);
        }
    }
}

void ibtfy_gf256x2_batch16( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
	for(int si=0; si<(int)n_stage; si++) {
		unsigned unit = (1<<(si+1));
		unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        uint16_t extra_a = si_a[si];
		for(unsigned j=0;j<num;j++) {
			uint16_t extra_a_j = extra_a ^ ( (num<128)? _cidx_to_gf256[j<<1]: cidx_to_gf256x2(j<<1) );
			ibu_gf256x2_b16( gfv0 + j*unit*16 , gfv1 + j*unit*16 , unit , extra_a_j );
        }
    }	
}

//////////////////////////////////

static inline
void bu_gf256x2_b32( uint8_t * v0 , uint8_t * v1 , unsigned unit ,  uint16_t a )
{
	unsigned unit_2= unit/2;
    uint8_t a0 = a&0xff;
    uint8_t a1 = a>>8;
	for(unsigned i=0;i<unit_2;i++) {
        for(unsigned j=0;j<32;j++) {
            uint16_t vh_i_x_a = gf256x2_mul( v0[(unit_2+i)*32+j] , v1[(unit_2+i)*32+j] , a0 , a1 );
            v0[i*32+j] ^= (vh_i_x_a&0xff);
            v1[i*32+j] ^= (vh_i_x_a>>8);
            v0[(unit_2+i)*32+j] ^= v0[i*32+j];
            v1[(unit_2+i)*32+j] ^= v1[i*32+j];
        }
    }
}

void btfy_gf256x2_batch32( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
	for(int si=(int)n_stage-1; si>=0; si--) {
		unsigned unit = (1<<(si+1));
		unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        uint16_t extra_a = si_a[si];
		for(unsigned j=0;j<num;j++) {
			uint16_t extra_a_j = extra_a ^ ( (num<128)? _cidx_to_gf256[j<<1]: cidx_to_gf256x2(j<<1) );
			bu_gf256x2_b32( gfv0 + j*unit*32 , gfv1 + j*unit*32 , unit , extra_a_j );
        }
    }
}

static inline
void ibu_gf256x2_b32( uint8_t * v0 , uint8_t * v1 , unsigned unit ,  uint16_t a )
{
	unsigned unit_2= unit/2;
    uint8_t a0 = a&0xff;
    uint8_t a1 = a>>8;
	for(unsigned i=0;i<unit_2;i++) {
        for(unsigned j=0;j<32;j++) {
            v0[(unit_2+i)*32+j] ^= v0[i*32+j];
            v1[(unit_2+i)*32+j] ^= v1[i*32+j];
            uint16_t vh_i_x_a = gf256x2_mul( v0[(unit_2+i)*32+j] , v1[(unit_2+i)*32+j] , a0 , a1 );
            v0[i*32+j] ^= (vh_i_x_a&0xff);
            v1[i*32+j] ^= (vh_i_x_a>>8);
        }
    }
}

void ibtfy_gf256x2_batch32( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
	for(int si=0; si<(int)n_stage; si++) {
		unsigned unit = (1<<(si+1));
		unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit
        uint16_t extra_a = si_a[si];
		for(unsigned j=0;j<num;j++) {
			uint16_t extra_a_j = extra_a ^ ( (num<128)? _cidx_to_gf256[j<<1]: cidx_to_gf256x2(j<<1) );
			ibu_gf256x2_b32( gfv0 + j*unit*32 , gfv1 + j*unit*32 , unit , extra_a_j );
        }
    }	
}


/////////////////////


static inline
void bu_gf256x2_b64( uint8_t * v0 , uint8_t * v1 , unsigned unit ,  uint16_t a )
{
	unsigned unit_2= unit/2;
    uint8_t a0 = a&0xff;
    uint8_t a1 = a>>8;
	for(unsigned i=0;i<unit_2;i++) {
        for(unsigned j=0;j<64;j++) {
            uint16_t vh_i_x_a = gf256x2_mul( v0[(unit_2+i)*64+j] , v1[(unit_2+i)*64+j] , a0 , a1 );
            v0[i*64+j] ^= (vh_i_x_a&0xff);
            v1[i*64+j] ^= (vh_i_x_a>>8);
            v0[(unit_2+i)*64+j] ^= v0[i*64+j];
            v1[(unit_2+i)*64+j] ^= v1[i*64+j];
        }
    }
}

void btfy_gf256x2_batch64( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
	for(int si=(int)n_stage-1; si>=0; si--) {
		unsigned unit = (1<<(si+1));
		unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit
        uint16_t extra_a = si_a[si];
		for(unsigned j=0;j<num;j++) {
			uint16_t extra_a_j = extra_a ^ ( (num<128)? _cidx_to_gf256[j<<1]: cidx_to_gf256x2(j<<1) );
			bu_gf256x2_b64( gfv0 + j*unit*64 , gfv1 + j*unit*64 , unit , extra_a_j );
        }
    }
}

static inline
void ibu_gf256x2_b64( uint8_t * v0 , uint8_t * v1 , unsigned unit ,  uint16_t a )
{
	unsigned unit_2= unit/2;
    uint8_t a0 = a&0xff;
    uint8_t a1 = a>>8;
	for(unsigned i=0;i<unit_2;i++) {
        for(unsigned j=0;j<64;j++) {
            v0[(unit_2+i)*64+j] ^= v0[i*64+j];
            v1[(unit_2+i)*64+j] ^= v1[i*64+j];
            uint16_t vh_i_x_a = gf256x2_mul( v0[(unit_2+i)*64+j] , v1[(unit_2+i)*64+j] , a0 , a1 );
            v0[i*64+j] ^= (vh_i_x_a&0xff);
            v1[i*64+j] ^= (vh_i_x_a>>8);
        }
    }
}

void ibtfy_gf256x2_batch64( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
	for(int si=0; si<(int)n_stage; si++) {
		unsigned unit = (1<<(si+1));
		unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit
        uint16_t extra_a = si_a[si];
		for(unsigned j=0;j<num;j++) {
			uint16_t extra_a_j = extra_a ^ ( (num<128)? _cidx_to_gf256[j<<1]: cidx_to_gf256x2(j<<1) );
			ibu_gf256x2_b64( gfv0 + j*unit*64 , gfv1 + j*unit*64 , unit , extra_a_j );
        }
    }	
}

