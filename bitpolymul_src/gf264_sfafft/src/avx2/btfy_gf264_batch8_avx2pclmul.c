

#include <stdint.h>

#include <string.h>

#include "gf264.h"

#include "cantor_to_gf264.h"

#include "btfy_gf264_batch.h"

#include "gf264_aesni.h"


//////////////////////////////////


static inline
void butterfly_64_b8( uint64_t * poly_l , uint64_t * poly_h ,  unsigned num, uint64_t a )
{
    __m128i _a = _mm_set1_epi64x(a);
	for(unsigned i=0;i<num;i+=8) {
        __m256i pl0 = _mm256_loadu_si256( (__m256i*)(poly_l + i) );
        __m256i pl1 = _mm256_loadu_si256( (__m256i*)(poly_l + i + 4) );
        __m256i ph0 = _mm256_loadu_si256( (__m256i*)(poly_h + i) );
        __m256i ph1 = _mm256_loadu_si256( (__m256i*)(poly_h + i + 4) );

        pl0 ^= _gf2ext64_mul_4x1_avx2( ph0 , _a );
        pl1 ^= _gf2ext64_mul_4x1_avx2( ph1 , _a );

        ph0 ^= pl0;
        ph1 ^= pl1;

        _mm256_storeu_si256( (__m256i*)(poly_l + i) , pl0 );
        _mm256_storeu_si256( (__m256i*)(poly_l + i + 4) , pl1 );
        _mm256_storeu_si256( (__m256i*)(poly_h + i) , ph0 );
        _mm256_storeu_si256( (__m256i*)(poly_h + i + 4) , ph1 );
    }
}

static inline
void i_butterfly_64_b8( uint64_t * poly_l , uint64_t * poly_h , unsigned num, uint64_t a )
{
    __m128i _a = _mm_set1_epi64x(a);
	for(unsigned i=0;i<num;i+=8) {
        __m256i pl0 = _mm256_loadu_si256( (__m256i*)(poly_l + i) );
        __m256i pl1 = _mm256_loadu_si256( (__m256i*)(poly_l + i + 4) );
        __m256i ph0 = _mm256_loadu_si256( (__m256i*)(poly_h + i) );
        __m256i ph1 = _mm256_loadu_si256( (__m256i*)(poly_h + i + 4) );

        ph0 ^= pl0;
        ph1 ^= pl1;

        pl0 ^= _gf2ext64_mul_4x1_avx2( ph0 , _a );
        pl1 ^= _gf2ext64_mul_4x1_avx2( ph1 , _a );

        _mm256_storeu_si256( (__m256i*)(poly_l + i) , pl0 );
        _mm256_storeu_si256( (__m256i*)(poly_l + i + 4) , pl1 );
        _mm256_storeu_si256( (__m256i*)(poly_h + i) , ph0 );
        _mm256_storeu_si256( (__m256i*)(poly_h + i + 4) , ph1 );
    }
}

static inline
void btfy_2stages_64_b8( uint64_t * q0 , uint64_t * q1 , uint64_t * q2 , uint64_t * q3 ,
                         unsigned num , __m256i s1s0_a )
{
    __m128i si1_a    = _mm256_extracti128_si256( s1s0_a , 1 );
    __m128i si0_a0a1 = _mm256_castsi256_si128( s1s0_a );

    for(unsigned i=0;i<num;i+=8) {
        __m256i p0_l0 = _mm256_loadu_si256( (__m256i*)(q0 + i) );
        __m256i p0_l1 = _mm256_loadu_si256( (__m256i*)(q0 + i + 4) );
        __m256i p0_h0 = _mm256_loadu_si256( (__m256i*)(q1 + i) );
        __m256i p0_h1 = _mm256_loadu_si256( (__m256i*)(q1 + i + 4) );
        __m256i p1_l0 = _mm256_loadu_si256( (__m256i*)(q2 + i) );
        __m256i p1_l1 = _mm256_loadu_si256( (__m256i*)(q2 + i + 4) );
        __m256i p1_h0 = _mm256_loadu_si256( (__m256i*)(q3 + i) );
        __m256i p1_h1 = _mm256_loadu_si256( (__m256i*)(q3 + i + 4) );

        // ===== stage 1 =====
        p0_h0 ^= _gf2ext64_mul_4x1_avx2( p1_h0 , si1_a );
        p0_h1 ^= _gf2ext64_mul_4x1_avx2( p1_h1 , si1_a );

        // p1_l * si1_a  (延後, 兩組各 4 個 __m128i)
        __m128i A_p1l_01 = _mm256_castsi256_si128( p1_l0 );
        __m128i A_p1l_23 = _mm256_extracti128_si256( p1_l0, 1 );
        __m128i A_r0 = _mm_clmulepi64_si128( A_p1l_01 , si1_a , 0x00 );
        __m128i A_r1 = _mm_clmulepi64_si128( A_p1l_01 , si1_a , 0x01 );
        __m128i A_r2 = _mm_clmulepi64_si128( A_p1l_23 , si1_a , 0x00 );
        __m128i A_r3 = _mm_clmulepi64_si128( A_p1l_23 , si1_a , 0x01 );

        __m128i B_p1l_01 = _mm256_castsi256_si128( p1_l1 );
        __m128i B_p1l_23 = _mm256_extracti128_si256( p1_l1, 1 );
        __m128i B_r0 = _mm_clmulepi64_si128( B_p1l_01 , si1_a , 0x00 );
        __m128i B_r1 = _mm_clmulepi64_si128( B_p1l_01 , si1_a , 0x01 );
        __m128i B_r2 = _mm_clmulepi64_si128( B_p1l_23 , si1_a , 0x00 );
        __m128i B_r3 = _mm_clmulepi64_si128( B_p1l_23 , si1_a , 0x01 );

        p1_h0 ^= p0_h0;
        p1_h1 ^= p0_h1;

        // ===== stage 0 =====
        // p1_l ^= p0_l ^ reduce(p1_h*si0_a1 ^ p0_l_r)
        __m128i A_p1h_01 = _mm256_castsi256_si128( p1_h0 );
        __m128i A_p1h_23 = _mm256_extracti128_si256( p1_h0, 1 );
        __m128i A_rr0 = _mm_clmulepi64_si128( A_p1h_01 , si0_a0a1 , 0x10 );
        __m128i A_rr1 = _mm_clmulepi64_si128( A_p1h_01 , si0_a0a1 , 0x11 );
        __m128i A_rr2 = _mm_clmulepi64_si128( A_p1h_23 , si0_a0a1 , 0x10 );
        __m128i A_rr3 = _mm_clmulepi64_si128( A_p1h_23 , si0_a0a1 , 0x11 );
        p1_l0 ^= p0_l0 ^ _gf2ext64_reduce_x4_avx2( A_rr0^A_r0 , A_rr1^A_r1 , A_rr2^A_r2 , A_rr3^A_r3 );

        __m128i B_p1h_01 = _mm256_castsi256_si128( p1_h1 );
        __m128i B_p1h_23 = _mm256_extracti128_si256( p1_h1, 1 );
        __m128i B_rr0 = _mm_clmulepi64_si128( B_p1h_01 , si0_a0a1 , 0x10 );
        __m128i B_rr1 = _mm_clmulepi64_si128( B_p1h_01 , si0_a0a1 , 0x11 );
        __m128i B_rr2 = _mm_clmulepi64_si128( B_p1h_23 , si0_a0a1 , 0x10 );
        __m128i B_rr3 = _mm_clmulepi64_si128( B_p1h_23 , si0_a0a1 , 0x11 );
        p1_l1 ^= p0_l1 ^ _gf2ext64_reduce_x4_avx2( B_rr0^B_r0 , B_rr1^B_r1 , B_rr2^B_r2 , B_rr3^B_r3 );

        p1_h0 ^= p1_l0;
        p1_h1 ^= p1_l1;

        // p0_l ^= reduce(p0_h*si0_a0 ^ p0_l_r)
        __m128i A_p0h_01 = _mm256_castsi256_si128( p0_h0 );
        __m128i A_p0h_23 = _mm256_extracti128_si256( p0_h0, 1 );
        __m128i A_qr0 = _mm_clmulepi64_si128( A_p0h_01 , si0_a0a1 , 0x00 );
        __m128i A_qr1 = _mm_clmulepi64_si128( A_p0h_01 , si0_a0a1 , 0x01 );
        __m128i A_qr2 = _mm_clmulepi64_si128( A_p0h_23 , si0_a0a1 , 0x00 );
        __m128i A_qr3 = _mm_clmulepi64_si128( A_p0h_23 , si0_a0a1 , 0x01 );
        p0_l0 ^= _gf2ext64_reduce_x4_avx2( A_qr0^A_r0 , A_qr1^A_r1 , A_qr2^A_r2 , A_qr3^A_r3 );

        __m128i B_p0h_01 = _mm256_castsi256_si128( p0_h1 );
        __m128i B_p0h_23 = _mm256_extracti128_si256( p0_h1, 1 );
        __m128i B_qr0 = _mm_clmulepi64_si128( B_p0h_01 , si0_a0a1 , 0x00 );
        __m128i B_qr1 = _mm_clmulepi64_si128( B_p0h_01 , si0_a0a1 , 0x01 );
        __m128i B_qr2 = _mm_clmulepi64_si128( B_p0h_23 , si0_a0a1 , 0x00 );
        __m128i B_qr3 = _mm_clmulepi64_si128( B_p0h_23 , si0_a0a1 , 0x01 );
        p0_l1 ^= _gf2ext64_reduce_x4_avx2( B_qr0^B_r0 , B_qr1^B_r1 , B_qr2^B_r2 , B_qr3^B_r3 );

        p0_h0 ^= p0_l0;
        p0_h1 ^= p0_l1;

        _mm256_storeu_si256( (__m256i*)(q0 + i)     , p0_l0 );
        _mm256_storeu_si256( (__m256i*)(q0 + i + 4) , p0_l1 );
        _mm256_storeu_si256( (__m256i*)(q1 + i)     , p0_h0 );
        _mm256_storeu_si256( (__m256i*)(q1 + i + 4) , p0_h1 );
        _mm256_storeu_si256( (__m256i*)(q2 + i)     , p1_l0 );
        _mm256_storeu_si256( (__m256i*)(q2 + i + 4) , p1_l1 );
        _mm256_storeu_si256( (__m256i*)(q3 + i)     , p1_h0 );
        _mm256_storeu_si256( (__m256i*)(q3 + i + 4) , p1_h1 );
    }
}

static inline
void ibtfy_2stages_64_b8( uint64_t * q0 , uint64_t * q1 , uint64_t * q2 , uint64_t * q3 ,
                          unsigned num , __m256i s1s0_a )
{
    __m128i si1_a    = _mm256_extracti128_si256( s1s0_a , 1 );
    __m128i si0_a0a1 = _mm256_castsi256_si128( s1s0_a );

    for(unsigned i=0;i<num;i+=8) {
        __m256i p0_l0 = _mm256_loadu_si256( (__m256i*)(q0 + i) );
        __m256i p0_l1 = _mm256_loadu_si256( (__m256i*)(q0 + i + 4) );
        __m256i p0_h0 = _mm256_loadu_si256( (__m256i*)(q1 + i) );
        __m256i p0_h1 = _mm256_loadu_si256( (__m256i*)(q1 + i + 4) );
        __m256i p1_l0 = _mm256_loadu_si256( (__m256i*)(q2 + i) );
        __m256i p1_l1 = _mm256_loadu_si256( (__m256i*)(q2 + i + 4) );
        __m256i p1_h0 = _mm256_loadu_si256( (__m256i*)(q3 + i) );
        __m256i p1_h1 = _mm256_loadu_si256( (__m256i*)(q3 + i + 4) );

        // ===== stage 0 (undo): hi ^= lo ; lo 延後 += si0_a·hi =====
        p0_h0 ^= p0_l0;
        p0_h1 ^= p0_l1;
        p1_h0 ^= p1_l0;
        p1_h1 ^= p1_l1;

        // p0_l_r = p0_h * si0_a0  (imm 0x00/0x01), 給 p0_l 與 p1_l 共用
        __m128i A_p0h_01 = _mm256_castsi256_si128( p0_h0 );
        __m128i A_p0h_23 = _mm256_extracti128_si256( p0_h0, 1 );
        __m128i A_r0 = _mm_clmulepi64_si128( A_p0h_01 , si0_a0a1 , 0x00 );
        __m128i A_r1 = _mm_clmulepi64_si128( A_p0h_01 , si0_a0a1 , 0x01 );
        __m128i A_r2 = _mm_clmulepi64_si128( A_p0h_23 , si0_a0a1 , 0x00 );
        __m128i A_r3 = _mm_clmulepi64_si128( A_p0h_23 , si0_a0a1 , 0x01 );

        __m128i B_p0h_01 = _mm256_castsi256_si128( p0_h1 );
        __m128i B_p0h_23 = _mm256_extracti128_si256( p0_h1, 1 );
        __m128i B_r0 = _mm_clmulepi64_si128( B_p0h_01 , si0_a0a1 , 0x00 );
        __m128i B_r1 = _mm_clmulepi64_si128( B_p0h_01 , si0_a0a1 , 0x01 );
        __m128i B_r2 = _mm_clmulepi64_si128( B_p0h_23 , si0_a0a1 , 0x00 );
        __m128i B_r3 = _mm_clmulepi64_si128( B_p0h_23 , si0_a0a1 , 0x01 );

        // p1_l_r = p1_h * si0_a1  (imm 0x10/0x11)
        __m128i A_p1h_01 = _mm256_castsi256_si128( p1_h0 );
        __m128i A_p1h_23 = _mm256_extracti128_si256( p1_h0, 1 );
        __m128i A_s0 = _mm_clmulepi64_si128( A_p1h_01 , si0_a0a1 , 0x10 );
        __m128i A_s1 = _mm_clmulepi64_si128( A_p1h_01 , si0_a0a1 , 0x11 );
        __m128i A_s2 = _mm_clmulepi64_si128( A_p1h_23 , si0_a0a1 , 0x10 );
        __m128i A_s3 = _mm_clmulepi64_si128( A_p1h_23 , si0_a0a1 , 0x11 );

        __m128i B_p1h_01 = _mm256_castsi256_si128( p1_h1 );
        __m128i B_p1h_23 = _mm256_extracti128_si256( p1_h1, 1 );
        __m128i B_s0 = _mm_clmulepi64_si128( B_p1h_01 , si0_a0a1 , 0x10 );
        __m128i B_s1 = _mm_clmulepi64_si128( B_p1h_01 , si0_a0a1 , 0x11 );
        __m128i B_s2 = _mm_clmulepi64_si128( B_p1h_23 , si0_a0a1 , 0x10 );
        __m128i B_s3 = _mm_clmulepi64_si128( B_p1h_23 , si0_a0a1 , 0x11 );

        // ===== stage 1 (undo) =====
        // p1_l ^= p0_l ^ reduce(p1_l_r ^ p0_l_r)
        p1_l0 ^= p0_l0 ^ _gf2ext64_reduce_x4_avx2( A_s0^A_r0 , A_s1^A_r1 , A_s2^A_r2 , A_s3^A_r3 );
        p1_l1 ^= p0_l1 ^ _gf2ext64_reduce_x4_avx2( B_s0^B_r0 , B_s1^B_r1 , B_s2^B_r2 , B_s3^B_r3 );
        p1_h0 ^= p0_h0;
        p1_h1 ^= p0_h1;

        // p0_l ^= reduce(p1_l * si1_a ^ p0_l_r)   (imm 0x00/0x01)
        __m128i A_p1l_01 = _mm256_castsi256_si128( p1_l0 );
        __m128i A_p1l_23 = _mm256_extracti128_si256( p1_l0, 1 );
        __m128i A_rr0 = _mm_clmulepi64_si128( A_p1l_01 , si1_a , 0x00 );
        __m128i A_rr1 = _mm_clmulepi64_si128( A_p1l_01 , si1_a , 0x01 );
        __m128i A_rr2 = _mm_clmulepi64_si128( A_p1l_23 , si1_a , 0x00 );
        __m128i A_rr3 = _mm_clmulepi64_si128( A_p1l_23 , si1_a , 0x01 );
        p0_l0 ^= _gf2ext64_reduce_x4_avx2( A_rr0^A_r0 , A_rr1^A_r1 , A_rr2^A_r2 , A_rr3^A_r3 );

        __m128i B_p1l_01 = _mm256_castsi256_si128( p1_l1 );
        __m128i B_p1l_23 = _mm256_extracti128_si256( p1_l1, 1 );
        __m128i B_rr0 = _mm_clmulepi64_si128( B_p1l_01 , si1_a , 0x00 );
        __m128i B_rr1 = _mm_clmulepi64_si128( B_p1l_01 , si1_a , 0x01 );
        __m128i B_rr2 = _mm_clmulepi64_si128( B_p1l_23 , si1_a , 0x00 );
        __m128i B_rr3 = _mm_clmulepi64_si128( B_p1l_23 , si1_a , 0x01 );
        p0_l1 ^= _gf2ext64_reduce_x4_avx2( B_rr0^B_r0 , B_rr1^B_r1 , B_rr2^B_r2 , B_rr3^B_r3 );

        // p0_h ^= p1_h * si1_a
        p0_h0 ^= _gf2ext64_mul_4x1_avx2( p1_h0 , si1_a );
        p0_h1 ^= _gf2ext64_mul_4x1_avx2( p1_h1 , si1_a );

        _mm256_storeu_si256( (__m256i*)(q0 + i)     , p0_l0 );
        _mm256_storeu_si256( (__m256i*)(q0 + i + 4) , p0_l1 );
        _mm256_storeu_si256( (__m256i*)(q1 + i)     , p0_h0 );
        _mm256_storeu_si256( (__m256i*)(q1 + i + 4) , p0_h1 );
        _mm256_storeu_si256( (__m256i*)(q2 + i)     , p1_l0 );
        _mm256_storeu_si256( (__m256i*)(q2 + i + 4) , p1_l1 );
        _mm256_storeu_si256( (__m256i*)(q3 + i)     , p1_h0 );
        _mm256_storeu_si256( (__m256i*)(q3 + i + 4) , p1_h1 );
    }
}
/////////////////////////////////////////////////////////



void btfy_gf264_x8( uint64_t * poly , unsigned log_n , const uint64_t * scalars )
{
#if 0 != (SIZE_TBL_CANTOR2X&(SIZE_TBL_CANTOR2X-1))
#error "SIZE_TBL_CANTOR2X must be a power of 2 for the current implementation"
#endif
	if( 0 == log_n ) return;

	int si = (int)log_n - 1;

	// --- 若 stage 數為奇數, 先 peel 掉最高的單一 stage ---
	if ( (log_n & 1) == 1 ) {
		unsigned unit = 1u<<(si+1);
		unsigned num  = 1u<<(log_n-(si+1));
		uint64_t extra_a = scalars[si];
		uint64_t extra_a_tbl = extra_a;
		for(unsigned j=0;j<num;j++) {
			unsigned j_rem = j&(SIZE_TBL_CANTOR2X-1);
			uint64_t a = cantor_to_gf264_2x[j_rem]^extra_a_tbl;
			butterfly_64_b8( poly+unit*j*8 , poly+unit*j*8+(unit/2)*8 , (unit/2)*8 , a );
			if (j_rem == SIZE_TBL_CANTOR2X-1)
				extra_a_tbl = cantor_to_gf264((j+1)<<1)^extra_a;
		}
		si -= 1;
	}

	// --- 成對的 (si, si-1) 由高往低, 直到 (1,0) ---
	for (; si>=1; si-=2) {
		unsigned unit = 1u<<si;              // 低 stage (si-1) 的兩個區塊間距 = unit/2; 高 stage 的 super-block = 2*unit
		unsigned num  = 1u<<(log_n-si);
		uint64_t extra_a1 = scalars[si];     // 高 stage
		uint64_t extra_a0 = scalars[si-1];   // 低 stage
		uint64_t extra_a1_tbl = extra_a1;
		uint64_t extra_a0_tbl = extra_a0;
		unsigned half = (unit/2)*8;          // 區塊內元素間距 (×8 batch)

		for(unsigned j=0;j<num;j+=2) {
			unsigned j_rem  = j&(SIZE_TBL_CANTOR2X-1);
			unsigned jh     = j>>1;
			unsigned jh_rem = jh&(SIZE_TBL_CANTOR2X-1);

			uint64_t a1   = cantor_to_gf264_2x[jh_rem]   ^ extra_a1_tbl; // stage si
			uint64_t a0_0 = cantor_to_gf264_2x[j_rem]    ^ extra_a0_tbl; // stage si-1, 區塊0
			uint64_t a0_1 = cantor_to_gf264_2x[j_rem+1]  ^ extra_a0_tbl; // stage si-1, 區塊1

			// s1s0_a: 高128 = si1_a (a1 複製兩 lane); 低128 = (a0_0 低64, a0_1 高64)
			__m128i si1_a    = _mm_set1_epi64x( (long long)a1 );
			__m128i si0_a0a1 = _mm_set_epi64x( (long long)a0_1 , (long long)a0_0 );
			__m256i s1s0_a   = _mm256_set_m128i( si1_a , si0_a0a1 );

			// 四個區塊基底 (super-block 起點 = poly + j*unit*8)
			uint64_t * base = poly + (size_t)j*unit*8;
			uint64_t * q0 = base;
			uint64_t * q1 = base + half;
			uint64_t * q2 = base + unit*8;
			uint64_t * q3 = base + unit*8 + half;

			btfy_2stages_64_b8( q0 , q1 , q2 , q3 , half , s1s0_a );

			if (j_rem+1 == SIZE_TBL_CANTOR2X-1)
				extra_a0_tbl = cantor_to_gf264((j+2)<<1)^extra_a0;
			if (jh_rem == SIZE_TBL_CANTOR2X-1)
				extra_a1_tbl = cantor_to_gf264((jh+1)<<1)^extra_a1;
		}
	}
}

void ibtfy_gf264_x8( uint64_t * poly , unsigned log_n , const uint64_t * scalars )
{
#if 0 != (SIZE_TBL_CANTOR2X&(SIZE_TBL_CANTOR2X-1))
#error "SIZE_TBL_CANTOR2X must be a power of 2 for the current implementation"
#endif
	if( 0 == log_n ) return;

	int si;

	// --- 成對的 (si-1, si) 由低往上, 從 (0,1) 開始 ---
	for (si=1; si<=(int)log_n-1; si+=2) {
		unsigned unit = 1u<<si;              // 高 stage (si)
		unsigned num  = 1u<<(log_n-si);
		uint64_t extra_a1 = scalars[si];     // 高 stage
		uint64_t extra_a0 = scalars[si-1];   // 低 stage
		uint64_t extra_a1_tbl = extra_a1;
		uint64_t extra_a0_tbl = extra_a0;
		unsigned half = (unit/2)*8;

		for(unsigned j=0;j<num;j+=2) {
			unsigned j_rem  = j&(SIZE_TBL_CANTOR2X-1);
			unsigned jh     = j>>1;
			unsigned jh_rem = jh&(SIZE_TBL_CANTOR2X-1);

			uint64_t a1   = cantor_to_gf264_2x[jh_rem]   ^ extra_a1_tbl; // stage si
			uint64_t a0_0 = cantor_to_gf264_2x[j_rem]    ^ extra_a0_tbl; // stage si-1, 區塊0
			uint64_t a0_1 = cantor_to_gf264_2x[j_rem+1]  ^ extra_a0_tbl; // stage si-1, 區塊1

			__m128i si1_a    = _mm_set1_epi64x( (long long)a1 );
			__m128i si0_a0a1 = _mm_set_epi64x( (long long)a0_1 , (long long)a0_0 );
			__m256i s1s0_a   = _mm256_set_m128i( si1_a , si0_a0a1 );

			uint64_t * base = poly + (size_t)j*unit*8;
			uint64_t * q0 = base;
			uint64_t * q1 = base + half;
			uint64_t * q2 = base + unit*8;
			uint64_t * q3 = base + unit*8 + half;

			ibtfy_2stages_64_b8( q0 , q1 , q2 , q3 , half , s1s0_a );

			if (j_rem+1 == SIZE_TBL_CANTOR2X-1)
				extra_a0_tbl = cantor_to_gf264((j+2)<<1)^extra_a0;
			if (jh_rem == SIZE_TBL_CANTOR2X-1)
				extra_a1_tbl = cantor_to_gf264((jh+1)<<1)^extra_a1;
		}
	}

	// --- 若 stage 數為奇數, 最後收尾最高的單一 stage ---
	// 成對迴圈結束後 si 指向下一個未處理 stage; 剩餘 = log_n - si ∈ {0,1}
	if ( si == (int)log_n ) {
		unsigned s = log_n-1;
		unsigned unit = 1u<<(s+1);
		unsigned num  = 1u<<(log_n-(s+1));
		uint64_t extra_a = scalars[s];
		uint64_t extra_a_tbl = extra_a;
		for(unsigned j=0;j<num;j++) {
			unsigned j_rem = j&(SIZE_TBL_CANTOR2X-1);
			uint64_t a = cantor_to_gf264_2x[j_rem]^extra_a_tbl;
			i_butterfly_64_b8( poly+unit*j*8 , poly+unit*j*8+(unit/2)*8 , (unit/2)*8 , a );
			if (j_rem == SIZE_TBL_CANTOR2X-1)
				extra_a_tbl = cantor_to_gf264((j+1)<<1)^extra_a;
		}
	}
}