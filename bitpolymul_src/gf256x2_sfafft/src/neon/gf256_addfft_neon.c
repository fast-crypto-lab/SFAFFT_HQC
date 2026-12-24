
#include "gf256_addfft.h"

#include "arm_neon.h"

//////////////// bc. //////////////////

/*
 * Basis conversion for a 64-byte block, AArch64 NEON.
 *
 * Layout: the 64 bytes are 4 x 128-bit blocks; within each 128-bit block the
 * degree-n byte coefficient sits at byte offset n.  This is the *same* memory
 * layout the scalar version uses -- the two byte-transposes in bc_8_16_x4()
 * only existed to let 32-bit registers bit-slice 4 instances at once, and are
 * not needed here.  Assumes little-endian.
 *
 * Every division below is, at byte granularity, "deg[d-k] ^= deg[d]" run from
 * the top down.  Expanded into terms that all read the *original* input, each
 * one becomes a main term plus one small correction term (the correction is
 * the scalar code's destination-feeds-source dependency).  Both terms are then
 * folded before a shared final shift, so no masks and no constants are needed:
 *
 *      vextq_u8(x, z, k)      = shift right k bytes, zero fill at the top
 *      vextq_u8(z, x, 16-k)   = shift left  k bytes, zero fill at the bottom
 *
 * The left-shift form is what makes the destination masks disappear: these
 * divisions never write the lowest few bytes, which is exactly the region a
 * left shift zeroes for free.
 */
 
/* ---- one 128-bit block of bc_8_16 : 20 instructions, no constants ------- */
static inline uint8x16_t bc_8_16_unit( uint8x16_t r )
{
    const uint8x16_t z = vdupq_n_u8(0);
    uint8x16_t h, w;
 
    /* div s2^2 = x^8 - x^2 : (s=6, D=2..9) + (s=12, D=2,3) */
    h = vextq_u8( r, z, 8 );
    w = veorq_u8( h, vextq_u8( h, z, 6 ) );
    r = veorq_u8( r, vextq_u8( z, w, 14 ) );
 
    /* 2 x div s2 = x^4 - x : (s=3, D=1..4,9..12) + (s=6, D=1,9) -- in u64 lane */
    {   uint64x2_t v = vreinterpretq_u64_u8( r );
        r = veorq_u8( r, vreinterpretq_u8_u64( vshlq_n_u64(
                veorq_u64( vshrq_n_u64( v, 32 ), vshrq_n_u64( v, 56 ) ), 8 ) ) );
    }
 
    /* div s1 = x^2 - x : (s=4, D=4..11) + (s=8, D=4..7) */
    h = vextq_u8( r, z, 8 );
    w = veorq_u8( h, vextq_u8( h, z, 4 ) );
    r = veorq_u8( r, vextq_u8( z, w, 12 ) );
 
    /* 4 x div s1 : (s=1, D=1,2 mod 4) + (s=2, D=1 mod 4) -- in u32 lane */
    {   uint32x4_t v = vreinterpretq_u32_u8( r );
        r = veorq_u8( r, vreinterpretq_u8_u32( vshlq_n_u32(
                veorq_u32( vshrq_n_u32( v, 16 ), vshrq_n_u32( v, 24 ) ), 8 ) ) );
    }
    return r;
}
 
/* ---- full 64-byte basis conversion : 102 instructions ------------------- */
static inline void bc_8_64_neon( uint8_t * poly )
{
    const uint8x16_t z = vdupq_n_u8(0);
    uint8x16_t v0, v1, v2, v3, t, u, w;
 
    v0 = vld1q_u8( poly      );
    v1 = vld1q_u8( poly + 16 );
    v2 = vld1q_u8( poly + 32 );
    v3 = vld1q_u8( poly + 48 );
 
    /* ==== repr_s4_64 ==================================================== */
 
    /* div_s4_sq : s4^2 = x^32 - x^2                                        *
     * byte[b] ^= byte[b+30] for b=2..33 , plus byte[2,3] ^= byte[62,63]    */
    t  = vextq_u8( v3, z, 14 );               /* [b62,b63, 0 x14]           */
    u  = veorq_u8( v2, t  );                  /* fold the b+60 term in      */
    w  = vextq_u8( v2, v3, 14 );              /* 30-byte window for v1      */
    v0 = veorq_u8( v0, vextq_u8( z, u, 14 ) );/* shl 2 bytes                */
    v1 = veorq_u8( v1, w  );
    v2 = veorq_u8( v2, t  );                  /* v3 untouched               */
 
    /* div_s4 on bytes 0..31 : s4 = x^16 - x                                *
     * byte[b] ^= byte[b+15] for b=1..16 , plus byte[1] ^= byte[31]         */
    t  = vextq_u8( v1, z, 15 );               /* [b31, 0 x15]               */
    u  = veorq_u8( v1, t  );
    v0 = veorq_u8( v0, vextq_u8( z, u, 15 ) );/* shl 1 byte                 */
    v1 = veorq_u8( v1, t  );
 
    /* div_s4 on bytes 32..63 */
    t  = vextq_u8( v3, z, 15 );
    u  = veorq_u8( v3, t  );
    v2 = veorq_u8( v2, vextq_u8( z, u, 15 ) );
    v3 = veorq_u8( v3, t  );
 
    /* ==== bc_8_16_x4 : four independent chains ========================== */
    v0 = bc_8_16_unit( v0 );
    v1 = bc_8_16_unit( v1 );
    v2 = bc_8_16_unit( v2 );
    v3 = bc_8_16_unit( v3 );
 
    /* ==== bc_128_4 : div by x^2 - x over 128-bit coefficients =========== */
    v2 = veorq_u8( v2, v3 );
    v1 = veorq_u8( v1, v2 );
 
    vst1q_u8( poly     , v0 );
    vst1q_u8( poly + 16, v1 );
    vst1q_u8( poly + 32, v2 );
    vst1q_u8( poly + 48, v3 );
}

/* ---- outer loop: two blocks per iteration ------------------------------ *
 * A single block has a 54-cycle dependency chain but only ~102 instructions
 * of work, so a wide core runs out of independent work.  Interleaving two
 * blocks fills it without spilling; four blocks spills.  The bodies are
 * inlined into one basic block, so the scheduler interleaves them itself.   */
// static inline void bc_8_64_neon_n( uint8_t * poly , size_t n_blocks )
// {
//     size_t i = 0;
//     for( ; i + 2 <= n_blocks ; i += 2 ) {
//         bc_8_64_neon( poly + 64*i );
//         bc_8_64_neon( poly + 64*i + 64 );
//     }
//     if( i < n_blocks ) bc_8_64_neon( poly + 64*i );
// }

//////////////////


/*
 * Inverse basis conversion for a 128-byte block, AArch64 NEON.
 *
 * Same layout convention as bc_8_64_neon.h: the 128 bytes are 8 x 128-bit
 * blocks (v[0..7]); within each block the degree-n byte coefficient sits at
 * byte offset n.  The two byte-transposes in ibc_8_16_x4() are a scalar-only
 * artifact and are not needed.  Assumes little-endian.
 *
 * The inverse runs every division bottom-up instead of top-down, so a
 * destination is always read before it is written.  That means each division
 * collapses to a *single* term -- none of the two-phase corrections the
 * forward transform needed.
 *
 *      vextq_u8(x, z, k)      = shift right k bytes, zero fill at the top
 *      vextq_u8(z, x, 16-k)   = shift left  k bytes, zero fill at the bottom
 */
 
/* ---- ibc_128_8 : div by x^2-x twice, then x^4-x -------------- 8 EOR ---- *
 * scalar order:  v1^=v2; v2^=v3; v5^=v6; v6^=v7; v1^=v4; v2^=v5; v3^=v6; v4^=v7
 * steps 6,7 read the *updated* v5,v6, so over the original inputs:
 *   v1 ^= v2^v4 ;  v2 ^= v3^v5^v6 ;  v3 ^= v6^v7 ;
 *   v4 ^= v7    ;  v5 ^= v6       ;  v6 ^= v7
 * (v5^v6) and (v6^v7) are the new v5,v6 so they are computed once and shared. */
static inline void ibc_128_8_neon( uint8x16_t *v )
{
    uint8x16_t t   = veorq_u8( v[2], v[4] );
    uint8x16_t v5n = veorq_u8( v[5], v[6] );
    uint8x16_t v6n = veorq_u8( v[6], v[7] );
 
    v[1] = veorq_u8( v[1], t );
    v[2] = veorq_u8( v[2], veorq_u8( v[3], v5n ) );
    v[3] = veorq_u8( v[3], v6n );
    v[4] = veorq_u8( v[4], v[7] );
    v[5] = v5n;
    v[6] = v6n;                       /* v0, v7 untouched */
}
 
/* ---- one 128-bit block of ibc_8_16 : 12 instructions, no constants ------ */
static inline uint8x16_t ibc_8_16_unit( uint8x16_t r )
{
    const uint8x16_t z = vdupq_n_u8(0);
 
    /* 4 x div s1 = x^2 - x : s=1, D={1,2 mod 4} -- in u32 lane */
    {   uint32x4_t v = vreinterpretq_u32_u8( r );
        r = veorq_u8( r, vreinterpretq_u8_u32(
                vshlq_n_u32( vshrq_n_u32( v, 16 ), 8 ) ) );
    }
    /* div s1 = x^2 - x : s=4, D={4..11} */
    r = veorq_u8( r, vextq_u8( z, vextq_u8( r, z, 8 ), 12 ) );
 
    /* 2 x div s2 = x^4 - x : s=3, D={1..4,9..12} -- in u64 lane */
    {   uint64x2_t v = vreinterpretq_u64_u8( r );
        r = veorq_u8( r, vreinterpretq_u8_u64(
                vshlq_n_u64( vshrq_n_u64( v, 32 ), 8 ) ) );
    }
    /* div s2^2 = x^8 - x^2 : s=6, D={2..9} */
    r = veorq_u8( r, vextq_u8( z, vextq_u8( r, z, 8 ), 14 ) );
 
    return r;
}
 
/* ---- irepr_s4_128 ------------------------------------------- 38 insns -- */
 
/* s4 = x^16 - x , 32 bytes = (a,b) : byte[n] ^= byte[n+15] for n=1..16 */
static inline void idiv_s4_neon( uint8x16_t *a, uint8x16_t *b )
{
    const uint8x16_t z = vdupq_n_u8(0);
    uint8x16_t ca = vextq_u8( z , *b, 15 );      /* shl 1 byte     */
    uint8x16_t cb = vextq_u8( *b, z , 15 );      /* [b31, 0 x15]   */
    *a = veorq_u8( *a, ca );
    *b = veorq_u8( *b, cb );
}
 
/* s4^2 = x^32 - x^2 , 64 bytes : byte[n] ^= byte[n+30] for n=2..33 */
static inline void idiv_s4_sq_neon( uint8x16_t *w0, uint8x16_t *w1,
                                    uint8x16_t *w2, uint8x16_t *w3 )
{
    const uint8x16_t z = vdupq_n_u8(0);
    uint8x16_t c0 = vextq_u8( z  , *w2, 14 );    /* shl 2 bytes    */
    uint8x16_t c1 = vextq_u8( *w2, *w3, 14 );
    uint8x16_t c2 = vextq_u8( *w3, z  , 14 );
    *w0 = veorq_u8( *w0, c0 );
    *w1 = veorq_u8( *w1, c1 );
    *w2 = veorq_u8( *w2, c2 );                   /* w3 untouched   */
}
 
/* s4^4 = x^64 - x^4 , 128 bytes : byte[n] ^= byte[n+60] for n=4..67 */
static inline void idiv_s4_to_fourth_neon( uint8x16_t *v )
{
    const uint8x16_t z = vdupq_n_u8(0);
    uint8x16_t c0 = vextq_u8( z   , v[4], 12 );  /* shl 4 bytes    */
    uint8x16_t c1 = vextq_u8( v[4], v[5], 12 );
    uint8x16_t c2 = vextq_u8( v[5], v[6], 12 );
    uint8x16_t c3 = vextq_u8( v[6], v[7], 12 );
    uint8x16_t c4 = vextq_u8( v[7], z   , 12 );
    v[0] = veorq_u8( v[0], c0 );  v[1] = veorq_u8( v[1], c1 );
    v[2] = veorq_u8( v[2], c2 );  v[3] = veorq_u8( v[3], c3 );
    v[4] = veorq_u8( v[4], c4 );                 /* v5..v7 untouched */
}
 
/* ---- full 128-byte inverse basis conversion ---------------- 142 insns -- */
static inline void ibc_8_128_neon( uint8_t * poly )
{
    uint8x16_t v[8];
    v[0]=vld1q_u8(poly     ); v[1]=vld1q_u8(poly+ 16);
    v[2]=vld1q_u8(poly+ 32); v[3]=vld1q_u8(poly+ 48);
    v[4]=vld1q_u8(poly+ 64); v[5]=vld1q_u8(poly+ 80);
    v[6]=vld1q_u8(poly+ 96); v[7]=vld1q_u8(poly+112);
 
    ibc_128_8_neon( v );
 
    /* ibc_8_16_x4 on bytes 0..63 and 64..127 : 8 independent chains */
    v[0]=ibc_8_16_unit(v[0]); v[1]=ibc_8_16_unit(v[1]);
    v[2]=ibc_8_16_unit(v[2]); v[3]=ibc_8_16_unit(v[3]);
    v[4]=ibc_8_16_unit(v[4]); v[5]=ibc_8_16_unit(v[5]);
    v[6]=ibc_8_16_unit(v[6]); v[7]=ibc_8_16_unit(v[7]);
 
    /* irepr_s4_128 */
    idiv_s4_neon(&v[0],&v[1]);  idiv_s4_neon(&v[2],&v[3]);
    idiv_s4_neon(&v[4],&v[5]);  idiv_s4_neon(&v[6],&v[7]);
    idiv_s4_sq_neon(&v[0],&v[1],&v[2],&v[3]);
    idiv_s4_sq_neon(&v[4],&v[5],&v[6],&v[7]);
    idiv_s4_to_fourth_neon( v );
 
    vst1q_u8(poly     ,v[0]); vst1q_u8(poly+ 16,v[1]);
    vst1q_u8(poly+ 32,v[2]); vst1q_u8(poly+ 48,v[3]);
    vst1q_u8(poly+ 64,v[4]); vst1q_u8(poly+ 80,v[5]);
    vst1q_u8(poly+ 96,v[6]); vst1q_u8(poly+112,v[7]);
}

/////////////// btfy. /////////////////

#include "cidx_to_gf256x2.h"
#include "gf256v_neon.h"


// ---------------------------------------------------------------------------
// addfft_forward_gf256x64_x2 / addfft_inverse_gf256x128 : unrolled NEON,
// all 128 bytes stay in r0..r7, nothing spills to memory.
//
// Stage 3..0 use TRN (not UZP): the index-bit movement is a plain swap
// q0 <-> p_k, so the twiddle tables stay monotone (no bit-reversal).
//
// Intermediate byte order between the two routines (forward output ==
// inverse input):
//     r0 = [ 0, 2,...,30]   r1 = [ 1, 3,...,31]
//     r2 = [32,34,...,62]   r3 = [33,35,...,63]
//     r4 = [64,66,...,94]   r5 = [65,67,...,95]
//     r6 = [96,98,..,126]   r7 = [97,99,..,127]
//
//     out_pos(i) = (i & 0x60) | ((i & 1) << 4) | ((i >> 1) & 15)
// ---------------------------------------------------------------------------


// twiddle lane tables:  perm_s[lane] = lane >> s      (perm_0 == identity)
//   K[s][m] = vqtbl1q_u8( vld1q_u8( C + (m << (4-s)) ) , perm_s )
static const uint8_t __btfy_perm3[16] __attribute__((aligned(16))) = {
    0,0,0,0,0,0,0,0,  1,1,1,1,1,1,1,1 };
static const uint8_t __btfy_perm2[16] __attribute__((aligned(16))) = {
    0,0,0,0,  1,1,1,1,  2,2,2,2,  3,3,3,3 };
static const uint8_t __btfy_perm1[16] __attribute__((aligned(16))) = {
    0,0,1,1,  2,2,3,3,  4,4,5,5,  6,6,7,7 };


// forward butterfly :  v0 ^= v1*kk ; v1 ^= v0   (v1 uses the updated v0)
#define BTFY(v0,v1,kk)  do {                                                  \
        (v0) ^= _gf256v_mul_core( (v1) , (kk) , mask_f , tab_rd0 , tab_rd1 ); \
        (v1) ^= (v0);                                                         \
    } while(0)
#define BTFY_Z(v0,v1)   do { (v1) ^= (v0); } while(0)          /* kk == 0 */

// inverse butterfly :  v1 ^= v0 ; v0 ^= v1*kk   (v0 uses the updated v1)
#define IBTFY(v0,v1,kk) do {                                                  \
        (v1) ^= (v0);                                                         \
        (v0) ^= _gf256v_mul_core( (v1) , (kk) , mask_f , tab_rd0 , tab_rd1 ); \
    } while(0)
#define IBTFY_Z(v0,v1)  do { (v1) ^= (v0); } while(0)          /* kk == 0 */

// in-place transpose of a register pair at element width SFX
//   x <- trn1 (the b_s == 0 elements, v0) ,  y <- trn2 (b_s == 1, v1)
#define TRN_PAIR(VT,SFX,x,y)  do {                                            \
        VT _a = vreinterpretq_##SFX##_u8(x);                                  \
        VT _b = vreinterpretq_##SFX##_u8(y);                                  \
        (x) = vreinterpretq_u8_##SFX( vtrn1q_##SFX(_a,_b) );                  \
        (y) = vreinterpretq_u8_##SFX( vtrn2q_##SFX(_a,_b) );                  \
    } while(0)
#define TRN_PAIR_U8(x,y)  do {                                                \
        uint8x16_t _a = (x), _b = (y);                                        \
        (x) = vtrn1q_u8(_a,_b);                                               \
        (y) = vtrn2q_u8(_a,_b);                                               \
    } while(0)

#define KV(base)  vqtbl1q_u8( vld1q_u8( C + (base) ) , pm )

#define MULCONST                                        \
    uint8x16_t mask_f  = vdupq_n_u8(0x0f);              \
    uint8x16_t tab_rd0 = vld1q_u8(__gf256_bit8_11_reduce); \
    uint8x16_t tab_rd1 = vld1q_u8(__gf256_bit12_15_reduce)

#define LOAD8(p)                              \
    uint8x16_t r0 = vld1q_u8((p) +   0);      \
    uint8x16_t r1 = vld1q_u8((p) +  16);      \
    uint8x16_t r2 = vld1q_u8((p) +  32);      \
    uint8x16_t r3 = vld1q_u8((p) +  48);      \
    uint8x16_t r4 = vld1q_u8((p) +  64);      \
    uint8x16_t r5 = vld1q_u8((p) +  80);      \
    uint8x16_t r6 = vld1q_u8((p) +  96);      \
    uint8x16_t r7 = vld1q_u8((p) + 112)

#define STORE8(p)                             \
    vst1q_u8((p) +   0, r0);  vst1q_u8((p) +  16, r1);  \
    vst1q_u8((p) +  32, r2);  vst1q_u8((p) +  48, r3);  \
    vst1q_u8((p) +  64, r4);  vst1q_u8((p) +  80, r5);  \
    vst1q_u8((p) +  96, r6);  vst1q_u8((p) + 112, r7)


// ===========================================================================
// forward :  a_fft = 64 bytes in , a_fft = 128 bytes out (permuted)
// ===========================================================================
static inline
void btfy_gf256x128_deg64_neon( uint8_t * a_fft )
{
    const uint8_t * C = _even_cidx_to_gf256;

    MULCONST;

    // load 64 bytes and duplicate:  a_fft[64+i] = a_fft[i]
    uint8x16_t r0 = vld1q_u8(a_fft +  0);
    uint8x16_t r1 = vld1q_u8(a_fft + 16);
    uint8x16_t r2 = vld1q_u8(a_fft + 32);
    uint8x16_t r3 = vld1q_u8(a_fft + 48);
    uint8x16_t r4 = r0, r5 = r1, r6 = r2, r7 = r3;

    // ---- stage 5 : selector = register bit 1 ; C[0]==0 , C[1] ------------
    {
        uint8x16_t k = vdupq_n_u8( C[1] );
        BTFY_Z(r0,r2);  BTFY_Z(r1,r3);
        BTFY  (r4,r6,k); BTFY (r5,r7,k);
    }
    // ---- stage 4 : selector = register bit 0 ; C[0..3] -------------------
    {
        BTFY_Z(r0,r1);
        BTFY  (r2,r3, vdupq_n_u8(C[1]) );
        BTFY  (r4,r5, vdupq_n_u8(C[2]) );
        BTFY  (r6,r7, vdupq_n_u8(C[3]) );
    }
    // ---- stage 3 : trn 64-bit -------------------------------------------
    {
        uint8x16_t pm = vld1q_u8(__btfy_perm3);
        TRN_PAIR(uint64x2_t,u64,r0,r1);  TRN_PAIR(uint64x2_t,u64,r2,r3);
        TRN_PAIR(uint64x2_t,u64,r4,r5);  TRN_PAIR(uint64x2_t,u64,r6,r7);
        BTFY(r0,r1, KV(0) );  BTFY(r2,r3, KV(2) );
        BTFY(r4,r5, KV(4) );  BTFY(r6,r7, KV(6) );
    }
    // ---- stage 2 : trn 32-bit -------------------------------------------
    {
        uint8x16_t pm = vld1q_u8(__btfy_perm2);
        TRN_PAIR(uint32x4_t,u32,r0,r1);  TRN_PAIR(uint32x4_t,u32,r2,r3);
        TRN_PAIR(uint32x4_t,u32,r4,r5);  TRN_PAIR(uint32x4_t,u32,r6,r7);
        BTFY(r0,r1, KV(0) );  BTFY(r2,r3, KV(4) );
        BTFY(r4,r5, KV(8) );  BTFY(r6,r7, KV(12) );
    }
    // ---- stage 1 : trn 16-bit -------------------------------------------
    {
        uint8x16_t pm = vld1q_u8(__btfy_perm1);
        TRN_PAIR(uint16x8_t,u16,r0,r1);  TRN_PAIR(uint16x8_t,u16,r2,r3);
        TRN_PAIR(uint16x8_t,u16,r4,r5);  TRN_PAIR(uint16x8_t,u16,r6,r7);
        BTFY(r0,r1, KV(0) );  BTFY(r2,r3, KV(8) );
        BTFY(r4,r5, KV(16) ); BTFY(r6,r7, KV(24) );
    }
    // ---- stage 0 : trn 8-bit ; twiddle table is the identity ------------
    {
        TRN_PAIR_U8(r0,r1);  TRN_PAIR_U8(r2,r3);
        TRN_PAIR_U8(r4,r5);  TRN_PAIR_U8(r6,r7);
        BTFY(r0,r1, vld1q_u8(C +  0) );  BTFY(r2,r3, vld1q_u8(C + 16) );
        BTFY(r4,r5, vld1q_u8(C + 32) );  BTFY(r6,r7, vld1q_u8(C + 48) );
    }

    STORE8(a_fft);
}


// ===========================================================================
// inverse :  a_fft = 128 bytes in (permuted) , a = 128 bytes out (natural)
// ===========================================================================
static inline
void ibtfy_gf256x128_neon( uint8_t * a , const uint8_t * a_fft )
{
    const uint8_t * C = _even_cidx_to_gf256;

    MULCONST;
    LOAD8(a_fft);

    // ---- stage 0 : selector already in register bit 0 ; identity table ---
    {
        IBTFY(r0,r1, vld1q_u8(C +  0) );  IBTFY(r2,r3, vld1q_u8(C + 16) );
        IBTFY(r4,r5, vld1q_u8(C + 32) );  IBTFY(r6,r7, vld1q_u8(C + 48) );
    }
    // ---- stage 1 : trn 8-bit --------------------------------------------
    {
        uint8x16_t pm = vld1q_u8(__btfy_perm1);
        TRN_PAIR_U8(r0,r1);  TRN_PAIR_U8(r2,r3);
        TRN_PAIR_U8(r4,r5);  TRN_PAIR_U8(r6,r7);
        IBTFY(r0,r1, KV(0) );  IBTFY(r2,r3, KV(8) );
        IBTFY(r4,r5, KV(16) ); IBTFY(r6,r7, KV(24) );
    }
    // ---- stage 2 : trn 16-bit -------------------------------------------
    {
        uint8x16_t pm = vld1q_u8(__btfy_perm2);
        TRN_PAIR(uint16x8_t,u16,r0,r1);  TRN_PAIR(uint16x8_t,u16,r2,r3);
        TRN_PAIR(uint16x8_t,u16,r4,r5);  TRN_PAIR(uint16x8_t,u16,r6,r7);
        IBTFY(r0,r1, KV(0) );  IBTFY(r2,r3, KV(4) );
        IBTFY(r4,r5, KV(8) );  IBTFY(r6,r7, KV(12) );
    }
    // ---- stage 3 : trn 32-bit -------------------------------------------
    {
        uint8x16_t pm = vld1q_u8(__btfy_perm3);
        TRN_PAIR(uint32x4_t,u32,r0,r1);  TRN_PAIR(uint32x4_t,u32,r2,r3);
        TRN_PAIR(uint32x4_t,u32,r4,r5);  TRN_PAIR(uint32x4_t,u32,r6,r7);
        IBTFY(r0,r1, KV(0) );  IBTFY(r2,r3, KV(2) );
        IBTFY(r4,r5, KV(4) );  IBTFY(r6,r7, KV(6) );
    }
    // ---- stage 4 : trn 64-bit -> natural order ; C[0..3] -----------------
    {
        TRN_PAIR(uint64x2_t,u64,r0,r1);  TRN_PAIR(uint64x2_t,u64,r2,r3);
        TRN_PAIR(uint64x2_t,u64,r4,r5);  TRN_PAIR(uint64x2_t,u64,r6,r7);
        IBTFY_Z(r0,r1);
        IBTFY  (r2,r3, vdupq_n_u8(C[1]) );
        IBTFY  (r4,r5, vdupq_n_u8(C[2]) );
        IBTFY  (r6,r7, vdupq_n_u8(C[3]) );
    }
    // ---- stage 5 : selector = register bit 1 ; C[0]==0 , C[1] ------------
    {
        uint8x16_t k = vdupq_n_u8( C[1] );
        IBTFY_Z(r0,r2);   IBTFY_Z(r1,r3);
        IBTFY  (r4,r6,k); IBTFY  (r5,r7,k);
    }
    // ---- stage 6 : selector = register bit 2 ; C[0] == 0 -----------------
    {
        IBTFY_Z(r0,r4);  IBTFY_Z(r1,r5);  IBTFY_Z(r2,r6);  IBTFY_Z(r3,r7);
    }

    STORE8(a);
}

#undef BTFY
#undef BTFY_Z
#undef IBTFY
#undef IBTFY_Z
#undef TRN_PAIR
#undef TRN_PAIR_U8
#undef KV
#undef MULCONST
#undef LOAD8
#undef STORE8



// ===========================================================================
// forward :  a = 64 bytes in , a_fft = 128 bytes out (permuted)
// ===========================================================================
void addfft_forward_gf256x128_deg64( uint8_t * a_fft , const uint8_t * a )
{
    for(unsigned i=0;i<64;i++) a_fft[i] = a[i];
    bc_8_64_neon( a_fft );
    btfy_gf256x128_deg64_neon( a_fft );
}


void addfft_forward_gf256x128_deg64_x2( uint8_t * a_fft , const uint8_t * a )
{
    for(unsigned i=0;i<64;i++) a_fft[i] = a[i];
    for(unsigned i=0;i<64;i++) a_fft[128+i] = a[64+i];

    bc_8_64_neon( a_fft );
    bc_8_64_neon( a_fft+128 );

    btfy_gf256x128_deg64_neon( a_fft );
    btfy_gf256x128_deg64_neon( a_fft+128 );
}



// ===========================================================================
// inverse :  a_fft = 128 bytes in (permuted) , a = 128 bytes out (natural)
// ===========================================================================
void addfft_inverse_gf256x128( uint8_t * a , const uint8_t * a_fft )
{
    ibtfy_gf256x128_neon( a , a_fft );
    ibc_8_128_neon( a );
}


void addfft_inverse_gf256x128_x2( uint8_t * a , const uint8_t * a_fft )
{
    ibtfy_gf256x128_neon( a , a_fft );
    ibtfy_gf256x128_neon( a+128 , a_fft+128 );

    ibc_8_128_neon( a );
    ibc_8_128_neon( a+128 );
}

