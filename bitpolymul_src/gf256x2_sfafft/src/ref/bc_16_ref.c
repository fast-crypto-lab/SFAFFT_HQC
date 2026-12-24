
#include "bc_16.h"

#include "bc_256.h"


//////////////////////////////////

static inline void bc_16_64( uint16_t * p )
{
    p[2] ^= p[3];
    p[1] ^= p[2];
}

static inline void bc_16_128( uint16_t * p )
{
  // div x^4 - x
  p[4] ^= p[7];
  p[3] ^= p[6];
  p[2] ^= p[5];
  p[1] ^= p[4];
  // div x^2 - x
  p[6] ^= p[7];
  p[5] ^= p[6];
  p[2] ^= p[3];
  p[1] ^= p[2];
}

static inline void bc_16_256_x1( uint16_t * p )
{
  // repr s2 = x^4 - x
  // div x^8 - x^2
  p[9] ^= p[15];
  p[8] ^= p[14];
  p[7] ^= p[13];
  p[6] ^= p[12];
  p[5] ^= p[11];
  p[4] ^= p[10];
  p[3] ^= p[9];
  p[2] ^= p[8];
  // div x^4 - x
  p[4+8] ^= p[7+8];
  p[3+8] ^= p[6+8];
  p[2+8] ^= p[5+8];
  p[1+8] ^= p[4+8];
  p[4] ^= p[7];
  p[3] ^= p[6];
  p[2] ^= p[5];
  p[1] ^= p[4];
  // div (s2)^2 - (s2)  -> div x^8 - x^4
  p[11] ^= p[15];
  p[10] ^= p[14];
  p[9] ^= p[13];
  p[8] ^= p[12];
  p[7] ^= p[11];
  p[6] ^= p[10];
  p[5] ^= p[9];
  p[4] ^= p[8];
  // div x^2 - x
  p[6+8] ^= p[7+8];
  p[5+8] ^= p[6+8];
  p[2+8] ^= p[3+8];
  p[1+8] ^= p[2+8];
  p[6] ^= p[7];
  p[5] ^= p[6];
  p[2] ^= p[3];
  p[1] ^= p[2];
}

static inline void bc_16_256_x2( uint32_t * poly )
{
  uint32_t p[16];
  for(int i=0;i<8;i++){
    uint32_t p0 = poly[i];
    uint32_t p1 = poly[8+i];
    uint32_t tmp = p1^(p0>>16);
    p[i*2]   = p0^(tmp<<16);
    p[i*2+1] = p1^(tmp&0xffff);
  }

  // repr s2 = x^4 - x
  // div x^8 - x^2
  p[9] ^= p[15];
  p[8] ^= p[14];
  p[7] ^= p[13];
  p[6] ^= p[12];
  p[5] ^= p[11];
  p[4] ^= p[10];
  p[3] ^= p[9];
  p[2] ^= p[8];
  // div x^4 - x
  p[4+8] ^= p[7+8];
  p[3+8] ^= p[6+8];
  p[2+8] ^= p[5+8];
  p[1+8] ^= p[4+8];
  p[4] ^= p[7];
  p[3] ^= p[6];
  p[2] ^= p[5];
  p[1] ^= p[4];
  // div (s2)^2 - (s2)  -> div x^8 - x^4
  p[11] ^= p[15];
  p[10] ^= p[14];
  p[9] ^= p[13];
  p[8] ^= p[12];
  p[7] ^= p[11];
  p[6] ^= p[10];
  p[5] ^= p[9];
  p[4] ^= p[8];
  // div x^2 - x
  p[6+8] ^= p[7+8];
  p[5+8] ^= p[6+8];
  p[2+8] ^= p[3+8];
  p[1+8] ^= p[2+8];
  p[6] ^= p[7];
  p[5] ^= p[6];
  p[2] ^= p[3];
  p[1] ^= p[2];

  for(int i=0;i<8;i++){
    uint32_t p0 = p[i*2];
    uint32_t p1 = p[i*2+1];
    uint32_t tmp = p1^(p0>>16);
    poly[i]   = p0^(tmp<<16);
    poly[i+8] = p1^(tmp&0xffff);
  }
}


static inline void bc_16_256( uint32_t * poly , unsigned n_256 )
{
  while( n_256 > 1 ) {
    bc_16_256_x2( poly );
    n_256 -= 2;
    poly += 16;
  }
  if( n_256 ) { bc_16_256_x1((uint16_t *)poly); }
}


/////////////////////////////

static inline void ibc_16_64( uint16_t * p )
{
    p[1] ^= p[2];
    p[2] ^= p[3];
}

static inline void ibc_16_128( uint16_t * p )
{
  // div x^2 - x
  p[5] ^= p[6];
  p[6] ^= p[7];
  p[1] ^= p[2];
  p[2] ^= p[3];
  // div x^4 - x
  p[1] ^= p[4];
  p[2] ^= p[5];
  p[3] ^= p[6];
  p[4] ^= p[7];
}

static inline void ibc_16_256_x1( uint16_t * p )
{
  // idiv x^2 - x
  p[5+8] ^= p[6+8];
  p[6+8] ^= p[7+8];
  p[1+8] ^= p[2+8];
  p[2+8] ^= p[3+8];
  p[5] ^= p[6];
  p[6] ^= p[7];
  p[1] ^= p[2];
  p[2] ^= p[3];

  // idiv (s2)^2 - (s2)  -> div x^8 - x^4
  p[7] ^= p[11];
  p[6] ^= p[10];
  p[5] ^= p[9];
  p[4] ^= p[8];
  p[11] ^= p[15];
  p[10] ^= p[14];
  p[9] ^= p[13];
  p[8] ^= p[12];

  // irepr s2 = x^4 - x
  // idiv x^4 - x
  p[1+8] ^= p[4+8];
  p[2+8] ^= p[5+8];
  p[3+8] ^= p[6+8];
  p[4+8] ^= p[7+8];
  p[1] ^= p[4];
  p[2] ^= p[5];
  p[3] ^= p[6];
  p[4] ^= p[7];

  // idiv x^8 - x^2
  p[2] ^= p[8];
  p[3] ^= p[9];
  p[4] ^= p[10];
  p[5] ^= p[11];
  p[6] ^= p[12];
  p[7] ^= p[13];
  p[8] ^= p[14];
  p[9] ^= p[15];
}

static inline void ibc_16_256_x2( uint32_t * poly )
{
  uint32_t p[16];
  for(int i=0;i<8;i++){
    uint32_t p0 = poly[i];
    uint32_t p1 = poly[8+i];
    uint32_t tmp = (p1&0xffff)^(p0>>16);
    p[i*2]   = p0^(tmp<<16);
    p[i*2+1] = p1^tmp;
  }

  // idiv x^2 - x
  p[5+8] ^= p[6+8];
  p[6+8] ^= p[7+8];
  p[1+8] ^= p[2+8];
  p[2+8] ^= p[3+8];
  p[5] ^= p[6];
  p[6] ^= p[7];
  p[1] ^= p[2];
  p[2] ^= p[3];

  // idiv (s2)^2 - (s2)  -> div x^8 - x^4
  p[7] ^= p[11];
  p[6] ^= p[10];
  p[5] ^= p[9];
  p[4] ^= p[8];
  p[11] ^= p[15];
  p[10] ^= p[14];
  p[9] ^= p[13];
  p[8] ^= p[12];

  // irepr s2 = x^4 - x
  // idiv x^4 - x
  p[1+8] ^= p[4+8];
  p[2+8] ^= p[5+8];
  p[3+8] ^= p[6+8];
  p[4+8] ^= p[7+8];
  p[1] ^= p[4];
  p[2] ^= p[5];
  p[3] ^= p[6];
  p[4] ^= p[7];

  // idiv x^8 - x^2
  p[2] ^= p[8];
  p[3] ^= p[9];
  p[4] ^= p[10];
  p[5] ^= p[11];
  p[6] ^= p[12];
  p[7] ^= p[13];
  p[8] ^= p[14];
  p[9] ^= p[15];

  for(int i=0;i<8;i++){
    uint32_t p0 = p[i*2];
    uint32_t p1 = p[i*2+1];
    uint32_t tmp = (p1&0xffff)^(p0>>16);
    poly[i]   = p0^(tmp<<16);
    poly[i+8] = p1^tmp;
  }
}


static inline void ibc_16_256( uint32_t * poly , unsigned n_256 )
{
  while( n_256 > 1 ) {
    ibc_16_256_x2( poly );
    n_256 -= 2;
    poly += 16;
  }
  if( n_256 ) { ibc_16_256_x1((uint16_t *)poly); }
}



////////////////////////////////////////////////////////////

// s4 = x^16 - x
static inline
void _div_u16s4( uint32_t *poly )
{
  uint32_t rem = 0;
  for(int i=12;i>=8;i-=4) {
    uint32_t ph3 = poly[i+3];
    uint32_t ph2 = poly[i+2];
    uint32_t ph1 = poly[i+1];
    uint32_t ph0 = poly[i];

    uint32_t pl3 = poly[i-4];
    uint32_t pl2 = poly[i-5];
    uint32_t pl1 = poly[i-6];
    uint32_t pl0 = poly[i-7];

    pl3 ^= (rem|(ph3>>16));
    pl2 ^= (ph3<<16)|(ph2>>16);
    pl1 ^= (ph2<<16)|(ph1>>16);
    pl0 ^= (ph1<<16)|(ph0>>16);
    rem = ph0<<16;

    poly[i-4] = pl3;
    poly[i-5] = pl2;
    poly[i-6] = pl1;
    poly[i-7] = pl0;
  }
  poly[0] ^= rem;
}

static inline
void _div_2terms_poly( uint32_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=(deg_h*2-1);i>=deg_h;i--) poly[i-deg_h+deg_l] ^= poly[i];
}


// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static
void repr_s4_16( uint32_t * poly , unsigned n_16 )
{
  unsigned log_n = __builtin_ctz( n_16 );
  if(4 >= log_n ) return;
  for( int i=log_n-4-1;i>=1;i--) {
    unsigned s_h = 1<<(i+4-1);
    unsigned s_l = 1<<(i-1);
    unsigned len = 1<<(i+5);
    // div X^{16*s_ht} - X^{s_tt}
    for(unsigned j=0;j<n_16;j+=len) { _div_2terms_poly( poly+j/2 , s_h , s_l ); }
  }
  for(unsigned j=0;j<n_16;j+=32){ _div_u16s4( poly ); poly += 16; }
}


/////////////////////////////

// s4 = x^16 - x
static inline
void _idiv_u16s4( uint32_t *poly )
{
  uint32_t rem = 0;
  for(int i=8;i<=12;i+=4) {
    uint32_t ph3 = poly[i+3];
    uint32_t ph2 = poly[i+2];
    uint32_t ph1 = poly[i+1];
    uint32_t ph0 = poly[i];

    uint32_t pl3 = poly[i-5];
    uint32_t pl2 = poly[i-6];
    uint32_t pl1 = poly[i-7];
    uint32_t pl0 = poly[i-8];

    pl3 ^= (ph3<<16)|(ph2>>16);
    pl2 ^= (ph2<<16)|(ph1>>16);
    pl1 ^= (ph1<<16)|(ph0>>16);
    pl0 ^= (ph0<<16)|(rem);
    rem = ph3>>16;

    poly[i-5] = pl3;
    poly[i-6] = pl2;
    poly[i-7] = pl1;
    poly[i-8] = pl0;
  }
  poly[8] ^= rem;
}

static inline
void _idiv_2terms_poly( uint32_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=deg_h; i<deg_h*2;i++) poly[i-deg_h+deg_l] ^= poly[i];
}


// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static
void irepr_s4_16( uint32_t * poly , unsigned n_16 )
{
  unsigned log_n = __builtin_ctz( n_16 );
  if(4 >= log_n ) return;
  for(unsigned j=0;j<n_16;j+=32){ _idiv_u16s4( poly+(j>>1) ); }
  for(unsigned i=1;i<log_n-4;i++) {
    unsigned s_h = 1<<(i+4-1);
    unsigned s_l = 1<<(i-1);
    unsigned len = 1<<(i+5);
    // div X^{16*s_ht} - X^{s_tt}
    for(unsigned j=0;j<n_16;j+=len) { _idiv_2terms_poly( poly+j/2 , s_h , s_l ); }
  }
}


/////////////////////////////////////////



void bc_16( void * _poly , unsigned n_16 )
{
  uint16_t * poly = _poly; // XXX: might cause UB
  if(2>=n_16) return;
  if(4>=n_16) { bc_16_64(poly); return; }
  if(8>=n_16) { bc_16_128(poly); return; }
  repr_s4_16( (uint32_t*)_poly , n_16 );
  bc_16_256( (uint32_t*)_poly , n_16>>4 );
  bc_256( _poly , n_16>>4 );
}


void ibc_16( void * _poly , unsigned n_16 )
{
  uint16_t * poly = _poly; // XXX: might cause UB
  if(2>=n_16) return;
  if(4>=n_16) { ibc_16_64(poly); return; }
  if(8>=n_16) { ibc_16_128(poly); return; }
  ibc_256( (uint32_t*)_poly , n_16>>4 );
  ibc_16_256( (uint32_t*)_poly , n_16>>4 );
  irepr_s4_16( _poly , n_16 );
}

