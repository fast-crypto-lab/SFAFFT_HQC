
#include "bc_64.h"

#include "bc_1024.h"

#include "arm_neon.h"


static inline
void bc_64_256(uint64_t *poly) {
    uint64x2_t p01 = vld1q_u64(poly);
    uint64x2_t p23 = vld1q_u64(poly+2);
    uint64x2_t zero = vdupq_n_u64(0);
    uint64x2_t p3_ = vcombine_u64(vget_high_u64(p23), vcreate_u64(0));
    p23 ^= p3_;
    p01 ^= vextq_u64(zero, p23, 1);
    vst1q_u64(poly, p01);
    vst1q_u64(poly+2, p23);
}

static inline
void bc_64_512(uint64_t *poly) {
    uint64x2x4_t pp = vld4q_u64(poly);
    // div x^4 - x
    pp.val[0] ^= vsetq_lane_u64(0,pp.val[3],0);
    pp.val[3] ^= vcombine_u64(vget_high_u64(pp.val[2]), vcreate_u64(0));
    pp.val[2] ^= vcombine_u64(vget_high_u64(pp.val[1]), vcreate_u64(0));
    pp.val[1] ^= vcombine_u64(vget_high_u64(pp.val[0]), vcreate_u64(0));
    // 2x div x^2 - x
    pp.val[2] ^= pp.val[3];
    pp.val[1] ^= pp.val[2];

    vst4q_u64(poly, pp);
}

static inline
void bc_64_1024_x1(uint64_t *poly) {
    uint64x2x4_t pp0 = vld4q_u64(poly);
    uint64x2x4_t pp1 = vld4q_u64(poly+8);
    uint64x2_t zero = vdupq_n_u64(0);

    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    pp1.val[1] ^= vcombine_u64(vget_high_u64(pp1.val[3]), vcreate_u64(0));
    pp1.val[0] ^= vcombine_u64(vget_high_u64(pp1.val[2]), vcreate_u64(0));
    pp0.val[1] ^= vextq_u64(zero, pp1.val[3], 1);
    pp0.val[0] ^= vextq_u64(zero, pp1.val[2], 1);
    pp0.val[3] ^= pp1.val[1];
    pp0.val[2] ^= pp1.val[0];

    // 2 x div s2 = x^4 - x
    pp0.val[0] ^= vsetq_lane_u64(0,pp0.val[3],0);
    pp0.val[3] ^= vcombine_u64(vget_high_u64(pp0.val[2]), vcreate_u64(0));
    pp0.val[2] ^= vcombine_u64(vget_high_u64(pp0.val[1]), vcreate_u64(0));
    pp0.val[1] ^= vcombine_u64(vget_high_u64(pp0.val[0]), vcreate_u64(0));

    pp1.val[0] ^= vsetq_lane_u64(0,pp1.val[3],0);
    pp1.val[3] ^= vcombine_u64(vget_high_u64(pp1.val[2]), vcreate_u64(0));
    pp1.val[2] ^= vcombine_u64(vget_high_u64(pp1.val[1]), vcreate_u64(0));
    pp1.val[1] ^= vcombine_u64(vget_high_u64(pp1.val[0]), vcreate_u64(0));
    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4

    pp1.val[0] ^= vcombine_u64(vget_high_u64(pp1.val[0]), vcreate_u64(0));
    pp1.val[1] ^= vcombine_u64(vget_high_u64(pp1.val[1]), vcreate_u64(0));
    pp1.val[2] ^= vcombine_u64(vget_high_u64(pp1.val[2]), vcreate_u64(0));
    pp1.val[3] ^= vcombine_u64(vget_high_u64(pp1.val[3]), vcreate_u64(0));

    pp0.val[0] ^= vextq_u64(zero, pp1.val[0], 1);
    pp0.val[1] ^= vextq_u64(zero, pp1.val[1], 1);
    pp0.val[2] ^= vextq_u64(zero, pp1.val[2], 1);
    pp0.val[3] ^= vextq_u64(zero, pp1.val[3], 1);

    // 4 x div s1 = x^2 - x
    pp0.val[2] ^= pp0.val[3];
    pp0.val[1] ^= pp0.val[2];

    pp1.val[2] ^= pp1.val[3];
    pp1.val[1] ^= pp1.val[2];

    vst4q_u64(poly, pp0);
    vst4q_u64(poly+8, pp1);
}

static inline
void bc_64_1024_x2(uint64_t *poly) {
    uint64x2x4_t pp0 = vld4q_u64(poly);
    uint64x2x4_t pp1 = vld4q_u64(poly+8);
    uint64x2x4_t pp2 = vld4q_u64(poly+16);
    uint64x2x4_t pp3 = vld4q_u64(poly+24);

    uint64x2_t t[16];
    t[0] = vtrn1q_u64( pp0.val[0], pp2.val[0] );
    t[1] = vtrn1q_u64( pp0.val[1], pp2.val[1] );
    t[2] = vtrn1q_u64( pp0.val[2], pp2.val[2] );
    t[3] = vtrn1q_u64( pp0.val[3], pp2.val[3] );

    t[4] = vtrn2q_u64( pp0.val[0], pp2.val[0] );
    t[5] = vtrn2q_u64( pp0.val[1], pp2.val[1] );
    t[6] = vtrn2q_u64( pp0.val[2], pp2.val[2] );
    t[7] = vtrn2q_u64( pp0.val[3], pp2.val[3] );

    t[8] = vtrn1q_u64( pp1.val[0], pp3.val[0] );
    t[9] = vtrn1q_u64( pp1.val[1], pp3.val[1] );
    t[10] = vtrn1q_u64( pp1.val[2], pp3.val[2] );
    t[11] = vtrn1q_u64( pp1.val[3], pp3.val[3] );

    t[12] = vtrn2q_u64( pp1.val[0], pp3.val[0] );
    t[13] = vtrn2q_u64( pp1.val[1], pp3.val[1] );
    t[14] = vtrn2q_u64( pp1.val[2], pp3.val[2] );
    t[15] = vtrn2q_u64( pp1.val[3], pp3.val[3] );

    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    for(int i=16-1;i>=8;i--) t[i-8+2] ^= t[i];

    // 2 x div s2 = x^4 - x
    for(int i=8-1;i>=4;i--) t[i-4+1+8] ^= t[i+8];
    for(int i=8-1;i>=4;i--) t[i-4+1]   ^= t[i];

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    for(int i=16-1;i>=8;i--) t[i-8+4] ^= t[i];

    // 4 x div s1 = x^2 - x
    for(int i=4-1;i>=2;i--) t[i-2+1+12] ^= t[i+12];
    for(int i=4-1;i>=2;i--) t[i-2+1+8] ^= t[i+8];
    for(int i=4-1;i>=2;i--) t[i-2+1+4] ^= t[i+4];
    for(int i=4-1;i>=2;i--) t[i-2+1]   ^= t[i];

    pp0.val[0] = vtrn1q_u64( t[0], t[4] );
    pp0.val[1] = vtrn1q_u64( t[1], t[5] );
    pp0.val[2] = vtrn1q_u64( t[2], t[6] );
    pp0.val[3] = vtrn1q_u64( t[3], t[7] );

    pp1.val[0] = vtrn1q_u64( t[8], t[12] );
    pp1.val[1] = vtrn1q_u64( t[9], t[13] );
    pp1.val[2] = vtrn1q_u64( t[10], t[14] );
    pp1.val[3] = vtrn1q_u64( t[11], t[15] );

    pp2.val[0] = vtrn2q_u64( t[0], t[4] );
    pp2.val[1] = vtrn2q_u64( t[1], t[5] );
    pp2.val[2] = vtrn2q_u64( t[2], t[6] );
    pp2.val[3] = vtrn2q_u64( t[3], t[7] );

    pp3.val[0] = vtrn2q_u64( t[8], t[12] );
    pp3.val[1] = vtrn2q_u64( t[9], t[13] );
    pp3.val[2] = vtrn2q_u64( t[10], t[14] );
    pp3.val[3] = vtrn2q_u64( t[11], t[15] );

    vst4q_u64(poly, pp0);
    vst4q_u64(poly+8, pp1);
    vst4q_u64(poly+16, pp2);
    vst4q_u64(poly+24, pp3);
}

static inline void bc_64_1024( uint64_t * poly , unsigned n_1024 )
{
  while( n_1024 > 1 ) {
    bc_64_1024_x2( poly );
    n_1024 -= 2;
    poly += 16*2;
  }
  if( n_1024 ) { bc_64_1024_x1( poly ); }
}



static inline
void _div_2t_poly_u64x2( uint64_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=(deg_h*2-2);i>=deg_h;i-=2) {
        uint64x2_t pl = vld1q_u64(poly+i-deg_h+deg_l);
        uint64x2_t ph = vld1q_u64(poly+i);
        pl ^= ph;
        vst1q_u64(poly+i-deg_h+deg_l, pl);
    }
}

static inline
void _div_s4_u64( uint64_t * poly ) {
    uint64x2_t rem = vdupq_n_u64(0);
    for(int i=16;i>0;i-=2) {
        uint64x2_t ph = vld1q_u64(poly+i+14);
        uint64x2_t pl = vld1q_u64(poly+i);
        pl ^= vextq_u64(ph, rem, 1);
        rem = ph;
        vst1q_u64(poly+i, pl);
    }
    { // i = 0
        uint64x2_t pl = vld1q_u64(poly);
        pl ^= vextq_u64(vdupq_n_u64(0), rem, 1);
        vst1q_u64(poly, pl);
    }
}

// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static
void repr_s4_u64( uint64_t * poly , unsigned n_64 )
{
  unsigned log_n = __builtin_ctz( n_64 );
  // no processing log_n < 5, n_64 < 32
  if (log_n<5) return;
  int i = log_n-4-1;
  for(;i>0;i-- ){
    unsigned s_h = 1<<(i+4);
    unsigned s_l = 1<<(i);
    unsigned len = 1<<(i+5);
    // div X^{s_h} - X^{s_t}
    for(unsigned j=0;j<n_64;j+=len) { _div_2t_poly_u64x2( poly+j , s_h , s_l ); }
  }
  // the case of i = 0
  for(unsigned j=0;j<n_64;j+=32) { _div_s4_u64( poly+j ); }
}


void bc_64( void * _poly , unsigned n_64 )
{
  uint64_t * poly = _poly; // This is only for address calculation. Neon code will use unalgined load/store.
  if(2>=n_64) return;
  if(4>=n_64) { bc_64_256(poly); return; }
  if(8>=n_64) { bc_64_512(poly); return; }
  if(16>=n_64) { bc_64_1024_x1(poly); return; }
  repr_s4_u64( poly , n_64 );
  unsigned n_1024 = n_64>>4;
  bc_64_1024( poly , n_1024 );
  bc_1024( poly , n_1024 );
}


///////////////////////////////////

static inline
void ibc_64_256(uint64_t *poly) {
    uint64x2_t p01 = vld1q_u64(poly);
    uint64x2_t p23 = vld1q_u64(poly+2);
    uint64x2_t zero = vdupq_n_u64(0);
    uint64x2_t p3_ = vcombine_u64(vget_high_u64(p23), vcreate_u64(0));
    p01 ^= vextq_u64(zero, p23, 1);
    p23 ^= p3_;
    vst1q_u64(poly, p01);
    vst1q_u64(poly+2, p23);
}

static inline
void ibc_64_512(uint64_t *poly) {
    uint64x2x4_t pp = vld4q_u64(poly);

    // 2x div x^2 - x
    pp.val[1] ^= pp.val[2];
    pp.val[2] ^= pp.val[3];

    // div x^4 - x
    pp.val[1] ^= vcombine_u64(vget_high_u64(pp.val[0]), vcreate_u64(0));
    pp.val[2] ^= vcombine_u64(vget_high_u64(pp.val[1]), vcreate_u64(0));
    pp.val[3] ^= vcombine_u64(vget_high_u64(pp.val[2]), vcreate_u64(0));
    pp.val[0] ^= vsetq_lane_u64(0,pp.val[3],0);

    vst4q_u64(poly, pp);
}

static inline
void ibc_64_1024_x1(uint64_t *poly) {
    uint64x2x4_t pp0 = vld4q_u64(poly);
    uint64x2x4_t pp1 = vld4q_u64(poly+8);
    uint64x2_t zero = vdupq_n_u64(0);

    // poly has 16 terms
    // 4 x div s1 = x^2 - x
    pp0.val[1] ^= pp0.val[2];
    pp0.val[2] ^= pp0.val[3];

    pp1.val[1] ^= pp1.val[2];
    pp1.val[2] ^= pp1.val[3];

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    pp0.val[0] ^= vextq_u64(zero, pp1.val[0], 1);
    pp0.val[1] ^= vextq_u64(zero, pp1.val[1], 1);
    pp0.val[2] ^= vextq_u64(zero, pp1.val[2], 1);
    pp0.val[3] ^= vextq_u64(zero, pp1.val[3], 1);

    pp1.val[0] ^= vcombine_u64(vget_high_u64(pp1.val[0]), vcreate_u64(0));
    pp1.val[1] ^= vcombine_u64(vget_high_u64(pp1.val[1]), vcreate_u64(0));
    pp1.val[2] ^= vcombine_u64(vget_high_u64(pp1.val[2]), vcreate_u64(0));
    pp1.val[3] ^= vcombine_u64(vget_high_u64(pp1.val[3]), vcreate_u64(0));


    // 2 x div s2 = x^4 - x
    pp0.val[1] ^= vcombine_u64(vget_high_u64(pp0.val[0]), vcreate_u64(0));
    pp0.val[2] ^= vcombine_u64(vget_high_u64(pp0.val[1]), vcreate_u64(0));
    pp0.val[3] ^= vcombine_u64(vget_high_u64(pp0.val[2]), vcreate_u64(0));
    pp0.val[0] ^= vsetq_lane_u64(0,pp0.val[3],0);

    pp1.val[1] ^= vcombine_u64(vget_high_u64(pp1.val[0]), vcreate_u64(0));
    pp1.val[2] ^= vcombine_u64(vget_high_u64(pp1.val[1]), vcreate_u64(0));
    pp1.val[3] ^= vcombine_u64(vget_high_u64(pp1.val[2]), vcreate_u64(0));
    pp1.val[0] ^= vsetq_lane_u64(0,pp1.val[3],0);

    // div s2^2 = ( x^8 - x^2 )
    pp0.val[3] ^= pp1.val[1];
    pp0.val[2] ^= pp1.val[0];
    pp0.val[1] ^= vextq_u64(zero, pp1.val[3], 1);
    pp0.val[0] ^= vextq_u64(zero, pp1.val[2], 1);
    pp1.val[1] ^= vcombine_u64(vget_high_u64(pp1.val[3]), vcreate_u64(0));
    pp1.val[0] ^= vcombine_u64(vget_high_u64(pp1.val[2]), vcreate_u64(0));

    vst4q_u64(poly, pp0);
    vst4q_u64(poly+8, pp1);
}

static inline
void ibc_64_1024_x2(uint64_t *poly) {
    uint64x2x4_t pp0 = vld4q_u64(poly);
    uint64x2x4_t pp1 = vld4q_u64(poly+8);
    uint64x2x4_t pp2 = vld4q_u64(poly+16);
    uint64x2x4_t pp3 = vld4q_u64(poly+24);

    uint64x2_t t[16];
    t[0] = vtrn1q_u64( pp0.val[0], pp2.val[0] );
    t[1] = vtrn1q_u64( pp0.val[1], pp2.val[1] );
    t[2] = vtrn1q_u64( pp0.val[2], pp2.val[2] );
    t[3] = vtrn1q_u64( pp0.val[3], pp2.val[3] );

    t[4] = vtrn2q_u64( pp0.val[0], pp2.val[0] );
    t[5] = vtrn2q_u64( pp0.val[1], pp2.val[1] );
    t[6] = vtrn2q_u64( pp0.val[2], pp2.val[2] );
    t[7] = vtrn2q_u64( pp0.val[3], pp2.val[3] );

    t[8] = vtrn1q_u64( pp1.val[0], pp3.val[0] );
    t[9] = vtrn1q_u64( pp1.val[1], pp3.val[1] );
    t[10] = vtrn1q_u64( pp1.val[2], pp3.val[2] );
    t[11] = vtrn1q_u64( pp1.val[3], pp3.val[3] );

    t[12] = vtrn2q_u64( pp1.val[0], pp3.val[0] );
    t[13] = vtrn2q_u64( pp1.val[1], pp3.val[1] );
    t[14] = vtrn2q_u64( pp1.val[2], pp3.val[2] );
    t[15] = vtrn2q_u64( pp1.val[3], pp3.val[3] );

    // poly has 16 terms

    // 4 x div s1 = x^2 - x
    for(int i=2;i<4;i++) t[i-2+1+12] ^= t[i+12];
    for(int i=2;i<4;i++) t[i-2+1+8] ^= t[i+8];
    for(int i=2;i<4;i++) t[i-2+1+4] ^= t[i+4];
    for(int i=2;i<4;i++) t[i-2+1]   ^= t[i];

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    for(int i=8;i<16;i++) t[i-8+4] ^= t[i];

    // 2 x div s2 = x^4 - x
    for(int i=4;i<8;i++) t[i-4+1+8] ^= t[i+8];
    for(int i=4;i<8;i++) t[i-4+1]   ^= t[i];

    // div s2^2 = ( x^8 - x^2 )
    for(int i=8;i<16;i++) t[i-8+2] ^= t[i];

    pp0.val[0] = vtrn1q_u64( t[0], t[4] );
    pp0.val[1] = vtrn1q_u64( t[1], t[5] );
    pp0.val[2] = vtrn1q_u64( t[2], t[6] );
    pp0.val[3] = vtrn1q_u64( t[3], t[7] );

    pp1.val[0] = vtrn1q_u64( t[8], t[12] );
    pp1.val[1] = vtrn1q_u64( t[9], t[13] );
    pp1.val[2] = vtrn1q_u64( t[10], t[14] );
    pp1.val[3] = vtrn1q_u64( t[11], t[15] );

    pp2.val[0] = vtrn2q_u64( t[0], t[4] );
    pp2.val[1] = vtrn2q_u64( t[1], t[5] );
    pp2.val[2] = vtrn2q_u64( t[2], t[6] );
    pp2.val[3] = vtrn2q_u64( t[3], t[7] );

    pp3.val[0] = vtrn2q_u64( t[8], t[12] );
    pp3.val[1] = vtrn2q_u64( t[9], t[13] );
    pp3.val[2] = vtrn2q_u64( t[10], t[14] );
    pp3.val[3] = vtrn2q_u64( t[11], t[15] );

    vst4q_u64(poly, pp0);
    vst4q_u64(poly+8, pp1);
    vst4q_u64(poly+16, pp2);
    vst4q_u64(poly+24, pp3);
}

static inline void ibc_64_1024( uint64_t * poly , unsigned n_1024 )
{
  while( n_1024 > 1 ) {
    ibc_64_1024_x2( poly );
    n_1024 -= 2;
    poly += 16*2;
  }
  if( n_1024 ) { ibc_64_1024_x1( poly ); }
}


static inline
void _idiv_2t_poly_u64x2( uint64_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=deg_h;i<deg_h*2;i+=2) {
        uint64x2_t pl = vld1q_u64(poly+i-deg_h+deg_l);
        uint64x2_t ph = vld1q_u64(poly+i);
        pl ^= ph;
        vst1q_u64(poly+i-deg_h+deg_l, pl);
    }
}

static inline
void _idiv_s4_u64( uint64_t * poly ) {
    uint64x2_t rem = vdupq_n_u64(0);
    for(int i=0;i<16;i+=2) {
        uint64x2_t ph = vld1q_u64(poly+i+16);
        uint64x2_t pl = vld1q_u64(poly+i);
        pl ^= vextq_u64(rem , ph, 1);
        rem = ph;
        vst1q_u64(poly+i, pl);
    }
    { // i = 16
        uint64x2_t pl = vld1q_u64(poly+16);
        pl ^= vextq_u64(rem, vdupq_n_u64(0), 1);
        vst1q_u64(poly+16, pl);
    }
}

// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static
void irepr_s4_u64( uint64_t * poly , unsigned n_64 )
{
  unsigned log_n = __builtin_ctz( n_64 );
  // no processing log_n < 5, n_64 < 32
  if (log_n<5) return;
  // the case of i = 0
  for(unsigned j=0;j<n_64;j+=32) { _idiv_s4_u64( poly+j ); }
  for(unsigned i=1;i<log_n-4;i++ ){
    unsigned s_h = 1<<(i+4);
    unsigned s_l = 1<<(i);
    unsigned len = 1<<(i+5);
    // div X^{s_h} - X^{s_t}
    for(unsigned j=0;j<n_64;j+=len) { _idiv_2t_poly_u64x2( poly+j , s_h , s_l ); }
  }
}



void ibc_64( void * _poly , unsigned n_64 )
{
  uint64_t * poly = _poly; // This is only for address calculation. Neon code will use unalgined load/store.
  if(2>=n_64) return;
  if(4>=n_64) { ibc_64_256(poly); return; }
  if(8>=n_64) { ibc_64_512(poly); return; }
  if(16>=n_64) { ibc_64_1024_x1(poly); return; }

  unsigned n_1024 = n_64>>4;
  ibc_64_1024( poly , n_1024 );
  ibc_1024( poly , n_1024 );
  irepr_s4_u64( poly , n_64 );
}

