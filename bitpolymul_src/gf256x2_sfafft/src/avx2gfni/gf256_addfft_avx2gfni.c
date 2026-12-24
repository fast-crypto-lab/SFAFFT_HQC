/* ===========================================================================
 * gf256_addfft_avx2.c
 *
 * AVX2 + GFNI port of gf256_addfft_gfni.c
 *
 * build:  -mavx2 -mgfni
 *
 * Strategy: 2 independent AddFFT instances, one per 128-bit lane.
 *
 * The entire algorithm is lane-local -- every primitive it uses
 * (vpxor / vpsrldq / vpslldq / vpalignr / vpshufb / vpshufd / vpunpck* /
 *  vpsrlq / vpsllq / vgf2p8mulb) operates inside each 128-bit lane on AVX2
 * -- so the SSE body lifts 1:1 to 256 bits with *zero* cross-lane fixups.
 * The only cross-lane work is de-interleaving on the way in and re-
 * interleaving on the way out, with vperm2i128.
 *
 * Twiddle constants are the same for both lanes, so they are pulled in with
 * vbroadcasti128 (a folded memory operand, effectively free).
 *
 * Memory layout, forward:
 *      in  : instance0 = a[0..63]     , instance1 = a[64..127]     (128 B)
 *      out : instance0 = a_fft[0..127], instance1 = a_fft[128..255] (256 B)
 * Memory layout, inverse: both sides 2 x 128 bytes, same convention.
 *
 * Unlike the SSE file, bc / ibc run on registers here: the de-interleaved
 * data is already in ymm, so the memcpy + store/reload round trip is gone.
 * =========================================================================== */

#include "gf256_addfft.h"

#include <immintrin.h>
#include <stdint.h>

#if defined(_MSC_VER)
#  define ALIGN32 __declspec(align(32))
#else
#  define ALIGN32 __attribute__((aligned(32)))
#endif

/* ---------------------------------------------------------------------------
 * GF(256) multiply via GFNI. this is the AES field GF(2)[x]/(x^8+x^4+x^3+x+1).
 * ------------------------------------------------------------------------- */

 #define GF_MUL(a,b)   _mm256_gf2p8mul_epi8( (a), (b) )

#define XOR(a,b)  _mm256_xor_si256( (a), (b) )

/* per-lane byte shifts / windows -- identical semantics to the SSE versions */
#define SRLB(x,k)     _mm256_srli_si256( (x), (k) )        /* >> k bytes    */
#define SLLB(x,k)     _mm256_slli_si256( (x), (k) )        /* << k bytes    */
#define ALIGNR(h,l,k) _mm256_alignr_epi8( (h), (l), (k) )  /* vext(l,h,k)   */


/* ===========================================================================
 * bc.
 * =========================================================================== */

/* ---- one 128-bit-lane-pair of bc_8_16 ---------------------------------- */
static inline __m256i bc_8_16_unit_avx2( __m256i r )
{
    __m256i h, w;

    /* div s2^2 = x^8 - x^2 : (s=6, D=2..9) + (s=12, D=2,3) */
    h = SRLB( r, 8 );
    w = XOR( h, SRLB( h, 6 ) );
    r = XOR( r, SLLB( w, 2 ) );

    /* 2 x div s2 = x^4 - x : (s=3, D=1..4,9..12) + (s=6, D=1,9) -- u64 lane */
    r = XOR( r, _mm256_slli_epi64(
            XOR( _mm256_srli_epi64( r, 32 ), _mm256_srli_epi64( r, 56 ) ), 8 ) );

    /* div s1 = x^2 - x : (s=4, D=4..11) + (s=8, D=4..7) */
    h = SRLB( r, 8 );
    w = XOR( h, SRLB( h, 4 ) );
    r = XOR( r, SLLB( w, 4 ) );

    /* 4 x div s1 : (s=1, D=1,2 mod 4) + (s=2, D=1 mod 4) -- u32 lane */
    r = XOR( r, _mm256_slli_epi32(
            XOR( _mm256_srli_epi32( r, 16 ), _mm256_srli_epi32( r, 24 ) ), 8 ) );

    return r;
}

/* ---- 64-byte basis conversion, in registers ---------------------------- */
static inline void bc_8_64_avx2( __m256i *p0, __m256i *p1,
                                 __m256i *p2, __m256i *p3 )
{
    __m256i v0 = *p0, v1 = *p1, v2 = *p2, v3 = *p3, t, u, w;

    /* ==== repr_s4_64 ==================================================== */

    /* div_s4_sq : s4^2 = x^32 - x^2                                        *
     * byte[b] ^= byte[b+30] for b=2..33 , plus byte[2,3] ^= byte[62,63]    */
    t  = SRLB( v3, 14 );                  /* [b62,b63, 0 x14]               */
    u  = XOR( v2, t );                    /* fold the b+60 term in          */
    w  = ALIGNR( v3, v2, 14 );            /* 30-byte window for v1          */
    v0 = XOR( v0, SLLB( u, 2 ) );         /* shl 2 bytes                    */
    v1 = XOR( v1, w );
    v2 = XOR( v2, t );                    /* v3 untouched                   */

    /* div_s4 on bytes 0..31 : s4 = x^16 - x                                *
     * byte[b] ^= byte[b+15] for b=1..16 , plus byte[1] ^= byte[31]         */
    t  = SRLB( v1, 15 );                  /* [b31, 0 x15]                   */
    u  = XOR( v1, t );
    v0 = XOR( v0, SLLB( u, 1 ) );         /* shl 1 byte                     */
    v1 = XOR( v1, t );

    /* div_s4 on bytes 32..63 */
    t  = SRLB( v3, 15 );
    u  = XOR( v3, t );
    v2 = XOR( v2, SLLB( u, 1 ) );
    v3 = XOR( v3, t );

    /* ==== bc_8_16_x4 : four independent chains ========================== */
    v0 = bc_8_16_unit_avx2( v0 );
    v1 = bc_8_16_unit_avx2( v1 );
    v2 = bc_8_16_unit_avx2( v2 );
    v3 = bc_8_16_unit_avx2( v3 );

    /* ==== bc_128_4 : div by x^2 - x over 128-bit coefficients =========== */
    v2 = XOR( v2, v3 );
    v1 = XOR( v1, v2 );

    *p0 = v0;  *p1 = v1;  *p2 = v2;  *p3 = v3;
}


/* ===========================================================================
 * ibc.
 * =========================================================================== */

/* ---- ibc_128_8 : div by x^2-x twice, then x^4-x -------------- 8 XOR ---- */
static inline void ibc_128_8_avx2( __m256i *v )
{
    __m256i t   = XOR( v[2], v[4] );
    __m256i v5n = XOR( v[5], v[6] );
    __m256i v6n = XOR( v[6], v[7] );

    v[1] = XOR( v[1], t );
    v[2] = XOR( v[2], XOR( v[3], v5n ) );
    v[3] = XOR( v[3], v6n );
    v[4] = XOR( v[4], v[7] );
    v[5] = v5n;
    v[6] = v6n;                       /* v0, v7 untouched */
}

/* ---- one block of ibc_8_16 --------------------------------------------- */
static inline __m256i ibc_8_16_unit_avx2( __m256i r )
{
    /* 4 x div s1 = x^2 - x : s=1, D={1,2 mod 4} -- u32 lane */
    r = XOR( r, _mm256_slli_epi32( _mm256_srli_epi32( r, 16 ), 8 ) );

    /* div s1 = x^2 - x : s=4, D={4..11} */
    r = XOR( r, SLLB( SRLB( r, 8 ), 4 ) );

    /* 2 x div s2 = x^4 - x : s=3, D={1..4,9..12} -- u64 lane */
    r = XOR( r, _mm256_slli_epi64( _mm256_srli_epi64( r, 32 ), 8 ) );

    /* div s2^2 = x^8 - x^2 : s=6, D={2..9} */
    r = XOR( r, SLLB( SRLB( r, 8 ), 2 ) );

    return r;
}

/* ---- irepr_s4_128 ------------------------------------------------------ */

/* s4 = x^16 - x , 32 bytes = (a,b) : byte[n] ^= byte[n+15] for n=1..16 */
static inline void idiv_s4_avx2( __m256i *a, __m256i *b )
{
    __m256i ca = SLLB( *b,  1 );                 /* shl 1 byte     */
    __m256i cb = SRLB( *b, 15 );                 /* [b31, 0 x15]   */
    *a = XOR( *a, ca );
    *b = XOR( *b, cb );
}

/* s4^2 = x^32 - x^2 , 64 bytes : byte[n] ^= byte[n+30] for n=2..33 */
static inline void idiv_s4_sq_avx2( __m256i *w0, __m256i *w1,
                                    __m256i *w2, __m256i *w3 )
{
    __m256i c0 = SLLB( *w2, 2 );                 /* shl 2 bytes    */
    __m256i c1 = ALIGNR( *w3, *w2, 14 );
    __m256i c2 = SRLB( *w3, 14 );
    *w0 = XOR( *w0, c0 );
    *w1 = XOR( *w1, c1 );
    *w2 = XOR( *w2, c2 );                        /* w3 untouched   */
}

/* s4^4 = x^64 - x^4 , 128 bytes : byte[n] ^= byte[n+60] for n=4..67 */
static inline void idiv_s4_to_fourth_avx2( __m256i *v )
{
    __m256i c0 = SLLB( v[4], 4 );                /* shl 4 bytes    */
    __m256i c1 = ALIGNR( v[5], v[4], 12 );
    __m256i c2 = ALIGNR( v[6], v[5], 12 );
    __m256i c3 = ALIGNR( v[7], v[6], 12 );
    __m256i c4 = SRLB( v[7], 12 );
    v[0] = XOR( v[0], c0 );  v[1] = XOR( v[1], c1 );
    v[2] = XOR( v[2], c2 );  v[3] = XOR( v[3], c3 );
    v[4] = XOR( v[4], c4 );                      /* v5..v7 untouched */
}

/* ---- full 128-byte inverse basis conversion, in registers -------------- */
static inline void ibc_8_128_avx2( __m256i *v )
{
    ibc_128_8_avx2( v );

    v[0]=ibc_8_16_unit_avx2(v[0]); v[1]=ibc_8_16_unit_avx2(v[1]);
    v[2]=ibc_8_16_unit_avx2(v[2]); v[3]=ibc_8_16_unit_avx2(v[3]);
    v[4]=ibc_8_16_unit_avx2(v[4]); v[5]=ibc_8_16_unit_avx2(v[5]);
    v[6]=ibc_8_16_unit_avx2(v[6]); v[7]=ibc_8_16_unit_avx2(v[7]);

    idiv_s4_avx2(&v[0],&v[1]);  idiv_s4_avx2(&v[2],&v[3]);
    idiv_s4_avx2(&v[4],&v[5]);  idiv_s4_avx2(&v[6],&v[7]);
    idiv_s4_sq_avx2(&v[0],&v[1],&v[2],&v[3]);
    idiv_s4_sq_avx2(&v[4],&v[5],&v[6],&v[7]);
    idiv_s4_to_fourth_avx2( v );
}


/* ===========================================================================
 * btfy.
 * =========================================================================== */

#include "cidx_to_gf256x2.h"

/* twiddle lane tables:  perm_s[lane] = lane >> s      (perm_0 == identity) */
static const uint8_t __btfy_perm3[16] ALIGN32 = {
    0,0,0,0,0,0,0,0,  1,1,1,1,1,1,1,1 };
static const uint8_t __btfy_perm2[16] ALIGN32 = {
    0,0,0,0,  1,1,1,1,  2,2,2,2,  3,3,3,3 };
static const uint8_t __btfy_perm1[16] ALIGN32 = {
    0,0,1,1,  2,2,3,3,  4,4,5,5,  6,6,7,7 };

/* TRN1/TRN2 emulation -- see gf256_addfft_gfni.c.  AVX2 unpck/pshufb/pshufd
 * are all within-lane, so the SSE sequences are used verbatim at 256 bits. */
static const uint8_t __trn_pm8 [16] ALIGN32 = {
    0,2,4,6,8,10,12,14,  1,3,5,7,9,11,13,15 };
static const uint8_t __trn_pm16[16] ALIGN32 = {
    0,1, 4,5, 8,9, 12,13,  2,3, 6,7, 10,11, 14,15 };

#define BCAST(p)  _mm256_broadcastsi128_si256( _mm_load_si128((const __m128i *)(p)) )

#define TRN_PAIR_U8(x,y)  do {                                                \
        const __m256i _p = BCAST(__trn_pm8);                                  \
        __m256i _a = _mm256_shuffle_epi8( (x), _p );                          \
        __m256i _b = _mm256_shuffle_epi8( (y), _p );                          \
        (x) = _mm256_unpacklo_epi8( _a, _b );                                 \
        (y) = _mm256_unpackhi_epi8( _a, _b );                                 \
    } while(0)

#define TRN_PAIR_U16(x,y) do {                                                \
        const __m256i _p = BCAST(__trn_pm16);                                 \
        __m256i _a = _mm256_shuffle_epi8( (x), _p );                          \
        __m256i _b = _mm256_shuffle_epi8( (y), _p );                          \
        (x) = _mm256_unpacklo_epi16( _a, _b );                                \
        (y) = _mm256_unpackhi_epi16( _a, _b );                                \
    } while(0)

#define TRN_PAIR_U32(x,y) do {                                                \
        __m256i _a = _mm256_shuffle_epi32( (x), 0xD8 );                       \
        __m256i _b = _mm256_shuffle_epi32( (y), 0xD8 );                       \
        (x) = _mm256_unpacklo_epi32( _a, _b );                                \
        (y) = _mm256_unpackhi_epi32( _a, _b );                                \
    } while(0)

#define TRN_PAIR_U64(x,y) do {                                                \
        __m256i _a = (x), _b = (y);                                           \
        (x) = _mm256_unpacklo_epi64( _a, _b );                                \
        (y) = _mm256_unpackhi_epi64( _a, _b );                                \
    } while(0)

/* forward butterfly :  v0 ^= v1*kk ; v1 ^= v0   (v1 uses the updated v0) */
#define BTFY(v0,v1,kk)  do {                                                  \
        (v0) = XOR( (v0), GF_MUL( (v1), (kk) ) );                             \
        (v1) = XOR( (v1), (v0) );                                             \
    } while(0)
#define BTFY_Z(v0,v1)   do { (v1) = XOR( (v1), (v0) ); } while(0)   /* kk==0 */

/* inverse butterfly :  v1 ^= v0 ; v0 ^= v1*kk   (v0 uses the updated v1) */
#define IBTFY(v0,v1,kk) do {                                                  \
        (v1) = XOR( (v1), (v0) );                                             \
        (v0) = XOR( (v0), GF_MUL( (v1), (kk) ) );                             \
    } while(0)
#define IBTFY_Z(v0,v1)  do { (v1) = XOR( (v1), (v0) ); } while(0)   /* kk==0 */

/* twiddles are identical in both lanes -> vbroadcasti128 */
#define KID(base) _mm256_broadcastsi128_si256(                                \
                      _mm_loadu_si128( (const __m128i *)( C + (base) ) ) )
#define KV(base)  _mm256_shuffle_epi8( KID(base), pm )
#define KB(i)     _mm256_set1_epi8( (char)C[(i)] )

/* ---------------------------------------------------------------------------
 * lane (de)interleave.
 *   LO(x,y) = [ x.lo | y.lo ]   HI(x,y) = [ x.hi | y.hi ]
 * ------------------------------------------------------------------------- */
#define PERM_LO(x,y)  _mm256_permute2x128_si256( (x), (y), 0x20 )
#define PERM_HI(x,y)  _mm256_permute2x128_si256( (x), (y), 0x31 )

/* load 2 x N bytes, chunk k of instance0 -> lane0, of instance1 -> lane1 */
#define DEINTERLEAVE2(dst,k,p,stride)  do {                                   \
        __m256i _t0 = _mm256_loadu_si256((const __m256i *)((p) + 16*(k)));    \
        __m256i _t1 = _mm256_loadu_si256((const __m256i *)((p) + (stride) + 16*(k))); \
        (dst)[(k)  ] = PERM_LO(_t0,_t1);                                      \
        (dst)[(k)+1] = PERM_HI(_t0,_t1);                                      \
    } while(0)

#define INTERLEAVE2(p,stride,k,a,b)  do {                                     \
        _mm256_storeu_si256((__m256i *)((p) + 16*(k)),          PERM_LO(a,b));\
        _mm256_storeu_si256((__m256i *)((p) + (stride) + 16*(k)), PERM_HI(a,b));\
    } while(0)


/* ===========================================================================
 * forward x2 :  a = 2 x 64 bytes in , a_fft = 2 x 128 bytes out (permuted)
 *
 *   a[  0.. 63] -> a_fft[  0..127]
 *   a[ 64..127] -> a_fft[128..255]
 * =========================================================================== */
void addfft_forward_gf256x128_deg64_x2( uint8_t * a_fft , const uint8_t * a )
{
    const uint8_t * C = _even_cidx_to_gf256;
    __m256i r0, r1, r2, r3, r4, r5, r6, r7;

    /* ---- de-interleave 2 x 64 input bytes into lane0 / lane1 ------------ */
    {
        __m256i t0 = _mm256_loadu_si256( (const __m256i *)( a +  0 ) ); /*A0A1*/
        __m256i t1 = _mm256_loadu_si256( (const __m256i *)( a + 64 ) ); /*B0B1*/
        __m256i t2 = _mm256_loadu_si256( (const __m256i *)( a + 32 ) ); /*A2A3*/
        __m256i t3 = _mm256_loadu_si256( (const __m256i *)( a + 96 ) ); /*B2B3*/
        r0 = PERM_LO(t0,t1);   /* [A0|B0] */
        r1 = PERM_HI(t0,t1);   /* [A1|B1] */
        r2 = PERM_LO(t2,t3);   /* [A2|B2] */
        r3 = PERM_HI(t2,t3);   /* [A3|B3] */
    }

    bc_8_64_avx2( &r0, &r1, &r2, &r3 );

    /* duplicate:  out[64+i] = out[i] */
    r4 = r0;  r5 = r1;  r6 = r2;  r7 = r3;

    /* ---- stage 5 : selector = register bit 1 ; C[0]==0 , C[1] ---------- */
    {
        __m256i k = KB(1);
        BTFY_Z(r0,r2);   BTFY_Z(r1,r3);
        BTFY  (r4,r6,k); BTFY  (r5,r7,k);
    }
    /* ---- stage 4 : selector = register bit 0 ; C[0..3] ----------------- */
    {
        BTFY_Z(r0,r1);
        BTFY  (r2,r3, KB(1) );
        BTFY  (r4,r5, KB(2) );
        BTFY  (r6,r7, KB(3) );
    }
    /* ---- stage 3 : trn 64-bit ------------------------------------------ */
    {
        __m256i pm = BCAST(__btfy_perm3);
        TRN_PAIR_U64(r0,r1);  TRN_PAIR_U64(r2,r3);
        TRN_PAIR_U64(r4,r5);  TRN_PAIR_U64(r6,r7);
        BTFY(r0,r1, KV(0) );  BTFY(r2,r3, KV(2) );
        BTFY(r4,r5, KV(4) );  BTFY(r6,r7, KV(6) );
    }
    /* ---- stage 2 : trn 32-bit ------------------------------------------ */
    {
        __m256i pm = BCAST(__btfy_perm2);
        TRN_PAIR_U32(r0,r1);  TRN_PAIR_U32(r2,r3);
        TRN_PAIR_U32(r4,r5);  TRN_PAIR_U32(r6,r7);
        BTFY(r0,r1, KV(0) );  BTFY(r2,r3, KV(4) );
        BTFY(r4,r5, KV(8) );  BTFY(r6,r7, KV(12) );
    }
    /* ---- stage 1 : trn 16-bit ------------------------------------------ */
    {
        __m256i pm = BCAST(__btfy_perm1);
        TRN_PAIR_U16(r0,r1);  TRN_PAIR_U16(r2,r3);
        TRN_PAIR_U16(r4,r5);  TRN_PAIR_U16(r6,r7);
        BTFY(r0,r1, KV(0) );  BTFY(r2,r3, KV(8) );
        BTFY(r4,r5, KV(16) ); BTFY(r6,r7, KV(24) );
    }
    /* ---- stage 0 : trn 8-bit ; twiddle table is the identity ----------- */
    {
        TRN_PAIR_U8(r0,r1);  TRN_PAIR_U8(r2,r3);
        TRN_PAIR_U8(r4,r5);  TRN_PAIR_U8(r6,r7);
        BTFY(r0,r1, KID( 0) );  BTFY(r2,r3, KID(16) );
        BTFY(r4,r5, KID(32) );  BTFY(r6,r7, KID(48) );
    }

    /* ---- re-interleave: lane0 -> a_fft[0..127] , lane1 -> a_fft[128..255] */
    INTERLEAVE2( a_fft, 128, 0, r0, r1 );
    INTERLEAVE2( a_fft, 128, 2, r2, r3 );
    INTERLEAVE2( a_fft, 128, 4, r4, r5 );
    INTERLEAVE2( a_fft, 128, 6, r6, r7 );
}


/* ===========================================================================
 * inverse x2 : a_fft = 2 x 128 bytes in (permuted) , a = 2 x 128 bytes out
 * =========================================================================== */
void addfft_inverse_gf256x128_x2( uint8_t * a , const uint8_t * a_fft )
{
    const uint8_t * C = _even_cidx_to_gf256;
    __m256i v[8];

    /* ---- de-interleave 2 x 128 input bytes ----------------------------- */
    DEINTERLEAVE2( v, 0, a_fft, 128 );
    DEINTERLEAVE2( v, 2, a_fft, 128 );
    DEINTERLEAVE2( v, 4, a_fft, 128 );
    DEINTERLEAVE2( v, 6, a_fft, 128 );

#define r0 v[0]
#define r1 v[1]
#define r2 v[2]
#define r3 v[3]
#define r4 v[4]
#define r5 v[5]
#define r6 v[6]
#define r7 v[7]

    /* ---- stage 0 : selector already in register bit 0 ; identity table -- */
    {
        IBTFY(r0,r1, KID( 0) );  IBTFY(r2,r3, KID(16) );
        IBTFY(r4,r5, KID(32) );  IBTFY(r6,r7, KID(48) );
    }
    /* ---- stage 1 : trn 8-bit ------------------------------------------- */
    {
        __m256i pm = BCAST(__btfy_perm1);
        TRN_PAIR_U8(r0,r1);  TRN_PAIR_U8(r2,r3);
        TRN_PAIR_U8(r4,r5);  TRN_PAIR_U8(r6,r7);
        IBTFY(r0,r1, KV(0) );  IBTFY(r2,r3, KV(8) );
        IBTFY(r4,r5, KV(16) ); IBTFY(r6,r7, KV(24) );
    }
    /* ---- stage 2 : trn 16-bit ------------------------------------------ */
    {
        __m256i pm = BCAST(__btfy_perm2);
        TRN_PAIR_U16(r0,r1);  TRN_PAIR_U16(r2,r3);
        TRN_PAIR_U16(r4,r5);  TRN_PAIR_U16(r6,r7);
        IBTFY(r0,r1, KV(0) );  IBTFY(r2,r3, KV(4) );
        IBTFY(r4,r5, KV(8) );  IBTFY(r6,r7, KV(12) );
    }
    /* ---- stage 3 : trn 32-bit ------------------------------------------ */
    {
        __m256i pm = BCAST(__btfy_perm3);
        TRN_PAIR_U32(r0,r1);  TRN_PAIR_U32(r2,r3);
        TRN_PAIR_U32(r4,r5);  TRN_PAIR_U32(r6,r7);
        IBTFY(r0,r1, KV(0) );  IBTFY(r2,r3, KV(2) );
        IBTFY(r4,r5, KV(4) );  IBTFY(r6,r7, KV(6) );
    }
    /* ---- stage 4 : trn 64-bit -> natural order ; C[0..3] ---------------- */
    {
        TRN_PAIR_U64(r0,r1);  TRN_PAIR_U64(r2,r3);
        TRN_PAIR_U64(r4,r5);  TRN_PAIR_U64(r6,r7);
        IBTFY_Z(r0,r1);
        IBTFY  (r2,r3, KB(1) );
        IBTFY  (r4,r5, KB(2) );
        IBTFY  (r6,r7, KB(3) );
    }
    /* ---- stage 5 : selector = register bit 1 ; C[0]==0 , C[1] ---------- */
    {
        __m256i k = KB(1);
        IBTFY_Z(r0,r2);   IBTFY_Z(r1,r3);
        IBTFY  (r4,r6,k); IBTFY  (r5,r7,k);
    }
    /* ---- stage 6 : selector = register bit 2 ; C[0] == 0 --------------- */
    {
        IBTFY_Z(r0,r4);  IBTFY_Z(r1,r5);  IBTFY_Z(r2,r6);  IBTFY_Z(r3,r7);
    }

    ibc_8_128_avx2( v );

    INTERLEAVE2( a, 128, 0, r0, r1 );
    INTERLEAVE2( a, 128, 2, r2, r3 );
    INTERLEAVE2( a, 128, 4, r4, r5 );
    INTERLEAVE2( a, 128, 6, r6, r7 );

#undef r0
#undef r1
#undef r2
#undef r3
#undef r4
#undef r5
#undef r6
#undef r7
}

#undef BTFY
#undef BTFY_Z
#undef IBTFY
#undef IBTFY_Z
#undef TRN_PAIR_U8
#undef TRN_PAIR_U16
#undef TRN_PAIR_U32
#undef TRN_PAIR_U64
#undef KID
#undef KV
#undef KB
#undef BCAST
#undef PERM_LO
#undef PERM_HI
#undef DEINTERLEAVE2
#undef INTERLEAVE2
#undef SRLB
#undef SLLB
#undef ALIGNR
#undef XOR

