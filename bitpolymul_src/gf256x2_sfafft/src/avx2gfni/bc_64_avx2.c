#include "bc_64.h"
#include "bc_1024.h"

#include <immintrin.h>
#include <stdint.h>

//////////////////////////////////
// helpers
//
// NEON vextq_u64(a,b,1) : 取 b 的下半部跟 a 的上半部
// AVX2 對應為 _mm_alignr_epi8 ，位移 8 bytes (64 bits)
#define VEXT64(a,b,n)   _mm_alignr_epi8((b),(a),8*(n))

#define X128(a,b)  _mm_xor_si128((a),(b))
#define X256(a,b)  _mm256_xor_si256((a),(b))

// 清空 __m128i 的 lower 64-bits (同 NEON vsetq_lane_u64(0, v, 0))
static inline __m128i clr0_64(__m128i v){ 
    return _mm_and_si128(v, _mm_set_epi32(-1, -1, 0, 0)); 
}

// shift right 128-bit vector by 64 bits (將 upper 移到 lower，upper 清零)
#define SHR128_64(v)  _mm_srli_si128((v), 8)

// shift left 128-bit vector by 64 bits (將 lower 移到 upper，lower 清零)
#define SLL128_64(v)  _mm_slli_si128((v), 8)


// ---- vld4q / vst4q 64-bit 模擬 (讀取 8 個 uint64_t 並分為 4 個 v[i] = {p_i, p_{i+4}}) ----
static inline void deint4_64(const uint64_t *poly, __m128i v[4]){
    __m128i a = _mm_loadu_si128((const __m128i*)(poly + 0));
    __m128i b = _mm_loadu_si128((const __m128i*)(poly + 2));
    __m128i c = _mm_loadu_si128((const __m128i*)(poly + 4));
    __m128i d = _mm_loadu_si128((const __m128i*)(poly + 6));
    v[0] = _mm_unpacklo_epi64(a, c);
    v[1] = _mm_unpackhi_epi64(a, c);
    v[2] = _mm_unpacklo_epi64(b, d);
    v[3] = _mm_unpackhi_epi64(b, d);
}
static inline void int4_64(uint64_t *poly, const __m128i v[4]){
    _mm_storeu_si128((__m128i*)(poly + 0), _mm_unpacklo_epi64(v[0], v[1]));
    _mm_storeu_si128((__m128i*)(poly + 2), _mm_unpacklo_epi64(v[2], v[3]));
    _mm_storeu_si128((__m128i*)(poly + 4), _mm_unpackhi_epi64(v[0], v[1]));
    _mm_storeu_si128((__m128i*)(poly + 6), _mm_unpackhi_epi64(v[2], v[3]));
}

// ---- 4x4 u64 transpose (對應 bc_64_1024_x4 使用) ----
static inline void transpose4x4_64(const __m256i in[4], __m256i out[4]){
    __m256i t0 = _mm256_unpacklo_epi64(in[0], in[1]);
    __m256i t1 = _mm256_unpackhi_epi64(in[0], in[1]);
    __m256i t2 = _mm256_unpacklo_epi64(in[2], in[3]);
    __m256i t3 = _mm256_unpackhi_epi64(in[2], in[3]);

    out[0] = _mm256_permute2x128_si256(t0, t2, 0x20);
    out[2] = _mm256_permute2x128_si256(t0, t2, 0x31);
    out[1] = _mm256_permute2x128_si256(t1, t3, 0x20);
    out[3] = _mm256_permute2x128_si256(t1, t3, 0x31);
}

//////////////////////////////////
// forward small kernels

static inline
void bc_64_256( uint64_t * poly )
{
    __m128i p01 = _mm_loadu_si128((const __m128i*)poly);
    __m128i p23 = _mm_loadu_si128((const __m128i*)(poly+2));
    
    __m128i p3_ = SHR128_64(p23);
    p23 = X128(p23, p3_);
    p01 = X128(p01, SLL128_64(p23)); // VEXT64(zero, p23, 1) 相等於將 p23 下半移到上半
    
    _mm_storeu_si128((__m128i*)poly, p01);
    _mm_storeu_si128((__m128i*)(poly+2), p23);
}

static inline
void bc_64_512( uint64_t * poly )
{
    __m128i v[4]; deint4_64(poly, v);

    // div x^4 - x
    v[0] = X128(v[0], clr0_64(v[3]));
    v[3] = X128(v[3], SHR128_64(v[2]));
    v[2] = X128(v[2], SHR128_64(v[1]));
    v[1] = X128(v[1], SHR128_64(v[0]));

    // 2x div x^2 - x
    v[2] = X128(v[2], v[3]);
    v[1] = X128(v[1], v[2]);

    int4_64(poly, v);
}

static inline
void bc_64_1024_x1( uint64_t * poly )
{
    __m128i v0[4]; deint4_64(poly, v0);
    __m128i v1[4]; deint4_64(poly+8, v1);

    // div s2^2 = ( x^8 - x^2 )
    v1[1] = X128(v1[1], SHR128_64(v1[3]));
    v1[0] = X128(v1[0], SHR128_64(v1[2]));
    v0[1] = X128(v0[1], SLL128_64(v1[3]));
    v0[0] = X128(v0[0], SLL128_64(v1[2]));
    v0[3] = X128(v0[3], v1[1]);
    v0[2] = X128(v0[2], v1[0]);

    // 2 x div s2 = x^4 - x
    v0[0] = X128(v0[0], clr0_64(v0[3]));
    v0[3] = X128(v0[3], SHR128_64(v0[2]));
    v0[2] = X128(v0[2], SHR128_64(v0[1]));
    v0[1] = X128(v0[1], SHR128_64(v0[0]));

    v1[0] = X128(v1[0], clr0_64(v1[3]));
    v1[3] = X128(v1[3], SHR128_64(v1[2]));
    v1[2] = X128(v1[2], SHR128_64(v1[1]));
    v1[1] = X128(v1[1], SHR128_64(v1[0]));

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    v1[0] = X128(v1[0], SHR128_64(v1[0]));
    v1[1] = X128(v1[1], SHR128_64(v1[1]));
    v1[2] = X128(v1[2], SHR128_64(v1[2]));
    v1[3] = X128(v1[3], SHR128_64(v1[3]));

    v0[0] = X128(v0[0], SLL128_64(v1[0]));
    v0[1] = X128(v0[1], SLL128_64(v1[1]));
    v0[2] = X128(v0[2], SLL128_64(v1[2]));
    v0[3] = X128(v0[3], SLL128_64(v1[3]));

    // 4 x div s1 = x^2 - x
    v0[2] = X128(v0[2], v0[3]);
    v0[1] = X128(v0[1], v0[2]);

    v1[2] = X128(v1[2], v1[3]);
    v1[1] = X128(v1[1], v1[2]);

    int4_64(poly, v0);
    int4_64(poly+8, v1);
}

// 採用 256-bit AVX2 平行處理 4 個 1024 block，取代原來的 _x2
static inline
void bc_64_1024_x4( uint64_t * poly )
{
    __m256i q[16];
    for(int chunk=0; chunk<4; chunk++) {
        __m256i in[4];
        in[0] = _mm256_loadu_si256((const __m256i*)(poly + 0 + 4*chunk));
        in[1] = _mm256_loadu_si256((const __m256i*)(poly + 16 + 4*chunk));
        in[2] = _mm256_loadu_si256((const __m256i*)(poly + 32 + 4*chunk));
        in[3] = _mm256_loadu_si256((const __m256i*)(poly + 48 + 4*chunk));
        __m256i out[4];
        transpose4x4_64(in, out);
        q[4*chunk + 0] = out[0];
        q[4*chunk + 1] = out[1];
        q[4*chunk + 2] = out[2];
        q[4*chunk + 3] = out[3];
    }

    // poly has 16 terms
    // div s2^2 = ( x^8 - x^2 )
    for(int i=16-1;i>=8;i--) q[i-8+2] = X256(q[i-8+2], q[i]);

    // 2 x div s2 = x^4 - x
    for(int i=8-1;i>=4;i--) q[i-4+1+8] = X256(q[i-4+1+8], q[i+8]);
    for(int i=8-1;i>=4;i--) q[i-4+1]   = X256(q[i-4+1],   q[i]);

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    for(int i=16-1;i>=8;i--) q[i-8+4] = X256(q[i-8+4], q[i]);

    // 4 x div s1 = x^2 - x
    for(int i=4-1;i>=2;i--) q[i-2+1+12] = X256(q[i-2+1+12], q[i+12]);
    for(int i=4-1;i>=2;i--) q[i-2+1+8]  = X256(q[i-2+1+8],  q[i+8]);
    for(int i=4-1;i>=2;i--) q[i-2+1+4]  = X256(q[i-2+1+4],  q[i+4]);
    for(int i=4-1;i>=2;i--) q[i-2+1]    = X256(q[i-2+1],    q[i]);

    for(int chunk=0; chunk<4; chunk++) {
        __m256i in[4] = { q[4*chunk], q[4*chunk+1], q[4*chunk+2], q[4*chunk+3] };
        __m256i out[4];
        transpose4x4_64(in, out);
        _mm256_storeu_si256((__m256i*)(poly + 0 + 4*chunk), out[0]);
        _mm256_storeu_si256((__m256i*)(poly + 16 + 4*chunk), out[1]);
        _mm256_storeu_si256((__m256i*)(poly + 32 + 4*chunk), out[2]);
        _mm256_storeu_si256((__m256i*)(poly + 48 + 4*chunk), out[3]);
    }
}

static inline void bc_64_1024( uint64_t * poly , unsigned n_1024 )
{
    while( n_1024 > 3 ) {
        bc_64_1024_x4( poly );
        n_1024 -= 4;
        poly += 16*4;
    }
    while( n_1024 ) { 
        bc_64_1024_x1( poly ); 
        n_1024--;
        poly += 16;
    }
}


//////////////////
// repr_s4 layer

static inline
void _div_2t_poly_u64x4( uint64_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=(deg_h*2-4);i>=deg_h;i-=4) {
        __m256i pl = _mm256_loadu_si256((const __m256i*)(poly+i-deg_h+deg_l));
        __m256i ph = _mm256_loadu_si256((const __m256i*)(poly+i));
        _mm256_storeu_si256((__m256i*)(poly+i-deg_h+deg_l), X256(pl,ph));
    }
}

static inline
void _div_s4_u64( uint64_t * poly ) {
    const __m128i zero = _mm_setzero_si128();
    __m128i rem = zero;
    for(int i=16;i>0;i-=2) {
        __m128i ph = _mm_loadu_si128((const __m128i*)(poly+i+14));
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+i));
        pl = X128(pl, VEXT64(ph, rem, 1));
        rem = ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl = _mm_loadu_si128((const __m128i*)poly);
        pl = X128(pl, VEXT64(zero, rem, 1));
        _mm_storeu_si128((__m128i*)poly, pl);
    }
}

static
void repr_s4_u64( uint64_t * poly , unsigned n_64 )
{
    unsigned log_n = __builtin_ctz( n_64 );
    if (log_n < 5) return;
    int i = log_n - 4 - 1;
    for(;i>0;i-- ){
        unsigned s_h = 1u<<(i+4);
        unsigned s_l = 1u<<(i);
        unsigned len = 1u<<(i+5);
        for(unsigned j=0;j<n_64;j+=len) { _div_2t_poly_u64x4( poly+j , s_h , s_l ); }
    }
    for(unsigned j=0;j<n_64;j+=32) { _div_s4_u64( poly+j ); }
}


void bc_64( void * _poly , unsigned n_64 )
{
    uint64_t * poly = (uint64_t *)_poly;
    if(2>=n_64) return;
    if(4>=n_64) { bc_64_256(poly); return; }
    if(8>=n_64) { bc_64_512(poly); return; }
    if(16>=n_64) { bc_64_1024_x1(poly); return; }
    repr_s4_u64( poly , n_64 );
    unsigned n_1024 = n_64>>4;
    bc_64_1024( poly , n_1024 );
    bc_1024( poly , n_1024 );
}


//////////////////////////////////
// inverse small kernels

static inline
void ibc_64_256( uint64_t * poly )
{
    __m128i p01 = _mm_loadu_si128((const __m128i*)poly);
    __m128i p23 = _mm_loadu_si128((const __m128i*)(poly+2));
    
    __m128i p3_ = SHR128_64(p23);
    p01 = X128(p01, SLL128_64(p23));
    p23 = X128(p23, p3_);
    
    _mm_storeu_si128((__m128i*)poly, p01);
    _mm_storeu_si128((__m128i*)(poly+2), p23);
}

static inline
void ibc_64_512( uint64_t * poly )
{
    __m128i v[4]; deint4_64(poly, v);

    // 2x div x^2 - x
    v[1] = X128(v[1], v[2]);
    v[2] = X128(v[2], v[3]);

    // div x^4 - x
    v[1] = X128(v[1], SHR128_64(v[0]));
    v[2] = X128(v[2], SHR128_64(v[1]));
    v[3] = X128(v[3], SHR128_64(v[2]));
    v[0] = X128(v[0], clr0_64(v[3]));

    int4_64(poly, v);
}

static inline
void ibc_64_1024_x1( uint64_t * poly )
{
    __m128i v0[4]; deint4_64(poly, v0);
    __m128i v1[4]; deint4_64(poly+8, v1);

    // 4 x div s1 = x^2 - x
    v0[1] = X128(v0[1], v0[2]);
    v0[2] = X128(v0[2], v0[3]);

    v1[1] = X128(v1[1], v1[2]);
    v1[2] = X128(v1[2], v1[3]);

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    v0[0] = X128(v0[0], SLL128_64(v1[0]));
    v0[1] = X128(v0[1], SLL128_64(v1[1]));
    v0[2] = X128(v0[2], SLL128_64(v1[2]));
    v0[3] = X128(v0[3], SLL128_64(v1[3]));

    v1[0] = X128(v1[0], SHR128_64(v1[0]));
    v1[1] = X128(v1[1], SHR128_64(v1[1]));
    v1[2] = X128(v1[2], SHR128_64(v1[2]));
    v1[3] = X128(v1[3], SHR128_64(v1[3]));

    // 2 x div s2 = x^4 - x
    v0[1] = X128(v0[1], SHR128_64(v0[0]));
    v0[2] = X128(v0[2], SHR128_64(v0[1]));
    v0[3] = X128(v0[3], SHR128_64(v0[2]));
    v0[0] = X128(v0[0], clr0_64(v0[3]));

    v1[1] = X128(v1[1], SHR128_64(v1[0]));
    v1[2] = X128(v1[2], SHR128_64(v1[1]));
    v1[3] = X128(v1[3], SHR128_64(v1[2]));
    v1[0] = X128(v1[0], clr0_64(v1[3]));

    // div s2^2 = ( x^8 - x^2 )
    v0[3] = X128(v0[3], v1[1]);
    v0[2] = X128(v0[2], v1[0]);
    v0[1] = X128(v0[1], SLL128_64(v1[3]));
    v0[0] = X128(v0[0], SLL128_64(v1[2]));
    
    v1[1] = X128(v1[1], SHR128_64(v1[3]));
    v1[0] = X128(v1[0], SHR128_64(v1[2]));

    int4_64(poly, v0);
    int4_64(poly+8, v1);
}

static inline
void ibc_64_1024_x4( uint64_t * poly )
{
    __m256i q[16];
    for(int chunk=0; chunk<4; chunk++) {
        __m256i in[4];
        in[0] = _mm256_loadu_si256((const __m256i*)(poly + 0 + 4*chunk));
        in[1] = _mm256_loadu_si256((const __m256i*)(poly + 16 + 4*chunk));
        in[2] = _mm256_loadu_si256((const __m256i*)(poly + 32 + 4*chunk));
        in[3] = _mm256_loadu_si256((const __m256i*)(poly + 48 + 4*chunk));
        __m256i out[4];
        transpose4x4_64(in, out);
        q[4*chunk + 0] = out[0];
        q[4*chunk + 1] = out[1];
        q[4*chunk + 2] = out[2];
        q[4*chunk + 3] = out[3];
    }

    // poly has 16 terms
    // 4 x div s1 = x^2 - x
    for(int i=2;i<4;i++) q[i-2+1+12] = X256(q[i-2+1+12], q[i+12]);
    for(int i=2;i<4;i++) q[i-2+1+8]  = X256(q[i-2+1+8],  q[i+8]);
    for(int i=2;i<4;i++) q[i-2+1+4]  = X256(q[i-2+1+4],  q[i+4]);
    for(int i=2;i<4;i++) q[i-2+1]    = X256(q[i-2+1],    q[i]);

    // div s1 = x^2 - x , each coef has 4 terms. --> / x^8 - x^4
    for(int i=8;i<16;i++) q[i-8+4] = X256(q[i-8+4], q[i]);

    // 2 x div s2 = x^4 - x
    for(int i=4;i<8;i++) q[i-4+1+8] = X256(q[i-4+1+8], q[i+8]);
    for(int i=4;i<8;i++) q[i-4+1]   = X256(q[i-4+1],   q[i]);

    // div s2^2 = ( x^8 - x^2 )
    for(int i=8;i<16;i++) q[i-8+2] = X256(q[i-8+2], q[i]);

    for(int chunk=0; chunk<4; chunk++) {
        __m256i in[4] = { q[4*chunk], q[4*chunk+1], q[4*chunk+2], q[4*chunk+3] };
        __m256i out[4];
        transpose4x4_64(in, out);
        _mm256_storeu_si256((__m256i*)(poly + 0 + 4*chunk), out[0]);
        _mm256_storeu_si256((__m256i*)(poly + 16 + 4*chunk), out[1]);
        _mm256_storeu_si256((__m256i*)(poly + 32 + 4*chunk), out[2]);
        _mm256_storeu_si256((__m256i*)(poly + 48 + 4*chunk), out[3]);
    }
}

static inline void ibc_64_1024( uint64_t * poly , unsigned n_1024 )
{
    while( n_1024 > 3 ) {
        ibc_64_1024_x4( poly );
        n_1024 -= 4;
        poly += 16*4;
    }
    while( n_1024 ) { 
        ibc_64_1024_x1( poly ); 
        n_1024--; 
        poly += 16;
    }
}


//////////////////
// inverse repr_s4 layer

static inline
void _idiv_2t_poly_u64x4( uint64_t * poly , unsigned deg_h, unsigned deg_l ) {
    for(unsigned i=deg_h;i<deg_h*2;i+=4) {
        __m256i pl = _mm256_loadu_si256((const __m256i*)(poly+i-deg_h+deg_l));
        __m256i ph = _mm256_loadu_si256((const __m256i*)(poly+i));
        _mm256_storeu_si256((__m256i*)(poly+i-deg_h+deg_l), X256(pl,ph));
    }
}

static inline
void _idiv_s4_u64( uint64_t * poly ) {
    const __m128i zero = _mm_setzero_si128();
    __m128i rem = zero;
    for(int i=0;i<16;i+=2) {
        __m128i ph = _mm_loadu_si128((const __m128i*)(poly+i+16));
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+i));
        pl = X128(pl, VEXT64(rem, ph, 1));
        rem = ph;
        _mm_storeu_si128((__m128i*)(poly+i), pl);
    }
    {
        __m128i pl = _mm_loadu_si128((const __m128i*)(poly+16));
        pl = X128(pl, VEXT64(rem, zero, 1));
        _mm_storeu_si128((__m128i*)(poly+16), pl);
    }
}

static
void irepr_s4_u64( uint64_t * poly , unsigned n_64 )
{
    unsigned log_n = __builtin_ctz( n_64 );
    if (log_n < 5) return;
    for(unsigned j=0;j<n_64;j+=32) { _idiv_s4_u64( poly+j ); }
    for(int i=1;i<(int)log_n-4;i++ ){
        unsigned s_h = 1u<<(i+4);
        unsigned s_l = 1u<<(i);
        unsigned len = 1u<<(i+5);
        for(unsigned j=0;j<n_64;j+=len) { _idiv_2t_poly_u64x4( poly+j , s_h , s_l ); }
    }
}


void ibc_64( void * _poly , unsigned n_64 )
{
    uint64_t * poly = (uint64_t *)_poly;
    if(2>=n_64) return;
    if(4>=n_64) { ibc_64_256(poly); return; }
    if(8>=n_64) { ibc_64_512(poly); return; }
    if(16>=n_64) { ibc_64_1024_x1(poly); return; }

    unsigned n_1024 = n_64>>4;
    ibc_64_1024( poly , n_1024 );
    ibc_1024( poly , n_1024 );
    irepr_s4_u64( poly , n_64 );
}

