
#include "gf256_addfft.h"


//////////////// bc. //////////////////

static inline void bc_8_16_x4( uint32_t * _p32 )
{
  // poly has 16 terms
  uint32_t deg[16];
  for(int i=0;i<16;i+=4) {
    int i_4 = i>>2;
    uint32_t tmp;
    uint32_t d0,d1,d2,d3;
    d0 = _p32[i_4];
    d1 = _p32[i_4+4];
    d2 = _p32[i_4+8];
    d3 = _p32[i_4+12];
    tmp = (d2&0xffff)^(d0>>16);
    d0 ^= tmp<<16;
    d2 ^= tmp;
    tmp = (d3&0xffff)^(d1>>16);
    d1 ^= tmp<<16;
    d3 ^= tmp;
    tmp = (d1^(d0>>8))&0xff00ff;
    d0 ^= tmp<<8;
    d1 ^= tmp;
    tmp = (d3^(d2>>8))&0xff00ff;
    d2 ^= tmp<<8;
    d3 ^= tmp;
    deg[i+0] = d0;
    deg[i+1] = d1;
    deg[i+2] = d2;
    deg[i+3] = d3;
  }
  // div s2^2 = ( x^8 - x^2 )
  deg[9] ^= deg[15];
  deg[8] ^= deg[14];
  deg[7] ^= deg[13];
  deg[6] ^= deg[12];
  deg[5] ^= deg[11];
  deg[4] ^= deg[10];
  deg[3] ^= deg[9];
  deg[2] ^= deg[8];
  // 2 x div s2 = x^4 - x
  deg[12] ^= deg[15];
  deg[11] ^= deg[14];
  deg[10] ^= deg[13];
  deg[9] ^= deg[12];
  deg[4] ^= deg[7];
  deg[3] ^= deg[6];
  deg[2] ^= deg[5];
  deg[1] ^= deg[4];
  // div s1 = x^2 - x , each coef has 4 terms
  deg[11] ^= deg[15];
  deg[10] ^= deg[14];
  deg[9] ^= deg[13];
  deg[8] ^= deg[12];
  deg[7] ^= deg[11];
  deg[6] ^= deg[10];
  deg[5] ^= deg[9];
  deg[4] ^= deg[8];
  // 4 x div s1 = x^2 - x
  deg[14] ^= deg[15];
  deg[13] ^= deg[14];
  deg[10] ^= deg[11];
  deg[9] ^= deg[10];
  deg[6] ^= deg[7];
  deg[5] ^= deg[6];
  deg[2] ^= deg[3];
  deg[1] ^= deg[2];
  for(int i=0;i<16;i+=4) {
    uint32_t tmp;
    uint32_t d0,d1,d2,d3;
    d0 = deg[i+0];
    d1 = deg[i+1];
    d2 = deg[i+2];
    d3 = deg[i+3];
    tmp = (d2&0xffff)^(d0>>16);
    d0 ^= tmp<<16;
    d2 ^= tmp;
    tmp = (d3&0xffff)^(d1>>16);
    d1 ^= tmp<<16;
    d3 ^= tmp;
    tmp = (d1^(d0>>8))&0xff00ff;
    d0 ^= tmp<<8;
    d1 ^= tmp;
    tmp = (d3^(d2>>8))&0xff00ff;
    d2 ^= tmp<<8;
    d3 ^= tmp;
    int i_4 = i>>2;
    _p32[i_4] = d0;
    _p32[i_4+4] = d1;
    _p32[i_4+8] = d2;
    _p32[i_4+12] = d3;
  }
}

// s4 = x^16 - x
static inline
void div_s4( uint32_t *poly )
{
  uint32_t p7 = poly[7];
  uint32_t p6 = poly[6];
  uint32_t p5 = poly[5];
  uint32_t p4 = poly[4];
  uint32_t p3 = poly[3];
  uint32_t p2 = poly[2];
  uint32_t p1 = poly[1];
  uint32_t p0 = poly[0];
  p4 ^= p7 >> 24;
  p3 ^= (p7<<8)|(p6>>24);
  p2 ^= (p6<<8)|(p5>>24);
  p1 ^= (p5<<8)|(p4>>24);
  p0 ^= (p4<<8);
  poly[4] = p4;
  poly[3] = p3;
  poly[2] = p2;
  poly[1] = p1;
  poly[0] = p0;
}

static inline
void div_s4_sq( uint32_t *poly )
{
  uint32_t rem = 0;
  for(int i=8;i>0;i--) {
    uint32_t p_h = poly[i+7];
    poly[i] ^= (rem<<16)^(p_h>>16);
    rem = p_h;
  }
  poly[0] ^= rem<<16;
}


static inline
void repr_s4_64( uint32_t * p32 )
{
    div_s4_sq( p32 );
    div_s4( p32 );
    div_s4( p32+8);
}

static inline
void bc_128_4( uint32_t * p32 )
{
    // div by x^2 - x
    for(int i=4*3;i>=4*2;i-=4) {
        p32[i+3-4] ^= p32[i+3];
        p32[i+2-4] ^= p32[i+2];
        p32[i+1-4] ^= p32[i+1];
        p32[i+0-4] ^= p32[i+0];
    }
}

static inline
void bc_8_64( uint8_t * poly )
{
    uint32_t *p32 = (uint32_t*)poly; // XXX: might cause UB
    repr_s4_64( p32 );
    bc_8_16_x4( p32 );
    bc_128_4( p32 );
}


//////////////////

static inline
void ibc_128_8( uint32_t * p32 )
{
    // div by x^2 - x
    for(int i=4*2;i<4*4;i+=4) {
        p32[i+3-4] ^= p32[i+3];
        p32[i+2-4] ^= p32[i+2];
        p32[i+1-4] ^= p32[i+1];
        p32[i+0-4] ^= p32[i+0];
    }
    // div by x^2 - x
    int j=4*4;
    for(int i=4*2;i<4*4;i+=4) {
        p32[j+i+3-4] ^= p32[j+i+3];
        p32[j+i+2-4] ^= p32[j+i+2];
        p32[j+i+1-4] ^= p32[j+i+1];
        p32[j+i+0-4] ^= p32[j+i+0];
    }
    // div by x^4 - x
    for(int i=4*4;i<4*8;i+=4) {
        p32[i+3-12] ^= p32[i+3];
        p32[i+2-12] ^= p32[i+2];
        p32[i+1-12] ^= p32[i+1];
        p32[i+0-12] ^= p32[i+0];
    }
}

static inline void ibc_8_16_x4( uint32_t * _p32 )
{
  // poly has 16 terms
  uint32_t deg[16];
  for(int i=0;i<16;i+=4) {
    int i_4 = i>>2;
    uint32_t tmp;
    uint32_t d0,d1,d2,d3;
    d0 = _p32[i_4];
    d1 = _p32[i_4+4];
    d2 = _p32[i_4+8];
    d3 = _p32[i_4+12];
    tmp = (d2&0xffff)^(d0>>16);
    d0 ^= tmp<<16;
    d2 ^= tmp;
    tmp = (d3&0xffff)^(d1>>16);
    d1 ^= tmp<<16;
    d3 ^= tmp;
    tmp = (d1^(d0>>8))&0xff00ff;
    d0 ^= tmp<<8;
    d1 ^= tmp;
    tmp = (d3^(d2>>8))&0xff00ff;
    d2 ^= tmp<<8;
    d3 ^= tmp;
    deg[i+0] = d0;
    deg[i+1] = d1;
    deg[i+2] = d2;
    deg[i+3] = d3;
  }
  // 4 x div s1 = x^2 - x
  deg[13] ^= deg[14];
  deg[14] ^= deg[15];
  deg[9] ^= deg[10];
  deg[10] ^= deg[11];
  deg[5] ^= deg[6];
  deg[6] ^= deg[7];
  deg[1] ^= deg[2];
  deg[2] ^= deg[3];
  // div s1 = x^2 - x , each coef has 4 terms
  deg[7] ^= deg[11];
  deg[6] ^= deg[10];
  deg[5] ^= deg[9];
  deg[4] ^= deg[8];
  deg[11] ^= deg[15];
  deg[10] ^= deg[14];
  deg[9] ^= deg[13];
  deg[8] ^= deg[12];
  // 2 x div s2 = x^4 - x
  deg[10] ^= deg[13];
  deg[9] ^= deg[12];
  deg[12] ^= deg[15];
  deg[11] ^= deg[14];
  deg[2] ^= deg[5];
  deg[1] ^= deg[4];
  deg[4] ^= deg[7];
  deg[3] ^= deg[6];
  // div s2^2 = ( x^8 - x^2 )
  deg[3] ^= deg[9];
  deg[2] ^= deg[8];
  deg[9] ^= deg[15];
  deg[8] ^= deg[14];
  deg[7] ^= deg[13];
  deg[6] ^= deg[12];
  deg[5] ^= deg[11];
  deg[4] ^= deg[10];
  for(int i=0;i<16;i+=4) {
    uint32_t tmp;
    uint32_t d0,d1,d2,d3;
    d0 = deg[i+0];
    d1 = deg[i+1];
    d2 = deg[i+2];
    d3 = deg[i+3];
    tmp = (d2&0xffff)^(d0>>16);
    d0 ^= tmp<<16;
    d2 ^= tmp;
    tmp = (d3&0xffff)^(d1>>16);
    d1 ^= tmp<<16;
    d3 ^= tmp;
    tmp = (d1^(d0>>8))&0xff00ff;
    d0 ^= tmp<<8;
    d1 ^= tmp;
    tmp = (d3^(d2>>8))&0xff00ff;
    d2 ^= tmp<<8;
    d3 ^= tmp;
    int i_4 = i>>2;
    _p32[i_4] = d0;
    _p32[i_4+4] = d1;
    _p32[i_4+8] = d2;
    _p32[i_4+12] = d3;
  }
}


// s4 = x^16 - x
static inline
void idiv_s4( uint32_t *poly )
{
  uint32_t p7 = poly[7];
  uint32_t p6 = poly[6];
  uint32_t p5 = poly[5];
  uint32_t p4 = poly[4];
  uint32_t p3 = poly[3];
  uint32_t p2 = poly[2];
  uint32_t p1 = poly[1];
  uint32_t p0 = poly[0];
  p0 ^= (p4<<8);
  p1 ^= (p5<<8)|(p4>>24);
  p2 ^= (p6<<8)|(p5>>24);
  p3 ^= (p7<<8)|(p6>>24);
  p4 ^= p7 >> 24;
  poly[4] = p4;
  poly[3] = p3;
  poly[2] = p2;
  poly[1] = p1;
  poly[0] = p0;
}

// s4^2 = x^32 - x^2
static inline
void idiv_s4_sq( uint32_t *poly )
{
  uint32_t rem = 0;
  for(int i=0;i<8;i++) {
    uint32_t p_h = poly[i+8];
    poly[i] ^= (rem>>16)|(p_h<<16);
    rem = p_h;
  }
  poly[8] ^= rem>>16;
}

// s4^4 = x^64 - x^4
static inline
void idiv_s4_to_fourth( uint32_t *poly )
{
    for(int i=0;i<16;i++) {
        poly[i+1] ^= poly[i+16];
    }
}

static inline
void irepr_s4_128( uint32_t * p32 )
{
    idiv_s4( p32 );
    idiv_s4( p32+8);
    idiv_s4( p32+16);
    idiv_s4( p32+24);
    idiv_s4_sq( p32 );
    idiv_s4_sq( p32+16 );
    idiv_s4_to_fourth( p32 );
}

static inline
void ibc_8_128( uint8_t * poly )
{
    uint32_t *p32 = (uint32_t*)poly; // XXX: might cause UB
    ibc_128_8( p32 );
    ibc_8_16_x4( p32 );
    ibc_8_16_x4( p32+16 );
    irepr_s4_128( p32 );
}




/////////////// btfy. /////////////////

#include "cidx_to_gf256x2.h"

static inline
void btfy_gf256( uint8_t * v0 , uint8_t * v1 , unsigned len ,  uint8_t a )
{
    for(unsigned i=0;i<len;i++) {
        v0[i] ^= gf256_mul( v1[i] , a );
        v1[i] ^= v0[i];
    }
}

static inline
void ibtfy_gf256( uint8_t * v0 , uint8_t * v1 , unsigned len ,  uint8_t a )
{
    for(unsigned i=0;i<len;i++) {
        v1[i] ^= v0[i];
        v0[i] ^= gf256_mul( v1[i] , a );
    }
}

//
// a:     input,  pointing to an array of size 64
// a_fft: output, pointing to an array of size 128
//
static inline
void btfy_gf256x128_deg64( uint8_t * a_fft )
{
    for(unsigned i=0;i<64;i++) a_fft[i+64] = a_fft[i];

    uint8_t * vfft = a_fft;
    unsigned log_n = 7;
    int n_stage = 6;
	for(int stage=n_stage-1; stage>=0; stage--) {
		unsigned unit_size = (1<<(stage+1));
		unsigned unit_size_2 = (1<<(stage));
        unsigned num_unit = (1<<(log_n-(1+stage)));

		for(unsigned j=0;j<num_unit;j++) {
            btfy_gf256( vfft + j*unit_size , vfft + j*unit_size + unit_size_2 , unit_size_2 , _even_cidx_to_gf256[j]  );
		}
	}
}

//
// a_fft: input,  pointing to an array of size 128
// a:     output, pointing to an array of size 128
//
static inline
void ibtfy_gf256x128( uint8_t * a , const uint8_t * a_fft )
{
    for(unsigned i=0;i<128;i++) a[i] = a_fft[i];
    uint8_t * vfft = a;

    int log_n = 7;
    int n_stage = 7;
	for(int stage=0; stage<n_stage; stage++) {
		unsigned unit_size = (1<<(stage+1));
		unsigned unit_size_2 = (1<<(stage));
        unsigned num_unit = (1<<((log_n)-1-stage));

		for(unsigned j=0;j<num_unit;j++) {
            ibtfy_gf256( vfft + j*unit_size , vfft + j*unit_size + unit_size_2 , unit_size_2 , _even_cidx_to_gf256[j]  );
		}
	}
}

////////////// public functions. /////////////////////////////

//
// a:     input,  pointing to an array of size 64
// a_fft: output, pointing to an array of size 128
//
void addfft_forward_gf256x128_deg64( uint8_t * a_fft , const uint8_t * a )
{
    for(unsigned i=0;i<64;i++) a_fft[i] = a[i];
    bc_8_64( a_fft );
    btfy_gf256x128_deg64( a_fft );
}

void addfft_forward_gf256x128_deg64_x2( uint8_t * a_fft , const uint8_t * a )
{
    for(unsigned i=0;i<64;i++) a_fft[i] = a[i];
    for(unsigned i=0;i<64;i++) a_fft[i+128] = a[i+64];
    bc_8_64( a_fft );
    bc_8_64( a_fft+128 );
    btfy_gf256x128_deg64( a_fft );
    btfy_gf256x128_deg64( a_fft+128 );
}


//
// a_fft: input,  pointing to an array of size 128
// a:     output, pointing to an array of size 128
//
void addfft_inverse_gf256x128( uint8_t * a , const uint8_t * a_fft )
{
    ibtfy_gf256x128( a , a_fft );
    ibc_8_128( a );
}

void addfft_inverse_gf256x128_x2( uint8_t * a , const uint8_t * a_fft )
{
    ibtfy_gf256x128( a , a_fft );
    ibtfy_gf256x128( a+128 , a_fft+128 );
    ibc_8_128( a );
    ibc_8_128( a+128 );
}

