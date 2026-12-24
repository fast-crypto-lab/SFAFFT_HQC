

#include <stdint.h>

#include <string.h>

#include "gf264.h"

#include "cantor_to_gf264.h"

#include "btfy_gf264_batch.h"

#include "gf264_neon.h"
#include "arm_neon.h"


//////////////////////////////////


static inline
void butterfly_64( uint64_t * poly_l , uint64_t * poly_h ,  unsigned num, uint64_t a )
{
	uint64x2_t a64 = vdupq_n_u64(a);
	uint64x2_t mask_0x1b = vdupq_n_u64(0x1b);
	uint64x2_t poly_l_64_0, poly_l_64_1, poly_h_64_0, poly_h_64_1;
	// uint64x2x2_t r = gf264_mul_4()
	for(unsigned i=0;i<num;i += 4) {
		poly_l_64_0 = vld1q_u64(poly_l + i);
		poly_l_64_1 = vld1q_u64(poly_l + i + 2);
		poly_h_64_0 = vld1q_u64(poly_h + i);
		poly_h_64_1 = vld1q_u64(poly_h + i + 2);
		uint64x2x2_t result = gf264_mul_4(poly_h_64_0, poly_h_64_1, a64, mask_0x1b);
		poly_l_64_0 ^= result.val[0];
		poly_l_64_1 ^= result.val[1];
		vst1q_u64(poly_l + i, poly_l_64_0);
		vst1q_u64(poly_l + i + 2, poly_l_64_1);
		poly_h_64_0 ^= poly_l_64_0;
		poly_h_64_1 ^= poly_l_64_1;
		vst1q_u64(poly_h + i, poly_h_64_0);
		vst1q_u64(poly_h + i + 2, poly_h_64_1);
		
		
	}
 	
	// if(num %2 == 0)
	// {
	// 	uint64x2_t a64 = vdupq_n_u64(a);
	// 	uint64x2_t mask_0x1b = vdupq_n_u64(0x1b);
	// 	// uint64x2x2_t r = gf264_mul_4()
	// 	for(unsigned i=0;i<num;i += 2) {
	// 		uint64x2_t result = gf264_mul_2(vld1q_u64(poly_h + i), a64, mask_0x1b);
	// 		poly_l[i] ^= vgetq_lane_u64(result, 0);
	// 		poly_l[i+1] ^= vgetq_lane_u64(result, 1);
	// 		poly_h[i] ^= poly_l[i];
	// 		poly_h[i+1] ^= poly_l[i+1];
	// 	}
	// }
	// else
	// {
	// 	for(unsigned i=0;i<num;i++) {
	// 		poly_l[i] ^= gf264_mul( poly_h[i] , a );
	// 		poly_h[i] ^= poly_l[i];
	// 	}
	// }
}

static inline
void i_butterfly_64( uint64_t * poly_l , uint64_t * poly_h , unsigned num, uint64_t a )
{
	// if (num % 4 == 0)
	// {
		// uint64x2_t a64 = vdupq_n_u64(a);
		// uint64x2_t mask_0x1b = vdupq_n_u64(0x1b);
		// uint64x2_t poly_l_64_0, poly_l_64_1, poly_h_64_0, poly_h_64_1;
		// for(unsigned i=0;i<num;i += 4) {
		// 	poly_l_64_0 = vld1q_u64(poly_l + i);
		// 	poly_l_64_1 = vld1q_u64(poly_l + i + 2);
		// 	poly_h_64_0 = vld1q_u64(poly_h + i);
		// 	poly_h_64_1 = vld1q_u64(poly_h + i + 2);
		// 	poly_h_64_0 ^= poly_l_64_0;
		// 	poly_h_64_1 ^= poly_l_64_1;
		// 	vst1q_u64(poly_h + i, poly_h_64_0);
		// 	vst1q_u64(poly_h + i + 2, poly_h_64_1);
		// 	uint64x2x2_t result = gf264_mul_4(poly_h_64_0, poly_h_64_1, a64, mask_0x1b);
			
		// 	poly_l_64_0 ^= result.val[0];
		// 	poly_l_64_1 ^= result.val[1];
		// 	vst1q_u64(poly_l + i, poly_l_64_0);
		// 	vst1q_u64(poly_l + i + 2, poly_l_64_1);
		// }
	// }
	// else if(num %2 == 0)
	// {
		uint64x2_t a64 = vdupq_n_u64(a);
		uint64x2_t mask_0x1b = vdupq_n_u64(0x1b);
		uint64x2_t poly_l_64, poly_h_64;
		for(unsigned i=0;i<num;i += 2) {
			poly_l_64 = vld1q_u64(poly_l + i);
			poly_h_64 = vld1q_u64(poly_h + i);
			poly_h_64 ^= poly_l_64;
			vst1q_u64(poly_h + i, poly_h_64);
			uint64x2_t result = gf264_mul_2(poly_h_64, a64, mask_0x1b);
			
			poly_l_64 ^= result;
			vst1q_u64(poly_l + i, poly_l_64);
		}
	// }
	// else
	// {
	// 	for(unsigned i=0;i<num;i++) {
	// 		poly_h[i] ^= poly_l[i];
	// 		poly_l[i] ^= gf264_mul( poly_h[i] , a );
	// 	}
	// }
	
}
// One block = 2 stage-si units = [p0_l | p0_h | p1_l | p1_h], each quarter = num words.
// Stage si   : (p0_l,p0_h) ^= s1a *(p1_l,p1_h);  (p1_l,p1_h) ^= (p0_l,p0_h)
// Stage si-1 :  p0_l       ^= s0a0* p0_h;         p0_h       ^= p0_l
//               p1_l       ^= s0a1* p1_h;         p1_h       ^= p1_l
static inline
void butterfly_2s_64_x8( uint64_t * poly , unsigned num ,
                         uint64x2_t s1a , uint64x2_t s0a0 , uint64x2_t s0a1 )
{
	uint64x2_t mask_0x1b = vdupq_n_u64(0x1b);
	uint64_t * q0 = poly;
	uint64_t * q1 = poly +   num;
	uint64_t * q2 = poly + 2*num;
	uint64_t * q3 = poly + 3*num;
	for(unsigned i=0;i<num;i+=2) {
		uint64x2_t p0_l = vld1q_u64( q0+i );
		uint64x2_t p0_h = vld1q_u64( q1+i );
		uint64x2_t p1_l = vld1q_u64( q2+i );
		uint64x2_t p1_h = vld1q_u64( q3+i );

		// stage 1
		p0_h ^= _gf264_mul_neon( s1a , p1_h , mask_0x1b );
		uint64x2_t p1_l_s1a_0 = _vmull_p64( p1_l , s1a );
		uint64x2_t p1_l_s1a_1 = _vmull_high_p64( p1_l , s1a );
		p1_l ^= p0_l;
		p1_h ^= p0_h;

		// stage 0 (reduction of the delayed term merged in)
		uint64x2_t p0_h_s0a_0 = _vmull_p64( p0_h , s0a0 )      ^ p1_l_s1a_0;
		uint64x2_t p0_h_s0a_1 = _vmull_high_p64( p0_h , s0a0 ) ^ p1_l_s1a_1;
		uint64x2_t p1_h_s0a_0 = _vmull_p64( p1_h , s0a1 )      ^ p1_l_s1a_0;
		uint64x2_t p1_h_s0a_1 = _vmull_high_p64( p1_h , s0a1 ) ^ p1_l_s1a_1;
		p0_l ^= _gf264_reduce_neon( p0_h_s0a_0 , p0_h_s0a_1 , mask_0x1b );
		p1_l ^= _gf264_reduce_neon( p1_h_s0a_0 , p1_h_s0a_1 , mask_0x1b );
		p0_h ^= p0_l;
		p1_h ^= p1_l;

		vst1q_u64( q0+i , p0_l );
		vst1q_u64( q1+i , p0_h );
		vst1q_u64( q2+i , p1_l );
		vst1q_u64( q3+i , p1_h );
	}
}

static inline
void butterfly_3s_64_x8( uint64_t * poly , unsigned num , uint64x2_t s2a, uint64x2_t s1a0, uint64x2_t s1a1,
                         uint64x2_t s0a0 , uint64x2_t s0a1 , uint64x2_t s0a2,  uint64x2_t s0a3)
{
	uint64x2_t mask_0x1b = vdupq_n_u64(0x1b);
	uint64_t * q0 = poly;
	uint64_t * q1 = poly +   num;
	uint64_t * q2 = poly + 2*num;
	uint64_t * q3 = poly + 3*num;
	uint64_t * q4 = poly + 4*num;
	uint64_t * q5 = poly + 5*num;
	uint64_t * q6 = poly + 6*num;
	uint64_t * q7 = poly + 7*num;
	for(unsigned i = 0; i < num; i += 2)
	{
		uint64x2_t p0_l = vld1q_u64( q0+i );
		uint64x2_t p0_h = vld1q_u64( q1+i );
		uint64x2_t p1_l = vld1q_u64( q2+i );
		uint64x2_t p1_h = vld1q_u64( q3+i );
		uint64x2_t p2_l = vld1q_u64( q4+i );
		uint64x2_t p2_h = vld1q_u64( q5+i );
		uint64x2_t p3_l = vld1q_u64( q6+i );
		uint64x2_t p3_h = vld1q_u64( q7+i );

		// stage 2
		p1_h ^= _gf264_mul_neon( s2a , p3_h , mask_0x1b );
		p1_l ^= _gf264_mul_neon( s2a , p3_l , mask_0x1b );
		p3_h ^= p1_h;
		p3_l ^= p1_l;
		uint64x2_t p2_h_s2a_0 = _vmull_p64( p2_h , s2a );
		uint64x2_t p2_h_s2a_1 = _vmull_high_p64( p2_h , s2a );
		uint64x2_t p2_l_s2a_0 = _vmull_p64( p2_l , s2a );
		uint64x2_t p2_l_s2a_1 = _vmull_high_p64( p2_l , s2a );
		p2_h ^= p0_h;
		p2_l ^= p0_l;

		// stage 1
		// (po_h, po_l) ^= (p1_h, p1_l)*a
		uint64x2_t p1_h_s1a_0 = _vmull_p64( p1_h , s1a0 ) ^ p2_h_s2a_0;
		uint64x2_t p1_h_s1a_1 = _vmull_high_p64( p1_h , s1a0 ) ^ p2_h_s2a_1;
		p0_h ^= _gf264_reduce_neon(p1_h_s1a_0, p1_h_s1a_1, mask_0x1b);
		p1_h ^= p0_h;

		uint64x2_t p1_l_s1a_0 = _vmull_p64( p1_l , s1a0 );
		uint64x2_t p1_l_s1a_1 = _vmull_high_p64( p1_l , s1a0 );
		p1_l ^= p0_l;
		// (p2_h, p2_l) ^= (p3_h, p3_l)*a
		p2_h ^= _gf264_reduce_neon((p2_h_s2a_0^(_vmull_p64( p3_h , s1a1 ))), (p2_h_s2a_1^(_vmull_high_p64( p3_h , s1a1 ))) , mask_0x1b);
		p3_h ^= p2_h;
		uint64x2_t p3_l_s1a_0 = _vmull_p64( p3_l , s1a1 );
		uint64x2_t p3_l_s1a_1 = _vmull_high_p64( p3_l , s1a1 );
		p3_l ^= p2_l;

		// stage 0
		uint64x2_t p0_h_s0a_0 = _vmull_p64( p0_h , s0a0 )      ^ p1_l_s1a_0;
		uint64x2_t p0_h_s0a_1 = _vmull_high_p64( p0_h , s0a0 ) ^ p1_l_s1a_1;
		uint64x2_t p1_h_s0a_0 = _vmull_p64( p1_h , s0a1 )      ^ p1_l_s1a_0;
		uint64x2_t p1_h_s0a_1 = _vmull_high_p64( p1_h , s0a1 ) ^ p1_l_s1a_1;
		p0_l ^= _gf264_reduce_neon( (p0_h_s0a_0^p2_l_s2a_0) , (p0_h_s0a_1^p2_l_s2a_1) , mask_0x1b );
		p1_l ^= _gf264_reduce_neon( (p1_h_s0a_0 ^ p2_l_s2a_0),
                            (p1_h_s0a_1 ^ p2_l_s2a_1), mask_0x1b );
		p0_h ^= p0_l;
		p1_h ^= p1_l;

		// stage 0
		p0_h_s0a_0 = _vmull_p64( p2_h , s0a2 )      ^ p3_l_s1a_0;
		p0_h_s0a_1 = _vmull_high_p64( p2_h , s0a2 ) ^ p3_l_s1a_1;
		p1_h_s0a_0 = _vmull_p64( p3_h , s0a3 )      ^ p3_l_s1a_0;
		p1_h_s0a_1 = _vmull_high_p64( p3_h , s0a3 ) ^ p3_l_s1a_1;
		p2_l ^= _gf264_reduce_neon( (p0_h_s0a_0^p2_l_s2a_0) , (p0_h_s0a_1^p2_l_s2a_1) , mask_0x1b );
		p3_l ^= _gf264_reduce_neon( (p1_h_s0a_0 ^ p2_l_s2a_0),
                            (p1_h_s0a_1 ^ p2_l_s2a_1), mask_0x1b );
		p2_h ^= p2_l;
		p3_h ^= p3_l;
		vst1q_u64( q0+i , p0_l );
		vst1q_u64( q1+i , p0_h );
		vst1q_u64( q2+i , p1_l );
		vst1q_u64( q3+i , p1_h );
		vst1q_u64( q4+i , p2_l );
		vst1q_u64( q5+i , p2_h );
		vst1q_u64( q6+i , p3_l );
		vst1q_u64( q7+i , p3_h );


	}
	// for(unsigned i=0;i<num;i+=2) {
	// 	uint64x2_t p0_l = vld1q_u64( q0+i );
	// 	uint64x2_t p0_h = vld1q_u64( q1+i );
	// 	uint64x2_t p1_l = vld1q_u64( q2+i );
	// 	uint64x2_t p1_h = vld1q_u64( q3+i );

	// 	// stage 1
	// 	p0_h ^= _gf264_mul_neon( s1a , p1_h , mask_0x1b );
	// 	uint64x2_t p1_l_s1a_0 = _vmull_p64( p1_l , s1a );
	// 	uint64x2_t p1_l_s1a_1 = _vmull_high_p64( p1_l , s1a );
	// 	p1_l ^= p0_l;
	// 	p1_h ^= p0_h;

	// 	// stage 0 (reduction of the delayed term merged in)
	// 	uint64x2_t p0_h_s0a_0 = _vmull_p64( p0_h , s0a0 )      ^ p1_l_s1a_0;
	// 	uint64x2_t p0_h_s0a_1 = _vmull_high_p64( p0_h , s0a0 ) ^ p1_l_s1a_1;
	// 	uint64x2_t p1_h_s0a_0 = _vmull_p64( p1_h , s0a1 )      ^ p1_l_s1a_0;
	// 	uint64x2_t p1_h_s0a_1 = _vmull_high_p64( p1_h , s0a1 ) ^ p1_l_s1a_1;
	// 	p0_l ^= _gf264_reduce_neon( p0_h_s0a_0 , p0_h_s0a_1 , mask_0x1b );
	// 	p1_l ^= _gf264_reduce_neon( p1_h_s0a_0 , p1_h_s0a_1 , mask_0x1b );
	// 	p0_h ^= p0_l;
	// 	p1_h ^= p1_l;

	// 	vst1q_u64( q0+i , p0_l );
	// 	vst1q_u64( q1+i , p0_h );
	// 	vst1q_u64( q2+i , p1_l );
	// 	vst1q_u64( q3+i , p1_h );
	// }
}
static inline
void i_butterfly_2s_64_x8( uint64_t * poly , unsigned num ,
                           uint64x2_t s1a , uint64x2_t s0a0 , uint64x2_t s0a1 )
{
	uint64x2_t mask_0x1b = vdupq_n_u64(0x1b);
	uint64_t * q0 = poly;
	uint64_t * q1 = poly +   num;
	uint64_t * q2 = poly + 2*num;
	uint64_t * q3 = poly + 3*num;
	for(unsigned i=0;i<num;i+=2) {
		uint64x2_t p0_l = vld1q_u64( q0+i );
		uint64x2_t p0_h = vld1q_u64( q1+i );
		uint64x2_t p1_l = vld1q_u64( q2+i );
		uint64x2_t p1_h = vld1q_u64( q3+i );

		// stage 0
		p0_h ^= p0_l;
		p1_h ^= p1_l;
		uint64x2_t p0_l_r0 = _vmull_p64( p0_h , s0a0 );
		uint64x2_t p0_l_r1 = _vmull_high_p64( p0_h , s0a0 );
		uint64x2_t p1_l_r0 = _vmull_p64( p1_h , s0a1 );
		uint64x2_t p1_l_r1 = _vmull_high_p64( p1_h , s0a1 );
		// delayed: p0_l ^= reduce(p0_l_r)

		// stage 1
		p1_l ^= p0_l ^ _gf264_reduce_neon( p1_l_r0^p0_l_r0 , p1_l_r1^p0_l_r1 , mask_0x1b );
		p1_h ^= p0_h;
		uint64x2_t p0_l_rr0 = _vmull_p64( p1_l , s1a );
		uint64x2_t p0_l_rr1 = _vmull_high_p64( p1_l , s1a );
		p0_l ^= _gf264_reduce_neon( p0_l_rr0^p0_l_r0 , p0_l_rr1^p0_l_r1 , mask_0x1b );
		p0_h ^= _gf264_mul_neon( p1_h , s1a , mask_0x1b );

		vst1q_u64( q0+i , p0_l );
		vst1q_u64( q1+i , p0_h );
		vst1q_u64( q2+i , p1_l );
		vst1q_u64( q3+i , p1_h );
	}
}

/////////////////////////////////////////////////////////

static inline unsigned min(unsigned a,unsigned b) { return (a<b)?a:b; }




void btfy_gf264_x8( uint64_t * poly , unsigned log_n , const uint64_t * scalars )
{
	if( 0 == log_n ) return;
#if 0 != (SIZE_TBL_CANTOR2X&(SIZE_TBL_CANTOR2X-1))
#error "SIZE_TBL_CANTOR2X must be a power of 2"
#endif

	int si = (int)log_n - 1;

	// --- peel top stages so the remaining count is a multiple of 3 ---
	unsigned rem = log_n % 3;

	if ( rem == 1 ) {
		// one scalar (single-stage) pass at the top
		unsigned unit = 1u<<(si+1);
		unsigned num  = 1u<<(log_n-(si+1));
		uint64_t extra_a = scalars[si];
		uint64_t extra_a_tbl = extra_a;
		for(unsigned j=0;j<num;j++) {
			unsigned j_rem = j&(SIZE_TBL_CANTOR2X-1);
			uint64_t a = cantor_to_gf264_2x[j_rem]^extra_a_tbl;
			butterfly_64( poly+unit*j*8 , poly+unit*j*8+(unit/2)*8 , (unit/2)*8 , a );
			if (j_rem == SIZE_TBL_CANTOR2X-1)
				extra_a_tbl = cantor_to_gf264((j+1)<<1)^extra_a;
		}
		si -= 1;
	}
	else if ( rem == 2 ) {
		// one 2-stage pass at the top
		unsigned unit = 1u<<si;
		unsigned num  = 1u<<(log_n-si);
		uint64_t extra_a1 = scalars[si];
		uint64_t extra_a0 = scalars[si-1];
		uint64_t extra_a1_tbl = extra_a1;
		uint64_t extra_a0_tbl = extra_a0;
		for(unsigned j=0;j<num;j+=2) {
			unsigned j_rem  = j&(SIZE_TBL_CANTOR2X-1);
			unsigned jh     = j>>1;
			unsigned jh_rem = jh&(SIZE_TBL_CANTOR2X-1);
			uint64x2_t s1a  = vdupq_n_u64( cantor_to_gf264_2x[jh_rem]  ^ extra_a1_tbl );
			uint64x2_t s0a0 = vdupq_n_u64( cantor_to_gf264_2x[j_rem]   ^ extra_a0_tbl );
			uint64x2_t s0a1 = vdupq_n_u64( cantor_to_gf264_2x[j_rem+1] ^ extra_a0_tbl );
			butterfly_2s_64_x8( poly + j*unit*8 , (unit/2)*8 , s1a , s0a0 , s0a1 );
			if (j_rem+1 == SIZE_TBL_CANTOR2X-1)
				extra_a0_tbl = cantor_to_gf264((j+2)<<1)^extra_a0;
			if (jh_rem == SIZE_TBL_CANTOR2X-1)
				extra_a1_tbl = cantor_to_gf264((jh+1)<<1)^extra_a1;
		}
		si -= 2;
	}

	// --- triples of stages (si, si-1, si-2) down to (2,1,0) ---
	for (; si>=2; si-=3) {
		unsigned unit = 1u<<si;            // top-stage (si) unit
		unsigned num  = 1u<<(log_n-si);
		uint64_t extra_a2 = scalars[si];   // stage si
		uint64_t extra_a1 = scalars[si-1]; // stage si-1
		uint64_t extra_a0 = scalars[si-2]; // stage si-2
		uint64_t extra_a2_tbl = extra_a2;
		uint64_t extra_a1_tbl = extra_a1;
		uint64_t extra_a0_tbl = extra_a0;
		for(unsigned j=0;j<num;j+=2) {
			unsigned jh     = j>>1;                          // stage si   index
			unsigned jh_rem = jh&(SIZE_TBL_CANTOR2X-1);
			unsigned j_rem  = j&(SIZE_TBL_CANTOR2X-1);       // stage si-1 indices: j, j+1
			unsigned j2     = j<<1;                          // stage si-2 indices: 2j..2j+3
			unsigned j2_rem = j2&(SIZE_TBL_CANTOR2X-1);

			uint64x2_t s2a  = vdupq_n_u64( cantor_to_gf264_2x[jh_rem]   ^ extra_a2_tbl );
			uint64x2_t s1a0 = vdupq_n_u64( cantor_to_gf264_2x[j_rem]    ^ extra_a1_tbl );
			uint64x2_t s1a1 = vdupq_n_u64( cantor_to_gf264_2x[j_rem+1]  ^ extra_a1_tbl );
			uint64x2_t s0a0 = vdupq_n_u64( cantor_to_gf264_2x[j2_rem]   ^ extra_a0_tbl );
			uint64x2_t s0a1 = vdupq_n_u64( cantor_to_gf264_2x[j2_rem+1] ^ extra_a0_tbl );
			uint64x2_t s0a2 = vdupq_n_u64( cantor_to_gf264_2x[j2_rem+2] ^ extra_a0_tbl );
			int64x2_t  s0a3 = vreinterpretq_s64_u64(
			                  vdupq_n_u64( cantor_to_gf264_2x[j2_rem+3] ^ extra_a0_tbl ) );

			butterfly_3s_64_x8( poly + j*unit*8 , (unit/4)*8 ,
			                    s2a , s1a0 , s1a1 , s0a0 , s0a1 , s0a2 , s0a3 );

			// table-wrap refreshes (highest index of each stage hitting SIZE-1)
			if (j2_rem+3 == SIZE_TBL_CANTOR2X-1)
				extra_a0_tbl = cantor_to_gf264((j2+4)<<1)^extra_a0;
			if (j_rem+1 == SIZE_TBL_CANTOR2X-1)
				extra_a1_tbl = cantor_to_gf264((j+2)<<1)^extra_a1;
			if (jh_rem == SIZE_TBL_CANTOR2X-1)
				extra_a2_tbl = cantor_to_gf264((jh+1)<<1)^extra_a2;
		}
	}
}

void ibtfy_gf264_x8( uint64_t * poly , unsigned log_n , const uint64_t * scalars )
{
	if( 0 == log_n ) return;

	int si;
	for (si=1; si<=(int)log_n-1; si+=2) {
		unsigned unit = 1u<<si;
		unsigned num  = 1u<<(log_n-si);
		uint64_t extra_a1 = scalars[si];
		uint64_t extra_a0 = scalars[si-1];
		uint64_t extra_a1_tbl = extra_a1;
		uint64_t extra_a0_tbl = extra_a0;
		for(unsigned j=0;j<num;j+=2) {
			unsigned j_rem  = j&(SIZE_TBL_CANTOR2X-1);
			unsigned jh     = j>>1;
			unsigned jh_rem = jh&(SIZE_TBL_CANTOR2X-1);
			uint64x2_t s1a  = vdupq_n_u64( cantor_to_gf264_2x[jh_rem]  ^ extra_a1_tbl );
			uint64x2_t s0a0 = vdupq_n_u64( cantor_to_gf264_2x[j_rem]   ^ extra_a0_tbl );
			uint64x2_t s0a1 = vdupq_n_u64( cantor_to_gf264_2x[j_rem+1] ^ extra_a0_tbl );
			i_butterfly_2s_64_x8( poly + j*unit*8 , (unit/2)*8 , s1a , s0a0 , s0a1 );
			if (j_rem+1 == SIZE_TBL_CANTOR2X-1)
				extra_a0_tbl = cantor_to_gf264((j+2)<<1)^extra_a0;
			if (jh_rem == SIZE_TBL_CANTOR2X-1)
				extra_a1_tbl = cantor_to_gf264((jh+1)<<1)^extra_a1;
		}
	}

	if (si == (int)log_n) {
		unsigned s = log_n-1;
		unsigned unit = 1u<<(s+1);
		unsigned num  = 1u<<(log_n-(s+1));
		uint64_t extra_a = scalars[s];
		uint64_t extra_a_tbl = extra_a;
		for(unsigned j=0;j<num;j++) {
			unsigned j_rem = j&(SIZE_TBL_CANTOR2X-1);
			uint64_t a = cantor_to_gf264_2x[j_rem]^extra_a_tbl;
			i_butterfly_64( poly+unit*j*8 , poly+unit*j*8+(unit/2)*8 , (unit/2)*8 , a );
			if (j_rem == SIZE_TBL_CANTOR2X-1)
				extra_a_tbl = cantor_to_gf264((j+1)<<1)^extra_a;
		}
	}
}

