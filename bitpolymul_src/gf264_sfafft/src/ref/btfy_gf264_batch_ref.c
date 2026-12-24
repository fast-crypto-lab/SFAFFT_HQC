

#include <stdint.h>

#include <string.h>

#include "gf264.h"

#include "cantor_to_gf264.h"

#include "btfy_gf264_batch.h"




//////////////////////////////////


static inline
void butterfly_64( uint64_t * poly_l , uint64_t * poly_h ,  unsigned num, uint64_t a )
{
	for(unsigned i=0;i<num;i++) {
		poly_l[i] ^= gf264_mul( poly_h[i] , a );
		poly_h[i] ^= poly_l[i];
	}
}

static inline
void i_butterfly_64( uint64_t * poly_l , uint64_t * poly_h , unsigned num, uint64_t a )
{
	for(unsigned i=0;i<num;i++) {
		poly_h[i] ^= poly_l[i];
		poly_l[i] ^= gf264_mul( poly_h[i] , a );
	}
}

/////////////////////////////////////////////////////////



void btfy_gf264_x8( uint64_t * poly , unsigned log_n , const uint64_t * scalars )
{
#if 0 != (SIZE_TBL_CANTOR2X&(SIZE_TBL_CANTOR2X-1))
error "SIZE_TBL_CANTOR2X must be a power of 2 for the current implementation"
#endif
	if( 0 == log_n ) return;

	for(int si=(int)log_n-1; si>=0; si--) {
		unsigned unit = (1<<(si+1));
		unsigned num = (1<<(log_n-(si+1)));  // n_terms / unit
		uint64_t extra_a = scalars[si];
		if( num <= SIZE_TBL_CANTOR2X) {
			for(unsigned j=0;j<num;j++) {
				uint64_t a = cantor_to_gf264_2x[j]^extra_a;
				butterfly_64( poly+unit*j*8 , poly+unit*j*8+(unit/2)*8 , (unit/2)*8 , a );
			}
		} else { // num > SIZE_TBL_CANTOR2X
			uint64_t extra_a_tbl = extra_a;
			for(unsigned j=0;j<num;j++) {
				unsigned j_rem = j&(SIZE_TBL_CANTOR2X-1);
				uint64_t a = cantor_to_gf264_2x[j_rem]^extra_a_tbl;
				butterfly_64( poly+unit*j*8 , poly+unit*j*8+(unit/2)*8 , (unit/2)*8 , a );
				if (j_rem == SIZE_TBL_CANTOR2X-1) {
					extra_a_tbl = cantor_to_gf264((j+1)<<1)^extra_a;
				}
			}
		}
	}
}

void ibtfy_gf264_x8( uint64_t * poly , unsigned log_n , const uint64_t * scalars )
//void ibtfy_64_with_scalars( uint64_t * poly , unsigned log_n , const uint64_t * scalars )
{
#if 0 != (SIZE_TBL_CANTOR2X&(SIZE_TBL_CANTOR2X-1))
error "SIZE_TBL_CANTOR2X must be a power of 2 for the current implementation"
#endif
	if( 0 == log_n ) return;

	for(unsigned si=0; si<log_n; si++) {
		unsigned unit = (1<<(si+1));
		unsigned num = (1<<(log_n-(si+1)));  // n_terms / unit
		uint64_t extra_a = scalars[si];
		if( num <= SIZE_TBL_CANTOR2X) {
			for(unsigned j=0;j<num;j++) {
				uint64_t a = cantor_to_gf264_2x[j]^extra_a;
				i_butterfly_64( poly+unit*j*8 , poly+unit*j*8+(unit/2)*8 , (unit/2)*8 , a );
			}
		} else { // num > SIZE_TBL_CANTOR2X
			uint64_t extra_a_tbl = extra_a;
			for(unsigned j=0;j<num;j++) {
				unsigned j_rem = j&(SIZE_TBL_CANTOR2X-1);
				uint64_t a = cantor_to_gf264_2x[j_rem]^extra_a_tbl;
				i_butterfly_64( poly+unit*j*8 , poly+unit*j*8+(unit/2)*8 , (unit/2)*8 , a );
				if (j_rem == SIZE_TBL_CANTOR2X-1) {
					extra_a_tbl = cantor_to_gf264((j+1)<<1)^extra_a;
				}
			}
		}
	}
}

