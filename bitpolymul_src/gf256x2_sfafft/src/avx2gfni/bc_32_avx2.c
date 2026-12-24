#include "bc_32.h"

#include "bc_512.h"

#include <immintrin.h>

//////////////////////////////////
// helpers
//
// NEON vextq_u32(a,b,n): result[k] = (n+k<4)? a[n+k] : b[n+k-4]   (n in 0..3)
//   maps to x86  _mm_alignr_epi8(b, a, 4*n)   (n a compile-time constant)
//   works for zero operands too: VEXT32(a,zero,n) == srli, VEXT32(zero,b,n) == slli
#define VEXT32(a,b,n)   _mm_alignr_epi8((b),(a),4*(n))

#define X128(a,b)  _mm_xor_si128((a),(b))
#define X256(a,b)  _mm256_xor_si256((a),(b))

// clear lane 0 (== NEON vsetq_lane_u32(0,v,0))
static inline __m128i clr0(__m128i v){ return _mm_and_si128(v,_mm_set_epi32(-1,-1,-1,0)); }
// keep odd 32-bit lanes {0,~0,0,~0}  (== NEON `& keep`)
static inline __m128i keepodd(__m128i v){ return _mm_and_si128(v,_mm_set_epi32(-1,0,-1,0)); }
// shift each 64-bit lane right 32 bits (== NEON shr_n_u64(v,32))
#define SHR64_32(v)  _mm_srli_epi64((v),32)

// ---- vld2q / vst2q emulation (stride-2 deinterleave of 8 u32) ----
static inline void deint2(const uint32_t *poly, __m128i *v0, __m128i *v1){
    __m128i lo=_mm_loadu_si128((const __m128i*)poly);     // p0 p1 p2 p3
    __m128i hi=_mm_loadu_si128((const __m128i*)(poly+4));  // p4 p5 p6 p7
    *v0=_mm_castps_si128(_mm_shuffle_ps(_mm_castsi128_ps(lo),_mm_castsi128_ps(hi),_MM_SHUFFLE(2,0,2,0))); // p0 p2 p4 p6
    *v1=_mm_castps_si128(_mm_shuffle_ps(_mm_castsi128_ps(lo),_mm_castsi128_ps(hi),_MM_SHUFFLE(3,1,3,1))); // p1 p3 p5 p7
}
static inline void int2(uint32_t *poly, __m128i v0, __m128i v1){
    _mm_storeu_si128((__m128i*)poly,      _mm_unpacklo_epi32(v0,v1)); // p0 p1 p2 p3
    _mm_storeu_si128((__m128i*)(poly+4),  _mm_unpackhi_epi32(v0,v1)); // p4 p5 p6 p7
}

// ---- 4x4 u32 transpose (vld4q / vst4q emulation) ----
static inline void transpose4x4(const __m128i in[4], __m128i out[4]){
    __m128i a0=_mm_unpacklo_epi32(in[0],in[1]);
    __m128i a1=_mm_unpackhi_epi32(in[0],in[1]);
    __m128i a2=_mm_unpacklo_epi32(in[2],in[3]);
    __m128i a3=_mm_unpackhi_epi32(in[2],in[3]);
    out[0]=_mm_unpacklo_epi64(a0,a2);
    out[1]=_mm_unpackhi_epi64(a0,a2);
    out[2]=_mm_unpacklo_epi64(a1,a3);
    out[3]=_mm_unpackhi_epi64(a1,a3);
}
// vld4q(poly).val[j] = { poly[j], poly[4+j], poly[8+j], poly[12+j] }
static inline void deint4(const uint32_t *poly, __m128i v[4]){
    __m128i r[4];
    for(int k=0;k<4;k++) r[k]=_mm_loadu_si128((const __m128i*)(poly+4*k));
    transpose4x4(r,v);
}
static inline void int4(uint32_t *poly, const __m128i v[4]){
    __m128i r[4]; transpose4x4(v,r);
    for(int k=0;k<4;k++) _mm_storeu_si128((__m128i*)(poly+4*k), r[k]);
}

// ---- 8x8 u32 transpose (bulk path) ----
static inline void transpose8x8(const __m256i in[8], __m256i out[8]){
    __m256i a[8];
    a[0]=_mm256_unpacklo_epi32(in[0],in[1]); a[1]=_mm256_unpackhi_epi32(in[0],in[1]);
    a[2]=_mm256_unpacklo_epi32(in[2],in[3]); a[3]=_mm256_unpackhi_epi32(in[2],in[3]);
    a[4]=_mm256_unpacklo_epi32(in[4],in[5]); a[5]=_mm256_unpackhi_epi32(in[4],in[5]);
    a[6]=_mm256_unpacklo_epi32(in[6],in[7]); a[7]=_mm256_unpackhi_epi32(in[6],in[7]);
    __m256i b[8];
    b[0]=_mm256_unpacklo_epi64(a[0],a[2]); b[1]=_mm256_unpackhi_epi64(a[0],a[2]);
    b[2]=_mm256_unpacklo_epi64(a[1],a[3]); b[3]=_mm256_unpackhi_epi64(a[1],a[3]);
    b[4]=_mm256_unpacklo_epi64(a[4],a[6]); b[5]=_mm256_unpackhi_epi64(a[4],a[6]);
    b[6]=_mm256_unpacklo_epi64(a[5],a[7]); b[7]=_mm256_unpackhi_epi64(a[5],a[7]);
    out[0]=_mm256_permute2x128_si256(b[0],b[4],0x20);
    out[1]=_mm256_permute2x128_si256(b[1],b[5],0x20);
    out[2]=_mm256_permute2x128_si256(b[2],b[6],0x20);
    out[3]=_mm256_permute2x128_si256(b[3],b[7],0x20);
    out[4]=_mm256_permute2x128_si256(b[0],b[4],0x31);
    out[5]=_mm256_permute2x128_si256(b[1],b[5],0x31);
    out[6]=_mm256_permute2x128_si256(b[2],b[6],0x31);
    out[7]=_mm256_permute2x128_si256(b[3],b[7],0x31);
}

//////////////////////////////////
// forward small kernels

// n_32 == 4 ; trivial leaf
static inline
void bc_32_128( uint32_t * p )
{
    p[2] ^= p[3];
    p[1] ^= p[2];
}

static inline
void bc_32_256( uint32_t * poly )
{
    const __m128i zero=_mm_setzero_si128();
    __m128i v0,v1; deint2(poly,&v0,&v1);   // v0={p0,p2,p4,p6} v1={p1,p3,p5,p7}

    // div x^4 - x
    v0 = X128(v0, clr0(VEXT32(v1,zero,1)));   // [_,2,4,_] <- [_,5,7,_]
    v1 = X128(v1, VEXT32(v0,zero,2));         // [1,3,_,_] <- [4,6,_,_]
    // 2x div x^2 - x
    v0 = X128(v0, keepodd(v1));               // [2,6] <- [3,7]
    v1 = X128(v1, SHR64_32(v0));              // [1,5] <- [2,6]

    int2(poly,v0,v1);
}

static inline
void bc_32_512_x1( uint32_t * poly )
{
    const __m128i zero=_mm_setzero_si128();
    __m128i v[4]; deint4(poly,v);

    // div s2^2 = ( x^8 - x^2 )
    v[0] = X128(v[0], clr0(VEXT32(v[2],zero,1)));
    v[1] = X128(v[1], clr0(VEXT32(v[3],zero,1)));
    v[2] = X128(v[2], VEXT32(v[0],zero,2));
    v[3] = X128(v[3], VEXT32(v[1],zero,2));

    // 2x div s2 = x^4 - x
    v[0] = X128(v[0], keepodd(v[3]));
    v[3] = X128(v[3], SHR64_32(v[2]));
    v[2] = X128(v[2], SHR64_32(v[1]));
    v[1] = X128(v[1], SHR64_32(v[0]));

    // div s1 = x^2 - x  (-> / x^8 - x^4) : lane2^=lane3, then lane1^=lane2
    for(int k=0;k<4;k++) v[k]=X128(v[k], _mm_and_si128(_mm_srli_si128(v[k],4),_mm_set_epi32(0,-1,0,0))); // lane2^=lane3
    for(int k=0;k<4;k++) v[k]=X128(v[k], _mm_and_si128(_mm_srli_si128(v[k],4),_mm_set_epi32(0,0,-1,0))); // lane1^=lane2

    // 4x div s1 = x^2 - x
    v[2]=X128(v[2],v[3]);
    v[1]=X128(v[1],v[2]);

    int4(poly,v);
}

// process 8 consecutive 512-blocks (128 u32) via two 8x8 transposes
static inline
void bc_32_512_x8( uint32_t * poly )
{
    __m256i m[16];
    for(int r=0;r<16;r++) m[r]=_mm256_loadu_si256((const __m256i*)(poly+8*r));
    __m256i E[8],O[8],q[16];
    for(int b=0;b<8;b++){ E[b]=m[2*b]; O[b]=m[2*b+1]; }
    transpose8x8(E,q);     // q[0..7][b]   = block b coeff 0..7
    transpose8x8(O,q+8);   // q[8..15][b]  = block b coeff 8..15

    // poly has 16 terms (mirror bc_32_512_x1 / NEON bc_32_512_x4)
    // div s2^2 = ( x^8 - x^2 )
    for(int i=16-1;i>=8;i--) q[i-8+2]=X256(q[i-8+2],q[i]);
    // 2 x div s2 = x^4 - x
    for(int i=8-1;i>=4;i--) q[i-4+1+8]=X256(q[i-4+1+8],q[i+8]);
    for(int i=8-1;i>=4;i--) q[i-4+1]  =X256(q[i-4+1],  q[i]);
    // div s1 = x^2 - x  (-> / x^8 - x^4)
    for(int i=16-1;i>=8;i--) q[i-8+4]=X256(q[i-8+4],q[i]);
    // 4 x div s1 = x^2 - x
    for(int i=4-1;i>=2;i--) q[i-2+1+12]=X256(q[i-2+1+12],q[i+12]);
    for(int i=4-1;i>=2;i--) q[i-2+1+8] =X256(q[i-2+1+8], q[i+8]);
    for(int i=4-1;i>=2;i--) q[i-2+1+4] =X256(q[i-2+1+4], q[i+4]);
    for(int i=4-1;i>=2;i--) q[i-2+1]   =X256(q[i-2+1],   q[i]);

    transpose8x8(q,E);     // back
    transpose8x8(q+8,O);
    for(int b=0;b<8;b++){ m[2*b]=E[b]; m[2*b+1]=O[b]; }
    for(int r=0;r<16;r++) _mm256_storeu_si256((__m256i*)(poly+8*r), m[r]);
}

static inline void bc_32_512( uint32_t * poly , unsigned n_512 )
{
    while( n_512 > 7 ){ bc_32_512_x8(poly); n_512-=8; poly+=16*8; }
    while( n_512 ){ bc_32_512_x1(poly); n_512--; poly+=16; }
}

//////////////////
// repr_s4 layer

static inline
void _div_2t_poly_u32x8( uint32_t * poly , unsigned deg_h, unsigned deg_l ) {
    // deg_h is a power of two >= 64 (multiple of 8); high-to-low
    for(unsigned i=(deg_h*2-8);i>=deg_h;i-=8) {
        __m256i pl=_mm256_loadu_si256((const __m256i*)(poly+i-deg_h+deg_l));
        __m256i ph=_mm256_loadu_si256((const __m256i*)(poly+i));
        _mm256_storeu_si256((__m256i*)(poly+i-deg_h+deg_l), X256(pl,ph));
    }
}

// s4 = x^16 - x   (ext by 3)
static inline
void _div_s4_u32( uint32_t * poly ) {
    const __m128i zero=_mm_setzero_si128();
    __m128i rem=zero;
    for(int i=16;i>0;i-=4) {
        __m128i ph=_mm_loadu_si128((const __m128i*)(poly+i+12));
        __m128i pl=_mm_loadu_si128((const __m128i*)(poly+i));
        pl=X128(pl, VEXT32(ph,rem,3));
        rem=ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl=_mm_loadu_si128((const __m128i*)poly);
        pl=X128(pl, VEXT32(zero,rem,3));
        _mm_storeu_si128((__m128i*)poly, pl);
    }
}

// s4^2 = x^32 - x^2  (ext by 2)
static inline
void _div_s4sq_u32( uint32_t * poly ) {
    const __m128i zero=_mm_setzero_si128();
    __m128i rem=zero;
    for(int i=32;i>0;i-=4) {
        __m128i ph=_mm_loadu_si128((const __m128i*)(poly+i+28));
        __m128i pl=_mm_loadu_si128((const __m128i*)(poly+i));
        pl=X128(pl, VEXT32(ph,rem,2));
        rem=ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl=_mm_loadu_si128((const __m128i*)poly);
        pl=X128(pl, VEXT32(zero,rem,2));
        _mm_storeu_si128((__m128i*)poly, pl);
    }
}

// s4 = x^16 - x ; div s4^i , ... , s4^1
static
void repr_s4_u32( uint32_t * poly , unsigned n_32 )
{
    unsigned log_n=__builtin_ctz(n_32);
    if(log_n<5) return;
    int i=log_n-4-1;
    for(;i>1;i--){
        unsigned s_h=1u<<(i+4);
        unsigned s_l=1u<<(i);
        unsigned len=1u<<(i+5);
        for(unsigned j=0;j<n_32;j+=len) { _div_2t_poly_u32x8(poly+j,s_h,s_l); }
    }
    if(i>0){ for(unsigned j=0;j<n_32;j+=64) { _div_s4sq_u32(poly+j); } }
    for(unsigned j=0;j<n_32;j+=32) { _div_s4_u32(poly+j); }
}

void bc_32( void * _poly , unsigned n_32 )
{
    uint32_t * poly=_poly;
    if(2>=n_32) return;
    if(4>=n_32) { bc_32_128(poly); return; }
    if(8>=n_32) { bc_32_256(poly); return; }
    if(16>=n_32) { bc_32_512_x1(poly); return; }
    repr_s4_u32(poly,n_32);
    unsigned n_512=n_32>>4;
    bc_32_512(poly,n_512);
    bc_512(poly,n_512);
}

//////////////////////////////////
// inverse small kernels

static inline
void ibc_32_128( uint32_t * p )
{
    p[1] ^= p[2];
    p[2] ^= p[3];
}

static inline
void ibc_32_256( uint32_t * poly )
{
    const __m128i zero=_mm_setzero_si128();
    __m128i v0,v1; deint2(poly,&v0,&v1);

    // 2x div x^2 - x
    v1 = X128(v1, SHR64_32(v0));
    v0 = X128(v0, keepodd(v1));
    // div x^4 - x
    v1 = X128(v1, VEXT32(v0,zero,2));
    v0 = X128(v0, clr0(VEXT32(v1,zero,1)));

    int2(poly,v0,v1);
}

static inline
void ibc_32_512_x1( uint32_t * poly )
{
    const __m128i zero=_mm_setzero_si128();
    __m128i v[4]; deint4(poly,v);

    // 4x div s1 = x^2 - x
    v[1]=X128(v[1],v[2]);
    v[2]=X128(v[2],v[3]);

    // div s1 = x^2 - x  (-> / x^8 - x^4) : lane1^=lane2, then lane2^=lane3
    for(int k=0;k<4;k++) v[k]=X128(v[k], _mm_and_si128(_mm_srli_si128(v[k],4),_mm_set_epi32(0,0,-1,0))); // lane1^=lane2
    for(int k=0;k<4;k++) v[k]=X128(v[k], _mm_and_si128(_mm_srli_si128(v[k],4),_mm_set_epi32(0,-1,0,0))); // lane2^=lane3

    // 2x div s2 = x^4 - x
    v[1]=X128(v[1], SHR64_32(v[0]));
    v[2]=X128(v[2], SHR64_32(v[1]));
    v[3]=X128(v[3], SHR64_32(v[2]));
    v[0]=X128(v[0], keepodd(v[3]));

    // div s2^2 = ( x^8 - x^2 )
    v[3]=X128(v[3], VEXT32(v[1],zero,2));
    v[2]=X128(v[2], VEXT32(v[0],zero,2));
    v[1]=X128(v[1], clr0(VEXT32(v[3],zero,1)));
    v[0]=X128(v[0], clr0(VEXT32(v[2],zero,1)));

    int4(poly,v);
}

static inline
void ibc_32_512_x8( uint32_t * poly )
{
    __m256i m[16];
    for(int r=0;r<16;r++) m[r]=_mm256_loadu_si256((const __m256i*)(poly+8*r));
    __m256i E[8],O[8],q[16];
    for(int b=0;b<8;b++){ E[b]=m[2*b]; O[b]=m[2*b+1]; }
    transpose8x8(E,q);
    transpose8x8(O,q+8);

    // 4 x div s1 = x^2 - x
    for(int i=2;i<4;i++) q[i-2+1+12]=X256(q[i-2+1+12],q[i+12]);
    for(int i=2;i<4;i++) q[i-2+1+8] =X256(q[i-2+1+8], q[i+8]);
    for(int i=2;i<4;i++) q[i-2+1+4] =X256(q[i-2+1+4], q[i+4]);
    for(int i=2;i<4;i++) q[i-2+1]   =X256(q[i-2+1],   q[i]);
    // div s1 = x^2 - x  (-> / x^8 - x^4)
    for(int i=8;i<16;i++) q[i-8+4]=X256(q[i-8+4],q[i]);
    // 2 x div s2 = x^4 - x
    for(int i=4;i<8;i++) q[i-4+1+8]=X256(q[i-4+1+8],q[i+8]);
    for(int i=4;i<8;i++) q[i-4+1]  =X256(q[i-4+1],  q[i]);
    // div s2^2 = ( x^8 - x^2 )
    for(int i=8;i<16;i++) q[i-8+2]=X256(q[i-8+2],q[i]);

    transpose8x8(q,E);
    transpose8x8(q+8,O);
    for(int b=0;b<8;b++){ m[2*b]=E[b]; m[2*b+1]=O[b]; }
    for(int r=0;r<16;r++) _mm256_storeu_si256((__m256i*)(poly+8*r), m[r]);
}

static inline void ibc_32_512( uint32_t * poly , unsigned n_512 )
{
    while( n_512 > 7 ){ ibc_32_512_x8(poly); n_512-=8; poly+=16*8; }
    while( n_512 ){ ibc_32_512_x1(poly); n_512--; poly+=16; }
}

static inline
void _idiv_2t_poly_u32x8( uint32_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=deg_h;i<deg_h*2;i+=8) {
        __m256i pl=_mm256_loadu_si256((const __m256i*)(poly+i-deg_h+deg_l));
        __m256i ph=_mm256_loadu_si256((const __m256i*)(poly+i));
        _mm256_storeu_si256((__m256i*)(poly+i-deg_h+deg_l), X256(pl,ph));
    }
}

// s4 = x^16 - x   (ext by 3)
static inline
void _idiv_s4_u32( uint32_t * poly ) {
    const __m128i zero=_mm_setzero_si128();
    __m128i rem=zero;
    for(int i=0;i<16;i+=4) {
        __m128i ph=_mm_loadu_si128((const __m128i*)(poly+i+16));
        __m128i pl=_mm_loadu_si128((const __m128i*)(poly+i));
        pl=X128(pl, VEXT32(rem,ph,3));
        rem=ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl=_mm_loadu_si128((const __m128i*)(poly+16));
        pl=X128(pl, VEXT32(rem,zero,3));
        _mm_storeu_si128((__m128i*)(poly+16), pl);
    }
}

// s4^2 = x^32 - x^2  (ext by 2)
static inline
void _idiv_s4sq_u32( uint32_t * poly ) {
    const __m128i zero=_mm_setzero_si128();
    __m128i rem=zero;
    for(int i=0;i<32;i+=4) {
        __m128i ph=_mm_loadu_si128((const __m128i*)(poly+i+32));
        __m128i pl=_mm_loadu_si128((const __m128i*)(poly+i));
        pl=X128(pl, VEXT32(rem,ph,2));
        rem=ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl=_mm_loadu_si128((const __m128i*)(poly+32));
        pl=X128(pl, VEXT32(rem,zero,2));
        _mm_storeu_si128((__m128i*)(poly+32), pl);
    }
}

static
void irepr_s4_u32( uint32_t * poly , unsigned n_32 )
{
    unsigned log_n=__builtin_ctz(n_32);
    if(log_n<5) return;
    for(unsigned j=0;j<n_32;j+=32) { _idiv_s4_u32(poly+j); }
    if(n_32>=64){ for(unsigned j=0;j<n_32;j+=64) { _idiv_s4sq_u32(poly+j); } }
    for(int i=2;i<(int)log_n-4;i++){
        unsigned s_h=1u<<(i+4);
        unsigned s_l=1u<<(i);
        unsigned len=1u<<(i+5);
        for(unsigned j=0;j<n_32;j+=len) { _idiv_2t_poly_u32x8(poly+j,s_h,s_l); }
    }
}

void ibc_32( void * _poly , unsigned n_32 )
{
    uint32_t * poly=_poly;
    if(2>=n_32) return;
    if(4>=n_32) { ibc_32_128(poly); return; }
    if(8>=n_32) { ibc_32_256(poly); return; }
    if(16>=n_32) { ibc_32_512_x1(poly); return; }
    unsigned n_512=n_32>>4;
    ibc_32_512(poly,n_512);
    ibc_512(poly,n_512);
    irepr_s4_u32(poly,n_32);
}

