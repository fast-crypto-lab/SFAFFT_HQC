
#include "bc_8.h"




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

#include <emmintrin.h>
#include <immintrin.h>


static inline void bc_8_128_x1( uint8_t * poly )
{
    __m128i p0 = _mm_loadu_si128((__m128i*)poly);
    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    __m128i p0_h = _mm_srli_si128( p0 , 8 ) ^ _mm_srli_si128( p0 , 14 );
    __m128i p1   = p0 ^ _mm_slli_si128(p0_h,2);
    // 2 x div s2 = x^4 - x
    __m128i p1_h  = _mm_srli_epi64(p1,32) ^ _mm_srli_epi64(p1,56);
    __m128i p2 = p1 ^ _mm_slli_epi64(p1_h,8);
    // div s1 = x^2 - x , each coef has 4 terms
    __m128i p2_h = _mm_srli_si128(p2,8) ^ _mm_srli_si128(p2,12);
    __m128i p3 = p2 ^ _mm_slli_si128(p2_h,4);
    // 4 x div s1 = x^2 - x
    __m128i p3_h = _mm_srli_epi32(p3,16) ^ _mm_srli_epi32(p3,24);
    __m128i p4 = p3 ^ _mm_slli_epi32(p3_h,8);
    _mm_storeu_si128((__m128i*)poly,p4);
}


static inline void bc_8_128_x2( uint8_t * poly )
{
    __m256i p0 = _mm256_loadu_si256((__m256i*)poly);
    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    __m256i p0_h = _mm256_srli_si256( p0 , 8 ) ^ _mm256_srli_si256( p0 , 14 );
    __m256i p1   = p0 ^ _mm256_slli_si256(p0_h,2);
    // 2 x div s2 = x^4 - x
    __m256i p1_h  = _mm256_srli_epi64(p1,32) ^ _mm256_srli_epi64(p1,56);
    __m256i p2 = p1 ^ _mm256_slli_epi64(p1_h,8);
    // div s1 = x^2 - x , each coef has 4 terms
    __m256i p2_h = _mm256_srli_si256(p2,8) ^ _mm256_srli_si256(p2,12);
    __m256i p3 = p2 ^ _mm256_slli_si256(p2_h,4);
    // 4 x div s1 = x^2 - x
    __m256i p3_h = _mm256_srli_epi32(p3,16) ^ _mm256_srli_epi32(p3,24);
    __m256i p4 = p3 ^ _mm256_slli_epi32(p3_h,8);
    _mm256_storeu_si256((__m256i*)poly,p4);
}


static inline
void transpose_16x16_avx2(uint8_t* out, const uint8_t* in) {
    __m256i r[8], t[8];

    // ── Load ──────────────────────────────────────────────────────────────
    // r[i] lo lane = row i,    r[i] hi lane = row i+8    (i = 0..7)
    for (int i = 0; i < 8; ++i)
        r[i] = _mm256_set_m128i(
                   _mm_loadu_si128((const __m128i*)(in + (i+8) * 16)),  // hi
                   _mm_loadu_si128((const __m128i*)(in + (i  ) * 16))); // lo

    // ── Phase 1: byte interleave ───────────────────────────────────────────
    t[0] = _mm256_unpacklo_epi8(r[0], r[1]);
    t[1] = _mm256_unpackhi_epi8(r[0], r[1]);
    t[2] = _mm256_unpacklo_epi8(r[2], r[3]);
    t[3] = _mm256_unpackhi_epi8(r[2], r[3]);
    t[4] = _mm256_unpacklo_epi8(r[4], r[5]);
    t[5] = _mm256_unpackhi_epi8(r[4], r[5]);
    t[6] = _mm256_unpacklo_epi8(r[6], r[7]);
    t[7] = _mm256_unpackhi_epi8(r[6], r[7]);

    // ── Phase 2: 16-bit interleave ─────────────────────────────────────────
    r[0] = _mm256_unpacklo_epi16(t[0], t[2]);
    r[1] = _mm256_unpackhi_epi16(t[0], t[2]);
    r[2] = _mm256_unpacklo_epi16(t[1], t[3]);
    r[3] = _mm256_unpackhi_epi16(t[1], t[3]);
    r[4] = _mm256_unpacklo_epi16(t[4], t[6]);
    r[5] = _mm256_unpackhi_epi16(t[4], t[6]);
    r[6] = _mm256_unpacklo_epi16(t[5], t[7]);
    r[7] = _mm256_unpackhi_epi16(t[5], t[7]);

    // ── Phase 3: 32-bit interleave ─────────────────────────────────────────
    t[0] = _mm256_unpacklo_epi32(r[0], r[4]);
    t[1] = _mm256_unpackhi_epi32(r[0], r[4]);
    t[2] = _mm256_unpacklo_epi32(r[1], r[5]);
    t[3] = _mm256_unpackhi_epi32(r[1], r[5]);
    t[4] = _mm256_unpacklo_epi32(r[2], r[6]);
    t[5] = _mm256_unpackhi_epi32(r[2], r[6]);
    t[6] = _mm256_unpacklo_epi32(r[3], r[7]);
    t[7] = _mm256_unpackhi_epi32(r[3], r[7]);

    // ── Phase 4: cross-lane shuffle to assemble complete output rows ───────
    // permute4x64 imm=0xD8 = 0b_11_01_10_00 → slot order [0,2,1,3]
    // lo128 becomes output row (2i), hi128 becomes output row (2i+1).
    for (int i = 0; i < 8; ++i)
        t[i] = _mm256_permute4x64_epi64(t[i], 0xD8);

    // ── Store: each 256-bit store writes two consecutive output rows ────────
    for (int i = 0; i < 8; ++i)
        _mm256_storeu_si256((__m256i*)(out + i * 32), t[i]);
}


static inline void bc_8_128_x16( uint8_t * poly )
{
    __m256i vv[8];
    transpose_16x16_avx2( (uint8_t*)vv , poly );

    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    vv[4] ^= vv[7];
    vv[3] ^= vv[6];
    vv[2] ^= vv[5];
    vv[1] ^= vv[4];
    // 2 x div s2 = x^4 - x
    vv[2] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[3], 1));
    vv[6] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[7], 1));
    vv[1] ^= _mm256_permute2x128_si256(vv[2], vv[3], 0x21);
    vv[5] ^= _mm256_permute2x128_si256(vv[6], vv[7], 0x21);
    vv[0] ^= _mm256_permute2x128_si256(vv[2], vv[2], 0x08);
    vv[4] ^= _mm256_permute2x128_si256(vv[6], vv[6], 0x08);
    // div s1 = x^2 - x , each coef has 4 terms
    vv[5] ^= vv[7];
    vv[4] ^= vv[6];
    vv[3] ^= vv[5];
    vv[2] ^= vv[4];
    // 4 x div s1 = x^2 - x
    vv[1] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[1], 1));
    vv[3] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[3], 1));
    vv[5] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[5], 1));
    vv[7] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[7], 1));
    vv[0] ^= _mm256_permute2x128_si256(vv[1], vv[1], 0x08);
    vv[2] ^= _mm256_permute2x128_si256(vv[3], vv[3], 0x08);
    vv[4] ^= _mm256_permute2x128_si256(vv[5], vv[5], 0x08);
    vv[6] ^= _mm256_permute2x128_si256(vv[7], vv[7], 0x08);

    transpose_16x16_avx2( poly, (uint8_t*)vv );
}



static inline void bc_8_128( uint8_t * poly , unsigned n_128 )
{
  while( n_128 > 15 ){
    bc_8_128_x16(poly);
    n_128 -= 16;
    poly += 16*16;
  }
  while( n_128 > 1 ){
    bc_8_128_x2(poly);
    n_128 -= 2;
    poly += 16*2;
  }
  if( n_128 ){
    bc_8_128_x1(poly);
  }
}

static inline void ibc_8_128_x1( uint8_t * poly )
{
    __m128i p4 = _mm_loadu_si128((__m128i*)poly);
    // poly has 16 terms
    // 4 x div s1 = x^2 - x
    __m128i p4_h = _mm_srli_epi32(p4,16);
    __m128i p3 = p4 ^ _mm_slli_epi32(p4_h,8);
    // div s1 = x^2 - x , each coef has 4 terms
    __m128i p3_h = _mm_srli_si128(p3,8);
    __m128i p2 = p3 ^ _mm_slli_si128(p3_h,4);
    // 2 x div s2 = x^4 - x
    __m128i p2_h  = _mm_srli_epi64(p2,32);
    __m128i p1 = p2 ^ _mm_slli_epi64(p2_h,8);
    // div s2^2 = ( x^8 - x^2 )
    __m128i p1_h = _mm_srli_si128( p1 , 8 );
    __m128i p0   = p1 ^ _mm_slli_si128(p1_h,2);
    _mm_storeu_si128((__m128i*)poly,p0);
}


static inline void ibc_8_128_x2( uint8_t * poly )
{
    __m256i p4 = _mm256_loadu_si256((__m256i*)poly);
    // poly has 16 terms
    // 4 x div s1 = x^2 - x
    __m256i p4_h = _mm256_srli_epi32(p4,16);
    __m256i p3 = p4 ^ _mm256_slli_epi32(p4_h,8);
    // div s1 = x^2 - x , each coef has 4 terms
    __m256i p3_h = _mm256_srli_si256(p3,8);
    __m256i p2 = p3 ^ _mm256_slli_si256(p3_h,4);
    // 2 x div s2 = x^4 - x
    __m256i p2_h  = _mm256_srli_epi64(p2,32);
    __m256i p1 = p2 ^ _mm256_slli_epi64(p2_h,8);
    // div s2^2 = ( x^8 - x^2 )
    __m256i p1_h = _mm256_srli_si256( p1 , 8 );
    __m256i p0   = p1 ^ _mm256_slli_si256(p1_h,2);
    _mm256_storeu_si256((__m256i*)poly,p0);
}

static inline void ibc_8_128_x16( uint8_t * poly )
{
    __m256i vv[8];
    transpose_16x16_avx2( (uint8_t*)vv , poly );

    // poly has 16 terms
    // 4 x div s1 = x^2 - x
    vv[0] ^= _mm256_permute2x128_si256(vv[1], vv[1], 0x08);
    vv[2] ^= _mm256_permute2x128_si256(vv[3], vv[3], 0x08);
    vv[4] ^= _mm256_permute2x128_si256(vv[5], vv[5], 0x08);
    vv[6] ^= _mm256_permute2x128_si256(vv[7], vv[7], 0x08);
    vv[1] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[1], 1));
    vv[3] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[3], 1));
    vv[5] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[5], 1));
    vv[7] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[7], 1));

    // div s1 = x^2 - x , each coef has 4 terms
    vv[3] ^= vv[5];
    vv[2] ^= vv[4];
    vv[5] ^= vv[7];
    vv[4] ^= vv[6];

    // 2 x div s2 = x^4 - x
    vv[0] ^= _mm256_permute2x128_si256(vv[2], vv[2], 0x08);
    vv[4] ^= _mm256_permute2x128_si256(vv[6], vv[6], 0x08);
    vv[1] ^= _mm256_permute2x128_si256(vv[2], vv[3], 0x21);
    vv[5] ^= _mm256_permute2x128_si256(vv[6], vv[7], 0x21);
    vv[2] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[3], 1));
    vv[6] ^= _mm256_zextsi128_si256(_mm256_extracti128_si256(vv[7], 1));

    // div s2^2 = ( x^8 - x^2 )
    vv[1] ^= vv[4];
    vv[2] ^= vv[5];
    vv[3] ^= vv[6];
    vv[4] ^= vv[7];

    transpose_16x16_avx2( poly, (uint8_t*)vv );
}

static inline void ibc_8_128( uint8_t * poly , unsigned n_128 )
{
  while( n_128 > 15 ){
    ibc_8_128_x16(poly);
    n_128 -= 16;
    poly += 16*16;
  }
  while( n_128 > 1 ){
    ibc_8_128_x2(poly);
    n_128 -= 2;
    poly += 32;
  }
  if( n_128 ){
    ibc_8_128_x1(poly);
  }
}

//////////////////////////////////////////////////////////////////

static inline
void div_blk_256( __m256i *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=polylen-1;i>=si_h;i--) {
      __m256i d = _mm256_loadu_si256(poly+i-deg_diff);
      __m256i p = _mm256_loadu_si256(poly+i);
      _mm256_storeu_si256( poly+(i-deg_diff) , d^p );
      //poly[i-deg_diff] ^= poly[i];
  }
}

static inline
void idiv_blk_256( __m256i *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=si_h;i<polylen;i++) {
      __m256i d = _mm256_loadu_si256(poly+i-deg_diff);
      __m256i p = _mm256_loadu_si256(poly+i);
      _mm256_storeu_si256( poly+(i-deg_diff) , d^p );
      //poly[i-deg_diff] ^= poly[i];
  }
}

// s4 = x^16-x
static inline void div_s4_byte( uint8_t * poly )
{
    __m128i p0 = _mm_loadu_si128((__m128i*)(poly));
    __m128i p1 = _mm_loadu_si128((__m128i*)(poly+16));

    __m128i r1 = p1 ^ _mm_srli_si128(p1,15);
    __m128i r0 = p0 ^ _mm_slli_si128(r1,1);

    _mm_storeu_si128((__m128i*)(poly),r0);
    _mm_storeu_si128((__m128i*)(poly+16),r1);
}

static inline void idiv_s4_byte( uint8_t * poly )
{
    __m128i p0 = _mm_loadu_si128((__m128i*)(poly));
    __m128i p1 = _mm_loadu_si128((__m128i*)(poly+16));

    __m128i r0 = p0 ^ _mm_slli_si128(p1,1);
    __m128i r1 = p1 ^ _mm_srli_si128(p1,15);

    _mm_storeu_si128((__m128i*)(poly),r0);
    _mm_storeu_si128((__m128i*)(poly+16),r1);
}

// s4sq = x^32-x2
static inline void div_s4sq_byte( uint8_t * poly )
{
    __m128i p0 = _mm_loadu_si128((__m128i*)(poly));
    __m128i p1 = _mm_loadu_si128((__m128i*)(poly+16));
    __m128i p2 = _mm_loadu_si128((__m128i*)(poly+32));
    __m128i p3 = _mm_loadu_si128((__m128i*)(poly+48));

    __m128i r2 = p2 ^ _mm_srli_si128(p3,14);
    __m128i r1 = p1 ^ _mm_alignr_epi8(p3,r2,14);
    __m128i r0 = p0 ^ _mm_slli_si128(r2,2);

    _mm_storeu_si128((__m128i*)(poly),r0);
    _mm_storeu_si128((__m128i*)(poly+16),r1);
    _mm_storeu_si128((__m128i*)(poly+32),r2);
}

// s4sq = x^32-x2
static inline void idiv_s4sq_byte( uint8_t * poly )
{
    __m128i p0 = _mm_loadu_si128((__m128i*)(poly));
    __m128i p1 = _mm_loadu_si128((__m128i*)(poly+16));
    __m128i p2 = _mm_loadu_si128((__m128i*)(poly+32));
    __m128i p3 = _mm_loadu_si128((__m128i*)(poly+48));

    __m128i r0 = p0 ^ _mm_slli_si128(p2,2);
    __m128i r1 = p1 ^ _mm_alignr_epi8(p3,p2,14);
    __m128i r2 = p2 ^ _mm_srli_si128(p3,14);

    _mm_storeu_si128((__m128i*)(poly),r0);
    _mm_storeu_si128((__m128i*)(poly+16),r1);
    _mm_storeu_si128((__m128i*)(poly+32),r2);
}

// s4tr = x^64-x4
static inline void div_s4tr_byte( uint8_t * poly )
{
    __m256i p0 = _mm256_loadu_si256((__m256i*)(poly));
    __m256i p1 = _mm256_loadu_si256((__m256i*)(poly+32));
    __m256i p2 = _mm256_loadu_si256((__m256i*)(poly+64));
    __m256i p3 = _mm256_loadu_si256((__m256i*)(poly+96));

    __m256i _0_p3h = _mm256_permute2x128_si256( p3 , p3 , 0xf1 );
    __m256i _p3l_p2h = _mm256_permute2x128_si256( p3 , p2 , 0x03 );
    __m256i r2 = p2 ^ _mm256_srli_si256(_0_p3h,12);
    __m256i r1 = p1 ^ _mm256_alignr_epi8(p3,_p3l_p2h,12);
    __m256i _r2l_0 = _mm256_permute2x128_si256( r2 , r2 , 0x0f );
    __m256i r0 = p0 ^ _mm256_alignr_epi8(r2,_r2l_0,12);

    _mm256_storeu_si256((__m256i*)(poly),r0);
    _mm256_storeu_si256((__m256i*)(poly+32),r1);
    _mm256_storeu_si256((__m256i*)(poly+64),r2);
}

// s4tr = x^64-x4
static inline void idiv_s4tr_byte( uint8_t * poly )
{
    __m256i p0 = _mm256_loadu_si256((__m256i*)(poly));
    __m256i p1 = _mm256_loadu_si256((__m256i*)(poly+32));
    __m256i p2 = _mm256_loadu_si256((__m256i*)(poly+64));
    __m256i p3 = _mm256_loadu_si256((__m256i*)(poly+96));

    __m256i _p2l_0 = _mm256_permute2x128_si256( p2 , p2 , 0x0f );
    __m256i r0 = p0 ^ _mm256_alignr_epi8(p2,_p2l_0,12);
    __m256i _p3l_p2h = _mm256_permute2x128_si256( p3 , p2 , 0x03 );
    __m256i r1 = p1 ^ _mm256_alignr_epi8(p3,_p3l_p2h,12);
    __m256i _0_p3h = _mm256_permute2x128_si256( p3 , p3 , 0xf1 );
    __m256i r2 = p2 ^ _mm256_srli_si256(_0_p3h,12);

    _mm256_storeu_si256((__m256i*)(poly),r0);
    _mm256_storeu_si256((__m256i*)(poly+32),r1);
    _mm256_storeu_si256((__m256i*)(poly+64),r2);
}

// s4qu = x^128-x8
static inline void div_s4qu_byte( uint8_t * poly )
{
    __m256i p0 = _mm256_loadu_si256((__m256i*)(poly));
    __m256i p1 = _mm256_loadu_si256((__m256i*)(poly+32));
    __m256i p2 = _mm256_loadu_si256((__m256i*)(poly+64));
    __m256i p3 = _mm256_loadu_si256((__m256i*)(poly+96));
    __m256i p4 = _mm256_loadu_si256((__m256i*)(poly+128));
    __m256i p5 = _mm256_loadu_si256((__m256i*)(poly+160));
    __m256i p6 = _mm256_loadu_si256((__m256i*)(poly+192));
    __m256i p7 = _mm256_loadu_si256((__m256i*)(poly+224));

    __m256i _0_p7h = _mm256_permute2x128_si256( p7 , p7 , 0xf1 );
    __m256i r4 = p4 ^ _mm256_srli_si256(_0_p7h,8);
    __m256i _p7l_p6h = _mm256_permute2x128_si256( p7 , p6 , 0x03 );
    __m256i r3 = p3 ^ _mm256_alignr_epi8(p7,_p7l_p6h,8);
    __m256i _p6l_p5h = _mm256_permute2x128_si256( p6 , p5 , 0x03 );
    __m256i r2 = p2 ^ _mm256_alignr_epi8(p6,_p6l_p5h,8);
    __m256i _p5l_p4h = _mm256_permute2x128_si256( p5 , p4 , 0x03 );
    __m256i r1 = p1 ^ _mm256_alignr_epi8(p5,_p5l_p4h,8);
    __m256i _r4l_0 = _mm256_permute2x128_si256( r4 , r4 , 0x0f );
    __m256i r0 = p0 ^ _mm256_alignr_epi8(r4,_r4l_0,8);

    _mm256_storeu_si256((__m256i*)(poly),r0);
    _mm256_storeu_si256((__m256i*)(poly+32),r1);
    _mm256_storeu_si256((__m256i*)(poly+64),r2);
    _mm256_storeu_si256((__m256i*)(poly+96),r3);
    _mm256_storeu_si256((__m256i*)(poly+128),r4);
}

// s4qu = x^128-x8
static inline void idiv_s4qu_byte( uint8_t * poly )
{
    __m256i p0 = _mm256_loadu_si256((__m256i*)(poly));
    __m256i p1 = _mm256_loadu_si256((__m256i*)(poly+32));
    __m256i p2 = _mm256_loadu_si256((__m256i*)(poly+64));
    __m256i p3 = _mm256_loadu_si256((__m256i*)(poly+96));
    __m256i p4 = _mm256_loadu_si256((__m256i*)(poly+128));
    __m256i p5 = _mm256_loadu_si256((__m256i*)(poly+160));
    __m256i p6 = _mm256_loadu_si256((__m256i*)(poly+192));
    __m256i p7 = _mm256_loadu_si256((__m256i*)(poly+224));

    __m256i _r4l_0 = _mm256_permute2x128_si256( p4 , p4 , 0x0f );
    __m256i r0 = p0 ^ _mm256_alignr_epi8(p4,_r4l_0,8);
    __m256i _p5l_p4h = _mm256_permute2x128_si256( p5 , p4 , 0x03 );
    __m256i r1 = p1 ^ _mm256_alignr_epi8(p5,_p5l_p4h,8);
    __m256i _p6l_p5h = _mm256_permute2x128_si256( p6 , p5 , 0x03 );
    __m256i r2 = p2 ^ _mm256_alignr_epi8(p6,_p6l_p5h,8);
    __m256i _p7l_p6h = _mm256_permute2x128_si256( p7 , p6 , 0x03 );
    __m256i r3 = p3 ^ _mm256_alignr_epi8(p7,_p7l_p6h,8);
    __m256i _0_p7h = _mm256_permute2x128_si256( p7 , p7 , 0xf1 );
    __m256i r4 = p4 ^ _mm256_srli_si256(_0_p7h,8);

    _mm256_storeu_si256((__m256i*)(poly),r0);
    _mm256_storeu_si256((__m256i*)(poly+32),r1);
    _mm256_storeu_si256((__m256i*)(poly+64),r2);
    _mm256_storeu_si256((__m256i*)(poly+96),r3);
    _mm256_storeu_si256((__m256i*)(poly+128),r4);
}


// s4^16 = x^256-x^16
static inline void div_s4pow16_byte( uint8_t * poly )
{
  for(int i=128;i>=0;i-=128) {
    __m256i pl0 = _mm256_loadu_si256((__m256i*)(poly+i+16));
    __m256i pl1 = _mm256_loadu_si256((__m256i*)(poly+i+48));
    __m256i pl2 = _mm256_loadu_si256((__m256i*)(poly+i+80));
    __m256i pl3 = _mm256_loadu_si256((__m256i*)(poly+i+112));

    __m256i ph0 = _mm256_loadu_si256((__m256i*)(poly+i+256));
    __m256i ph1 = _mm256_loadu_si256((__m256i*)(poly+i+288));
    __m256i ph2 = _mm256_loadu_si256((__m256i*)(poly+i+320));
    __m256i ph3 = _mm256_loadu_si256((__m256i*)(poly+i+352));

    _mm256_storeu_si256((__m256i*)(poly+i+16),pl0^ph0);
    _mm256_storeu_si256((__m256i*)(poly+i+48),pl1^ph1);
    _mm256_storeu_si256((__m256i*)(poly+i+80),pl2^ph2);
    _mm256_storeu_si256((__m256i*)(poly+i+112),pl3^ph3);
  }
}

// s4^16 = x^256-x^16
static inline void idiv_s4pow16_byte( uint8_t * poly )
{
  for(int i=0;i<256;i+=128) {
    __m256i pl0 = _mm256_loadu_si256((__m256i*)(poly+i+16));
    __m256i pl1 = _mm256_loadu_si256((__m256i*)(poly+i+48));
    __m256i pl2 = _mm256_loadu_si256((__m256i*)(poly+i+80));
    __m256i pl3 = _mm256_loadu_si256((__m256i*)(poly+i+112));

    __m256i ph0 = _mm256_loadu_si256((__m256i*)(poly+i+256));
    __m256i ph1 = _mm256_loadu_si256((__m256i*)(poly+i+288));
    __m256i ph2 = _mm256_loadu_si256((__m256i*)(poly+i+320));
    __m256i ph3 = _mm256_loadu_si256((__m256i*)(poly+i+352));

    _mm256_storeu_si256((__m256i*)(poly+i+16),pl0^ph0);
    _mm256_storeu_si256((__m256i*)(poly+i+48),pl1^ph1);
    _mm256_storeu_si256((__m256i*)(poly+i+80),pl2^ph2);
    _mm256_storeu_si256((__m256i*)(poly+i+112),pl3^ph3);
  }
}



// s4 = x^16 - x
// div   s4^i , s4^(i-1) , ... , s4^1
static inline void repr_s4( uint8_t * poly , unsigned n_8 )
{
  int log_n = __builtin_ctz( n_8 );
  // no processing log_n <= 4, n_8 <= 16
  int i = log_n-4-1;
  for(;i>=5;i-- ){
    unsigned s_h_256 = 1<<(i+4-5);
    unsigned s_l_256 = 1<<(i-5);
    unsigned len_256 = 1<<(i+5-5);
    unsigned len = 1<<(i+5);
    // div X^{s_h=16*s_l} - X^{s_l}
    for(unsigned j=0;j<n_8;j+=len) { div_blk_256( (__m256i*)(poly+j) , s_h_256 , s_l_256 , len_256 ); }
  }
  if (i>=4) { for(unsigned j=0;j<n_8;j+=512) { div_s4pow16_byte( poly+j); } }
  if (i>=3) { for(unsigned j=0;j<n_8;j+=256) { div_s4qu_byte( poly+j); } }
  if (i>=2) { for(unsigned j=0;j<n_8;j+=128) { div_s4tr_byte( poly+j); } }
  if (i>=1) { for(unsigned j=0;j<n_8;j+=64) { div_s4sq_byte( poly+j); } }
  for(unsigned j=0;j<n_8;j+=32) { div_s4_byte( poly+j); }
}

static inline void irepr_s4( uint8_t * poly , unsigned n_8 )
{
  int log_n = __builtin_ctz( n_8 );
  // no processing log_n <= 4, n_8 <= 16
  for(unsigned j=0;j<n_8;j+=32) { idiv_s4_byte( poly+j); }
  if (log_n>5) { for(unsigned j=0;j<n_8;j+=64) { idiv_s4sq_byte( poly+j); } }
  if (log_n>6) { for(unsigned j=0;j<n_8;j+=128) { idiv_s4tr_byte( poly+j); } }
  if (log_n>7) { for(unsigned j=0;j<n_8;j+=256) { idiv_s4qu_byte( poly+j); } }
  if (log_n>8) { for(unsigned j=0;j<n_8;j+=512) { idiv_s4pow16_byte( poly+j); } }
  for(int i=5;i<log_n-4;i++) {
    unsigned s_h_256 = 1<<(i+4-5);
    unsigned s_l_256 = 1<<(i-5);
    unsigned len_256 = 1<<(i+5-5);
    unsigned len = 1<<(i+5);
    // div X^{s_h=16*s_l} - X^{s_l}
    for(unsigned j=0;j<n_8;j+=len) { idiv_blk_256( (__m256i*)(poly+j) , s_h_256 , s_l_256 , len_256 ); }
  }
}

#include "bc_128.h"

void bc_8( uint8_t * poly , unsigned n_8 )
{
  if(8>=n_8) { cvt( poly , n_8 , 0 , __builtin_ctz(n_8) ); return; }
  if(16>=n_8) { bc_8_128_x1( poly ); return; }
  if(32>=n_8) { div_s4_byte( poly ); bc_8_128_x2( poly ); return; }
  // 64>=n_8
  repr_s4( poly , n_8 );
  bc_8_128( poly , n_8>>4 );
  bc_128( poly , n_8>>4 );
}

////////


void ibc_8( uint8_t * poly , unsigned n_8 )
{
  //icvt( poly , n_8 , 0 , __builtin_ctz(n_8) ); return;
  if(8>=n_8) { icvt( poly , n_8 , 0 , __builtin_ctz(n_8) ); return; }
  if(16>=n_8) { ibc_8_128_x1( poly ); return; }
  if(32>=n_8) { ibc_8_128_x2( poly ); idiv_s4_byte( poly ); return; }
  // 64>=n_8
  ibc_128( poly , n_8>>4 );
  ibc_8_128( poly , n_8>>4 );
  irepr_s4( poly , n_8 );
}


