
#include "bc_32.h"

#include "bc_512.h"

#include "arm_neon.h"


//////////////////////////////////

#define  shr_n_u64(a,n)   vreinterpretq_u32_u64(vshrq_n_u64(vreinterpretq_u64_u32(a),n))

#define  shl_n_u64(a,n)   vreinterpretq_u32_u64(vshlq_n_u64(vreinterpretq_u64_u32(a),n))


static inline uint32x4_t trn1_u64(uint32x4_t a, uint32x4_t b) {
    return vreinterpretq_u32_u64(vtrn1q_u64(vreinterpretq_u64_u32(a),
                                           vreinterpretq_u64_u32(b)));
}
static inline uint32x4_t trn2_u64(uint32x4_t a, uint32x4_t b) {
    return vreinterpretq_u32_u64(vtrn2q_u64(vreinterpretq_u64_u32(a),
                                           vreinterpretq_u64_u32(b)));
}


static inline
void bc_32_128(uint32_t *poly) {
    uint32x4_t zero  = vdupq_n_u32(0);
    uint32x4_t p3210 = vld1q_u32(poly);
    uint32x4_t p3X10 = p3210 ^ vcopyq_laneq_u32(zero,2,p3210,3);
    uint32x4_t p3XX0 = p3X10 ^ vcopyq_laneq_u32(zero,1,p3X10,2);
    vst1q_u32(poly, p3XX0 );
}

static inline
void bc_32_256(uint32_t *poly) {
    uint32x4_t zero  = vdupq_n_u32(0);
    uint32x4_t keep = {0, 0xFFFFFFFF, 0, 0xFFFFFFFF};
    uint32x4x2_t pp = vld2q_u32(poly);

    // div x^4 - x
    pp.val[0] ^= vsetq_lane_u32(0, vextq_u32(pp.val[1], zero, 1), 0); // [_,2,4,_] <- [_,5,7,_]
    pp.val[1] ^= vextq_u32(pp.val[0], zero, 2 );   // [1,3,_,_] <- [4,6,_,_]
    // 2x div x^2 - x
    pp.val[0] ^= pp.val[1]&keep; // [2,6] <- [3,7]
    pp.val[1] ^= shr_n_u64(pp.val[0],32); // [1,5] <- [2,6]

    vst2q_u32(poly, pp);
}

static inline
void bc_32_512_x1(uint32_t *poly) {
    uint32x4_t zero  = vdupq_n_u32(0);
    uint32x4_t keep = {0, 0xFFFFFFFF, 0, 0xFFFFFFFF};
    uint32x4x4_t pp = vld4q_u32(poly);

    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    pp.val[0] ^= vsetq_lane_u32(0, vextq_u32(pp.val[2], zero, 1), 0); // [_,4,8,_] <- [_,10,14,_]
    pp.val[1] ^= vsetq_lane_u32(0, vextq_u32(pp.val[3], zero, 1), 0); // [_,5,9,_] <- [_,11,15,_]
    pp.val[2] ^= vextq_u32(pp.val[0], zero, 2 );   // [2,6,_,_] <- [8,12,_,_]
    pp.val[3] ^= vextq_u32(pp.val[1], zero, 2 );   // [3,7,_,_] <- [9,13,_,_]

    // 2 x div s2 = x^4 - x
    pp.val[0] ^= pp.val[3]&keep; // [_,4] <- [_,7]
    pp.val[3] ^= shr_n_u64(pp.val[2],32); // [3,_] <- [6,_]
    pp.val[2] ^= shr_n_u64(pp.val[1],32); // [2,_] <- [5,_]
    pp.val[1] ^= shr_n_u64(pp.val[0],32); // [1,_] <- [4,_]

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    pp.val[0] ^= vcopyq_laneq_u32(zero,2,pp.val[0],3);
    pp.val[1] ^= vcopyq_laneq_u32(zero,2,pp.val[1],3);
    pp.val[2] ^= vcopyq_laneq_u32(zero,2,pp.val[2],3);
    pp.val[3] ^= vcopyq_laneq_u32(zero,2,pp.val[3],3);
    pp.val[0] ^= vcopyq_laneq_u32(zero,1,pp.val[0],2);
    pp.val[1] ^= vcopyq_laneq_u32(zero,1,pp.val[1],2);
    pp.val[2] ^= vcopyq_laneq_u32(zero,1,pp.val[2],2);
    pp.val[3] ^= vcopyq_laneq_u32(zero,1,pp.val[3],2);

    // 4 x div s1 = x^2 - x
    pp.val[2] ^= pp.val[3];
    pp.val[1] ^= pp.val[2];

    vst4q_u32(poly, pp);
}


static inline
void bc_32_512_x4(uint32_t *poly) {
    uint32x4x4_t pp0 = vld4q_u32(poly);
    uint32x4x4_t pp1 = vld4q_u32(poly+16);
    uint32x4x4_t pp2 = vld4q_u32(poly+32);
    uint32x4x4_t pp3 = vld4q_u32(poly+48);

    uint32x4_t t[16];
    t[0] = vtrn1q_u32( pp0.val[0], pp1.val[0]);
    t[1] = vtrn1q_u32( pp0.val[1], pp1.val[1]);
    t[2] = vtrn1q_u32( pp0.val[2], pp1.val[2]);
    t[3] = vtrn1q_u32( pp0.val[3], pp1.val[3]);
    t[4] = vtrn2q_u32( pp0.val[0], pp1.val[0]);
    t[5] = vtrn2q_u32( pp0.val[1], pp1.val[1]);
    t[6] = vtrn2q_u32( pp0.val[2], pp1.val[2]);
    t[7] = vtrn2q_u32( pp0.val[3], pp1.val[3]);

    t[8] = vtrn1q_u32( pp2.val[0], pp3.val[0]);
    t[9] = vtrn1q_u32( pp2.val[1], pp3.val[1]);
    t[10] = vtrn1q_u32( pp2.val[2], pp3.val[2]);
    t[11] = vtrn1q_u32( pp2.val[3], pp3.val[3]);
    t[12] = vtrn2q_u32( pp2.val[0], pp3.val[0]);
    t[13] = vtrn2q_u32( pp2.val[1], pp3.val[1]);
    t[14] = vtrn2q_u32( pp2.val[2], pp3.val[2]);
    t[15] = vtrn2q_u32( pp2.val[3], pp3.val[3]);

    uint32x4_t q[16];
    q[0] = trn1_u64( t[0], t[8] );
    q[1] = trn1_u64( t[1], t[9] );
    q[2] = trn1_u64( t[2], t[10] );
    q[3] = trn1_u64( t[3], t[11] );
    q[4] = trn1_u64( t[4], t[12] );
    q[5] = trn1_u64( t[5], t[13] );
    q[6] = trn1_u64( t[6], t[14] );
    q[7] = trn1_u64( t[7], t[15] );
    q[8] = trn2_u64( t[0], t[8] );
    q[9] = trn2_u64( t[1], t[9] );
    q[10] = trn2_u64( t[2], t[10] );
    q[11] = trn2_u64( t[3], t[11] );
    q[12] = trn2_u64( t[4], t[12] );
    q[13] = trn2_u64( t[5], t[13] );
    q[14] = trn2_u64( t[6], t[14] );
    q[15] = trn2_u64( t[7], t[15] );

    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    for(int i=16-1;i>=8;i--) q[i-8+2] ^= q[i];

    // 2 x div s2 = x^4 - x
    for(int i=8-1;i>=4;i--) q[i-4+1+8] ^= q[i+8];
    for(int i=8-1;i>=4;i--) q[i-4+1] ^= q[i];

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    for(int i=16-1;i>=8;i--) q[i-8+4] ^= q[i];

    // 4 x div s1 = x^2 - x
    for(int i=4-1;i>=2;i--) q[i-2+1+12] ^= q[i+12];
    for(int i=4-1;i>=2;i--) q[i-2+1+8] ^= q[i+8];
    for(int i=4-1;i>=2;i--) q[i-2+1+4] ^= q[i+4];
    for(int i=4-1;i>=2;i--) q[i-2+1] ^= q[i];

    uint32x4_t r[16];
    r[0] = trn1_u64( q[0], q[8] );
    r[1] = trn1_u64( q[1], q[9] );
    r[2] = trn1_u64( q[2], q[10] );
    r[3] = trn1_u64( q[3], q[11] );
    r[4] = trn1_u64( q[4], q[12] );
    r[5] = trn1_u64( q[5], q[13] );
    r[6] = trn1_u64( q[6], q[14] );
    r[7] = trn1_u64( q[7], q[15] );
    r[8] = trn2_u64( q[0], q[8] );
    r[9] = trn2_u64( q[1], q[9] );
    r[10] = trn2_u64( q[2], q[10] );
    r[11] = trn2_u64( q[3], q[11] );
    r[12] = trn2_u64( q[4], q[12] );
    r[13] = trn2_u64( q[5], q[13] );
    r[14] = trn2_u64( q[6], q[14] );
    r[15] = trn2_u64( q[7], q[15] );

    pp0.val[0] = vtrn1q_u32( r[0], r[4]);
    pp0.val[1] = vtrn1q_u32( r[1], r[5]);
    pp0.val[2] = vtrn1q_u32( r[2], r[6]);
    pp0.val[3] = vtrn1q_u32( r[3], r[7]);
    pp1.val[0] = vtrn2q_u32( r[0], r[4]);
    pp1.val[1] = vtrn2q_u32( r[1], r[5]);
    pp1.val[2] = vtrn2q_u32( r[2], r[6]);
    pp1.val[3] = vtrn2q_u32( r[3], r[7]);

    pp2.val[0] = vtrn1q_u32( r[8], r[12]);
    pp2.val[1] = vtrn1q_u32( r[9], r[13]);
    pp2.val[2] = vtrn1q_u32( r[10], r[14]);
    pp2.val[3] = vtrn1q_u32( r[11], r[15]);
    pp3.val[0] = vtrn2q_u32( r[8], r[12]);
    pp3.val[1] = vtrn2q_u32( r[9], r[13]);
    pp3.val[2] = vtrn2q_u32( r[10], r[14]);
    pp3.val[3] = vtrn2q_u32( r[11], r[15]);

    vst4q_u32(poly, pp0);
    vst4q_u32(poly+16, pp1);
    vst4q_u32(poly+32, pp2);
    vst4q_u32(poly+48, pp3);
}

static inline void bc_32_512( uint32_t * poly , unsigned n_512 )
{
  while( n_512 > 3 ) {
    bc_32_512_x4( poly );
    n_512 -= 4;
    poly += 16*4;
  }
  while( n_512 ) {
    bc_32_512_x1( poly );
    n_512 --;
    poly += 16;
  }
}

//////////////////

static inline
void _div_2t_poly_u32x4( uint32_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=(deg_h*2-4);i>=deg_h;i-=4) {
        uint32x4_t pl = vld1q_u32(poly+i-deg_h+deg_l);
        uint32x4_t ph = vld1q_u32(poly+i);
        pl ^= ph;
        vst1q_u32(poly+i-deg_h+deg_l, pl);
    }
}

// s4 = x^16 - x
static inline
void _div_s4_u32( uint32_t * poly ) {
    uint32x4_t rem = vdupq_n_u32(0);
    for(int i=16;i>0;i-=4) {
        uint32x4_t ph = vld1q_u32(poly+i+12);
        uint32x4_t pl = vld1q_u32(poly+i);
        pl ^= vextq_u32(ph, rem, 3);
        rem = ph;
        vst1q_u32(poly+i, pl);
    }
    { // i = 0
        uint32x4_t pl = vld1q_u32(poly);
        pl ^= vextq_u32(vdupq_n_u32(0), rem, 3);
        vst1q_u32(poly, pl);
    }
}

// s4^2 = x^32 - x^2
static inline
void _div_s4sq_u32( uint32_t * poly ) {
    uint32x4_t rem = vdupq_n_u32(0);
    for(int i=32;i>0;i-=4) {
        uint32x4_t ph = vld1q_u32(poly+i+28);
        uint32x4_t pl = vld1q_u32(poly+i);
        pl ^= vextq_u32(ph, rem, 2);
        rem = ph;
        vst1q_u32(poly+i, pl);
    }
    { // i = 0
        uint32x4_t pl = vld1q_u32(poly);
        pl ^= vextq_u32(vdupq_n_u32(0), rem, 2);
        vst1q_u32(poly, pl);
    }
}


// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static
void repr_s4_u32( uint32_t * poly , unsigned n_32 )
{
  unsigned log_n = __builtin_ctz( n_32 );
  // no processing log_n < 5, n_32 < 32
  if (log_n<5) return;
  int i = log_n-4-1;
  for(;i>1;i-- ){
    unsigned s_h = 1<<(i+4);
    unsigned s_l = 1<<(i);
    unsigned len = 1<<(i+5);
    // div X^{s_h} - X^{s_t}
    for(unsigned j=0;j<n_32;j+=len) { _div_2t_poly_u32x4( poly+j , s_h , s_l ); }
  }
  if(i>0) { for(unsigned j=0;j<n_32;j+=64) { _div_s4sq_u32( poly+j ); } }
  for(unsigned j=0;j<n_32;j+=32) { _div_s4_u32( poly+j ); }
}


/////////////////////////////////


static inline
void ibc_32_128(uint32_t *poly) {
    uint32x4_t zero  = vdupq_n_u32(0);
    uint32x4_t p3210 = vld1q_u32(poly);
    uint32x4_t p32X0 = p3210 ^ vcopyq_laneq_u32(zero,1,p3210,2);
    uint32x4_t p3XX0 = p32X0 ^ vcopyq_laneq_u32(zero,2,p32X0,3);
    vst1q_u32(poly, p3XX0 );
}

static inline
void ibc_32_256(uint32_t *poly) {
    uint32x4_t zero  = vdupq_n_u32(0);
    uint32x4_t keep = {0, 0xFFFFFFFF, 0, 0xFFFFFFFF};
    uint32x4x2_t pp = vld2q_u32(poly);

    // 2x div x^2 - x
    pp.val[1] ^= shr_n_u64(pp.val[0],32); // [1,5] <- [2,6]
    pp.val[0] ^= pp.val[1]&keep; // [2,6] <- [3,7]

    // div x^4 - x
    pp.val[1] ^= vextq_u32(pp.val[0], zero, 2 );   // [1,3,_,_] <- [4,6,_,_]
    pp.val[0] ^= vsetq_lane_u32(0, vextq_u32(pp.val[1], zero, 1), 0); // [_,2,4,_] <- [_,5,7,_]

    vst2q_u32(poly, pp);
}

static inline
void ibc_32_512_x1(uint32_t *poly) {
    uint32x4_t zero  = vdupq_n_u32(0);
    uint32x4_t keep = {0, 0xFFFFFFFF, 0, 0xFFFFFFFF};
    uint32x4x4_t pp = vld4q_u32(poly);

    // poly has 16 terms

    // 4 x div s1 = x^2 - x
    pp.val[1] ^= pp.val[2];
    pp.val[2] ^= pp.val[3];

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    pp.val[0] ^= vcopyq_laneq_u32(zero,1,pp.val[0],2);
    pp.val[1] ^= vcopyq_laneq_u32(zero,1,pp.val[1],2);
    pp.val[2] ^= vcopyq_laneq_u32(zero,1,pp.val[2],2);
    pp.val[3] ^= vcopyq_laneq_u32(zero,1,pp.val[3],2);
    pp.val[0] ^= vcopyq_laneq_u32(zero,2,pp.val[0],3);
    pp.val[1] ^= vcopyq_laneq_u32(zero,2,pp.val[1],3);
    pp.val[2] ^= vcopyq_laneq_u32(zero,2,pp.val[2],3);
    pp.val[3] ^= vcopyq_laneq_u32(zero,2,pp.val[3],3);

    // 2 x div s2 = x^4 - x
    pp.val[1] ^= shr_n_u64(pp.val[0],32); // [1,_] <- [4,_]
    pp.val[2] ^= shr_n_u64(pp.val[1],32); // [2,_] <- [5,_]
    pp.val[3] ^= shr_n_u64(pp.val[2],32); // [3,_] <- [6,_]
    pp.val[0] ^= pp.val[3]&keep; // [_,4] <- [_,7]

    // div s2^2 = ( x^8 - x^2 )
    pp.val[3] ^= vextq_u32(pp.val[1], zero, 2 );   // [3,7,_,_] <- [9,13,_,_]
    pp.val[2] ^= vextq_u32(pp.val[0], zero, 2 );   // [2,6,_,_] <- [8,12,_,_]
    pp.val[1] ^= vsetq_lane_u32(0, vextq_u32(pp.val[3], zero, 1), 0); // [_,5,9,_] <- [_,11,15,_]
    pp.val[0] ^= vsetq_lane_u32(0, vextq_u32(pp.val[2], zero, 1), 0); // [_,4,8,_] <- [_,10,14,_]

    vst4q_u32(poly, pp);
}


static inline
void ibc_32_512_x4(uint32_t *poly) {
    uint32x4x4_t pp0 = vld4q_u32(poly);
    uint32x4x4_t pp1 = vld4q_u32(poly+16);
    uint32x4x4_t pp2 = vld4q_u32(poly+32);
    uint32x4x4_t pp3 = vld4q_u32(poly+48);

    uint32x4_t t[16];
    t[0] = vtrn1q_u32( pp0.val[0], pp1.val[0]);
    t[1] = vtrn1q_u32( pp0.val[1], pp1.val[1]);
    t[2] = vtrn1q_u32( pp0.val[2], pp1.val[2]);
    t[3] = vtrn1q_u32( pp0.val[3], pp1.val[3]);
    t[4] = vtrn2q_u32( pp0.val[0], pp1.val[0]);
    t[5] = vtrn2q_u32( pp0.val[1], pp1.val[1]);
    t[6] = vtrn2q_u32( pp0.val[2], pp1.val[2]);
    t[7] = vtrn2q_u32( pp0.val[3], pp1.val[3]);

    t[8] = vtrn1q_u32( pp2.val[0], pp3.val[0]);
    t[9] = vtrn1q_u32( pp2.val[1], pp3.val[1]);
    t[10] = vtrn1q_u32( pp2.val[2], pp3.val[2]);
    t[11] = vtrn1q_u32( pp2.val[3], pp3.val[3]);
    t[12] = vtrn2q_u32( pp2.val[0], pp3.val[0]);
    t[13] = vtrn2q_u32( pp2.val[1], pp3.val[1]);
    t[14] = vtrn2q_u32( pp2.val[2], pp3.val[2]);
    t[15] = vtrn2q_u32( pp2.val[3], pp3.val[3]);

    uint32x4_t q[16];
    q[0] = trn1_u64( t[0], t[8] );
    q[1] = trn1_u64( t[1], t[9] );
    q[2] = trn1_u64( t[2], t[10] );
    q[3] = trn1_u64( t[3], t[11] );
    q[4] = trn1_u64( t[4], t[12] );
    q[5] = trn1_u64( t[5], t[13] );
    q[6] = trn1_u64( t[6], t[14] );
    q[7] = trn1_u64( t[7], t[15] );
    q[8] = trn2_u64( t[0], t[8] );
    q[9] = trn2_u64( t[1], t[9] );
    q[10] = trn2_u64( t[2], t[10] );
    q[11] = trn2_u64( t[3], t[11] );
    q[12] = trn2_u64( t[4], t[12] );
    q[13] = trn2_u64( t[5], t[13] );
    q[14] = trn2_u64( t[6], t[14] );
    q[15] = trn2_u64( t[7], t[15] );

    // poly has 16 terms

    // 4 x div s1 = x^2 - x
    for(int i=2;i<4;i++) q[i-2+1+12] ^= q[i+12];
    for(int i=2;i<4;i++) q[i-2+1+8] ^= q[i+8];
    for(int i=2;i<4;i++) q[i-2+1+4] ^= q[i+4];
    for(int i=2;i<4;i++) q[i-2+1] ^= q[i];

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    for(int i=8;i<16;i++) q[i-8+4] ^= q[i];

    // 2 x div s2 = x^4 - x
    for(int i=4;i<8;i++) q[i-4+1+8] ^= q[i+8];
    for(int i=4;i<8;i++) q[i-4+1] ^= q[i];

    // div s2^2 = ( x^8 - x^2 )
    for(int i=8;i<16;i++) q[i-8+2] ^= q[i];

    uint32x4_t r[16];
    r[0] = trn1_u64( q[0], q[8] );
    r[1] = trn1_u64( q[1], q[9] );
    r[2] = trn1_u64( q[2], q[10] );
    r[3] = trn1_u64( q[3], q[11] );
    r[4] = trn1_u64( q[4], q[12] );
    r[5] = trn1_u64( q[5], q[13] );
    r[6] = trn1_u64( q[6], q[14] );
    r[7] = trn1_u64( q[7], q[15] );
    r[8] = trn2_u64( q[0], q[8] );
    r[9] = trn2_u64( q[1], q[9] );
    r[10] = trn2_u64( q[2], q[10] );
    r[11] = trn2_u64( q[3], q[11] );
    r[12] = trn2_u64( q[4], q[12] );
    r[13] = trn2_u64( q[5], q[13] );
    r[14] = trn2_u64( q[6], q[14] );
    r[15] = trn2_u64( q[7], q[15] );

    pp0.val[0] = vtrn1q_u32( r[0], r[4]);
    pp0.val[1] = vtrn1q_u32( r[1], r[5]);
    pp0.val[2] = vtrn1q_u32( r[2], r[6]);
    pp0.val[3] = vtrn1q_u32( r[3], r[7]);
    pp1.val[0] = vtrn2q_u32( r[0], r[4]);
    pp1.val[1] = vtrn2q_u32( r[1], r[5]);
    pp1.val[2] = vtrn2q_u32( r[2], r[6]);
    pp1.val[3] = vtrn2q_u32( r[3], r[7]);

    pp2.val[0] = vtrn1q_u32( r[8], r[12]);
    pp2.val[1] = vtrn1q_u32( r[9], r[13]);
    pp2.val[2] = vtrn1q_u32( r[10], r[14]);
    pp2.val[3] = vtrn1q_u32( r[11], r[15]);
    pp3.val[0] = vtrn2q_u32( r[8], r[12]);
    pp3.val[1] = vtrn2q_u32( r[9], r[13]);
    pp3.val[2] = vtrn2q_u32( r[10], r[14]);
    pp3.val[3] = vtrn2q_u32( r[11], r[15]);

    vst4q_u32(poly, pp0);
    vst4q_u32(poly+16, pp1);
    vst4q_u32(poly+32, pp2);
    vst4q_u32(poly+48, pp3);
}

static inline void ibc_32_512( uint32_t * poly , unsigned n_512 )
{
  while( n_512 > 3 ) {
    ibc_32_512_x4( poly );
    n_512 -= 4;
    poly += 16*4;
  }
  while( n_512 ) {
    ibc_32_512_x1( poly );
    n_512 --;
    poly += 16;
  }
}


////////////////////////////////////////////////////////////

static inline
void _idiv_2t_poly_u32x4( uint32_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=deg_h;i<deg_h*2;i+=4) {
        uint32x4_t pl = vld1q_u32(poly+i-deg_h+deg_l);
        uint32x4_t ph = vld1q_u32(poly+i);
        pl ^= ph;
        vst1q_u32(poly+i-deg_h+deg_l, pl);
    }
}

// s4 = x^16 - x
static inline
void _idiv_s4_u32( uint32_t * poly ) {
    uint32x4_t rem = vdupq_n_u32(0);
    for(int i=0;i<16;i+=4) {
        uint32x4_t ph = vld1q_u32(poly+i+16);
        uint32x4_t pl = vld1q_u32(poly+i);
        pl ^= vextq_u32(rem, ph, 3);
        rem = ph;
        vst1q_u32(poly+i, pl);
    }
    { // i = 16
        uint32x4_t pl = vld1q_u32(poly+16);
        pl ^= vextq_u32(rem, vdupq_n_u32(0), 3);
        vst1q_u32(poly+16, pl);
    }
}

// s4^2 = x^32 - x^2
static inline
void _idiv_s4sq_u32( uint32_t * poly ) {
    uint32x4_t rem = vdupq_n_u32(0);
    for(int i=0;i<32;i+=4) {
        uint32x4_t ph = vld1q_u32(poly+i+32);
        uint32x4_t pl = vld1q_u32(poly+i);
        pl ^= vextq_u32(rem, ph, 2);
        rem = ph;
        vst1q_u32(poly+i, pl);
    }
    { // i = 32
        uint32x4_t pl = vld1q_u32(poly+32);
        pl ^= vextq_u32(rem, vdupq_n_u32(0), 2);
        vst1q_u32(poly+32, pl);
    }
}


// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static
void irepr_s4_u32( uint32_t * poly , unsigned n_32 )
{
  unsigned log_n = __builtin_ctz( n_32 );
  // no processing log_n < 5, n_32 < 32
  if (log_n<5) return;
  for(unsigned j=0;j<n_32;j+=32) { _idiv_s4_u32( poly+j ); }
  if(n_32>=64) { for(unsigned j=0;j<n_32;j+=64) { _idiv_s4sq_u32( poly+j ); } }

  for(unsigned i=2;i<log_n-4;i++ ){
    unsigned s_h = 1<<(i+4);
    unsigned s_l = 1<<(i);
    unsigned len = 1<<(i+5);
    // div X^{s_h} - X^{s_t}
    for(unsigned j=0;j<n_32;j+=len) { _idiv_2t_poly_u32x4( poly+j , s_h , s_l ); }
  }
}


/////////////////////////////////////////


void bc_32( void * _poly , unsigned n_32 )
{
  uint32_t * poly = _poly; // This is only for address calculation. Neon code will use unalgined load/store.
  if(2>=n_32) return;
  if(4>=n_32) { bc_32_128(poly); return; }
  if(8>=n_32) { bc_32_256(poly); return; }
  if(16>=n_32) { bc_32_512_x1(poly); return; }
  repr_s4_u32( poly , n_32 );
  unsigned n_512 = n_32>>4;
  bc_32_512( poly , n_512 );
  bc_512( poly , n_512 );
}

void ibc_32( void * _poly , unsigned n_32 )
{
  uint32_t * poly = _poly; // This is only for address calculation. Neon code will use unalgined load/store.
  if(2>=n_32) return;
  if(4>=n_32) { ibc_32_128(poly); return; }
  if(8>=n_32) { ibc_32_256(poly); return; }
  if(16>=n_32) { ibc_32_512_x1(poly); return; }

  unsigned n_512 = n_32>>4;
  ibc_32_512( poly , n_512 );
  ibc_512( poly , n_512 );
  irepr_s4_u32( poly , n_32 );
  //irepr_s4_u32( poly , n_32 );
}

