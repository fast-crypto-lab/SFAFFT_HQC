/* ===========================================================================
 * gf256_addfft_gfni.c
 *
 * SSE (SSSE3) + GFNI port of gf256_addfft_neon.c
 *
 * build:  -mssse3 -mgfni        (no AVX / no VEX encoding required)
 *
 * The vtrn emulation below reproduces AArch64 TRN1/TRN2 *exactly*, so every
 * twiddle table, every permutation table and the documented intermediate byte
 * order are bit-identical to the NEON version.
 * =========================================================================== */

#include "gf256_addfft.h"

#include <immintrin.h>
#include <stdint.h>

#if defined(_MSC_VER)
#  define ALIGN16 __declspec(align(16))
#else
#  define ALIGN16 __attribute__((aligned(16)))
#endif

/* ---------------------------------------------------------------------------
 * GF(256) multiply via GFNI.
 *
 * _mm_gf2p8mul_epi8() multiplies in the *AES* field GF(2)[x]/(x^8+x^4+x^3+x+1).
 * ------------------------------------------------------------------------- */

#define GF_MUL(a,b)   _mm_gf2p8mul_epi8( (a), (b) )

#define XOR(a,b)  _mm_xor_si128( (a), (b) )

/* ===========================================================================
 * bc.
 * ===========================================================================
 *
 * Layout unchanged from the NEON file: 64 bytes = 4 x 128-bit blocks, the
 * degree-n byte coefficient at byte offset n inside each block, little-endian.
 *
 *      _mm_srli_si128(x,k)  = shift right k bytes, zero fill at the top
 *      _mm_slli_si128(x,k)  = shift left  k bytes, zero fill at the bottom
 *      _mm_alignr_epi8(h,l,k) = vextq_u8(l,h,k)
 */

/* ---- one 128-bit block of bc_8_16 : 20 instructions, no constants ------- */
static inline __m128i bc_8_16_unit( __m128i r )
{
    __m128i h, w;

    /* div s2^2 = x^8 - x^2 : (s=6, D=2..9) + (s=12, D=2,3) */
    h = _mm_srli_si128( r, 8 );
    w = XOR( h, _mm_srli_si128( h, 6 ) );
    r = XOR( r, _mm_slli_si128( w, 2 ) );

    /* 2 x div s2 = x^4 - x : (s=3, D=1..4,9..12) + (s=6, D=1,9) -- u64 lane */
    r = XOR( r, _mm_slli_epi64(
            XOR( _mm_srli_epi64( r, 32 ), _mm_srli_epi64( r, 56 ) ), 8 ) );

    /* div s1 = x^2 - x : (s=4, D=4..11) + (s=8, D=4..7) */
    h = _mm_srli_si128( r, 8 );
    w = XOR( h, _mm_srli_si128( h, 4 ) );
    r = XOR( r, _mm_slli_si128( w, 4 ) );

    /* 4 x div s1 : (s=1, D=1,2 mod 4) + (s=2, D=1 mod 4) -- u32 lane */
    r = XOR( r, _mm_slli_epi32(
            XOR( _mm_srli_epi32( r, 16 ), _mm_srli_epi32( r, 24 ) ), 8 ) );

    return r;
}

/* ---- full 64-byte basis conversion ------------------------------------- */
static inline void bc_8_64_sse( uint8_t * poly )
{
    __m128i v0, v1, v2, v3, t, u, w;

    v0 = _mm_loadu_si128( (const __m128i *)( poly      ) );
    v1 = _mm_loadu_si128( (const __m128i *)( poly + 16 ) );
    v2 = _mm_loadu_si128( (const __m128i *)( poly + 32 ) );
    v3 = _mm_loadu_si128( (const __m128i *)( poly + 48 ) );

    /* ==== repr_s4_64 ==================================================== */

    /* div_s4_sq : s4^2 = x^32 - x^2                                        *
     * byte[b] ^= byte[b+30] for b=2..33 , plus byte[2,3] ^= byte[62,63]    */
    t  = _mm_srli_si128( v3, 14 );            /* [b62,b63, 0 x14]           */
    u  = XOR( v2, t );                        /* fold the b+60 term in      */
    w  = _mm_alignr_epi8( v3, v2, 14 );       /* 30-byte window for v1      */
    v0 = XOR( v0, _mm_slli_si128( u, 2 ) );   /* shl 2 bytes                */
    v1 = XOR( v1, w );
    v2 = XOR( v2, t );                        /* v3 untouched               */

    /* div_s4 on bytes 0..31 : s4 = x^16 - x                                *
     * byte[b] ^= byte[b+15] for b=1..16 , plus byte[1] ^= byte[31]         */
    t  = _mm_srli_si128( v1, 15 );            /* [b31, 0 x15]               */
    u  = XOR( v1, t );
    v0 = XOR( v0, _mm_slli_si128( u, 1 ) );   /* shl 1 byte                 */
    v1 = XOR( v1, t );

    /* div_s4 on bytes 32..63 */
    t  = _mm_srli_si128( v3, 15 );
    u  = XOR( v3, t );
    v2 = XOR( v2, _mm_slli_si128( u, 1 ) );
    v3 = XOR( v3, t );

    /* ==== bc_8_16_x4 : four independent chains ========================== */
    v0 = bc_8_16_unit( v0 );
    v1 = bc_8_16_unit( v1 );
    v2 = bc_8_16_unit( v2 );
    v3 = bc_8_16_unit( v3 );

    /* ==== bc_128_4 : div by x^2 - x over 128-bit coefficients =========== */
    v2 = XOR( v2, v3 );
    v1 = XOR( v1, v2 );

    _mm_storeu_si128( (__m128i *)( poly      ), v0 );
    _mm_storeu_si128( (__m128i *)( poly + 16 ), v1 );
    _mm_storeu_si128( (__m128i *)( poly + 32 ), v2 );
    _mm_storeu_si128( (__m128i *)( poly + 48 ), v3 );
}


/* ===========================================================================
 * ibc.
 * =========================================================================== */

/* ---- ibc_128_8 : div by x^2-x twice, then x^4-x -------------- 8 XOR ---- */
static inline void ibc_128_8_sse( __m128i *v )
{
    __m128i t   = XOR( v[2], v[4] );
    __m128i v5n = XOR( v[5], v[6] );
    __m128i v6n = XOR( v[6], v[7] );

    v[1] = XOR( v[1], t );
    v[2] = XOR( v[2], XOR( v[3], v5n ) );
    v[3] = XOR( v[3], v6n );
    v[4] = XOR( v[4], v[7] );
    v[5] = v5n;
    v[6] = v6n;                       /* v0, v7 untouched */
}

/* ---- one 128-bit block of ibc_8_16 : 12 instructions, no constants ------ */
static inline __m128i ibc_8_16_unit( __m128i r )
{
    /* 4 x div s1 = x^2 - x : s=1, D={1,2 mod 4} -- u32 lane */
    r = XOR( r, _mm_slli_epi32( _mm_srli_epi32( r, 16 ), 8 ) );

    /* div s1 = x^2 - x : s=4, D={4..11} */
    r = XOR( r, _mm_slli_si128( _mm_srli_si128( r, 8 ), 4 ) );

    /* 2 x div s2 = x^4 - x : s=3, D={1..4,9..12} -- u64 lane */
    r = XOR( r, _mm_slli_epi64( _mm_srli_epi64( r, 32 ), 8 ) );

    /* div s2^2 = x^8 - x^2 : s=6, D={2..9} */
    r = XOR( r, _mm_slli_si128( _mm_srli_si128( r, 8 ), 2 ) );

    return r;
}

/* ---- irepr_s4_128 ------------------------------------------------------ */

/* s4 = x^16 - x , 32 bytes = (a,b) : byte[n] ^= byte[n+15] for n=1..16 */
static inline void idiv_s4_sse( __m128i *a, __m128i *b )
{
    __m128i ca = _mm_slli_si128( *b,  1 );       /* shl 1 byte     */
    __m128i cb = _mm_srli_si128( *b, 15 );       /* [b31, 0 x15]   */
    *a = XOR( *a, ca );
    *b = XOR( *b, cb );
}

/* s4^2 = x^32 - x^2 , 64 bytes : byte[n] ^= byte[n+30] for n=2..33 */
static inline void idiv_s4_sq_sse( __m128i *w0, __m128i *w1,
                                   __m128i *w2, __m128i *w3 )
{
    __m128i c0 = _mm_slli_si128( *w2,  2 );      /* shl 2 bytes    */
    __m128i c1 = _mm_alignr_epi8( *w3, *w2, 14 );
    __m128i c2 = _mm_srli_si128( *w3, 14 );
    *w0 = XOR( *w0, c0 );
    *w1 = XOR( *w1, c1 );
    *w2 = XOR( *w2, c2 );                        /* w3 untouched   */
}

/* s4^4 = x^64 - x^4 , 128 bytes : byte[n] ^= byte[n+60] for n=4..67 */
static inline void idiv_s4_to_fourth_sse( __m128i *v )
{
    __m128i c0 = _mm_slli_si128( v[4], 4 );      /* shl 4 bytes    */
    __m128i c1 = _mm_alignr_epi8( v[5], v[4], 12 );
    __m128i c2 = _mm_alignr_epi8( v[6], v[5], 12 );
    __m128i c3 = _mm_alignr_epi8( v[7], v[6], 12 );
    __m128i c4 = _mm_srli_si128( v[7], 12 );
    v[0] = XOR( v[0], c0 );  v[1] = XOR( v[1], c1 );
    v[2] = XOR( v[2], c2 );  v[3] = XOR( v[3], c3 );
    v[4] = XOR( v[4], c4 );                      /* v5..v7 untouched */
}

/* ---- full 128-byte inverse basis conversion ---------------------------- */
static inline void ibc_8_128_sse( uint8_t * poly )
{
    __m128i v[8];
    for( int i = 0 ; i < 8 ; i++ )
        v[i] = _mm_loadu_si128( (const __m128i *)( poly + 16*i ) );

    ibc_128_8_sse( v );

    /* ibc_8_16_x4 on bytes 0..63 and 64..127 : 8 independent chains */
    v[0]=ibc_8_16_unit(v[0]); v[1]=ibc_8_16_unit(v[1]);
    v[2]=ibc_8_16_unit(v[2]); v[3]=ibc_8_16_unit(v[3]);
    v[4]=ibc_8_16_unit(v[4]); v[5]=ibc_8_16_unit(v[5]);
    v[6]=ibc_8_16_unit(v[6]); v[7]=ibc_8_16_unit(v[7]);

    /* irepr_s4_128 */
    idiv_s4_sse(&v[0],&v[1]);  idiv_s4_sse(&v[2],&v[3]);
    idiv_s4_sse(&v[4],&v[5]);  idiv_s4_sse(&v[6],&v[7]);
    idiv_s4_sq_sse(&v[0],&v[1],&v[2],&v[3]);
    idiv_s4_sq_sse(&v[4],&v[5],&v[6],&v[7]);
    idiv_s4_to_fourth_sse( v );

    for( int i = 0 ; i < 8 ; i++ )
        _mm_storeu_si128( (__m128i *)( poly + 16*i ), v[i] );
}


/* ===========================================================================
 * btfy.
 * =========================================================================== */

#include "cidx_to_gf256x2.h"

/* twiddle lane tables:  perm_s[lane] = lane >> s      (perm_0 == identity) */
static const uint8_t __btfy_perm3[16] ALIGN16 = {
    0,0,0,0,0,0,0,0,  1,1,1,1,1,1,1,1 };
static const uint8_t __btfy_perm2[16] ALIGN16 = {
    0,0,0,0,  1,1,1,1,  2,2,2,2,  3,3,3,3 };
static const uint8_t __btfy_perm1[16] ALIGN16 = {
    0,0,1,1,  2,2,3,3,  4,4,5,5,  6,6,7,7 };

/* ---------------------------------------------------------------------------
 * TRN1/TRN2 emulation.
 *
 *   NEON:  trn1(a,b) = { a0,b0, a2,b2, a4,b4, ... }   (even lanes)
 *          trn2(a,b) = { a1,b1, a3,b3, a5,b5, ... }   (odd  lanes)
 *
 * Trick: first gather each register's even lanes into its low half and odd
 * lanes into its high half, then a plain unpacklo/unpackhi at the *same*
 * element width produces trn1/trn2 exactly.  2 shuffles + 2 unpacks.
 *
 *   b=8  : pshufb with __trn_pm8
 *   b=16 : pshufb with __trn_pm16
 *   b=32 : pshufd 0xD8  ( = _MM_SHUFFLE(3,1,2,0) -> {a0,a2,a1,a3} )
 *   b=64 : nothing to gather, unpack alone is already TRN
 * ------------------------------------------------------------------------- */
static const uint8_t __trn_pm8 [16] ALIGN16 = {
    0,2,4,6,8,10,12,14,  1,3,5,7,9,11,13,15 };
static const uint8_t __trn_pm16[16] ALIGN16 = {
    0,1, 4,5, 8,9, 12,13,  2,3, 6,7, 10,11, 14,15 };

#define TRNCONST                                                              \
    const __m128i _tp8  = _mm_load_si128( (const __m128i *)__trn_pm8  );      \
    const __m128i _tp16 = _mm_load_si128( (const __m128i *)__trn_pm16 )

#define TRN_PAIR_U8(x,y)  do {                                                \
        __m128i _a = _mm_shuffle_epi8( (x), _tp8 );                           \
        __m128i _b = _mm_shuffle_epi8( (y), _tp8 );                           \
        (x) = _mm_unpacklo_epi8( _a, _b );                                    \
        (y) = _mm_unpackhi_epi8( _a, _b );                                    \
    } while(0)

#define TRN_PAIR_U16(x,y) do {                                                \
        __m128i _a = _mm_shuffle_epi8( (x), _tp16 );                          \
        __m128i _b = _mm_shuffle_epi8( (y), _tp16 );                          \
        (x) = _mm_unpacklo_epi16( _a, _b );                                   \
        (y) = _mm_unpackhi_epi16( _a, _b );                                   \
    } while(0)

#define TRN_PAIR_U32(x,y) do {                                                \
        __m128i _a = _mm_shuffle_epi32( (x), 0xD8 );                          \
        __m128i _b = _mm_shuffle_epi32( (y), 0xD8 );                          \
        (x) = _mm_unpacklo_epi32( _a, _b );                                   \
        (y) = _mm_unpackhi_epi32( _a, _b );                                   \
    } while(0)

#define TRN_PAIR_U64(x,y) do {                                                \
        __m128i _a = (x), _b = (y);                                           \
        (x) = _mm_unpacklo_epi64( _a, _b );                                   \
        (y) = _mm_unpackhi_epi64( _a, _b );                                   \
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

#define KID(base) _mm_loadu_si128( (const __m128i *)( C + (base) ) )
#define KV(base)  _mm_shuffle_epi8( KID(base), pm )
#define KB(i)     _mm_set1_epi8( (char)C[(i)] )

#define LOAD8(p)                                                    \
    __m128i r0 = _mm_loadu_si128( (const __m128i *)((p) +   0) );   \
    __m128i r1 = _mm_loadu_si128( (const __m128i *)((p) +  16) );   \
    __m128i r2 = _mm_loadu_si128( (const __m128i *)((p) +  32) );   \
    __m128i r3 = _mm_loadu_si128( (const __m128i *)((p) +  48) );   \
    __m128i r4 = _mm_loadu_si128( (const __m128i *)((p) +  64) );   \
    __m128i r5 = _mm_loadu_si128( (const __m128i *)((p) +  80) );   \
    __m128i r6 = _mm_loadu_si128( (const __m128i *)((p) +  96) );   \
    __m128i r7 = _mm_loadu_si128( (const __m128i *)((p) + 112) )

#define STORE8(p)                                                   \
    _mm_storeu_si128( (__m128i *)((p) +   0), r0 );                 \
    _mm_storeu_si128( (__m128i *)((p) +  16), r1 );                 \
    _mm_storeu_si128( (__m128i *)((p) +  32), r2 );                 \
    _mm_storeu_si128( (__m128i *)((p) +  48), r3 );                 \
    _mm_storeu_si128( (__m128i *)((p) +  64), r4 );                 \
    _mm_storeu_si128( (__m128i *)((p) +  80), r5 );                 \
    _mm_storeu_si128( (__m128i *)((p) +  96), r6 );                 \
    _mm_storeu_si128( (__m128i *)((p) + 112), r7 )


/* ===========================================================================
 * forward :  a = 64 bytes in , a_fft = 128 bytes out (permuted)
 * =========================================================================== */
void addfft_forward_gf256x128_deg64( uint8_t * a_fft , const uint8_t * a )
{
    const uint8_t * C = _even_cidx_to_gf256;

    for(unsigned i=0;i<64;i++) a_fft[i] = a[i];
    bc_8_64_sse( a_fft );

    TRNCONST;

    /* load 64 bytes and duplicate:  a_fft[64+i] = a_fft[i] */
    __m128i r0 = _mm_loadu_si128( (const __m128i *)(a_fft +  0) );
    __m128i r1 = _mm_loadu_si128( (const __m128i *)(a_fft + 16) );
    __m128i r2 = _mm_loadu_si128( (const __m128i *)(a_fft + 32) );
    __m128i r3 = _mm_loadu_si128( (const __m128i *)(a_fft + 48) );
    __m128i r4 = r0, r5 = r1, r6 = r2, r7 = r3;

    /* ---- stage 5 : selector = register bit 1 ; C[0]==0 , C[1] ---------- */
    {
        __m128i k = KB(1);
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
        __m128i pm = _mm_load_si128( (const __m128i *)__btfy_perm3 );
        TRN_PAIR_U64(r0,r1);  TRN_PAIR_U64(r2,r3);
        TRN_PAIR_U64(r4,r5);  TRN_PAIR_U64(r6,r7);
        BTFY(r0,r1, KV(0) );  BTFY(r2,r3, KV(2) );
        BTFY(r4,r5, KV(4) );  BTFY(r6,r7, KV(6) );
    }
    /* ---- stage 2 : trn 32-bit ------------------------------------------ */
    {
        __m128i pm = _mm_load_si128( (const __m128i *)__btfy_perm2 );
        TRN_PAIR_U32(r0,r1);  TRN_PAIR_U32(r2,r3);
        TRN_PAIR_U32(r4,r5);  TRN_PAIR_U32(r6,r7);
        BTFY(r0,r1, KV(0) );  BTFY(r2,r3, KV(4) );
        BTFY(r4,r5, KV(8) );  BTFY(r6,r7, KV(12) );
    }
    /* ---- stage 1 : trn 16-bit ------------------------------------------ */
    {
        __m128i pm = _mm_load_si128( (const __m128i *)__btfy_perm1 );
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

    STORE8(a_fft);
}


/* ===========================================================================
 * inverse :  a_fft = 128 bytes in (permuted) , a = 128 bytes out (natural)
 * =========================================================================== */
void addfft_inverse_gf256x128( uint8_t * a , const uint8_t * a_fft )
{
    const uint8_t * C = _even_cidx_to_gf256;

    TRNCONST;
    LOAD8(a_fft);

    /* ---- stage 0 : selector already in register bit 0 ; identity table -- */
    {
        IBTFY(r0,r1, KID( 0) );  IBTFY(r2,r3, KID(16) );
        IBTFY(r4,r5, KID(32) );  IBTFY(r6,r7, KID(48) );
    }
    /* ---- stage 1 : trn 8-bit ------------------------------------------- */
    {
        __m128i pm = _mm_load_si128( (const __m128i *)__btfy_perm1 );
        TRN_PAIR_U8(r0,r1);  TRN_PAIR_U8(r2,r3);
        TRN_PAIR_U8(r4,r5);  TRN_PAIR_U8(r6,r7);
        IBTFY(r0,r1, KV(0) );  IBTFY(r2,r3, KV(8) );
        IBTFY(r4,r5, KV(16) ); IBTFY(r6,r7, KV(24) );
    }
    /* ---- stage 2 : trn 16-bit ------------------------------------------ */
    {
        __m128i pm = _mm_load_si128( (const __m128i *)__btfy_perm2 );
        TRN_PAIR_U16(r0,r1);  TRN_PAIR_U16(r2,r3);
        TRN_PAIR_U16(r4,r5);  TRN_PAIR_U16(r6,r7);
        IBTFY(r0,r1, KV(0) );  IBTFY(r2,r3, KV(4) );
        IBTFY(r4,r5, KV(8) );  IBTFY(r6,r7, KV(12) );
    }
    /* ---- stage 3 : trn 32-bit ------------------------------------------ */
    {
        __m128i pm = _mm_load_si128( (const __m128i *)__btfy_perm3 );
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
        __m128i k = KB(1);
        IBTFY_Z(r0,r2);   IBTFY_Z(r1,r3);
        IBTFY  (r4,r6,k); IBTFY  (r5,r7,k);
    }
    /* ---- stage 6 : selector = register bit 2 ; C[0] == 0 --------------- */
    {
        IBTFY_Z(r0,r4);  IBTFY_Z(r1,r5);  IBTFY_Z(r2,r6);  IBTFY_Z(r3,r7);
    }

    STORE8(a);
    ibc_8_128_sse( a );
}

#undef BTFY
#undef BTFY_Z
#undef IBTFY
#undef IBTFY_Z
#undef TRN_PAIR_U8
#undef TRN_PAIR_U16
#undef TRN_PAIR_U32
#undef TRN_PAIR_U64
#undef TRNCONST
#undef KID
#undef KV
#undef KB
#undef LOAD8
#undef STORE8
#undef XOR

