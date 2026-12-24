#include <stdint.h>

#include "polyring_gf264_mul.h"

#include "cantor_to_gf264.h"

#include "gf264.h"

#include "gf264_neon.h"

// 回傳 7 對未約化乘積: c_lo[k] / c_hi[k] 為第 k 個輸出係數的 (lane0, lane1) 半。
static inline
void _polymul_d4_unreduced( uint64x2_t * c_lo , uint64x2_t * c_hi ,
                            const uint64x2_t * a , const uint64x2_t * b )
{
    // low d2
    uint64x2_t L00_0 = _vmull_p64     ( a[0] , b[0] );
    uint64x2_t L00_1 = _vmull_high_p64( a[0] , b[0] );
    uint64x2_t L11_0 = _vmull_p64     ( a[1] , b[1] );
    uint64x2_t L11_1 = _vmull_high_p64( a[1] , b[1] );
    uint64x2_t LsA = a[0]^a[1], LsB = b[0]^b[1];
    uint64x2_t Lm_0  = _vmull_p64     ( LsA , LsB ) ^ L00_0 ^ L11_0;
    uint64x2_t Lm_1  = _vmull_high_p64( LsA , LsB ) ^ L00_1 ^ L11_1;

    // high d2
    uint64x2_t H00_0 = _vmull_p64     ( a[2] , b[2] );
    uint64x2_t H00_1 = _vmull_high_p64( a[2] , b[2] );
    uint64x2_t H11_0 = _vmull_p64     ( a[3] , b[3] );
    uint64x2_t H11_1 = _vmull_high_p64( a[3] , b[3] );
    uint64x2_t HsA = a[2]^a[3], HsB = b[2]^b[3];
    uint64x2_t Hm_0  = _vmull_p64     ( HsA , HsB ) ^ H00_0 ^ H11_0;
    uint64x2_t Hm_1  = _vmull_high_p64( HsA , HsB ) ^ H00_1 ^ H11_1;

    // middle d2
    uint64x2_t mA0 = a[0]^a[2], mA1 = a[1]^a[3];
    uint64x2_t mB0 = b[0]^b[2], mB1 = b[1]^b[3];
    uint64x2_t M00_0 = _vmull_p64     ( mA0 , mB0 );
    uint64x2_t M00_1 = _vmull_high_p64( mA0 , mB0 );
    uint64x2_t M11_0 = _vmull_p64     ( mA1 , mB1 );
    uint64x2_t M11_1 = _vmull_high_p64( mA1 , mB1 );
    uint64x2_t MsA = mA0^mA1, MsB = mB0^mB1;
    uint64x2_t Mm_0  = _vmull_p64     ( MsA , MsB ) ^ M00_0 ^ M11_0;
    uint64x2_t Mm_1  = _vmull_high_p64( MsA , MsB ) ^ M00_1 ^ M11_1;

    c_lo[0]=L00_0;                       c_hi[0]=L00_1;
    c_lo[1]=Lm_0;                        c_hi[1]=Lm_1;
    c_lo[2]=L11_0^M00_0^L00_0^H00_0;     c_hi[2]=L11_1^M00_1^L00_1^H00_1;
    c_lo[3]=Mm_0^Lm_0^Hm_0;              c_hi[3]=Mm_1^Lm_1^Hm_1;
    c_lo[4]=M11_0^L11_0^H11_0^H00_0;     c_hi[4]=M11_1^L11_1^H11_1^H00_1;
    c_lo[5]=Hm_0;                        c_hi[5]=Hm_1;
    c_lo[6]=H11_0;                       c_hi[6]=H11_1;
}

static inline
void _polymul_d8( uint64x2_t * c_15_1 , uint64x2_t * a_8_0 , uint64x2_t * b_8_1 , uint64x2_t mask_0x1b)
{
    uint64x2_t lo0[7], lo1[7], hi0[7], hi1[7], mid0[7], mid1[7];
    uint64x2_t am[4], bm[4];

    _polymul_d4_unreduced( lo0 , lo1 , a_8_0     , b_8_1     );
    _polymul_d4_unreduced( hi0 , hi1 , a_8_0 + 4 , b_8_1 + 4 );

    am[0]=a_8_0[0]^a_8_0[4]; am[1]=a_8_0[1]^a_8_0[5];
    am[2]=a_8_0[2]^a_8_0[6]; am[3]=a_8_0[3]^a_8_0[7];
    bm[0]=b_8_1[0]^b_8_1[4]; bm[1]=b_8_1[1]^b_8_1[5];
    bm[2]=b_8_1[2]^b_8_1[6]; bm[3]=b_8_1[3]^b_8_1[7];
    _polymul_d4_unreduced( mid0 , mid1 , am , bm );

    // M' = mid ^ lo ^ hi
    uint64x2_t mp0[7], mp1[7];
    for(int k=0;k<7;k++){ mp0[k]=mid0[k]^lo0[k]^hi0[k]; mp1[k]=mid1[k]^lo1[k]^hi1[k]; }

    c_15_1[0]  = _gf264_reduce_neon( lo0[0] , lo1[0] , mask_0x1b );
    c_15_1[1]  = _gf264_reduce_neon( lo0[1] , lo1[1] , mask_0x1b );
    c_15_1[2]  = _gf264_reduce_neon( lo0[2] , lo1[2] , mask_0x1b );
    c_15_1[3]  = _gf264_reduce_neon( lo0[3] , lo1[3] , mask_0x1b );
    c_15_1[4]  = _gf264_reduce_neon( lo0[4]^mp0[0] , lo1[4]^mp1[0] , mask_0x1b );
    c_15_1[5]  = _gf264_reduce_neon( lo0[5]^mp0[1] , lo1[5]^mp1[1] , mask_0x1b );
    c_15_1[6]  = _gf264_reduce_neon( lo0[6]^mp0[2] , lo1[6]^mp1[2] , mask_0x1b );
    c_15_1[7]  = _gf264_reduce_neon( mp0[3] , mp1[3] , mask_0x1b );
    c_15_1[8]  = _gf264_reduce_neon( hi0[0]^mp0[4] , hi1[0]^mp1[4] , mask_0x1b );
    c_15_1[9]  = _gf264_reduce_neon( hi0[1]^mp0[5] , hi1[1]^mp1[5] , mask_0x1b );
    c_15_1[10] = _gf264_reduce_neon( hi0[2]^mp0[6] , hi1[2]^mp1[6] , mask_0x1b );
    c_15_1[11] = _gf264_reduce_neon( hi0[3] , hi1[3] , mask_0x1b );
    c_15_1[12] = _gf264_reduce_neon( hi0[4] , hi1[4] , mask_0x1b );
    c_15_1[13] = _gf264_reduce_neon( hi0[5] , hi1[5] , mask_0x1b );
    c_15_1[14] = _gf264_reduce_neon( hi0[6] , hi1[6] , mask_0x1b );
}


static inline
void _polyring_mul_x2( uint64_t * c_8x2 , uint64_t * a_8x2 , uint64_t * b_8x2 , uint64x2_t reduce_const )
{
    uint64x2_t a[8];
    uint64x2_t b[8];
    uint64x2_t c[15];
    uint64x2_t mask_0x1b = get_mask_0x1b_neon();
    for(int i=0;i<8;i+=2) {
        uint64x2_t t0 = vld1q_u64( a_8x2 + i );
        uint64x2_t t1 = vld1q_u64( a_8x2 + i+8 );
        a[i] = vtrn1q_u64( t0 , t1 );
        a[i+1] = vtrn2q_u64( t0 , t1 );
    }
    for(int i=0;i<8;i+=2) {
        uint64x2_t t0 = vld1q_u64( b_8x2 + i );
        uint64x2_t t1 = vld1q_u64( b_8x2 + i+8 );
        b[i] = vtrn1q_u64( t0 , t1 );
        b[i+1] = vtrn2q_u64( t0 , t1 );
    }

    _polymul_d8( c , a , b , mask_0x1b );

    // ring reduction
    for(int i=0;i<7;i++) { c[i] ^= _gf264_mul_neon(c[8+i], reduce_const, mask_0x1b); }

    for(int i=0;i<8;i+=2) {
        uint64x2_t t0 = vtrn1q_u64( c[i] , c[i+1] );
        uint64x2_t t1 = vtrn2q_u64( c[i] , c[i+1] );
        vst1q_u64( c_8x2 + i , t0 );
        vst1q_u64( c_8x2 + i+8 , t1 );
    }
}


///
/// @brief polynomial multiplication in GF(2^64)[x]/< x^8 + (cidx_offset+[0...n_batch-1]) >  <-- mod x^8 + cidx_offset , ... , mod x^8 + cidx_offset+n_batch-1
///
/// @param c0 [out] byte0 of gf256x2 polynomials of degree 15
/// @param a0 [in]  byte0 of gf256x2 polynomials of degree 15
/// @param b0 [in]  byte0 of gf256x2 polynomials of degree 15
/// @param n_batch [in]  number of batches, which should be multple of 32
/// @param offset_gf [in]  offset in polynomial gf form
void polyring_d8_mul_batch( uint64_t * c0 , const uint64_t * a0 , const uint64_t * b0 , unsigned n_batch , uint64_t offset_gf )
{
    uint64x2_t _1_0 = {0, 1};
    uint64x2_t off = vdupq_n_u64(offset_gf) ^ _1_0;
    for(unsigned i=0;i<n_batch/2;i++) {
        uint64x2_t reduce_const0 = off ^ vdupq_n_u64(cantor_to_gf264_2x[i]);
        _polyring_mul_x2( c0+i*2*8 , a0+i*2*8 , b0+i*2*8 , reduce_const0 );
    }
}

