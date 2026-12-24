#include "bc_16.h"

#include "bc_256.h"

#include <immintrin.h>


//////////////////////////////////
// helpers
//
// NEON vextq_u16(a,b,n): result[k] = (n+k<8)? a[n+k] : b[n+k-8]
//   maps to x86  _mm_alignr_epi8(b, a, 2*n)   (n must be a compile-time constant)
// Special cases:
//   vextq_u16(a, zero, n) == _mm_srli_si128(a, 2*n)
//   vextq_u16(zero, b, n) == _mm_slli_si128(b, 2*(8-n))
#define VEXT16(a,b,n)   _mm_alignr_epi8((b),(a),2*(n))

#define X128(a,b)  _mm_xor_si128((a),(b))
#define X256(a,b)  _mm256_xor_si256((a),(b))


//////////////////////////////////

// only reached for n_16==4 ; trivially scalar
static inline
void bc_16_64( uint16_t * p )
{
    p[2] ^= p[3];
    p[1] ^= p[2];
}

static inline
void bc_16_128( uint16_t * poly )
{
    __m128i p = _mm_loadu_si128((const __m128i*)poly);

    // div x^4 - x
    // p1 ^= p7 ; then  p1^=p4, p2^=p5, p3^=p6, p4^=p7  (original p4..p7)
    p = X128(p, _mm_slli_si128(_mm_srli_si128(p,14),2));          // {0,p7,0,..}
    p = X128(p, _mm_slli_si128(_mm_srli_si128(p,8),2));           // {0,p4,p5,p6,p7,0,0,0}

    // div x^2 - x   (per 64-bit lane)
    __m128i rd = X128(_mm_srli_epi64(p,32), _mm_srli_epi64(p,48));
    p = X128(p, _mm_slli_epi64(rd,16));

    _mm_storeu_si128((__m128i*)poly, p);
}

static inline
void bc_16_256_x1( uint16_t * poly )
{
    const __m128i zero = _mm_setzero_si128();
    __m128i pp0 = _mm_loadu_si128((const __m128i*)poly);
    __m128i pp1 = _mm_loadu_si128((const __m128i*)(poly+8));

    // repr s2 = x^4 - x ; div x^8 - x^2
    pp1 = X128(pp1, VEXT16(pp1, zero, 6));
    pp0 = X128(pp0, VEXT16(zero, pp1, 6));

    // div x^4 - x
    __m128i t0 = X128(VEXT16(pp0,zero,7), VEXT16(pp0,zero,4));
    __m128i t1 = X128(VEXT16(pp1,zero,7), VEXT16(pp1,zero,4));
    pp0 = X128(pp0, VEXT16(zero,t0,7));
    pp1 = X128(pp1, VEXT16(zero,t1,7));

    // div x^8 - x^4
    pp1 = X128(pp1, VEXT16(pp1, zero, 4));
    pp0 = X128(pp0, VEXT16(zero, pp1, 4));

    // div x^2 - x
    t0 = X128(_mm_srli_epi64(pp0,32), _mm_srli_epi64(pp0,48));
    t1 = X128(_mm_srli_epi64(pp1,32), _mm_srli_epi64(pp1,48));
    pp0 = X128(pp0, _mm_slli_epi64(t0,16));
    pp1 = X128(pp1, _mm_slli_epi64(t1,16));

    _mm_storeu_si128((__m128i*)poly, pp0);
    _mm_storeu_si128((__m128i*)(poly+8), pp1);
}


// 16x16 uint16 transpose: out[c] holds coefficient c of all 16 blocks
static inline void transpose16x16(const __m256i in[16], __m256i out[16])
{
    __m256i a[16],b[16],c[16];
    for(int k=0;k<8;k++){
        a[2*k]   = _mm256_unpacklo_epi16(in[2*k], in[2*k+1]);
        a[2*k+1] = _mm256_unpackhi_epi16(in[2*k], in[2*k+1]);
    }
    for(int g=0;g<4;g++){ int base=4*g;
        b[base+0]=_mm256_unpacklo_epi32(a[base+0],a[base+2]);
        b[base+1]=_mm256_unpackhi_epi32(a[base+0],a[base+2]);
        b[base+2]=_mm256_unpacklo_epi32(a[base+1],a[base+3]);
        b[base+3]=_mm256_unpackhi_epi32(a[base+1],a[base+3]);
    }
    for(int g=0;g<2;g++){ int base=8*g;
        c[base+0]=_mm256_unpacklo_epi64(b[base+0],b[base+4]);
        c[base+1]=_mm256_unpackhi_epi64(b[base+0],b[base+4]);
        c[base+2]=_mm256_unpacklo_epi64(b[base+1],b[base+5]);
        c[base+3]=_mm256_unpackhi_epi64(b[base+1],b[base+5]);
        c[base+4]=_mm256_unpacklo_epi64(b[base+2],b[base+6]);
        c[base+5]=_mm256_unpackhi_epi64(b[base+2],b[base+6]);
        c[base+6]=_mm256_unpacklo_epi64(b[base+3],b[base+7]);
        c[base+7]=_mm256_unpackhi_epi64(b[base+3],b[base+7]);
    }
    for(int k=0;k<8;k++){
        out[k]   = _mm256_permute2x128_si256(c[k], c[k+8], 0x20);
        out[k+8] = _mm256_permute2x128_si256(c[k], c[k+8], 0x31);
    }
}

// process 16 consecutive 16-coefficient blocks at once (256 uint16)
static inline
void bc_16_256_x16( uint16_t * poly )
{
    __m256i m[16], t[16];
    for(int r=0;r<16;r++) m[r]=_mm256_loadu_si256((const __m256i*)(poly+16*r));
    transpose16x16(m,t);

    // poly has 16 terms (mirrors bc_16_256_x1 / NEON bc_16_256_x8)
    // div s2^2 = ( x^8 - x^2 )
    for(int i=16-1;i>=8;i--) t[i-8+2] = X256(t[i-8+2], t[i]);
    // 2 x div s2 = x^4 - x
    for(int i=8-1;i>=4;i--) t[i-4+1+8] = X256(t[i-4+1+8], t[i+8]);
    for(int i=8-1;i>=4;i--) t[i-4+1]   = X256(t[i-4+1],   t[i]);
    // div s1 = x^2 - x  (-> / x^8 - x^4)
    for(int i=16-1;i>=8;i--) t[i-8+4] = X256(t[i-8+4], t[i]);
    // 4 x div s1 = x^2 - x
    for(int i=4-1;i>=2;i--) t[i-2+1+12] = X256(t[i-2+1+12], t[i+12]);
    for(int i=4-1;i>=2;i--) t[i-2+1+8]  = X256(t[i-2+1+8],  t[i+8]);
    for(int i=4-1;i>=2;i--) t[i-2+1+4]  = X256(t[i-2+1+4],  t[i+4]);
    for(int i=4-1;i>=2;i--) t[i-2+1]    = X256(t[i-2+1],    t[i]);

    transpose16x16(t,m);
    for(int r=0;r<16;r++) _mm256_storeu_si256((__m256i*)(poly+16*r), m[r]);
}

static inline void bc_16_256( uint16_t * poly , unsigned n_256 )
{
    while( n_256 > 15 ){ bc_16_256_x16(poly); n_256-=16; poly+=16*16; }
    while( n_256 ){ bc_16_256_x1(poly); n_256--; poly+=16; }
}


//////////////////
// repr_s4 layer

static inline
void _div_2t_poly_u16x16( uint16_t * poly , unsigned deg_h, unsigned deg_l ) {
    // high-to-low (deg_h is a power of two >= 128, so multiple of 16)
    for(unsigned i=(deg_h*2-16);i>=deg_h;i-=16) {
        __m256i pl = _mm256_loadu_si256((const __m256i*)(poly+i-deg_h+deg_l));
        __m256i ph = _mm256_loadu_si256((const __m256i*)(poly+i));
        _mm256_storeu_si256((__m256i*)(poly+i-deg_h+deg_l), X256(pl,ph));
    }
}

// s4 = x^16 - x   (ext by 7)
static inline
void _div_s4_u16( uint16_t * poly ) {
    const __m128i zero = _mm_setzero_si128();
    __m128i rem = zero;
    for(int i=16;i>0;i-=8) {
        __m128i ph = _mm_loadu_si128((const __m128i*)(poly+i+8));
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+i));
        pl = X128(pl, VEXT16(ph, rem, 7));
        rem = ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl = _mm_loadu_si128((const __m128i*)poly);
        pl = X128(pl, VEXT16(zero, rem, 7));
        _mm_storeu_si128((__m128i*)poly, pl);
    }
}

// s4^2 = x^32 - x^2  (ext by 6)
static inline
void _div_s4sq_u16( uint16_t * poly ) {
    const __m128i zero = _mm_setzero_si128();
    __m128i rem = zero;
    for(int i=32;i>0;i-=8) {
        __m128i ph = _mm_loadu_si128((const __m128i*)(poly+i+24));
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+i));
        pl = X128(pl, VEXT16(ph, rem, 6));
        rem = ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl = _mm_loadu_si128((const __m128i*)poly);
        pl = X128(pl, VEXT16(zero, rem, 6));
        _mm_storeu_si128((__m128i*)poly, pl);
    }
}

// s4^4 = x^64 - x^4  (ext by 4)
static inline
void _div_s4qu_u16( uint16_t * poly ) {
    const __m128i zero = _mm_setzero_si128();
    __m128i rem = zero;
    for(int i=64;i>0;i-=8) {
        __m128i ph = _mm_loadu_si128((const __m128i*)(poly+i+56));
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+i));
        pl = X128(pl, VEXT16(ph, rem, 4));
        rem = ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl = _mm_loadu_si128((const __m128i*)poly);
        pl = X128(pl, VEXT16(zero, rem, 4));
        _mm_storeu_si128((__m128i*)poly, pl);
    }
}

// s4 = x^16 - x ;  div   s4^i , s4^(i-1) , ... , s4^1
static
void repr_s4_u16( uint16_t * poly , unsigned n_16 )
{
    unsigned log_n = __builtin_ctz( n_16 );
    if (log_n<5) return;
    int i = log_n-4-1;
    for(;i>2;i-- ){
        unsigned s_h = 1u<<(i+4);
        unsigned s_l = 1u<<(i);
        unsigned len = 1u<<(i+5);
        for(unsigned j=0;j<n_16;j+=len) { _div_2t_poly_u16x16( poly+j , s_h , s_l ); }
    }
    if(i>1) { for(unsigned j=0;j<n_16;j+=128) { _div_s4qu_u16( poly+j ); } }
    if(i>0) { for(unsigned j=0;j<n_16;j+=64)  { _div_s4sq_u16( poly+j ); } }
    for(unsigned j=0;j<n_16;j+=32) { _div_s4_u16( poly+j ); }
}


//////////////////////////////////
// inverse small kernels

static inline
void ibc_16_64( uint16_t * p )
{
    p[1] ^= p[2];
    p[2] ^= p[3];
}

static inline
void ibc_16_128( uint16_t * poly )
{
    __m128i p = _mm_loadu_si128((const __m128i*)poly);

    // div x^2 - x
    __m128i rd = _mm_srli_epi64(p,32);
    p = X128(p, _mm_slli_epi64(rd,16));
    // div x^4 - x
    p = X128(p, _mm_slli_si128(_mm_srli_si128(p,8),2));   // {0,p4,p5,p6,p7,0,0,0}

    _mm_storeu_si128((__m128i*)poly, p);
}

static inline
void ibc_16_256_x1( uint16_t * poly )
{
    const __m128i zero = _mm_setzero_si128();
    __m128i pp0 = _mm_loadu_si128((const __m128i*)poly);
    __m128i pp1 = _mm_loadu_si128((const __m128i*)(poly+8));
    __m128i t0,t1;

    // 4x div x^2 - x
    t0 = _mm_srli_epi64(pp0,32);
    t1 = _mm_srli_epi64(pp1,32);
    pp0 = X128(pp0, _mm_slli_epi64(t0,16));
    pp1 = X128(pp1, _mm_slli_epi64(t1,16));

    // div x^8 - x^4
    pp0 = X128(pp0, VEXT16(zero,pp1,4));
    pp1 = X128(pp1, VEXT16(pp1, zero, 4));

    // 2x div x^4 - x
    t0 = VEXT16(pp0,zero,4);
    t1 = VEXT16(pp1,zero,4);
    pp0 = X128(pp0, VEXT16(zero,t0,7));
    pp1 = X128(pp1, VEXT16(zero,t1,7));

    // div x^8 - x^2
    pp0 = X128(pp0, VEXT16(zero,pp1,6));
    pp1 = X128(pp1, VEXT16(pp1, zero, 6));

    _mm_storeu_si128((__m128i*)poly, pp0);
    _mm_storeu_si128((__m128i*)(poly+8), pp1);
}

static inline
void ibc_16_256_x16( uint16_t * poly )
{
    __m256i m[16], t[16];
    for(int r=0;r<16;r++) m[r]=_mm256_loadu_si256((const __m256i*)(poly+16*r));
    transpose16x16(m,t);

    // 4 x div s1 = x^2 - x
    for(int i=2;i<4;i++) t[i-2+1+12] = X256(t[i-2+1+12], t[i+12]);
    for(int i=2;i<4;i++) t[i-2+1+8]  = X256(t[i-2+1+8],  t[i+8]);
    for(int i=2;i<4;i++) t[i-2+1+4]  = X256(t[i-2+1+4],  t[i+4]);
    for(int i=2;i<4;i++) t[i-2+1]    = X256(t[i-2+1],    t[i]);
    // div s1 = x^2 - x  (-> / x^8 - x^4)
    for(int i=8;i<16;i++) t[i-8+4] = X256(t[i-8+4], t[i]);
    // 2 x div s2 = x^4 - x
    for(int i=4;i<8;i++) t[i-4+1+8] = X256(t[i-4+1+8], t[i+8]);
    for(int i=4;i<8;i++) t[i-4+1]   = X256(t[i-4+1],   t[i]);
    // div s2^2 = ( x^8 - x^2 )
    for(int i=8;i<16;i++) t[i-8+2] = X256(t[i-8+2], t[i]);

    transpose16x16(t,m);
    for(int r=0;r<16;r++) _mm256_storeu_si256((__m256i*)(poly+16*r), m[r]);
}

static inline void ibc_16_256( uint16_t * poly , unsigned n_256 )
{
    while( n_256 > 15 ){ ibc_16_256_x16(poly); n_256-=16; poly+=16*16; }
    while( n_256 ){ ibc_16_256_x1(poly); n_256--; poly+=16; }
}


//////////////////
// inverse repr_s4 layer

static inline
void _idiv_2t_poly_u16x16( uint16_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=deg_h;i<deg_h*2;i+=16) {
        __m256i pl = _mm256_loadu_si256((const __m256i*)(poly+i-deg_h+deg_l));
        __m256i ph = _mm256_loadu_si256((const __m256i*)(poly+i));
        _mm256_storeu_si256((__m256i*)(poly+i-deg_h+deg_l), X256(pl,ph));
    }
}

// s4 = x^16 - x
static inline
void _idiv_s4_u16( uint16_t * poly ) {
    const __m128i zero = _mm_setzero_si128();
    __m128i rem = zero;
    for(int i=0;i<16;i+=8) {
        __m128i ph = _mm_loadu_si128((const __m128i*)(poly+i+16));
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+i));
        pl = X128(pl, VEXT16(rem, ph, 7));
        rem = ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+16));
        pl = X128(pl, VEXT16(rem, zero, 7));
        _mm_storeu_si128((__m128i*)(poly+16), pl);
    }
}

// s4^2 = x^32 - x^2
static inline
void _idiv_s4sq_u16( uint16_t * poly ) {
    const __m128i zero = _mm_setzero_si128();
    __m128i rem = zero;
    for(int i=0;i<32;i+=8) {
        __m128i ph = _mm_loadu_si128((const __m128i*)(poly+i+32));
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+i));
        pl = X128(pl, VEXT16(rem, ph, 6));
        rem = ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+32));
        pl = X128(pl, VEXT16(rem, zero, 6));
        _mm_storeu_si128((__m128i*)(poly+32), pl);
    }
}

// s4^4 = x^64 - x^4
static inline
void _idiv_s4qu_u16( uint16_t * poly ) {
    const __m128i zero = _mm_setzero_si128();
    __m128i rem = zero;
    for(int i=0;i<64;i+=8) {
        __m128i ph = _mm_loadu_si128((const __m128i*)(poly+i+64));
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+i));
        pl = X128(pl, VEXT16(rem, ph, 4));
        rem = ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+64));
        pl = X128(pl, VEXT16(rem, zero, 4));
        _mm_storeu_si128((__m128i*)(poly+64), pl);
    }
}

// s4 = x^16 - x ;  idiv   s4^i , s4^(i-1) , ... , s4^1
static
void irepr_s4_u16( uint16_t * poly , unsigned n_16 )
{
    unsigned log_n = __builtin_ctz( n_16 );
    if (log_n<5) return;
    for(unsigned j=0;j<n_16;j+=32) { _idiv_s4_u16( poly+j ); }
    if(n_16>=64)  { for(unsigned j=0;j<n_16;j+=64)  { _idiv_s4sq_u16( poly+j ); } }
    if(n_16>=128) { for(unsigned j=0;j<n_16;j+=128) { _idiv_s4qu_u16( poly+j ); } }

    for(int i=3;i<(int)log_n-4;i++ ){
        unsigned s_h = 1u<<(i+4);
        unsigned s_l = 1u<<(i);
        unsigned len = 1u<<(i+5);
        for(unsigned j=0;j<n_16;j+=len) { _idiv_2t_poly_u16x16( poly+j , s_h , s_l ); }
    }
}


/////////////////////////////////////////


void bc_16( void * _poly , unsigned n_16 )
{
    uint16_t * poly = _poly;
    if(2>=n_16) return;
    if(4>=n_16) { bc_16_64(poly); return; }
    if(8>=n_16) { bc_16_128(poly); return; }
    if(16>=n_16) { bc_16_256_x1(poly); return; }
    repr_s4_u16( poly , n_16 );
    unsigned n_256 = n_16>>4;
    bc_16_256( poly , n_256 );
    bc_256( poly , n_256 );
}


void ibc_16( void * _poly , unsigned n_16 )
{
    uint16_t * poly = _poly;
    if(2>=n_16) return;
    if(4>=n_16) { ibc_16_64(poly); return; }
    if(8>=n_16) { ibc_16_128(poly); return; }
    if(16>=n_16) { ibc_16_256_x1(poly); return; }
    unsigned n_256 = n_16>>4;
    ibc_256( poly , n_256 );
    ibc_16_256( poly , n_256 );
    irepr_s4_u16( poly , n_16 );
}


