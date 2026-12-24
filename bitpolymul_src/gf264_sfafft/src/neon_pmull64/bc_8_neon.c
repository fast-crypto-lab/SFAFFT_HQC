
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

//////////////  ref code for small cases //////////////////////////////////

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

////////////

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

///////////////////////////////////////////

#include <arm_neon.h>


static inline void bc_8_128_x1( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8(poly);

    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    // __m256i p0_h = _mm256_srli_si256( p0 , 8 ) ^ _mm256_srli_si256( p0 , 14 );
    uint8x16_t p0_shr8 = vextq_u8(p0, vdupq_n_u8(0), 8);
    uint8x16_t p0_shr14 = vextq_u8(p0, vdupq_n_u8(0), 14);
    uint8x16_t p0_h = veorq_u8(p0_shr8, p0_shr14);
    // __m256i p1   = p0 ^ _mm256_slli_si256(p0_h,2);
    uint8x16_t p0_h_shl2 = vextq_u8(vdupq_n_u8(0), p0_h, 16 - 2);
    uint8x16_t p1 = veorq_u8(p0, p0_h_shl2);

    // 2 x div s2 = x^4 - x
    // __m256i p1_h  = _mm256_srli_epi64(p1,32) ^ _mm256_srli_epi64(p1,56);
    uint64x2_t p1_u64 = vreinterpretq_u64_u8(p1);
    uint64x2_t p1_shr32_epi64 = vshrq_n_u64(p1_u64, 32);
    uint64x2_t p1_shr56_epi64 = vshrq_n_u64(p1_u64, 56);
    uint64x2_t p1_h_u64 = veorq_u64(p1_shr32_epi64, p1_shr56_epi64);
    // __m256i p2 = p1 ^ _mm256_slli_epi64(p1_h,8);
    uint64x2_t p1_h_shl8_epi64 = vshlq_n_u64(p1_h_u64, 8);
    uint64x2_t p2_u64 = veorq_u64(p1_u64, p1_h_shl8_epi64);
    uint8x16_t p2 = vreinterpretq_u8_u64(p2_u64);

    // div s1 = x^2 - x , each coef has 4 terms
    // __m256i p2_h = _mm256_srli_si256(p2, 8) ^ _mm256_srli_si256(p2, 12);
    uint8x16_t p2_shr8 = vextq_u8(p2, vdupq_n_u8(0), 8);
    uint8x16_t p2_shr12 = vextq_u8(p2, vdupq_n_u8(0), 12);
    uint8x16_t p2_h = veorq_u8(p2_shr8, p2_shr12);
        
    // __m256i p3 = p2 ^ _mm256_slli_si256(p2_h, 4);
    uint8x16_t p2_h_shl4 = vextq_u8(vdupq_n_u8(0), p2_h, 16 - 4);
    uint8x16_t p3 = veorq_u8(p2, p2_h_shl4);

    // 4 x div s1 = x^2 - x
    // __m256i p3_h = _mm256_srli_epi32(p3, 16) ^ _mm256_srli_epi32(p3, 24);
    uint32x4_t p3_u32 = vreinterpretq_u32_u8(p3);
    uint32x4_t p3_shr16_epi32 = vshrq_n_u32(p3_u32, 16);
    uint32x4_t p3_shr24_epi32 = vshrq_n_u32(p3_u32, 24);
    uint32x4_t p3_h_u32 = veorq_u32(p3_shr16_epi32, p3_shr24_epi32);
    // __m256i p4 = p3 ^ _mm256_slli_epi32(p3_h, 8);
    uint32x4_t p3_h_shl8_epi32 = vshlq_n_u32(p3_h_u32, 8);
    uint32x4_t p4_u32 = veorq_u32(p3_u32, p3_h_shl8_epi32);
    uint8x16_t p4 = vreinterpretq_u8_u32(p4_u32);

    vst1q_u8(poly,p4);
}

static inline void ibc_8_128_x1( uint8_t * poly )
{
    uint8x16_t p4 = vld1q_u8(poly);
    // poly has 16 terms
    // 4 x div s1 = x^2 - x
    // __m256i p4_h = _mm256_srli_epi32(p4,16);
    // __m256i p3 = p4 ^ _mm256_slli_epi32(p4_h,8);
    uint32x4_t p4_u32 = vreinterpretq_u32_u8(p4);
    uint32x4_t p4_h_u32 = vshrq_n_u32(p4_u32, 16);         // srli_epi32(p4, 16)
    uint32x4_t temp_shift = vshlq_n_u32(p4_h_u32, 8);      // slli_epi32(p4_h, 8)
    uint32x4_t p3_u32 = veorq_u32(p4_u32, temp_shift);       // p4 ^ shift
    uint8x16_t p3 = vreinterpretq_u8_u32(p3_u32);
    
    // div s1 = x^2 - x , each coef has 4 terms
    // __m256i p3_h = _mm256_srli_si256(p3,8);
    // __m256i p2 = p3 ^ _mm256_slli_si256(p3_h,4);
    uint8x16_t p3_h = vextq_u8(p3, vdupq_n_u8(0), 8);       // srli_si128(p3, 8)
    uint8x16_t temp_shift_byte = vextq_u8(vdupq_n_u8(0), p3_h, 16 - 4); // slli_si128(p3_h, 4)
    uint8x16_t p2 = veorq_u8(p3, temp_shift_byte);          // p3 ^ shift
    
    // 2 x div s2 = x^4 - x
    // __m256i p2_h  = _mm256_srli_epi64(p2,32);
    // __m256i p1 = p2 ^ _mm256_slli_epi64(p2_h,8);
    uint64x2_t p2_u64 = vreinterpretq_u64_u8(p2);
    uint64x2_t p2_h_u64 = vshrq_n_u64(p2_u64, 32);         // srli_epi64(p2, 32)
    uint64x2_t temp_shift64 = vshlq_n_u64(p2_h_u64, 8);     // slli_epi64(p2_h, 8)
    uint64x2_t p1_u64 = veorq_u64(p2_u64, temp_shift64);     // p2 ^ shift
    uint8x16_t p1 = vreinterpretq_u8_u64(p1_u64);

    // div s2^2 = ( x^8 - x^2 )
    // __m256i p1_h = _mm256_srli_si256( p1 , 8 );
    // __m256i p0   = p1 ^ _mm256_slli_si256(p1_h,2);
    uint8x16_t p1_h = vextq_u8(p1, vdupq_n_u8(0), 8);       // srli_si128(p1, 8)
    uint8x16_t temp_shift_byte2 = vextq_u8(vdupq_n_u8(0), p1_h, 16 - 2); // slli_si128(p1_h, 2)
    uint8x16_t p0 = veorq_u8(p1, temp_shift_byte2);         // p1 ^ shift
    
    vst1q_u8(poly,p0);
}


/////////////////////

static inline uint8x16_t trn1_u16(uint8x16_t a, uint8x16_t b) {
    return vreinterpretq_u8_u16(vtrn1q_u16(vreinterpretq_u16_u8(a),
                                           vreinterpretq_u16_u8(b)));
}
static inline uint8x16_t trn2_u16(uint8x16_t a, uint8x16_t b) {
    return vreinterpretq_u8_u16(vtrn2q_u16(vreinterpretq_u16_u8(a),
                                           vreinterpretq_u16_u8(b)));
}

static inline void bc_8_128_x16_core( uint8x16_t * p )
{
    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    for(int i=15;i>=8;i--) p[i-(8-2)] ^= p[i];

    // 2 x div s2 = x^4 - x
    for(int i=7;i>=4;i--) p[i-(4-1)+8] ^= p[i+8];
    for(int i=7;i>=4;i--) p[i-(4-1)] ^= p[i];

    // div s1 = x^2 - x , each coef has 4 terms
    for(int i=15;i>=8;i--) p[i-(8-4)] ^= p[i];

    // 4 x div s1 = x^2 - x
    p[14] ^= p[15];
    p[10] ^= p[11];
    p[6] ^= p[7];
    p[2] ^= p[3];
    p[13] ^= p[14];
    p[9] ^= p[10];
    p[5] ^= p[6];
    p[1] ^= p[2];
}

static inline void bc_8_128_x16( uint8_t * p_x16 )
{
    uint8x16x4_t in0 = vld4q_u8(p_x16);
    uint8x16x4_t in1 = vld4q_u8(p_x16+4*16);
    uint8x16x4_t in2 = vld4q_u8(p_x16+8*16);
    uint8x16x4_t in3 = vld4q_u8(p_x16+12*16);

    uint8x16_t t[16];
    t[0] = vtrn1q_u8(in0.val[0], in1.val[0]);
    t[1] = vtrn1q_u8(in0.val[1], in1.val[1]);
    t[2] = vtrn1q_u8(in0.val[2], in1.val[2]);
    t[3] = vtrn1q_u8(in0.val[3], in1.val[3]);
    t[4] = vtrn2q_u8(in0.val[0], in1.val[0]);
    t[5] = vtrn2q_u8(in0.val[1], in1.val[1]);
    t[6] = vtrn2q_u8(in0.val[2], in1.val[2]);
    t[7] = vtrn2q_u8(in0.val[3], in1.val[3]);
    t[8] = vtrn1q_u8(in2.val[0], in3.val[0]);
    t[9] = vtrn1q_u8(in2.val[1], in3.val[1]);
    t[10] = vtrn1q_u8(in2.val[2], in3.val[2]);
    t[11] = vtrn1q_u8(in2.val[3], in3.val[3]);
    t[12] = vtrn2q_u8(in2.val[0], in3.val[0]);
    t[13] = vtrn2q_u8(in2.val[1], in3.val[1]);
    t[14] = vtrn2q_u8(in2.val[2], in3.val[2]);
    t[15] = vtrn2q_u8(in2.val[3], in3.val[3]);
    uint8x16_t p[16];
    p[0] = trn1_u16(t[0], t[8]);
    p[1] = trn1_u16(t[1], t[9]);
    p[2] = trn1_u16(t[2], t[10]);
    p[3] = trn1_u16(t[3], t[11]);
    p[4] = trn1_u16(t[4], t[12]);
    p[5] = trn1_u16(t[5], t[13]);
    p[6] = trn1_u16(t[6], t[14]);
    p[7] = trn1_u16(t[7], t[15]);
    p[8] = trn2_u16(t[0], t[8]);
    p[9] = trn2_u16(t[1], t[9]);
    p[10] = trn2_u16(t[2], t[10]);
    p[11] = trn2_u16(t[3], t[11]);
    p[12] = trn2_u16(t[4], t[12]);
    p[13] = trn2_u16(t[5], t[13]);
    p[14] = trn2_u16(t[6], t[14]);
    p[15] = trn2_u16(t[7], t[15]);

    bc_8_128_x16_core(p);
    uint8x16_t r[16];
    r[0] = trn1_u16(p[0], p[8]);
    r[1] = trn1_u16(p[1], p[9]);
    r[2] = trn1_u16(p[2], p[10]);
    r[3] = trn1_u16(p[3], p[11]);
    r[4] = trn1_u16(p[4], p[12]);
    r[5] = trn1_u16(p[5], p[13]);
    r[6] = trn1_u16(p[6], p[14]);
    r[7] = trn1_u16(p[7], p[15]);
    r[8] = trn2_u16(p[0], p[8]);
    r[9] = trn2_u16(p[1], p[9]);
    r[10] = trn2_u16(p[2], p[10]);
    r[11] = trn2_u16(p[3], p[11]);
    r[12] = trn2_u16(p[4], p[12]);
    r[13] = trn2_u16(p[5], p[13]);
    r[14] = trn2_u16(p[6], p[14]);
    r[15] = trn2_u16(p[7], p[15]);
    uint8x16x4_t out0;
    uint8x16x4_t out1;
    uint8x16x4_t out2;
    uint8x16x4_t out3;
    out0.val[0] = vtrn1q_u8(r[0], r[4]);
    out0.val[1] = vtrn1q_u8(r[1], r[5]);
    out0.val[2] = vtrn1q_u8(r[2], r[6]);
    out0.val[3] = vtrn1q_u8(r[3], r[7]);
    vst4q_u8(p_x16, out0);
    out1.val[0] = vtrn2q_u8(r[0], r[4]);
    out1.val[1] = vtrn2q_u8(r[1], r[5]);
    out1.val[2] = vtrn2q_u8(r[2], r[6]);
    out1.val[3] = vtrn2q_u8(r[3], r[7]);
    vst4q_u8(p_x16+4*16, out1);
    out2.val[0] = vtrn1q_u8(r[8], r[12]);
    out2.val[1] = vtrn1q_u8(r[9], r[13]);
    out2.val[2] = vtrn1q_u8(r[10], r[14]);
    out2.val[3] = vtrn1q_u8(r[11], r[15]);
    vst4q_u8(p_x16+8*16, out2);
    out3.val[0] = vtrn2q_u8(r[8], r[12]);
    out3.val[1] = vtrn2q_u8(r[9], r[13]);
    out3.val[2] = vtrn2q_u8(r[10], r[14]);
    out3.val[3] = vtrn2q_u8(r[11], r[15]);
    vst4q_u8(p_x16+12*16, out3);
}


static inline void ibc_8_128_x16_core( uint8x16_t * p )
{
    // poly has 16 terms
    // 4 x div s1 = x^2 - x
    p[13] ^= p[14];
    p[9] ^= p[10];
    p[5] ^= p[6];
    p[1] ^= p[2];
    p[14] ^= p[15];
    p[10] ^= p[11];
    p[6] ^= p[7];
    p[2] ^= p[3];

    // div s1 = x^2 - x , each coef has 4 terms
    for(int i=8;i<16;i++) p[i-(8-4)] ^= p[i];

    // 2 x div s2 = x^4 - x
    for(int i=4;i<8;i++) p[i-(4-1)+8] ^= p[i+8];
    for(int i=4;i<8;i++) p[i-(4-1)] ^= p[i];

    // div s2^2 = ( x^8 - x^2 )
    for(int i=8;i<16;i++) p[i-(8-2)] ^= p[i];
}

static inline void ibc_8_128_x16( uint8_t * p_x16 )
{
    uint8x16x4_t in0 = vld4q_u8(p_x16);
    uint8x16x4_t in1 = vld4q_u8(p_x16+4*16);
    uint8x16x4_t in2 = vld4q_u8(p_x16+8*16);
    uint8x16x4_t in3 = vld4q_u8(p_x16+12*16);

    uint8x16_t t[16];
    t[0] = vtrn1q_u8(in0.val[0], in1.val[0]);
    t[1] = vtrn1q_u8(in0.val[1], in1.val[1]);
    t[2] = vtrn1q_u8(in0.val[2], in1.val[2]);
    t[3] = vtrn1q_u8(in0.val[3], in1.val[3]);
    t[4] = vtrn2q_u8(in0.val[0], in1.val[0]);
    t[5] = vtrn2q_u8(in0.val[1], in1.val[1]);
    t[6] = vtrn2q_u8(in0.val[2], in1.val[2]);
    t[7] = vtrn2q_u8(in0.val[3], in1.val[3]);
    t[8] = vtrn1q_u8(in2.val[0], in3.val[0]);
    t[9] = vtrn1q_u8(in2.val[1], in3.val[1]);
    t[10] = vtrn1q_u8(in2.val[2], in3.val[2]);
    t[11] = vtrn1q_u8(in2.val[3], in3.val[3]);
    t[12] = vtrn2q_u8(in2.val[0], in3.val[0]);
    t[13] = vtrn2q_u8(in2.val[1], in3.val[1]);
    t[14] = vtrn2q_u8(in2.val[2], in3.val[2]);
    t[15] = vtrn2q_u8(in2.val[3], in3.val[3]);
    uint8x16_t p[16];
    p[0] = trn1_u16(t[0], t[8]);
    p[1] = trn1_u16(t[1], t[9]);
    p[2] = trn1_u16(t[2], t[10]);
    p[3] = trn1_u16(t[3], t[11]);
    p[4] = trn1_u16(t[4], t[12]);
    p[5] = trn1_u16(t[5], t[13]);
    p[6] = trn1_u16(t[6], t[14]);
    p[7] = trn1_u16(t[7], t[15]);
    p[8] = trn2_u16(t[0], t[8]);
    p[9] = trn2_u16(t[1], t[9]);
    p[10] = trn2_u16(t[2], t[10]);
    p[11] = trn2_u16(t[3], t[11]);
    p[12] = trn2_u16(t[4], t[12]);
    p[13] = trn2_u16(t[5], t[13]);
    p[14] = trn2_u16(t[6], t[14]);
    p[15] = trn2_u16(t[7], t[15]);

    ibc_8_128_x16_core(p);
    uint8x16_t r[16];
    r[0] = trn1_u16(p[0], p[8]);
    r[1] = trn1_u16(p[1], p[9]);
    r[2] = trn1_u16(p[2], p[10]);
    r[3] = trn1_u16(p[3], p[11]);
    r[4] = trn1_u16(p[4], p[12]);
    r[5] = trn1_u16(p[5], p[13]);
    r[6] = trn1_u16(p[6], p[14]);
    r[7] = trn1_u16(p[7], p[15]);
    r[8] = trn2_u16(p[0], p[8]);
    r[9] = trn2_u16(p[1], p[9]);
    r[10] = trn2_u16(p[2], p[10]);
    r[11] = trn2_u16(p[3], p[11]);
    r[12] = trn2_u16(p[4], p[12]);
    r[13] = trn2_u16(p[5], p[13]);
    r[14] = trn2_u16(p[6], p[14]);
    r[15] = trn2_u16(p[7], p[15]);
    uint8x16x4_t out0;
    uint8x16x4_t out1;
    uint8x16x4_t out2;
    uint8x16x4_t out3;
    out0.val[0] = vtrn1q_u8(r[0], r[4]);
    out0.val[1] = vtrn1q_u8(r[1], r[5]);
    out0.val[2] = vtrn1q_u8(r[2], r[6]);
    out0.val[3] = vtrn1q_u8(r[3], r[7]);
    vst4q_u8(p_x16, out0);
    out1.val[0] = vtrn2q_u8(r[0], r[4]);
    out1.val[1] = vtrn2q_u8(r[1], r[5]);
    out1.val[2] = vtrn2q_u8(r[2], r[6]);
    out1.val[3] = vtrn2q_u8(r[3], r[7]);
    vst4q_u8(p_x16+4*16, out1);
    out2.val[0] = vtrn1q_u8(r[8], r[12]);
    out2.val[1] = vtrn1q_u8(r[9], r[13]);
    out2.val[2] = vtrn1q_u8(r[10], r[14]);
    out2.val[3] = vtrn1q_u8(r[11], r[15]);
    vst4q_u8(p_x16+8*16, out2);
    out3.val[0] = vtrn2q_u8(r[8], r[12]);
    out3.val[1] = vtrn2q_u8(r[9], r[13]);
    out3.val[2] = vtrn2q_u8(r[10], r[14]);
    out3.val[3] = vtrn2q_u8(r[11], r[15]);
    vst4q_u8(p_x16+12*16, out3);
}


static inline void bc_8_128( uint8_t * poly , unsigned n_128 )
{
  while( n_128 > 15 ) {
    bc_8_128_x16( poly );
    n_128 -= 16;
    poly += 16*16;
  }
  while( n_128 ) {
    bc_8_128_x1( poly );
    n_128 --;
    poly += 16;
  }
}

static inline void ibc_8_128( uint8_t * poly , unsigned n_128 )
{
  while( n_128 > 15 ) {
    ibc_8_128_x16( poly );
    n_128 -= 16;
    poly += 16*16;
  }
  while( n_128 ) {
    ibc_8_128_x1( poly );
    n_128 --;
    poly += 16;
  }
}

//////////////////////

static inline
void div_blk_128( uint8_t *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=polylen-1;i>=si_h;i--) {
      uint8x16_t d = vld1q_u8(poly+(i-deg_diff)*16);
      uint8x16_t p = vld1q_u8(poly+i*16);
      d ^= p;
      vst1q_u8( poly+(i-deg_diff)*16 , d );
      //poly[i-deg_diff] ^= poly[i];
  }
}

static inline
void idiv_blk_128( uint8_t *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=si_h;i<polylen;i++) {
      uint8x16_t d = vld1q_u8(poly+(i-deg_diff)*16);
      uint8x16_t p = vld1q_u8(poly+i*16);
      d ^= p;
      vst1q_u8( poly+(i-deg_diff)*16 , d );
      //poly[i-deg_diff] ^= poly[i];
  }
}

// s4 = x^16-x
static inline void div_s4_byte( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8((uint8_t const*)poly);
    uint8x16_t p1 = vld1q_u8((uint8_t const*)(poly + 16));

    // __m128i r1 = p1 ^ _mm_srli_si128(p1, 15);
    uint8x16_t p1_shr15 = vextq_u8(p1, vdupq_n_u8(0), 15);
    uint8x16_t r1 = veorq_u8(p1, p1_shr15);
    // __m128i r0 = p0 ^ _mm_slli_si128(r1, 1);
    uint8x16_t r1_shl1 = vextq_u8(vdupq_n_u8(0), r1, 16 - 1);
    uint8x16_t r0 = veorq_u8(p0, r1_shl1);

    vst1q_u8((uint8_t*)poly, r0);
    vst1q_u8((uint8_t*)(poly + 16), r1);
}

static inline void idiv_s4_byte( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8((uint8_t const*)poly);
    uint8x16_t p1 = vld1q_u8((uint8_t const*)(poly + 16));

    // __m128i r0 = p0 ^ _mm_slli_si128(p1, 1);
    uint8x16_t p1_shl1 = vextq_u8(vdupq_n_u8(0), p1, 16 - 1);
    uint8x16_t r0 = veorq_u8(p0, p1_shl1);
    // __m128i r1 = p1 ^ _mm_srli_si128(p1, 15);
    uint8x16_t p1_shr15 = vextq_u8(p1, vdupq_n_u8(0), 15);
    uint8x16_t r1 = veorq_u8(p1, p1_shr15);

    vst1q_u8((uint8_t*)poly, r0);
    vst1q_u8((uint8_t*)(poly + 16), r1);
}

// s4sq = x^32-x2
static inline void div_s4sq_byte( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8((uint8_t const*)poly);
    uint8x16_t p1 = vld1q_u8((uint8_t const*)(poly + 16));
    uint8x16_t p2 = vld1q_u8((uint8_t const*)(poly + 32));
    uint8x16_t p3 = vld1q_u8((uint8_t const*)(poly + 48));
    
    // __m128i r2 = p2 ^ _mm_srli_si128(p3, 14);
    uint8x16_t p3_shr14 = vextq_u8(p3, vdupq_n_u8(0), 14);
    uint8x16_t r2 = veorq_u8(p2, p3_shr14);
    
    // __m128i r1 = p1 ^ _mm_alignr_epi8(p3, r2, 14);
    uint8x16_t aligned_p3_r2 = vextq_u8(r2, p3, 14);
    uint8x16_t r1 = veorq_u8(p1, aligned_p3_r2);
    
    // __m128i r0 = p0 ^ _mm_slli_si128(r2, 2);
    uint8x16_t r2_shl2 = vextq_u8(vdupq_n_u8(0), r2, 16 - 2);
    uint8x16_t r0 = veorq_u8(p0, r2_shl2);
    
    vst1q_u8((uint8_t*)poly, r0);
    vst1q_u8((uint8_t*)(poly + 16), r1);
    vst1q_u8((uint8_t*)(poly + 32), r2);
}

// s4sq = x^32-x2
static inline void idiv_s4sq_byte( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8((uint8_t const*)poly);
    uint8x16_t p1 = vld1q_u8((uint8_t const*)(poly + 16));
    uint8x16_t p2 = vld1q_u8((uint8_t const*)(poly + 32));
    uint8x16_t p3 = vld1q_u8((uint8_t const*)(poly + 48));

    // __m128i r0 = p0 ^ _mm_slli_si128(p2, 2);
    uint8x16_t p2_shl2 = vextq_u8(vdupq_n_u8(0), p2, 16 - 2);
    uint8x16_t r0 = veorq_u8(p0, p2_shl2);
    // __m128i r1 = p1 ^ _mm_alignr_epi8(p3, p2, 14);
    uint8x16_t aligned_p3_p2 = vextq_u8(p2, p3, 14);
    uint8x16_t r1 = veorq_u8(p1, aligned_p3_p2);
    // __m128i r2 = p2 ^ _mm_srli_si128(p3, 14);
    uint8x16_t p3_shr14 = vextq_u8(p3, vdupq_n_u8(0), 14); // p3 shift right 14 bytes
    uint8x16_t r2 = veorq_u8(p2, p3_shr14);

    vst1q_u8((uint8_t*)poly, r0);
    vst1q_u8((uint8_t*)(poly + 16), r1);
    vst1q_u8((uint8_t*)(poly + 32), r2);
}

// s4tr = x^64-x4
static inline void div_s4tr_byte( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8((uint8_t const*)poly);
    uint8x16_t p1 = vld1q_u8((uint8_t const*)(poly + 16));
    uint8x16_t p2 = vld1q_u8((uint8_t const*)(poly + 32));
    uint8x16_t p3 = vld1q_u8((uint8_t const*)(poly + 48));
    uint8x16_t p4 = vld1q_u8((uint8_t const*)(poly + 64));
    uint8x16_t p5 = vld1q_u8((uint8_t const*)(poly + 80));
    uint8x16_t p6 = vld1q_u8((uint8_t const*)(poly + 96));
    uint8x16_t p7 = vld1q_u8((uint8_t const*)(poly + 112));

    uint8x16_t r4 = p4 ^ vextq_u8(p7, vdupq_n_u8(0), 12); // p7 shift right 12 bytes
    uint8x16_t r3 = p3 ^ vextq_u8(p6, p7, 12);
    uint8x16_t r2 = p2 ^ vextq_u8(p5, p6, 12);
    uint8x16_t r1 = p1 ^ vextq_u8(r4, p5, 12);
    uint8x16_t r0 = p0 ^ vextq_u8(vdupq_n_u8(0), r4, 12);

    vst1q_u8((uint8_t*)poly, r0);
    vst1q_u8((uint8_t*)(poly + 16), r1);
    vst1q_u8((uint8_t*)(poly + 32), r2);
    vst1q_u8((uint8_t*)(poly + 48), r3);
    vst1q_u8((uint8_t*)(poly + 64), r4);
}

// s4tr = x^64-x4
static inline void idiv_s4tr_byte( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8((uint8_t const*)poly);
    uint8x16_t p1 = vld1q_u8((uint8_t const*)(poly + 16));
    uint8x16_t p2 = vld1q_u8((uint8_t const*)(poly + 32));
    uint8x16_t p3 = vld1q_u8((uint8_t const*)(poly + 48));
    uint8x16_t p4 = vld1q_u8((uint8_t const*)(poly + 64));
    uint8x16_t p5 = vld1q_u8((uint8_t const*)(poly + 80));
    uint8x16_t p6 = vld1q_u8((uint8_t const*)(poly + 96));
    uint8x16_t p7 = vld1q_u8((uint8_t const*)(poly + 112));

    uint8x16_t r0 = p0 ^ vextq_u8(vdupq_n_u8(0), p4, 12);
    uint8x16_t r1 = p1 ^ vextq_u8(p4, p5, 12);
    uint8x16_t r2 = p2 ^ vextq_u8(p5, p6, 12);
    uint8x16_t r3 = p3 ^ vextq_u8(p6, p7, 12);
    uint8x16_t r4 = p4 ^ vextq_u8(p7, vdupq_n_u8(0), 12);

    vst1q_u8((uint8_t*)poly, r0);
    vst1q_u8((uint8_t*)(poly + 16), r1);
    vst1q_u8((uint8_t*)(poly + 32), r2);
    vst1q_u8((uint8_t*)(poly + 48), r3);
    vst1q_u8((uint8_t*)(poly + 64), r4);
}

// s4qu = x^128-x8
static inline void div_s4qu_byte( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8((uint8_t const*)poly);
    uint8x16_t p1 = vld1q_u8((uint8_t const*)(poly + 16));
    uint8x16_t p2 = vld1q_u8((uint8_t const*)(poly + 32));
    uint8x16_t p3 = vld1q_u8((uint8_t const*)(poly + 48));
    uint8x16_t p4 = vld1q_u8((uint8_t const*)(poly + 64));
    uint8x16_t p5 = vld1q_u8((uint8_t const*)(poly + 80));
    uint8x16_t p6 = vld1q_u8((uint8_t const*)(poly + 96));
    uint8x16_t p7 = vld1q_u8((uint8_t const*)(poly + 112));
    uint8x16_t p8 = vld1q_u8((uint8_t const*)(poly + 128));
    uint8x16_t p9 = vld1q_u8((uint8_t const*)(poly + 144));
    uint8x16_t p10 = vld1q_u8((uint8_t const*)(poly + 160));
    uint8x16_t p11 = vld1q_u8((uint8_t const*)(poly + 176));
    uint8x16_t p12 = vld1q_u8((uint8_t const*)(poly + 192));
    uint8x16_t p13 = vld1q_u8((uint8_t const*)(poly + 208));
    uint8x16_t p14 = vld1q_u8((uint8_t const*)(poly + 224));
    uint8x16_t p15 = vld1q_u8((uint8_t const*)(poly + 240));

    uint8x16_t r8 = p8 ^ vextq_u8(p15, vdupq_n_u8(0), 8);
    uint8x16_t r7 = p7 ^ vextq_u8(p14, p15, 8);
    uint8x16_t r6 = p6 ^ vextq_u8(p13, p14, 8);
    uint8x16_t r5 = p5 ^ vextq_u8(p12, p13, 8);
    uint8x16_t r4 = p4 ^ vextq_u8(p11, p12, 8);
    uint8x16_t r3 = p3 ^ vextq_u8(p10, p11, 8);
    uint8x16_t r2 = p2 ^ vextq_u8(p9, p10, 8);
    uint8x16_t r1 = p1 ^ vextq_u8(r8, p9, 8);
    uint8x16_t r0 = p0 ^ vextq_u8(vdupq_n_u8(0), r8, 8);

    vst1q_u8((uint8_t*)poly, r0);
    vst1q_u8((uint8_t*)(poly + 16), r1);
    vst1q_u8((uint8_t*)(poly + 32), r2);
    vst1q_u8((uint8_t*)(poly + 48), r3);
    vst1q_u8((uint8_t*)(poly + 64), r4);
    vst1q_u8((uint8_t*)(poly + 80), r5);
    vst1q_u8((uint8_t*)(poly + 96), r6);
    vst1q_u8((uint8_t*)(poly + 112), r7);
    vst1q_u8((uint8_t*)(poly + 128), r8);
}

// s4qu = x^128-x8
static inline void idiv_s4qu_byte( uint8_t * poly )
{
    uint8x16_t p0 = vld1q_u8((uint8_t const*)poly);
    uint8x16_t p1 = vld1q_u8((uint8_t const*)(poly + 16));
    uint8x16_t p2 = vld1q_u8((uint8_t const*)(poly + 32));
    uint8x16_t p3 = vld1q_u8((uint8_t const*)(poly + 48));
    uint8x16_t p4 = vld1q_u8((uint8_t const*)(poly + 64));
    uint8x16_t p5 = vld1q_u8((uint8_t const*)(poly + 80));
    uint8x16_t p6 = vld1q_u8((uint8_t const*)(poly + 96));
    uint8x16_t p7 = vld1q_u8((uint8_t const*)(poly + 112));
    uint8x16_t p8 = vld1q_u8((uint8_t const*)(poly + 128));
    uint8x16_t p9 = vld1q_u8((uint8_t const*)(poly + 144));
    uint8x16_t p10 = vld1q_u8((uint8_t const*)(poly + 160));
    uint8x16_t p11 = vld1q_u8((uint8_t const*)(poly + 176));
    uint8x16_t p12 = vld1q_u8((uint8_t const*)(poly + 192));
    uint8x16_t p13 = vld1q_u8((uint8_t const*)(poly + 208));
    uint8x16_t p14 = vld1q_u8((uint8_t const*)(poly + 224));
    uint8x16_t p15 = vld1q_u8((uint8_t const*)(poly + 240));

    uint8x16_t r0 = p0 ^ vextq_u8(vdupq_n_u8(0), p8, 8);
    uint8x16_t r1 = p1 ^ vextq_u8(p8, p9, 8);
    uint8x16_t r2 = p2 ^ vextq_u8(p9, p10, 8);
    uint8x16_t r3 = p3 ^ vextq_u8(p10, p11, 8);
    uint8x16_t r4 = p4 ^ vextq_u8(p11, p12, 8);
    uint8x16_t r5 = p5 ^ vextq_u8(p12, p13, 8);
    uint8x16_t r6 = p6 ^ vextq_u8(p13, p14, 8);
    uint8x16_t r7 = p7 ^ vextq_u8(p14, p15, 8);
    uint8x16_t r8 = p8 ^ vextq_u8(p15, vdupq_n_u8(0), 8);

    vst1q_u8((uint8_t*)poly, r0);
    vst1q_u8((uint8_t*)(poly + 16), r1);
    vst1q_u8((uint8_t*)(poly + 32), r2);
    vst1q_u8((uint8_t*)(poly + 48), r3);
    vst1q_u8((uint8_t*)(poly + 64), r4);
    vst1q_u8((uint8_t*)(poly + 80), r5);
    vst1q_u8((uint8_t*)(poly + 96), r6);
    vst1q_u8((uint8_t*)(poly + 112), r7);
    vst1q_u8((uint8_t*)(poly + 128), r8);
}


// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static inline void repr_s4( uint8_t * poly , unsigned n_8 )
{
  int log_n = __builtin_ctz( n_8 );
  // no processing log_n <= 5, n_8 <= 32
  int i = log_n-4-1;
  for(;i>=4;i-- ){
    unsigned s_h_128 = 1<<(i+4-4);
    unsigned s_l_128 = 1<<(i-4);
    unsigned len_128 = 1<<(i+5-4);
    unsigned len = 1<<(i+5);
    // div X^{s_h=16*s_l} - X^{s_l}
    for(unsigned j=0;j<n_8;j+=len) { div_blk_128( poly+j , s_h_128 , s_l_128 , len_128 ); }
  }
  if (i>=3) { for(unsigned j=0;j<n_8;j+=256) { div_s4qu_byte( poly+j); } }
  if (i>=2) { for(unsigned j=0;j<n_8;j+=128) { div_s4tr_byte( poly+j); } }
  if (i>=1) { for(unsigned j=0;j<n_8;j+=64) { div_s4sq_byte( poly+j); } }
  for(unsigned j=0;j<n_8;j+=32) { div_s4_byte( poly+j); }
}

static inline void irepr_s4( uint8_t * poly , unsigned n_8 )
{
  int log_n = __builtin_ctz( n_8 );
  // no processing log_n <= 5, n_8 <= 32
  for(unsigned j=0;j<n_8;j+=32) { idiv_s4_byte( poly+j); }
  if (log_n>5) { for(unsigned j=0;j<n_8;j+=64) { idiv_s4sq_byte( poly+j); } }
  if (log_n>6) { for(unsigned j=0;j<n_8;j+=128) { idiv_s4tr_byte( poly+j); } }
  if (log_n>7) { for(unsigned j=0;j<n_8;j+=256) { idiv_s4qu_byte( poly+j); } }
  for(int i=4;i<log_n-4;i++) {
    unsigned s_h_128 = 1<<(i+4-4);
    unsigned s_l_128 = 1<<(i-4);
    unsigned len_128 = 1<<(i+5-4);
    unsigned len = 1<<(i+5);
    // div X^{s_h=16*s_l} - X^{s_l}
    for(unsigned j=0;j<n_8;j+=len) { idiv_blk_128( poly+j , s_h_128 , s_l_128 , len_128 ); }
  }
}


void bc_8( uint8_t * poly , unsigned n_8 )
{
  if(8>=n_8) { cvt( poly , n_8 , 0 , __builtin_ctz(n_8) ); return; }
  if(16>=n_8) { bc_8_128_x1( poly ); return; }

  unsigned n_128 = n_8>>4;
  repr_s4( poly , n_8 );
  bc_8_128( poly , n_128 );
  bc_128( poly , n_128 );
}

////////


void ibc_8( uint8_t * poly , unsigned n_8 )
{
  //icvt( poly , n_8 , 0 , __builtin_ctz(n_8) ); return;
  if(8>=n_8) { icvt( poly , n_8 , 0 , __builtin_ctz(n_8) ); return; }
  if(16>=n_8) { ibc_8_128_x1( poly ); return; }

  unsigned n_128 = n_8>>4;
  ibc_128( poly , n_128 );
  ibc_8_128( poly , n_128 );
  irepr_s4( poly , n_8 );
}


