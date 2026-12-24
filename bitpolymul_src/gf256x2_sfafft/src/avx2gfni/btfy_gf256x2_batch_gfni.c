
#include <stdint.h>
#include <string.h>

#include "gf256.h"
#include "cidx_to_gf256x2.h"

#include "btfy_gf256x2_batch.h"

//////////////////////////////////   ref code   //////////////////////////////////////////////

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

static
void btfy_gf256x2_batch16_ref( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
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

static
void ibtfy_gf256x2_batch16_ref( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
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

static
void btfy_gf256x2_batch32_ref( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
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

static
void ibtfy_gf256x2_batch32_ref( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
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

static
void btfy_gf256x2_batch64_ref( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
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

static
void ibtfy_gf256x2_batch64_ref( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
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


/////////////////////////////    gfni  code   /////////////////////////////////////

#include "cidx_to_gf256x2_gfni.h"

/////////////////////////// batch 32  ///////////////////////////

/* forward, general twiddle:  lo ^= a*hi ; hi ^= lo        3 mul , 7 xor */
#define BFLY_F(l0,l1,h0,h1,a0,a1_20,ax) do {                     \
    __m256i _m1 = _mm256_gf2p8mul_epi8((h0),(a0));               \
    __m256i _m2 = _mm256_gf2p8mul_epi8((h1),(a1_20));            \
    __m256i _m3 = _mm256_gf2p8mul_epi8((h0)^(h1),(ax));          \
    (l0) ^= _m1^_m2;  (l1) ^= _m3^_m1;                           \
    (h0) ^= (l0);     (h1) ^= (l1);                              \
  } while(0)

/* inverse, general twiddle:  hi ^= lo ; lo ^= a*hi        3 mul , 7 xor */
#define BFLY_I(l0,l1,h0,h1,a0,a1_20,ax) do {                     \
    (h0) ^= (l0);     (h1) ^= (l1);                              \
    __m256i _m1 = _mm256_gf2p8mul_epi8((h0),(a0));               \
    __m256i _m2 = _mm256_gf2p8mul_epi8((h1),(a1_20));            \
    __m256i _m3 = _mm256_gf2p8mul_epi8((h0)^(h1),(ax));          \
    (l0) ^= _m1^_m2;  (l1) ^= _m3^_m1;                           \
  } while(0)

/* twiddle lies in GF(256)  (a1 == 0)                      2 mul , 4 xor */
#define BFLY_F1(l0,l1,h0,h1,a0) do {                             \
    (l0) ^= _mm256_gf2p8mul_epi8((h0),(a0));                     \
    (l1) ^= _mm256_gf2p8mul_epi8((h1),(a0));                     \
    (h0) ^= (l0);     (h1) ^= (l1);                              \
  } while(0)

#define BFLY_I1(l0,l1,h0,h1,a0) do {                             \
    (h0) ^= (l0);     (h1) ^= (l1);                              \
    (l0) ^= _mm256_gf2p8mul_epi8((h0),(a0));                     \
    (l1) ^= _mm256_gf2p8mul_epi8((h1),(a0));                     \
  } while(0)

/* broadcast of  0x20 * a1 , evaluated once per stage */
static inline
__m256i _mul_x20_bcast( uint8_t a1 )
{
    return _mm256_gf2p8mul_epi8( _mm256_set1_epi8(a1) , _mm256_set1_epi8(0x20) );
}

/* ======================================================= radix-4 kernels */

static inline
void bfly4_gf256x2_ymm( __m256i * p0 , __m256i * p1 , unsigned nq ,
                        __m256i A0 , __m256i A120 , __m256i Ax ,
                        __m256i Ba0 , __m256i Bb0 , __m256i B120 ,
                        __m256i Bax , __m256i Bbx )
{
    for(unsigned k=0;k<nq;k++) {
        __m256i P0 = _mm256_loadu_si256( p0 + k );
        __m256i P1 = _mm256_loadu_si256( p1 + k );
        __m256i Q0 = _mm256_loadu_si256( p0 + k + nq );
        __m256i Q1 = _mm256_loadu_si256( p1 + k + nq );
        __m256i R0 = _mm256_loadu_si256( p0 + k + nq*2 );
        __m256i R1 = _mm256_loadu_si256( p1 + k + nq*2 );
        __m256i S0 = _mm256_loadu_si256( p0 + k + nq*3 );
        __m256i S1 = _mm256_loadu_si256( p1 + k + nq*3 );

        BFLY_F( P0,P1,R0,R1 , A0  , A120 , Ax  );
        BFLY_F( Q0,Q1,S0,S1 , A0  , A120 , Ax  );
        BFLY_F( P0,P1,Q0,Q1 , Ba0 , B120 , Bax );
        BFLY_F( R0,R1,S0,S1 , Bb0 , B120 , Bbx );

        _mm256_storeu_si256( p0 + k        , P0 );
        _mm256_storeu_si256( p1 + k        , P1 );
        _mm256_storeu_si256( p0 + k + nq   , Q0 );
        _mm256_storeu_si256( p1 + k + nq   , Q1 );
        _mm256_storeu_si256( p0 + k + nq*2 , R0 );
        _mm256_storeu_si256( p1 + k + nq*2 , R1 );
        _mm256_storeu_si256( p0 + k + nq*3 , S0 );
        _mm256_storeu_si256( p1 + k + nq*3 , S1 );
    }
}

static inline
void bfly4_gf256_ymm( __m256i * p0 , __m256i * p1 , unsigned nq ,
                      __m256i A0 , __m256i Ba0 , __m256i Bb0 )
{
    for(unsigned k=0;k<nq;k++) {
        __m256i P0 = _mm256_loadu_si256( p0 + k );
        __m256i P1 = _mm256_loadu_si256( p1 + k );
        __m256i Q0 = _mm256_loadu_si256( p0 + k + nq );
        __m256i Q1 = _mm256_loadu_si256( p1 + k + nq );
        __m256i R0 = _mm256_loadu_si256( p0 + k + nq*2 );
        __m256i R1 = _mm256_loadu_si256( p1 + k + nq*2 );
        __m256i S0 = _mm256_loadu_si256( p0 + k + nq*3 );
        __m256i S1 = _mm256_loadu_si256( p1 + k + nq*3 );

        BFLY_F1( P0,P1,R0,R1 , A0  );
        BFLY_F1( Q0,Q1,S0,S1 , A0  );
        BFLY_F1( P0,P1,Q0,Q1 , Ba0 );
        BFLY_F1( R0,R1,S0,S1 , Bb0 );

        _mm256_storeu_si256( p0 + k        , P0 );
        _mm256_storeu_si256( p1 + k        , P1 );
        _mm256_storeu_si256( p0 + k + nq   , Q0 );
        _mm256_storeu_si256( p1 + k + nq   , Q1 );
        _mm256_storeu_si256( p0 + k + nq*2 , R0 );
        _mm256_storeu_si256( p1 + k + nq*2 , R1 );
        _mm256_storeu_si256( p0 + k + nq*3 , S0 );
        _mm256_storeu_si256( p1 + k + nq*3 , S1 );
    }
}

static inline
void ibfly4_gf256x2_ymm( __m256i * p0 , __m256i * p1 , unsigned nq ,
                         __m256i A0 , __m256i A120 , __m256i Ax ,
                         __m256i Ba0 , __m256i Bb0 , __m256i B120 ,
                         __m256i Bax , __m256i Bbx )
{
    for(unsigned k=0;k<nq;k++) {
        __m256i P0 = _mm256_loadu_si256( p0 + k );
        __m256i P1 = _mm256_loadu_si256( p1 + k );
        __m256i Q0 = _mm256_loadu_si256( p0 + k + nq );
        __m256i Q1 = _mm256_loadu_si256( p1 + k + nq );
        __m256i R0 = _mm256_loadu_si256( p0 + k + nq*2 );
        __m256i R1 = _mm256_loadu_si256( p1 + k + nq*2 );
        __m256i S0 = _mm256_loadu_si256( p0 + k + nq*3 );
        __m256i S1 = _mm256_loadu_si256( p1 + k + nq*3 );

        BFLY_I( P0,P1,Q0,Q1 , Ba0 , B120 , Bax );
        BFLY_I( R0,R1,S0,S1 , Bb0 , B120 , Bbx );
        BFLY_I( P0,P1,R0,R1 , A0  , A120 , Ax  );
        BFLY_I( Q0,Q1,S0,S1 , A0  , A120 , Ax  );

        _mm256_storeu_si256( p0 + k        , P0 );
        _mm256_storeu_si256( p1 + k        , P1 );
        _mm256_storeu_si256( p0 + k + nq   , Q0 );
        _mm256_storeu_si256( p1 + k + nq   , Q1 );
        _mm256_storeu_si256( p0 + k + nq*2 , R0 );
        _mm256_storeu_si256( p1 + k + nq*2 , R1 );
        _mm256_storeu_si256( p0 + k + nq*3 , S0 );
        _mm256_storeu_si256( p1 + k + nq*3 , S1 );
    }
}

static inline
void ibfly4_gf256_ymm( __m256i * p0 , __m256i * p1 , unsigned nq ,
                       __m256i A0 , __m256i Ba0 , __m256i Bb0 )
{
    for(unsigned k=0;k<nq;k++) {
        __m256i P0 = _mm256_loadu_si256( p0 + k );
        __m256i P1 = _mm256_loadu_si256( p1 + k );
        __m256i Q0 = _mm256_loadu_si256( p0 + k + nq );
        __m256i Q1 = _mm256_loadu_si256( p1 + k + nq );
        __m256i R0 = _mm256_loadu_si256( p0 + k + nq*2 );
        __m256i R1 = _mm256_loadu_si256( p1 + k + nq*2 );
        __m256i S0 = _mm256_loadu_si256( p0 + k + nq*3 );
        __m256i S1 = _mm256_loadu_si256( p1 + k + nq*3 );

        BFLY_I1( P0,P1,Q0,Q1 , Ba0 );
        BFLY_I1( R0,R1,S0,S1 , Bb0 );
        BFLY_I1( P0,P1,R0,R1 , A0  );
        BFLY_I1( Q0,Q1,S0,S1 , A0  );

        _mm256_storeu_si256( p0 + k        , P0 );
        _mm256_storeu_si256( p1 + k        , P1 );
        _mm256_storeu_si256( p0 + k + nq   , Q0 );
        _mm256_storeu_si256( p1 + k + nq   , Q1 );
        _mm256_storeu_si256( p0 + k + nq*2 , R0 );
        _mm256_storeu_si256( p1 + k + nq*2 , R1 );
        _mm256_storeu_si256( p0 + k + nq*3 , S0 );
        _mm256_storeu_si256( p1 + k + nq*3 , S1 );
    }
}

/* ======================================================= radix-2 kernels
 * used once per call when the number of fusable stages is odd            */

static inline
void bfly2_gf256x2_ymm( __m256i * l0 , __m256i * l1 , unsigned nh ,
                        __m256i A0 , __m256i A120 , __m256i Ax )
{
    __m256i * h0 = l0 + nh;
    __m256i * h1 = l1 + nh;
    for(unsigned k=0;k<nh;k++) {
        __m256i P0 = _mm256_loadu_si256( l0 + k );
        __m256i P1 = _mm256_loadu_si256( l1 + k );
        __m256i R0 = _mm256_loadu_si256( h0 + k );
        __m256i R1 = _mm256_loadu_si256( h1 + k );

        BFLY_F( P0,P1,R0,R1 , A0 , A120 , Ax );

        _mm256_storeu_si256( l0 + k , P0 );
        _mm256_storeu_si256( l1 + k , P1 );
        _mm256_storeu_si256( h0 + k , R0 );
        _mm256_storeu_si256( h1 + k , R1 );
    }
}

static inline
void bfly2_gf256_ymm( __m256i * l0 , __m256i * l1 , unsigned nh , __m256i A0 )
{
    __m256i * h0 = l0 + nh;
    __m256i * h1 = l1 + nh;
    for(unsigned k=0;k<nh;k++) {
        __m256i P0 = _mm256_loadu_si256( l0 + k );
        __m256i P1 = _mm256_loadu_si256( l1 + k );
        __m256i R0 = _mm256_loadu_si256( h0 + k );
        __m256i R1 = _mm256_loadu_si256( h1 + k );

        BFLY_F1( P0,P1,R0,R1 , A0 );

        _mm256_storeu_si256( l0 + k , P0 );
        _mm256_storeu_si256( l1 + k , P1 );
        _mm256_storeu_si256( h0 + k , R0 );
        _mm256_storeu_si256( h1 + k , R1 );
    }
}

static inline
void ibfly2_gf256x2_ymm( __m256i * l0 , __m256i * l1 , unsigned nh ,
                         __m256i A0 , __m256i A120 , __m256i Ax )
{
    __m256i * h0 = l0 + nh;
    __m256i * h1 = l1 + nh;
    for(unsigned k=0;k<nh;k++) {
        __m256i P0 = _mm256_loadu_si256( l0 + k );
        __m256i P1 = _mm256_loadu_si256( l1 + k );
        __m256i R0 = _mm256_loadu_si256( h0 + k );
        __m256i R1 = _mm256_loadu_si256( h1 + k );

        BFLY_I( P0,P1,R0,R1 , A0 , A120 , Ax );

        _mm256_storeu_si256( l0 + k , P0 );
        _mm256_storeu_si256( l1 + k , P1 );
        _mm256_storeu_si256( h0 + k , R0 );
        _mm256_storeu_si256( h1 + k , R1 );
    }
}

static inline
void ibfly2_gf256_ymm( __m256i * l0 , __m256i * l1 , unsigned nh , __m256i A0 )
{
    __m256i * h0 = l0 + nh;
    __m256i * h1 = l1 + nh;
    for(unsigned k=0;k<nh;k++) {
        __m256i P0 = _mm256_loadu_si256( l0 + k );
        __m256i P1 = _mm256_loadu_si256( l1 + k );
        __m256i R0 = _mm256_loadu_si256( h0 + k );
        __m256i R1 = _mm256_loadu_si256( h1 + k );

        BFLY_I1( P0,P1,R0,R1 , A0 );

        _mm256_storeu_si256( l0 + k , P0 );
        _mm256_storeu_si256( l1 + k , P1 );
        _mm256_storeu_si256( h0 + k , R0 );
        _mm256_storeu_si256( h1 + k , R1 );
    }
}

/* ================================================ batch 16 , stage 0 only
 * a butterfly pair lives inside one ymm, so the halves are exchanged with
 * permute2x128.  Kept as its own stage, now with the 3-mul butterfly.     */

static inline
void bfly_gf256x2_st0_b16( __m256i * gfv0 , __m256i * gfv1 ,
                           __m256i siv0 , __m256i siv1 , __m256i siv1_20 ,
                           unsigned num )   /* num is even */
{
    for(unsigned i=0;i<num/2;i++) {
        __m256i g00 = _mm256_loadu_si256( gfv0 + i*2   );
        __m256i g01 = _mm256_loadu_si256( gfv0 + i*2+1 );
        __m256i g10 = _mm256_loadu_si256( gfv1 + i*2   );
        __m256i g11 = _mm256_loadu_si256( gfv1 + i*2+1 );

        __m256i A0 = siv0 ^ _mm256_set_m128i( _mm_set1_epi8( _even_cidx_to_gf256[i*2+1] ) ,
                                              _mm_set1_epi8( _even_cidx_to_gf256[i*2]   ) );
        __m256i Ax = A0 ^ siv1;

        __m256i P0 = _mm256_permute2x128_si256( g00 , g01 , 0x20 );
        __m256i R0 = _mm256_permute2x128_si256( g00 , g01 , 0x31 );
        __m256i P1 = _mm256_permute2x128_si256( g10 , g11 , 0x20 );
        __m256i R1 = _mm256_permute2x128_si256( g10 , g11 , 0x31 );

        BFLY_F( P0,P1,R0,R1 , A0 , siv1_20 , Ax );

        g00 = _mm256_permute2x128_si256( P0 , R0 , 0x20 );
        g01 = _mm256_permute2x128_si256( P0 , R0 , 0x31 );
        g10 = _mm256_permute2x128_si256( P1 , R1 , 0x20 );
        g11 = _mm256_permute2x128_si256( P1 , R1 , 0x31 );

        _mm256_storeu_si256( gfv0 + i*2   , g00 );
        _mm256_storeu_si256( gfv0 + i*2+1 , g01 );
        _mm256_storeu_si256( gfv1 + i*2   , g10 );
        _mm256_storeu_si256( gfv1 + i*2+1 , g11 );
    }
}

static inline
void ibfly_gf256x2_st0_b16( __m256i * gfv0 , __m256i * gfv1 ,
                            __m256i siv0 , __m256i siv1 , __m256i siv1_20 ,
                            unsigned num )   /* num is even */
{
    for(unsigned i=0;i<num/2;i++) {
        __m256i g00 = _mm256_loadu_si256( gfv0 + i*2   );
        __m256i g01 = _mm256_loadu_si256( gfv0 + i*2+1 );
        __m256i g10 = _mm256_loadu_si256( gfv1 + i*2   );
        __m256i g11 = _mm256_loadu_si256( gfv1 + i*2+1 );

        __m256i A0 = siv0 ^ _mm256_set_m128i( _mm_set1_epi8( _even_cidx_to_gf256[i*2+1] ) ,
                                              _mm_set1_epi8( _even_cidx_to_gf256[i*2]   ) );
        __m256i Ax = A0 ^ siv1;

        __m256i P0 = _mm256_permute2x128_si256( g00 , g01 , 0x20 );
        __m256i R0 = _mm256_permute2x128_si256( g00 , g01 , 0x31 );
        __m256i P1 = _mm256_permute2x128_si256( g10 , g11 , 0x20 );
        __m256i R1 = _mm256_permute2x128_si256( g10 , g11 , 0x31 );

        BFLY_I( P0,P1,R0,R1 , A0 , siv1_20 , Ax );

        g00 = _mm256_permute2x128_si256( P0 , R0 , 0x20 );
        g01 = _mm256_permute2x128_si256( P0 , R0 , 0x31 );
        g10 = _mm256_permute2x128_si256( P1 , R1 , 0x20 );
        g11 = _mm256_permute2x128_si256( P1 , R1 , 0x31 );

        _mm256_storeu_si256( gfv0 + i*2   , g00 );
        _mm256_storeu_si256( gfv0 + i*2+1 , g01 );
        _mm256_storeu_si256( gfv1 + i*2   , g10 );
        _mm256_storeu_si256( gfv1 + i*2+1 , g11 );
    }
}

/* ================================================================ batch 64 */

static inline
void btfy_gf256x2_b64_slt8( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) return;
    int si = (int)n_stage-1;

    if( n_stage & 1 ) {                         /* odd count : one radix-2 stage */
        unsigned unit = (1<<(si+1));
        unsigned num  = (1<<(n_stage-(si+1)));
        unsigned nh   = unit;                   /* ymm in a half group */
        uint8_t  a1   = si_a[si]>>8;
        __m256i  A1   = _mm256_set1_epi8( a1 );
        __m256i  A120 = _mul_x20_bcast( a1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0 = _mm256_set1_epi8( (si_a[si]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i *l0 = (__m256i*)(gfv0 + j*unit*64);
            __m256i *l1 = (__m256i*)(gfv1 + j*unit*64);
            //if( 0 == a1 ) bfly2_gf256_ymm  ( l0,l1,nh , A0 ); else          
            bfly2_gf256x2_ymm( l0,l1,nh , A0 , A120 , A0^A1 );
        }
        si--;
    }

    for(; si>=1; si-=2) {
        unsigned sh = (unsigned)si , sl = sh-1;
        unsigned unit = (1<<(sh+1));
        unsigned num  = (1<<(n_stage-(sh+1)));
        unsigned nq   = unit>>1;                /* ymm in a quarter group */
        uint8_t  ah1  = si_a[sh]>>8 , al1 = si_a[sl]>>8;
        __m256i  A1   = _mm256_set1_epi8( ah1 ) , A120 = _mul_x20_bcast( ah1 );
        __m256i  B1   = _mm256_set1_epi8( al1 ) , B120 = _mul_x20_bcast( al1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0  = _mm256_set1_epi8( (si_a[sh]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i Ba0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j] );
            __m256i Bb0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j+1] );
            __m256i *p0 = (__m256i*)(gfv0 + j*unit*64);
            __m256i *p1 = (__m256i*)(gfv1 + j*unit*64);
            //if( 0 == (ah1|al1) ) bfly4_gf256_ymm  ( p0,p1,nq , A0 , Ba0 , Bb0 ); else                 
            bfly4_gf256x2_ymm( p0,p1,nq , A0 , A120 , A0^A1 ,
                                                    Ba0 , Bb0 , B120 , Ba0^B1 , Bb0^B1 );
        }
    }
}

static inline
void ibtfy_gf256x2_b64_slt8( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) return;
    unsigned si = 0;

    for(; si+1 < n_stage; si+=2) {
        unsigned sl = si , sh = si+1;
        unsigned unit = (1<<(sh+1));
        unsigned num  = (1<<(n_stage-(sh+1)));
        unsigned nq   = unit>>1;
        uint8_t  ah1  = si_a[sh]>>8 , al1 = si_a[sl]>>8;
        __m256i  A1   = _mm256_set1_epi8( ah1 ) , A120 = _mul_x20_bcast( ah1 );
        __m256i  B1   = _mm256_set1_epi8( al1 ) , B120 = _mul_x20_bcast( al1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0  = _mm256_set1_epi8( (si_a[sh]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i Ba0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j] );
            __m256i Bb0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j+1] );
            __m256i *p0 = (__m256i*)(gfv0 + j*unit*64);
            __m256i *p1 = (__m256i*)(gfv1 + j*unit*64);
            //if( 0 == (ah1|al1) ) ibfly4_gf256_ymm  ( p0,p1,nq , A0 , Ba0 , Bb0 ); else                 
            ibfly4_gf256x2_ymm( p0,p1,nq , A0 , A120 , A0^A1 ,
                                                     Ba0 , Bb0 , B120 , Ba0^B1 , Bb0^B1 );
        }
    }

    if( si < n_stage ) {
        unsigned unit = (1<<(si+1));
        unsigned num  = (1<<(n_stage-(si+1)));
        unsigned nh   = unit;
        uint8_t  a1   = si_a[si]>>8;
        __m256i  A1   = _mm256_set1_epi8( a1 );
        __m256i  A120 = _mul_x20_bcast( a1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0 = _mm256_set1_epi8( (si_a[si]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i *l0 = (__m256i*)(gfv0 + j*unit*64);
            __m256i *l1 = (__m256i*)(gfv1 + j*unit*64);
            //if( 0 == a1 ) ibfly2_gf256_ymm  ( l0,l1,nh , A0 ); else          
            ibfly2_gf256x2_ymm( l0,l1,nh , A0 , A120 , A0^A1 );
        }
    }
}

/* ================================================================ batch 32 */

static inline
void btfy_gf256x2_b32_slt8( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) return;
    int si = (int)n_stage-1;

    if( n_stage & 1 ) {
        unsigned unit = (1<<(si+1));
        unsigned num  = (1<<(n_stage-(si+1)));
        unsigned nh   = unit>>1;
        uint8_t  a1   = si_a[si]>>8;
        __m256i  A1   = _mm256_set1_epi8( a1 );
        __m256i  A120 = _mul_x20_bcast( a1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0 = _mm256_set1_epi8( (si_a[si]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i *l0 = (__m256i*)(gfv0 + j*unit*32);
            __m256i *l1 = (__m256i*)(gfv1 + j*unit*32);
            //if( 0 == a1 ) bfly2_gf256_ymm  ( l0,l1,nh , A0 ); else          
            bfly2_gf256x2_ymm( l0,l1,nh , A0 , A120 , A0^A1 );
        }
        si--;
    }

    for(; si>=1; si-=2) {
        unsigned sh = (unsigned)si , sl = sh-1;
        unsigned unit = (1<<(sh+1));
        unsigned num  = (1<<(n_stage-(sh+1)));
        unsigned nq   = unit>>2;
        uint8_t  ah1  = si_a[sh]>>8 , al1 = si_a[sl]>>8;
        __m256i  A1   = _mm256_set1_epi8( ah1 ) , A120 = _mul_x20_bcast( ah1 );
        __m256i  B1   = _mm256_set1_epi8( al1 ) , B120 = _mul_x20_bcast( al1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0  = _mm256_set1_epi8( (si_a[sh]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i Ba0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j] );
            __m256i Bb0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j+1] );
            __m256i *p0 = (__m256i*)(gfv0 + j*unit*32);
            __m256i *p1 = (__m256i*)(gfv1 + j*unit*32);
            //if( 0 == (ah1|al1) ) bfly4_gf256_ymm  ( p0,p1,nq , A0 , Ba0 , Bb0 ); else                 
            bfly4_gf256x2_ymm( p0,p1,nq , A0 , A120 , A0^A1 ,
                                                    Ba0 , Bb0 , B120 , Ba0^B1 , Bb0^B1 );
        }
    }
}

static inline
void ibtfy_gf256x2_b32_slt8( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) return;
    unsigned si = 0;

    for(; si+1 < n_stage; si+=2) {
        unsigned sl = si , sh = si+1;
        unsigned unit = (1<<(sh+1));
        unsigned num  = (1<<(n_stage-(sh+1)));
        unsigned nq   = unit>>2;
        uint8_t  ah1  = si_a[sh]>>8 , al1 = si_a[sl]>>8;
        __m256i  A1   = _mm256_set1_epi8( ah1 ) , A120 = _mul_x20_bcast( ah1 );
        __m256i  B1   = _mm256_set1_epi8( al1 ) , B120 = _mul_x20_bcast( al1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0  = _mm256_set1_epi8( (si_a[sh]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i Ba0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j] );
            __m256i Bb0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j+1] );
            __m256i *p0 = (__m256i*)(gfv0 + j*unit*32);
            __m256i *p1 = (__m256i*)(gfv1 + j*unit*32);
            //if( 0 == (ah1|al1) ) ibfly4_gf256_ymm  ( p0,p1,nq , A0 , Ba0 , Bb0 ); else                 
            ibfly4_gf256x2_ymm( p0,p1,nq , A0 , A120 , A0^A1 ,
                                                     Ba0 , Bb0 , B120 , Ba0^B1 , Bb0^B1 );
        }
    }

    if( si < n_stage ) {
        unsigned unit = (1<<(si+1));
        unsigned num  = (1<<(n_stage-(si+1)));
        unsigned nh   = unit>>1;
        uint8_t  a1   = si_a[si]>>8;
        __m256i  A1   = _mm256_set1_epi8( a1 );
        __m256i  A120 = _mul_x20_bcast( a1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0 = _mm256_set1_epi8( (si_a[si]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i *l0 = (__m256i*)(gfv0 + j*unit*32);
            __m256i *l1 = (__m256i*)(gfv1 + j*unit*32);
            //if( 0 == a1 ) ibfly2_gf256_ymm  ( l0,l1,nh , A0 ); else          
            ibfly2_gf256x2_ymm( l0,l1,nh , A0 , A120 , A0^A1 );
        }
    }
}

#if 1
//
// faster version tested in AMD EPYC 9754
//
/* ================================================================ batch 16
 * stage 0 stays on its own (permute2x128 kernel); stages 1..n_stage-1 are
 * fused in pairs.  assert( 1 < n_stage && n_stage <= 8 )                   */

static inline
void btfy_gf256x2_b16_slt8( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    int si = (int)n_stage-1;

    if( (n_stage-1) & 1 ) {                     /* stages 1..n_stage-1 : odd count */
        unsigned unit = (1<<(si+1));
        unsigned num  = (1<<(n_stage-(si+1)));
        unsigned nh   = unit>>2;
        uint8_t  a1   = si_a[si]>>8;
        __m256i  A1   = _mm256_set1_epi8( a1 );
        __m256i  A120 = _mul_x20_bcast( a1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0 = _mm256_set1_epi8( (si_a[si]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i *l0 = (__m256i*)(gfv0 + j*unit*16);
            __m256i *l1 = (__m256i*)(gfv1 + j*unit*16);
            //if( 0 == a1 ) bfly2_gf256_ymm  ( l0,l1,nh , A0 ); else          
            bfly2_gf256x2_ymm( l0,l1,nh , A0 , A120 , A0^A1 );
        }
        si--;
    }

    for(; si>=2; si-=2) {                       /* sl = si-1 >= 1 */
        unsigned sh = (unsigned)si , sl = sh-1;
        unsigned unit = (1<<(sh+1));
        unsigned num  = (1<<(n_stage-(sh+1)));
        unsigned nq   = unit>>3;
        uint8_t  ah1  = si_a[sh]>>8 , al1 = si_a[sl]>>8;
        __m256i  A1   = _mm256_set1_epi8( ah1 ) , A120 = _mul_x20_bcast( ah1 );
        __m256i  B1   = _mm256_set1_epi8( al1 ) , B120 = _mul_x20_bcast( al1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0  = _mm256_set1_epi8( (si_a[sh]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i Ba0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j] );
            __m256i Bb0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j+1] );
            __m256i *p0 = (__m256i*)(gfv0 + j*unit*16);
            __m256i *p1 = (__m256i*)(gfv1 + j*unit*16);
            //if( 0 == (ah1|al1) ) bfly4_gf256_ymm  ( p0,p1,nq , A0 , Ba0 , Bb0 ); else                 
            bfly4_gf256x2_ymm( p0,p1,nq , A0 , A120 , A0^A1 ,
                                                    Ba0 , Bb0 , B120 , Ba0^B1 , Bb0^B1 );
        }
    }

    {   /* stage 0 */
        unsigned num  = (1<<(n_stage-1));
        uint8_t  a1   = si_a[0]>>8;
        __m256i  siv0 = _mm256_set1_epi8( si_a[0]&0xff );
        __m256i  siv1 = _mm256_set1_epi8( a1 );
        bfly_gf256x2_st0_b16( (__m256i*)gfv0 , (__m256i*)gfv1 ,
                              siv0 , siv1 , _mul_x20_bcast(a1) , num );
    }
}

static inline
void ibtfy_gf256x2_b16_slt8( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    {   /* stage 0 */
        unsigned num  = (1<<(n_stage-1));
        uint8_t  a1   = si_a[0]>>8;
        __m256i  siv0 = _mm256_set1_epi8( si_a[0]&0xff );
        __m256i  siv1 = _mm256_set1_epi8( a1 );
        ibfly_gf256x2_st0_b16( (__m256i*)gfv0 , (__m256i*)gfv1 ,
                               siv0 , siv1 , _mul_x20_bcast(a1) , num );
    }

    unsigned si = 1;
    for(; si+1 < n_stage; si+=2) {
        unsigned sl = si , sh = si+1;
        unsigned unit = (1<<(sh+1));
        unsigned num  = (1<<(n_stage-(sh+1)));
        unsigned nq   = unit>>3;
        uint8_t  ah1  = si_a[sh]>>8 , al1 = si_a[sl]>>8;
        __m256i  A1   = _mm256_set1_epi8( ah1 ) , A120 = _mul_x20_bcast( ah1 );
        __m256i  B1   = _mm256_set1_epi8( al1 ) , B120 = _mul_x20_bcast( al1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0  = _mm256_set1_epi8( (si_a[sh]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i Ba0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j] );
            __m256i Bb0 = _mm256_set1_epi8( (si_a[sl]&0xff) ^ _even_cidx_to_gf256[2*j+1] );
            __m256i *p0 = (__m256i*)(gfv0 + j*unit*16);
            __m256i *p1 = (__m256i*)(gfv1 + j*unit*16);
            //if( 0 == (ah1|al1) ) ibfly4_gf256_ymm  ( p0,p1,nq , A0 , Ba0 , Bb0 ); else                 
            ibfly4_gf256x2_ymm( p0,p1,nq , A0 , A120 , A0^A1 ,
                                                     Ba0 , Bb0 , B120 , Ba0^B1 , Bb0^B1 );
        }
    }

    if( si < n_stage ) {
        unsigned unit = (1<<(si+1));
        unsigned num  = (1<<(n_stage-(si+1)));
        unsigned nh   = unit>>2;
        uint8_t  a1   = si_a[si]>>8;
        __m256i  A1   = _mm256_set1_epi8( a1 );
        __m256i  A120 = _mul_x20_bcast( a1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0 = _mm256_set1_epi8( (si_a[si]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i *l0 = (__m256i*)(gfv0 + j*unit*16);
            __m256i *l1 = (__m256i*)(gfv1 + j*unit*16);
            //if( 0 == a1 ) ibfly2_gf256_ymm  ( l0,l1,nh , A0 ); else          
            ibfly2_gf256x2_ymm( l0,l1,nh , A0 , A120 , A0^A1 );
        }
    }
}

#else

// ====================================== batch 16 , without stage fusion

static inline
void btfy_gf256x2_b16_slt8( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    for(int si=(int)n_stage-1; si>0; si--) {
        unsigned unit = (1<<(si+1));
        unsigned num  = (1<<(n_stage-(si+1)));
        unsigned nh   = unit>>2;               /* ymm in a half group */
        uint8_t  a1   = si_a[si]>>8;
        __m256i  A1   = _mm256_set1_epi8( a1 );
        __m256i  A120 = _mul_x20_bcast( a1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0 = _mm256_set1_epi8( (si_a[si]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i *l0 = (__m256i*)(gfv0 + j*unit*16);
            __m256i *l1 = (__m256i*)(gfv1 + j*unit*16);
            //if( 0 == a1 ) bfly2_gf256_ymm  ( l0,l1,nh , A0 ); else          
            bfly2_gf256x2_ymm( l0,l1,nh , A0 , A120 , A0^A1 );
        }
    }
 
    {   /* stage 0 */
        unsigned num = (1<<(n_stage-1));
        uint8_t  a1  = si_a[0]>>8;
        bfly_gf256x2_st0_b16( (__m256i*)gfv0 , (__m256i*)gfv1 ,
                              _mm256_set1_epi8(si_a[0]&0xff) , _mm256_set1_epi8(a1) ,
                              _mul_x20_bcast(a1) , num );
    }
}
 
static inline
void ibtfy_gf256x2_b16_slt8( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    {   /* stage 0 */
        unsigned num = (1<<(n_stage-1));
        uint8_t  a1  = si_a[0]>>8;
        ibfly_gf256x2_st0_b16( (__m256i*)gfv0 , (__m256i*)gfv1 ,
                               _mm256_set1_epi8(si_a[0]&0xff) , _mm256_set1_epi8(a1) ,
                               _mul_x20_bcast(a1) , num );
    }
 
    for(unsigned si=1; si<n_stage; si++) {
        unsigned unit = (1<<(si+1));
        unsigned num  = (1<<(n_stage-(si+1)));
        unsigned nh   = unit>>2;
        uint8_t  a1   = si_a[si]>>8;
        __m256i  A1   = _mm256_set1_epi8( a1 );
        __m256i  A120 = _mul_x20_bcast( a1 );
        for(unsigned j=0;j<num;j++) {
            __m256i A0 = _mm256_set1_epi8( (si_a[si]&0xff) ^ _even_cidx_to_gf256[j] );
            __m256i *l0 = (__m256i*)(gfv0 + j*unit*16);
            __m256i *l1 = (__m256i*)(gfv1 + j*unit*16);
            //if( 0 == a1 ) ibfly2_gf256_ymm  ( l0,l1,nh , A0 ); else          
            ibfly2_gf256x2_ymm( l0,l1,nh , A0 , A120 , A0^A1 );
        }
    }
}

#endif

/////////////////////// dispatcher ///////////////////////////////////////

void btfy_gf256x2_batch16( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) {
        return; 
    } else if ( 1 < n_stage && 8 >= n_stage ) {
        btfy_gf256x2_b16_slt8( gfv0, gfv1, n_stage , si_a );
    }
    else {
        btfy_gf256x2_batch16_ref( gfv0, gfv1, n_stage , si_a );
    }
}

void ibtfy_gf256x2_batch16( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) {
        return;
    } else if ( 1 < n_stage && 8 >= n_stage ) {
        ibtfy_gf256x2_b16_slt8( gfv0, gfv1, n_stage , si_a );
    }
    else {
        ibtfy_gf256x2_batch16_ref( gfv0, gfv1, n_stage , si_a );
    }
}

//////

void btfy_gf256x2_batch32( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) {
        return; 
    } else if ( 8 >= n_stage ) {
        btfy_gf256x2_b32_slt8( gfv0, gfv1, n_stage , si_a );
    }
    else {
        btfy_gf256x2_batch32_ref( gfv0, gfv1, n_stage , si_a );
    }
}


void ibtfy_gf256x2_batch32( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) {
        return;
    } else if ( 8 >= n_stage ) {
        ibtfy_gf256x2_b32_slt8( gfv0, gfv1, n_stage , si_a );
    }
    else {
        ibtfy_gf256x2_batch32_ref( gfv0, gfv1, n_stage , si_a );
    }
}

/////

void btfy_gf256x2_batch64( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) {
        return; 
    } else if ( 8 >= n_stage ) {
        btfy_gf256x2_b64_slt8( gfv0, gfv1, n_stage , si_a );
    }
    else {
        btfy_gf256x2_batch64_ref( gfv0, gfv1, n_stage , si_a );
    }
}


void ibtfy_gf256x2_batch64( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t * si_a )
{
    if( 0 == n_stage ) {
        return;
    } else if ( 8 >= n_stage ) {
        ibtfy_gf256x2_b64_slt8( gfv0, gfv1, n_stage , si_a );
    }
    else {
        ibtfy_gf256x2_batch64_ref( gfv0, gfv1, n_stage , si_a );
    }
}



