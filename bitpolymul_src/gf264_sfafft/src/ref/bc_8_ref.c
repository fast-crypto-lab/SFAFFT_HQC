
#include "bc_8.h"
#include "bc_128.h"


static inline
int choose_si( int loglen )
{
  int si = 1<<0;
  for( int i=1; (1<<i) < loglen ; i++ ) {
    si = 1<<i;
  }
  return si;
}

/////////////////

static inline
void div_blk( uint8_t *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=polylen-1;i>=si_h;i--) {  poly[(i-deg_diff)] ^= poly[i]; }
}

static
void rep_in_si( uint8_t *data, int datalen, int logsize_blk, int polyloglen_blk,  int si  )
{
  for(int i=polyloglen_blk-1;i>=si;i--) {
    int polylen = (1<<(i+logsize_blk+1));
    int si_h = (1<<(i+logsize_blk));
    int si_l = (1<<(i+logsize_blk-si));
    for(int j=0;j<datalen;j+=polylen) div_blk( data+j , si_h, si_l, polylen );
  }
}

static
void cvt( uint8_t *data, int datalen, int logsize_blk, int polyloglen_blk )
{
  if( 1 >= polyloglen_blk ) return;
  int si = choose_si(polyloglen_blk);
  rep_in_si( data, datalen , logsize_blk , polyloglen_blk , si );

  cvt( data , datalen , logsize_blk , si );
  cvt( data , datalen , logsize_blk+si , polyloglen_blk-si );
}

/////

static inline void bc_8_128_x1( uint8_t * poly )
{
  // poly has 16 terms
  // div s2^2 = ( x^8 - x^2 )
  div_blk( poly , 8 , 2 , 16 );
  // 2 x div s2 = x^4 - x
  div_blk( poly+8 , 4 , 1 , 8 );
  div_blk( poly , 4 , 1 , 8 );
  // div s1 = x^2 - x , each coef has 4 terms
  div_blk( poly , 2*4 , 1*4 , 4*4 );
  // 4 x div s1 = x^2 - x
  div_blk( poly+12 , 2 , 1 , 4 );
  div_blk( poly+8 , 2 , 1 , 4 );
  div_blk( poly+4 , 2 , 1 , 4 );
  div_blk( poly , 2 , 1 , 4 );
}

static inline void bc_8_128_x4( uint32_t * _p32 )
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


static inline void bc_8_128( uint8_t * poly , unsigned n_128 )
{
  while( n_128 > 3 ) {
    bc_8_128_x4( (uint32_t*)poly ); // XXX: might cause UB
    poly += 16*4;
    n_128-=4;
  }
  while( n_128 ) {
    bc_8_128_x1( poly );
    poly += 16;
    n_128--;
  }
}

static inline
void div_blk_32( uint32_t *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=polylen-1;i>=si_h;i--) {  poly[(i-deg_diff)] ^= poly[i]; }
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

// s4^2 = x^32 - x^2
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

// s4 = x^16 - x
// div   s4^(2^i) , ... , s4^2 , s4^1
static inline
void repr_s4( uint8_t * poly , unsigned n_8 )
{
  unsigned n_32 = n_8>>2;
  uint32_t *p32 = (uint32_t*)poly; // XXX: might cause UB
  unsigned log_n = __builtin_ctz( n_8 );
  for(int i=log_n-4-1;i>=2;i--) {
    int i_2 = i-2;
    unsigned s_h = 1<<(i_2+4);
    unsigned s_l = 1<<i_2;
    unsigned len = 1<<(i_2+5);
    // div X^{16*s_ht} - X^{s_tt}
    for(unsigned j=0;j<n_32;j+=len) { div_blk_32( p32+j , s_h , s_l , len ); }
  }
  if(n_32>=16) { for(unsigned j=0;j<n_32;j+=16) { div_s4_sq( p32+j ); } }
  for(unsigned j=0;j<n_32;j+=8) { div_s4( p32+j ); }
}


void bc_8( uint8_t * poly , unsigned n_8 )
{
  if(8>=n_8) { cvt( poly , n_8 , 0 , __builtin_ctz(n_8) ); return; }
  if(16==n_8) { bc_8_128_x1( poly ); return; }
  // 32 <= n_8
  repr_s4( poly , n_8 );
  unsigned n_128 = n_8>>4;
  bc_8_128( poly , n_128 );
  bc_128( poly , n_128 );
}

////////

static inline
void idiv_blk( uint8_t *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=si_h;i<polylen;i++) { poly[(i-deg_diff)] ^= poly[i]; }
}

static
void irep_in_si( uint8_t *data, int datalen, int logsize_blk, int polyloglen_blk,  int si  )
{
  for(int i=si;i<polyloglen_blk;i++) {
    int polylen = (1<<(i+logsize_blk+1));
    int si_h = (1<<(i+logsize_blk));
    int si_l = (1<<(i+logsize_blk-si));
    for(int j=0;j<datalen;j+=polylen) idiv_blk( data+j , si_h, si_l, polylen );
  }
}

static
void icvt( uint8_t *data, int datalen, int logsize_blk, int polyloglen_blk )
{
  if( 1 >= polyloglen_blk ) return;
  int si = choose_si(polyloglen_blk);

  icvt( data , datalen , logsize_blk+si , polyloglen_blk-si );
  icvt( data , datalen , logsize_blk , si );

  irep_in_si( data, datalen , logsize_blk , polyloglen_blk , si );
}

/////

static inline void ibc_8_128_x1( uint8_t * poly )
{
  // poly has 16 terms

  // 4 x div s1 = x^2 - x
  idiv_blk( poly+12 , 2 , 1 , 4 );
  idiv_blk( poly+8 , 2 , 1 , 4 );
  idiv_blk( poly+4 , 2 , 1 , 4 );
  idiv_blk( poly , 2 , 1 , 4 );

  // div s1 = x^2 - x , each coef has 4 terms
  idiv_blk( poly , 2*4 , 1*4 , 4*4 );

  // 2 x div s2 = x^4 - x
  idiv_blk( poly+8 , 4 , 1 , 8 );
  idiv_blk( poly , 4 , 1 , 8 );

  // div s2^2 = ( x^8 - x^2 )
  idiv_blk( poly , 8 , 2 , 16 );
}

static inline void ibc_8_128_x4( uint32_t * _p32 )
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


static inline void ibc_8_128( uint8_t * poly , unsigned n_128 )
{
  while( n_128 > 3 ) {
    ibc_8_128_x4( (uint32_t*)poly ); // XXX: might cause UB
    poly += 16*4;
    n_128-=4;
  }
  while( n_128 ) {
    ibc_8_128_x1( poly );
    poly += 16;
    n_128--;
  }
}


static inline
void idiv_blk_32( uint32_t *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=si_h;i<polylen;i++) {  poly[(i-deg_diff)] ^= poly[i]; }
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

// s4 = x^16 - x
// div   s4^(2^i) , ... , s4^2 , s4^1
static inline
void irepr_s4( uint8_t * poly , unsigned n_8 )
{
  unsigned n_32 = n_8>>2;
  uint32_t *p32 = (uint32_t*)poly; // XXX: might cause UB
  int log_n = __builtin_ctz( n_8 );
  for(unsigned j=0;j<n_32;j+=8) { idiv_s4( p32+j ); }
  if(n_32>=16) { for(unsigned j=0;j<n_32;j+=16) { idiv_s4_sq( p32+j ); } }
  for(int i=2;i<log_n-4;i++) {
    int i_2 = i-2;
    unsigned s_h = 1<<(i_2+4);
    unsigned s_l = 1<<i_2;
    unsigned len = 1<<(i_2+5);
    // div X^{16*s_ht} - X^{s_tt}
    for(unsigned j=0;j<n_32;j+=len) { idiv_blk_32( p32+j , s_h , s_l , len ); }
  }
}

void ibc_8( uint8_t * poly , unsigned n_8 )
{
  if(8>=n_8) { icvt( poly , n_8 , 0 , __builtin_ctz(n_8) ); return; }
  if(16==n_8) { ibc_8_128_x1(poly); return; }
  // 32 <= n_8
  unsigned n_128 = n_8>>4;
  ibc_8_128( poly , n_128 );
  ibc_128( poly , n_128 );
  irepr_s4( poly , n_8 );
}


