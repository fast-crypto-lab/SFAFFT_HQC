#include "bc_16.h"

#include "bc_256.h"

#include "arm_neon.h"


//////////////////////////////////

#define  shr_n_u32(a,n)   vreinterpretq_u16_u32(vshrq_n_u32(vreinterpretq_u32_u16(a),n))
#define  shl_n_u32(a,n)   vreinterpretq_u16_u32(vshlq_n_u32(vreinterpretq_u32_u16(a),n))

#define  shr_n_u64(a,n)   vreinterpretq_u16_u64(vshrq_n_u64(vreinterpretq_u64_u16(a),n))
#define  shl_n_u64(a,n)   vreinterpretq_u16_u64(vshlq_n_u64(vreinterpretq_u64_u16(a),n))


static inline uint16x8_t trn1_u32(uint16x8_t a, uint16x8_t b) {
    return vreinterpretq_u16_u32(vtrn1q_u32(vreinterpretq_u32_u16(a),
                                            vreinterpretq_u32_u16(b)));
}
static inline uint16x8_t trn2_u32(uint16x8_t a, uint16x8_t b) {
    return vreinterpretq_u16_u32(vtrn2q_u32(vreinterpretq_u32_u16(a),
                                            vreinterpretq_u32_u16(b)));
}
static inline uint16x8_t trn1_u64(uint16x8_t a, uint16x8_t b) {
    return vreinterpretq_u16_u64(vtrn1q_u64(vreinterpretq_u64_u16(a),
                                            vreinterpretq_u64_u16(b)));
}
static inline uint16x8_t trn2_u64(uint16x8_t a, uint16x8_t b) {
    return vreinterpretq_u16_u64(vtrn2q_u64(vreinterpretq_u64_u16(a),
                                            vreinterpretq_u64_u16(b)));
}


static inline
void bc_16_64(uint16_t *poly) {
    uint16x4_t zero  = vdup_n_u16(0);
    uint16x4_t p3210 = vld1_u16(poly);
    uint16x4_t p3X10 = p3210 ^ vcopy_lane_u16(zero,2,p3210,3);
    uint16x4_t p3XX0 = p3X10 ^ vcopy_lane_u16(zero,1,p3X10,2);
    vst1_u16(poly, p3XX0 );
}

static inline
void bc_16_128(uint16_t *poly) {
    uint16x8_t zero  = vdupq_n_u16(0);
    uint16x8_t p = vld1q_u16(poly);

    // div x^4 - x
    p ^= vcopyq_laneq_u16(zero,1,p,7);
    p ^= vsetq_lane_u16(0, vextq_u16(p, zero, 3), 0);

    // div x^2 - x
    uint16x8_t rd = shr_n_u64(p,32)^shr_n_u64(p,48);
    p ^= shl_n_u64(rd,16);

    vst1q_u16(poly, p);
}

static inline
void bc_16_256_x1(uint16_t *poly) {
    uint16x8_t zero  = vdupq_n_u16(0);
    uint16x8_t pp0 = vld1q_u16(poly);
    uint16x8_t pp1 = vld1q_u16(poly+8);

    // repr s2 = x^4 - x
    // div x^8 - x^2
    pp1 ^= vextq_u16(pp1, zero, 6);
    pp0 ^= vextq_u16(zero,pp1,6);

    // div x^4 - x
    uint16x8_t t0 = vextq_u16(pp0, zero, 7)^vextq_u16(pp0,zero, 4);
    uint16x8_t t1 = vextq_u16(pp1, zero, 7)^vextq_u16(pp1,zero, 4);
    pp0 ^= vextq_u16(zero,t0,7);
    pp1 ^= vextq_u16(zero,t1,7);


    // div x^8 - x^4
    pp1 ^= vextq_u16(pp1, zero, 4);
    pp0 ^= vextq_u16(zero,pp1,4);

    // div x^2 - x
    t0 = shr_n_u64(pp0,32)^shr_n_u64(pp0,48);
    t1 = shr_n_u64(pp1,32)^shr_n_u64(pp1,48);
    pp0 ^= shl_n_u64(t0,16);
    pp1 ^= shl_n_u64(t1,16);

    vst1q_u16(poly, pp0);
    vst1q_u16(poly+8, pp1);
}


static inline
void bc_16_256_x8(uint16_t *poly) {
    uint16x8x4_t pp0 = vld4q_u16(poly);
    uint16x8x4_t pp1 = vld4q_u16(poly+32);
    uint16x8x4_t pp2 = vld4q_u16(poly+64);
    uint16x8x4_t pp3 = vld4q_u16(poly+96);

    uint16x8_t a[16];
    a[0]  = vtrn1q_u16( pp0.val[0] , pp1.val[0] );
    a[1]  = vtrn1q_u16( pp0.val[1] , pp1.val[1] );
    a[2]  = vtrn1q_u16( pp0.val[2] , pp1.val[2] );
    a[3]  = vtrn1q_u16( pp0.val[3] , pp1.val[3] );
    a[4]  = vtrn2q_u16( pp0.val[0] , pp1.val[0] );
    a[5]  = vtrn2q_u16( pp0.val[1] , pp1.val[1] );
    a[6]  = vtrn2q_u16( pp0.val[2] , pp1.val[2] );
    a[7]  = vtrn2q_u16( pp0.val[3] , pp1.val[3] );

    a[8]  = vtrn1q_u16( pp2.val[0] , pp3.val[0] );
    a[9]  = vtrn1q_u16( pp2.val[1] , pp3.val[1] );
    a[10]  = vtrn1q_u16( pp2.val[2] , pp3.val[2] );
    a[11]  = vtrn1q_u16( pp2.val[3] , pp3.val[3] );
    a[12]  = vtrn2q_u16( pp2.val[0] , pp3.val[0] );
    a[13]  = vtrn2q_u16( pp2.val[1] , pp3.val[1] );
    a[14]  = vtrn2q_u16( pp2.val[2] , pp3.val[2] );
    a[15]  = vtrn2q_u16( pp2.val[3] , pp3.val[3] );

    uint16x8_t t[16];
    t[0] = trn1_u32( a[0], a[8] );
    t[1] = trn1_u32( a[1], a[9] );
    t[2] = trn1_u32( a[2], a[10] );
    t[3] = trn1_u32( a[3], a[11] );
    t[4] = trn1_u32( a[4], a[12] );
    t[5] = trn1_u32( a[5], a[13] );
    t[6] = trn1_u32( a[6], a[14] );
    t[7] = trn1_u32( a[7], a[15] );

    t[8] = trn2_u32( a[0], a[8] );
    t[9] = trn2_u32( a[1], a[9] );
    t[10] = trn2_u32( a[2], a[10] );
    t[11] = trn2_u32( a[3], a[11] );
    t[12] = trn2_u32( a[4], a[12] );
    t[13] = trn2_u32( a[5], a[13] );
    t[14] = trn2_u32( a[6], a[14] );
    t[15] = trn2_u32( a[7], a[15] );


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
    for(int i=4-1;i>=2;i--) t[i-2+1+8]  ^= t[i+8];
    for(int i=4-1;i>=2;i--) t[i-2+1+4]  ^= t[i+4];
    for(int i=4-1;i>=2;i--) t[i-2+1]    ^= t[i];

    // transpose back
    uint16x8_t b[16];
    b[0] = trn1_u32( t[0], t[8] );
    b[1] = trn1_u32( t[1], t[9] );
    b[2] = trn1_u32( t[2], t[10] );
    b[3] = trn1_u32( t[3], t[11] );
    b[4] = trn1_u32( t[4], t[12] );
    b[5] = trn1_u32( t[5], t[13] );
    b[6] = trn1_u32( t[6], t[14] );
    b[7] = trn1_u32( t[7], t[15] );

    b[8] = trn2_u32( t[0], t[8] );
    b[9] = trn2_u32( t[1], t[9] );
    b[10] = trn2_u32( t[2], t[10] );
    b[11] = trn2_u32( t[3], t[11] );
    b[12] = trn2_u32( t[4], t[12] );
    b[13] = trn2_u32( t[5], t[13] );
    b[14] = trn2_u32( t[6], t[14] );
    b[15] = trn2_u32( t[7], t[15] );


    pp0.val[0]  = vtrn1q_u16( b[0] , b[4] );
    pp0.val[1]  = vtrn1q_u16( b[1] , b[5] );
    pp0.val[2]  = vtrn1q_u16( b[2] , b[6] );
    pp0.val[3]  = vtrn1q_u16( b[3] , b[7] );
    pp1.val[0]  = vtrn2q_u16( b[0] , b[4] );
    pp1.val[1]  = vtrn2q_u16( b[1] , b[5] );
    pp1.val[2]  = vtrn2q_u16( b[2] , b[6] );
    pp1.val[3]  = vtrn2q_u16( b[3] , b[7] );

    pp2.val[0]  = vtrn1q_u16( b[8] , b[12] );
    pp2.val[1]  = vtrn1q_u16( b[9] , b[13] );
    pp2.val[2]  = vtrn1q_u16( b[10] , b[14] );
    pp2.val[3]  = vtrn1q_u16( b[11] , b[15] );
    pp3.val[0]  = vtrn2q_u16( b[8] , b[12] );
    pp3.val[1]  = vtrn2q_u16( b[9] , b[13] );
    pp3.val[2]  = vtrn2q_u16( b[10] , b[14] );
    pp3.val[3]  = vtrn2q_u16( b[11] , b[15] );

    vst4q_u16(poly,     pp0);
    vst4q_u16(poly+32,  pp1);
    vst4q_u16(poly+64,  pp2);
    vst4q_u16(poly+96,  pp3);
}


static inline void bc_16_256( uint16_t * poly , unsigned n_256 )
{
  while( n_256 > 7 ) {
    bc_16_256_x8( poly );
    n_256 -= 8;
    poly += 16*8;
  }
  while( n_256 ) {
    bc_16_256_x1( poly );
    n_256 --;
    poly += 16;
  }
}


//////////////////

static inline
void _div_2t_poly_u16x8( uint16_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=(deg_h*2-8);i>=deg_h;i-=8) {
        uint16x8_t pl = vld1q_u16(poly+i-deg_h+deg_l);
        uint16x8_t ph = vld1q_u16(poly+i);
        pl ^= ph;
        vst1q_u16(poly+i-deg_h+deg_l, pl);
    }
}

// s4 = x^16 - x
static inline
void _div_s4_u16( uint16_t * poly ) {
    uint16x8_t rem = vdupq_n_u16(0);
    for(int i=16;i>0;i-=8) {
        uint16x8_t ph = vld1q_u16(poly+i+8);
        uint16x8_t pl = vld1q_u16(poly+i);
        pl ^= vextq_u16(ph, rem, 7);
        rem = ph;
        vst1q_u16(poly+i, pl);
    }
    { // i = 0
        uint16x8_t pl = vld1q_u16(poly);
        pl ^= vextq_u16(vdupq_n_u16(0), rem, 7);
        vst1q_u16(poly, pl);
    }
}

// s4^2 = x^32 - x^2
static inline
void _div_s4sq_u16( uint16_t * poly ) {
    uint16x8_t rem = vdupq_n_u16(0);
    for(int i=32;i>0;i-=8) {
        uint16x8_t ph = vld1q_u16(poly+i+24);
        uint16x8_t pl = vld1q_u16(poly+i);
        pl ^= vextq_u16(ph, rem, 6);
        rem = ph;
        vst1q_u16(poly+i, pl);
    }
    { // i = 0
        uint16x8_t pl = vld1q_u16(poly);
        pl ^= vextq_u16(vdupq_n_u16(0), rem, 6);
        vst1q_u16(poly, pl);
    }
}

// s4^4 = x^64 - x^4
static inline
void _div_s4qu_u16( uint16_t * poly ) {
    uint16x8_t rem = vdupq_n_u16(0);
    for(int i=64;i>0;i-=8) {
        uint16x8_t ph = vld1q_u16(poly+i+56);
        uint16x8_t pl = vld1q_u16(poly+i);
        pl ^= vextq_u16(ph, rem, 4);
        rem = ph;
        vst1q_u16(poly+i, pl);
    }
    { // i = 0
        uint16x8_t pl = vld1q_u16(poly);
        pl ^= vextq_u16(vdupq_n_u16(0), rem, 4);
        vst1q_u16(poly, pl);
    }
}


// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static
void repr_s4_u16( uint16_t * poly , unsigned n_16 )
{
  unsigned log_n = __builtin_ctz( n_16 );
  // no processing log_n < 5, n_16 < 32
  if (log_n<5) return;
  int i = log_n-4-1;
  for(;i>2;i-- ){
    unsigned s_h = 1<<(i+4);
    unsigned s_l = 1<<(i);
    unsigned len = 1<<(i+5);
    // div X^{s_h} - X^{s_t}
    for(unsigned j=0;j<n_16;j+=len) { _div_2t_poly_u16x8( poly+j , s_h , s_l ); }
  }
  if(i>1) { for(unsigned j=0;j<n_16;j+=128) { _div_s4qu_u16( poly+j ); } }
  if(i>0) { for(unsigned j=0;j<n_16;j+=64)  { _div_s4sq_u16( poly+j ); } }
  for(unsigned j=0;j<n_16;j+=32) { _div_s4_u16( poly+j ); }
}


/////////////////////////////////////////


void bc_16( void * _poly , unsigned n_16 )
{
  uint16_t * poly = _poly; // This is only for address calculation. Neon code will use unalgined load/store.
  if(2>=n_16) return;
  if(4>=n_16) { bc_16_64(poly); return; }
  if(8>=n_16) { bc_16_128(poly); return; }
  if(16>=n_16) { bc_16_256_x1(poly); return; }
  repr_s4_u16( poly , n_16 );
  unsigned n_256 = n_16>>4;
  bc_16_256( poly , n_256 );
  bc_256( poly , n_256 );
}


///////////////////////////////////



static inline
void ibc_16_64(uint16_t *poly) {
    uint16x4_t zero  = vdup_n_u16(0);
    uint16x4_t p3210 = vld1_u16(poly);
    uint16x4_t p32X0 = p3210 ^ vcopy_lane_u16(zero,1,p3210,2);
    uint16x4_t p3XX0 = p32X0 ^ vcopy_lane_u16(zero,2,p32X0,3);
    vst1_u16(poly, p3XX0 );
}

static inline
void ibc_16_128(uint16_t *poly) {
    uint16x8_t zero  = vdupq_n_u16(0);
    uint16x8_t p = vld1q_u16(poly);
    // div x^2 - x
    uint16x8_t rd = shr_n_u64(p,32);
    p ^= shl_n_u64(rd,16);
    // div x^4 - x
    p ^= vsetq_lane_u16(0, vextq_u16(p, zero, 3), 0);

    vst1q_u16(poly, p);
}

static inline
void ibc_16_256_x1(uint16_t *poly) {
    uint16x8_t zero  = vdupq_n_u16(0);
    uint16x8_t pp0 = vld1q_u16(poly);
    uint16x8_t pp1 = vld1q_u16(poly+8);

    uint16x8_t t0, t1;

    // 4x div x^2 - x
    t0 = shr_n_u64(pp0,32);
    t1 = shr_n_u64(pp1,32);
    pp0 ^= shl_n_u64(t0,16);
    pp1 ^= shl_n_u64(t1,16);

    // div x^8 - x^4
    pp0 ^= vextq_u16(zero,pp1,4);
    pp1 ^= vextq_u16(pp1, zero, 4);

    // 2x div x^4 - x
    t0 = vextq_u16(pp0,zero, 4);
    t1 = vextq_u16(pp1,zero, 4);
    pp0 ^= vextq_u16(zero,t0,7);
    pp1 ^= vextq_u16(zero,t1,7);

    // div x^8 - x^2
    pp0 ^= vextq_u16(zero,pp1,6);
    pp1 ^= vextq_u16(pp1, zero, 6);

    vst1q_u16(poly, pp0);
    vst1q_u16(poly+8, pp1);
}


static inline
void ibc_16_256_x8(uint16_t *poly) {
    uint16x8x4_t pp0 = vld4q_u16(poly);
    uint16x8x4_t pp1 = vld4q_u16(poly+32);
    uint16x8x4_t pp2 = vld4q_u16(poly+64);
    uint16x8x4_t pp3 = vld4q_u16(poly+96);

    uint16x8_t a[16];
    a[0]  = vtrn1q_u16( pp0.val[0] , pp1.val[0] );
    a[1]  = vtrn1q_u16( pp0.val[1] , pp1.val[1] );
    a[2]  = vtrn1q_u16( pp0.val[2] , pp1.val[2] );
    a[3]  = vtrn1q_u16( pp0.val[3] , pp1.val[3] );
    a[4]  = vtrn2q_u16( pp0.val[0] , pp1.val[0] );
    a[5]  = vtrn2q_u16( pp0.val[1] , pp1.val[1] );
    a[6]  = vtrn2q_u16( pp0.val[2] , pp1.val[2] );
    a[7]  = vtrn2q_u16( pp0.val[3] , pp1.val[3] );

    a[8]  = vtrn1q_u16( pp2.val[0] , pp3.val[0] );
    a[9]  = vtrn1q_u16( pp2.val[1] , pp3.val[1] );
    a[10]  = vtrn1q_u16( pp2.val[2] , pp3.val[2] );
    a[11]  = vtrn1q_u16( pp2.val[3] , pp3.val[3] );
    a[12]  = vtrn2q_u16( pp2.val[0] , pp3.val[0] );
    a[13]  = vtrn2q_u16( pp2.val[1] , pp3.val[1] );
    a[14]  = vtrn2q_u16( pp2.val[2] , pp3.val[2] );
    a[15]  = vtrn2q_u16( pp2.val[3] , pp3.val[3] );

    uint16x8_t t[16];
    t[0] = trn1_u32( a[0], a[8] );
    t[1] = trn1_u32( a[1], a[9] );
    t[2] = trn1_u32( a[2], a[10] );
    t[3] = trn1_u32( a[3], a[11] );
    t[4] = trn1_u32( a[4], a[12] );
    t[5] = trn1_u32( a[5], a[13] );
    t[6] = trn1_u32( a[6], a[14] );
    t[7] = trn1_u32( a[7], a[15] );

    t[8] = trn2_u32( a[0], a[8] );
    t[9] = trn2_u32( a[1], a[9] );
    t[10] = trn2_u32( a[2], a[10] );
    t[11] = trn2_u32( a[3], a[11] );
    t[12] = trn2_u32( a[4], a[12] );
    t[13] = trn2_u32( a[5], a[13] );
    t[14] = trn2_u32( a[6], a[14] );
    t[15] = trn2_u32( a[7], a[15] );


    // poly has 16 terms
    // 4 x div s1 = x^2 - x
    for(int i=2;i<4;i++) t[i-2+1+12] ^= t[i+12];
    for(int i=2;i<4;i++) t[i-2+1+8]  ^= t[i+8];
    for(int i=2;i<4;i++) t[i-2+1+4]  ^= t[i+4];
    for(int i=2;i<4;i++) t[i-2+1]    ^= t[i];

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    for(int i=8;i<16;i++) t[i-8+4] ^= t[i];

    // 2 x div s2 = x^4 - x
    for(int i=4;i<8;i++) t[i-4+1+8] ^= t[i+8];
    for(int i=4;i<8;i++) t[i-4+1]   ^= t[i];

    // div s2^2 = ( x^8 - x^2 )
    for(int i=8;i<16;i++) t[i-8+2] ^= t[i];

    // transpose back
    uint16x8_t b[16];
    b[0] = trn1_u32( t[0], t[8] );
    b[1] = trn1_u32( t[1], t[9] );
    b[2] = trn1_u32( t[2], t[10] );
    b[3] = trn1_u32( t[3], t[11] );
    b[4] = trn1_u32( t[4], t[12] );
    b[5] = trn1_u32( t[5], t[13] );
    b[6] = trn1_u32( t[6], t[14] );
    b[7] = trn1_u32( t[7], t[15] );

    b[8] = trn2_u32( t[0], t[8] );
    b[9] = trn2_u32( t[1], t[9] );
    b[10] = trn2_u32( t[2], t[10] );
    b[11] = trn2_u32( t[3], t[11] );
    b[12] = trn2_u32( t[4], t[12] );
    b[13] = trn2_u32( t[5], t[13] );
    b[14] = trn2_u32( t[6], t[14] );
    b[15] = trn2_u32( t[7], t[15] );


    pp0.val[0]  = vtrn1q_u16( b[0] , b[4] );
    pp0.val[1]  = vtrn1q_u16( b[1] , b[5] );
    pp0.val[2]  = vtrn1q_u16( b[2] , b[6] );
    pp0.val[3]  = vtrn1q_u16( b[3] , b[7] );
    pp1.val[0]  = vtrn2q_u16( b[0] , b[4] );
    pp1.val[1]  = vtrn2q_u16( b[1] , b[5] );
    pp1.val[2]  = vtrn2q_u16( b[2] , b[6] );
    pp1.val[3]  = vtrn2q_u16( b[3] , b[7] );

    pp2.val[0]  = vtrn1q_u16( b[8] , b[12] );
    pp2.val[1]  = vtrn1q_u16( b[9] , b[13] );
    pp2.val[2]  = vtrn1q_u16( b[10] , b[14] );
    pp2.val[3]  = vtrn1q_u16( b[11] , b[15] );
    pp3.val[0]  = vtrn2q_u16( b[8] , b[12] );
    pp3.val[1]  = vtrn2q_u16( b[9] , b[13] );
    pp3.val[2]  = vtrn2q_u16( b[10] , b[14] );
    pp3.val[3]  = vtrn2q_u16( b[11] , b[15] );

    vst4q_u16(poly,     pp0);
    vst4q_u16(poly+32,  pp1);
    vst4q_u16(poly+64,  pp2);
    vst4q_u16(poly+96,  pp3);
}


static inline void ibc_16_256( uint16_t * poly , unsigned n_256 )
{
  while( n_256 > 7 ) {
    ibc_16_256_x8( poly );
    n_256 -= 8;
    poly += 16*8;
  }
  while( n_256 ) {
    ibc_16_256_x1( poly );
    n_256 --;
    poly += 16;
  }
}


////////////////////////////////////////////////////////////

static inline
void _idiv_2t_poly_u16x8( uint16_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=deg_h;i<deg_h*2;i+=8) {
        uint16x8_t pl = vld1q_u16(poly+i-deg_h+deg_l);
        uint16x8_t ph = vld1q_u16(poly+i);
        pl ^= ph;
        vst1q_u16(poly+i-deg_h+deg_l, pl);
    }
}

// s4 = x^16 - x
static inline
void _idiv_s4_u16( uint16_t * poly ) {
    uint16x8_t rem = vdupq_n_u16(0);
    for(int i=0;i<16;i+=8) {
        uint16x8_t ph = vld1q_u16(poly+i+16);
        uint16x8_t pl = vld1q_u16(poly+i);
        pl ^= vextq_u16(rem, ph, 7);
        rem = ph;
        vst1q_u16(poly+i, pl);
    }
    { // i = 16
        uint16x8_t pl = vld1q_u16(poly+16);
        pl ^= vextq_u16(rem, vdupq_n_u16(0), 7);
        vst1q_u16(poly+16, pl);
    }
}

// s4^2 = x^32 - x^2
static inline
void _idiv_s4sq_u16( uint16_t * poly ) {
    uint16x8_t rem = vdupq_n_u16(0);
    for(int i=0;i<32;i+=8) {
        uint16x8_t ph = vld1q_u16(poly+i+32);
        uint16x8_t pl = vld1q_u16(poly+i);
        pl ^= vextq_u16(rem, ph, 6);
        rem = ph;
        vst1q_u16(poly+i, pl);
    }
    { // i = 32
        uint16x8_t pl = vld1q_u16(poly+32);
        pl ^= vextq_u16(rem, vdupq_n_u16(0), 6);
        vst1q_u16(poly+32, pl);
    }
}

// s4^4 = x^64 - x^4
static inline
void _idiv_s4qu_u16( uint16_t * poly ) {
    uint16x8_t rem = vdupq_n_u16(0);
    for(int i=0;i<64;i+=8) {
        uint16x8_t ph = vld1q_u16(poly+i+64);
        uint16x8_t pl = vld1q_u16(poly+i);
        pl ^= vextq_u16(rem, ph, 4);
        rem = ph;
        vst1q_u16(poly+i, pl);
    }
    { // i = 64
        uint16x8_t pl = vld1q_u16(poly+64);
        pl ^= vextq_u16(rem, vdupq_n_u16(0), 4);
        vst1q_u16(poly+64, pl);
    }
}


// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static
void irepr_s4_u16( uint16_t * poly , unsigned n_16 )
{
  unsigned log_n = __builtin_ctz( n_16 );
  // no processing log_n < 5, n_16 < 32
  if (log_n<5) return;
  for(unsigned j=0;j<n_16;j+=32) { _idiv_s4_u16( poly+j ); }
  if(n_16>=64)  { for(unsigned j=0;j<n_16;j+=64)  { _idiv_s4sq_u16( poly+j ); } }
  if(n_16>=128) { for(unsigned j=0;j<n_16;j+=128) { _idiv_s4qu_u16( poly+j ); } }

  for(unsigned i=3;i<log_n-4;i++ ){
    unsigned s_h = 1<<(i+4);
    unsigned s_l = 1<<(i);
    unsigned len = 1<<(i+5);
    // div X^{s_h} - X^{s_t}
    for(unsigned j=0;j<n_16;j+=len) { _idiv_2t_poly_u16x8( poly+j , s_h , s_l ); }
  }
}


void ibc_16( void * _poly , unsigned n_16 )
{
  uint16_t * poly = _poly; // This is only for address calculation. Neon code will use unalgined load/store.
  if(2>=n_16) return;
  if(4>=n_16) { ibc_16_64(poly); return; }
  if(8>=n_16) { ibc_16_128(poly); return; }
  if(16>=n_16) { ibc_16_256_x1(poly); return; }

  unsigned n_256 = n_16>>4;
  ibc_256( poly , n_256 );
  ibc_16_256( poly , n_256 );
  irepr_s4_u16( poly , n_16 );
}


