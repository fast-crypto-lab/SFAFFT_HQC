#include <stdint.h>

#include "polyring_gf264_mul.h"

#include "cantor_to_gf264.h"

#include "gf264.h"

#include "gf264_aesni.h"

static inline
void _polymul_d4_unreduced( __m128i* c0, __m128i* c1, __m128i* c2, __m128i* c3,
                            const __m128i * a, const __m128i * b )
{
     // low d2
    __m128i L00_0 = _mm_clmulepi64_si128( a[0] , b[0] , 0 );
    __m128i L00_1 = _mm_clmulepi64_si128( a[0] , b[0] , 0x11 );
    __m128i L00_2 = _mm_clmulepi64_si128( a[1] , b[1] , 0 );
    __m128i L00_3 = _mm_clmulepi64_si128( a[1] , b[1] , 0x11);

    __m128i L11_0 = _mm_clmulepi64_si128( a[2] , b[2] , 0 );
    __m128i L11_1 = _mm_clmulepi64_si128( a[2] , b[2] , 0x11 );
    __m128i L11_2 = _mm_clmulepi64_si128( a[3] , b[3] , 0);
    __m128i L11_3 = _mm_clmulepi64_si128( a[3] , b[3] , 0x11);

    __m128i Lm_0 = _mm_clmulepi64_si128( (a[0] ^ a[2]), (b[0] ^ b[2]), 0) ^ L00_0 ^ L11_0;
    __m128i Lm_1 = _mm_clmulepi64_si128( (a[0] ^ a[2]), (b[0] ^ b[2]), 0x11) ^ L00_1 ^ L11_1;
    __m128i Lm_2 = _mm_clmulepi64_si128( (a[1] ^ a[3]), (b[1] ^ b[3]), 0) ^ L00_2 ^ L11_2;
    __m128i Lm_3 = _mm_clmulepi64_si128( (a[1] ^ a[3]), (b[1] ^ b[3]), 0x11) ^ L00_3 ^ L11_3;

    // high d2
    __m128i H00_0 = _mm_clmulepi64_si128( a[4] , b[4] , 0 );
    __m128i H00_1 = _mm_clmulepi64_si128( a[4] , b[4] , 0x11 );
    __m128i H00_2 = _mm_clmulepi64_si128( a[5] , b[5] , 0 );
    __m128i H00_3 = _mm_clmulepi64_si128( a[5] , b[5] , 0x11);

    __m128i H11_0 = _mm_clmulepi64_si128( a[6] , b[6] , 0 );
    __m128i H11_1 = _mm_clmulepi64_si128( a[6] , b[6] , 0x11 );
    __m128i H11_2 = _mm_clmulepi64_si128( a[7] , b[7] , 0);
    __m128i H11_3 = _mm_clmulepi64_si128( a[7] , b[7] , 0x11);

    __m128i Hm_0 = _mm_clmulepi64_si128( (a[4] ^ a[6]), (b[4] ^ b[6]), 0) ^ H00_0 ^ H11_0;
    __m128i Hm_1 = _mm_clmulepi64_si128( (a[4] ^ a[6]), (b[4] ^ b[6]), 0x11) ^ H00_1 ^ H11_1;
    __m128i Hm_2 = _mm_clmulepi64_si128( (a[5] ^ a[7]), (b[5] ^ b[7]), 0) ^ H00_2 ^ H11_2;
    __m128i Hm_3 = _mm_clmulepi64_si128( (a[5] ^ a[7]), (b[5] ^ b[7]), 0x11) ^ H00_3 ^ H11_3;

    // middle d2
    // uint64x2_t mA0 = a[0]^a[2], mA1 = a[1]^a[3];
    // uint64x2_t mB0 = b[0]^b[2], mB1 = b[1]^b[3];
    // uint64x2_t M00_0 = _vmull_p64     ( mA0 , mB0 );
    // uint64x2_t M00_1 = _vmull_high_p64( mA0 , mB0 );
    // uint64x2_t M11_0 = _vmull_p64     ( mA1 , mB1 );
    // uint64x2_t M11_1 = _vmull_high_p64( mA1 , mB1 );
    // uint64x2_t MsA = mA0^mA1, MsB = mB0^mB1;
    // uint64x2_t Mm_0  = _vmull_p64     ( MsA , MsB ) ^ M00_0 ^ M11_0;
    // uint64x2_t Mm_1  = _vmull_high_p64( MsA , MsB ) ^ M00_1 ^ M11_1;
    __m128i M00_0 = _mm_clmulepi64_si128( (a[0] ^ a[4]), (b[0] ^ b[4]), 0);
    __m128i M00_1 = _mm_clmulepi64_si128( (a[0] ^ a[4]), (b[0] ^ b[4]), 0x11);
    __m128i M00_2 = _mm_clmulepi64_si128( (a[1] ^ a[5]), (b[1] ^ b[5]), 0);
    __m128i M00_3 = _mm_clmulepi64_si128( (a[1] ^ a[5]), (b[1] ^ b[5]), 0x11);

    __m128i M11_0 = _mm_clmulepi64_si128( (a[2] ^ a[6]), (b[2] ^ b[6]), 0);
    __m128i M11_1 = _mm_clmulepi64_si128( (a[2] ^ a[6]), (b[2] ^ b[6]), 0x11);
    __m128i M11_2 = _mm_clmulepi64_si128( (a[3] ^ a[7]), (b[3] ^ b[7]), 0);
    __m128i M11_3 = _mm_clmulepi64_si128( (a[3] ^ a[7]), (b[3] ^ b[7]), 0x11);

    __m128i Mm_0 = _mm_clmulepi64_si128( (a[0] ^ a[2] ^ a[4] ^ a[6]), (b[0] ^ b[2] ^ b[4] ^ b[6]), 0) ^ M00_0 ^ M11_0;
    __m128i Mm_1 = _mm_clmulepi64_si128( (a[0] ^ a[2] ^ a[4] ^ a[6]), (b[0] ^ b[2] ^ b[4] ^ b[6]), 0x11) ^ M00_1 ^ M11_1;
    __m128i Mm_2 = _mm_clmulepi64_si128( (a[1] ^ a[3] ^ a[5] ^ a[7]), (b[1] ^ b[3] ^ b[5] ^ b[7]), 0) ^ M00_2 ^ M11_2;
    __m128i Mm_3 = _mm_clmulepi64_si128( (a[1] ^ a[3] ^ a[5] ^ a[7]), (b[1] ^ b[3] ^ b[5] ^ b[7]), 0x11) ^ M00_3 ^ M11_3;

    c0[0]=L00_0;                       c1[0]=L00_1;
    c0[1]=Lm_0;                        c1[1]=Lm_1;
    c0[2]=L11_0^M00_0^L00_0^H00_0;     c1[2]=L11_1^M00_1^L00_1^H00_1;
    c0[3]=Mm_0^Lm_0^Hm_0;              c1[3]=Mm_1^Lm_1^Hm_1;
    c0[4]=M11_0^L11_0^H11_0^H00_0;     c1[4]=M11_1^L11_1^H11_1^H00_1;
    c0[5]=Hm_0;                        c1[5]=Hm_1;
    c0[6]=H11_0;                       c1[6]=H11_1;

    c2[0]=L00_2;                       c3[0]=L00_3;
    c2[1]=Lm_2;                        c3[1]=Lm_3;
    c2[2]=L11_2^M00_2^L00_2^H00_2;     c3[2]=L11_3^M00_3^L00_3^H00_3;
    c2[3]=Mm_2^Lm_2^Hm_2;              c3[3]=Mm_3^Lm_3^Hm_3;
    c2[4]=M11_2^L11_2^H11_2^H00_2;     c3[4]=M11_3^L11_3^H11_3^H00_3;
    c2[5]=Hm_2;                        c3[5]=Hm_3;
    c2[6]=H11_2;                       c3[6]=H11_3;
}
static inline
void _polymul_d8( __m256i * c_15_1 , __m256i * a_8_0 , __m256i * b_8_1 )
{
    __m128i lo0[7], lo1[7], lo2[7], lo3[7];
    __m128i hi0[7], hi1[7], hi2[7], hi3[7];
    __m128i mid0[7], mid1[7], mid2[7], mid3[7];
    __m256i am[4], bm[4];

    _polymul_d4_unreduced( lo0, lo1, lo2, lo3,
                           (__m128i*)a_8_0,       (__m128i*)b_8_1 );
    _polymul_d4_unreduced( hi0, hi1, hi2, hi3,
                           (__m128i*)(a_8_0 + 4), (__m128i*)(b_8_1 + 4) );

    am[0]=a_8_0[0]^a_8_0[4]; am[1]=a_8_0[1]^a_8_0[5];
    am[2]=a_8_0[2]^a_8_0[6]; am[3]=a_8_0[3]^a_8_0[7];
    bm[0]=b_8_1[0]^b_8_1[4]; bm[1]=b_8_1[1]^b_8_1[5];
    bm[2]=b_8_1[2]^b_8_1[6]; bm[3]=b_8_1[3]^b_8_1[7];
    _polymul_d4_unreduced( mid0, mid1, mid2, mid3,
                           (__m128i*)am, (__m128i*)bm );

    // M' = mid ^ lo ^ hi   (每通道, 未約化)
    __m128i mp0[7], mp1[7], mp2[7], mp3[7];
    for(int k=0;k<7;k++){
        mp0[k]=mid0[k]^lo0[k]^hi0[k];
        mp1[k]=mid1[k]^lo1[k]^hi1[k];
        mp2[k]=mid2[k]^lo2[k]^hi2[k];
        mp3[k]=mid3[k]^lo3[k]^hi3[k];
    }

    // 位移 4 串接成 15 個係數的未約化值, 每個係數對 4 通道做 reduce -> __m256i
    //  c0..3 = lo ; c4..6 = lo ^ M'0..2 ; c7 = M'3 ; c8..10 = hi ^ M'4..6 ; c11..14 = hi3..6
    #define RED(k, e0,e1,e2,e3) c_15_1[k] = _gf2ext64_reduce_x4_avx2( e0, e1, e2, e3 )

    RED(0,  lo0[0], lo1[0], lo2[0], lo3[0]);
    RED(1,  lo0[1], lo1[1], lo2[1], lo3[1]);
    RED(2,  lo0[2], lo1[2], lo2[2], lo3[2]);
    RED(3,  lo0[3], lo1[3], lo2[3], lo3[3]);
    RED(4,  lo0[4]^mp0[0], lo1[4]^mp1[0], lo2[4]^mp2[0], lo3[4]^mp3[0]);
    RED(5,  lo0[5]^mp0[1], lo1[5]^mp1[1], lo2[5]^mp2[1], lo3[5]^mp3[1]);
    RED(6,  lo0[6]^mp0[2], lo1[6]^mp1[2], lo2[6]^mp2[2], lo3[6]^mp3[2]);
    RED(7,  mp0[3], mp1[3], mp2[3], mp3[3]);
    RED(8,  hi0[0]^mp0[4], hi1[0]^mp1[4], hi2[0]^mp2[4], hi3[0]^mp3[4]);
    RED(9,  hi0[1]^mp0[5], hi1[1]^mp1[5], hi2[1]^mp2[5], hi3[1]^mp3[5]);
    RED(10, hi0[2]^mp0[6], hi1[2]^mp1[6], hi2[2]^mp2[6], hi3[2]^mp3[6]);
    RED(11, hi0[3], hi1[3], hi2[3], hi3[3]);
    RED(12, hi0[4], hi1[4], hi2[4], hi3[4]);
    RED(13, hi0[5], hi1[5], hi2[5], hi3[5]);
    RED(14, hi0[6], hi1[6], hi2[6], hi3[6]);

    #undef RED
}


static inline
void _polyring_mul_x4( uint64_t * c_8x4 , uint64_t * a_8x4 , uint64_t * b_8x4 , __m256i reduce_const )
{
    __m256i a[8];
    __m256i b[8];
    __m256i c[15];
    for(int i=0;i<8;i+=4) {
        __m256i row0 = _mm256_loadu_si256( (__m256i const*)( a_8x4 + i ) );
        __m256i row1 = _mm256_loadu_si256( (__m256i const*)( a_8x4 + i+8 ) );
        __m256i row2 = _mm256_loadu_si256( (__m256i const*)( a_8x4 + i+16 ) );
        __m256i row3 = _mm256_loadu_si256( (__m256i const*)( a_8x4 + i+24 ) );
        // t0: [ row1[2], row0[2], row1[0], row0[0] ]
        __m256i t0 = _mm256_unpacklo_epi64(row0, row1);
        // t1: [ row1[3], row0[3], row1[1], row0[1] ]
        __m256i t1 = _mm256_unpackhi_epi64(row0, row1);
        // t2: [ row3[2], row2[2], row3[0], row2[0] ]
        __m256i t2 = _mm256_unpacklo_epi64(row2, row3);
        // t3: [ row3[3], row2[3], row3[1], row2[1] ]
        __m256i t3 = _mm256_unpackhi_epi64(row2, row3);
        // row0: [ row3[0], row2[0], row1[0], row0[0] ]
        row0 = _mm256_permute2x128_si256(t0, t2, 0x20);
        // row1: [ row3[1], row2[1], row1[1], row0[1] ]
        row1 = _mm256_permute2x128_si256(t1, t3, 0x20);
        // row2: [ row3[2], row2[2], row1[2], row0[2] ]
        row2 = _mm256_permute2x128_si256(t0, t2, 0x31);
        // row3: [ row3[3], row2[3], row1[3], row0[3] ]
        row3 = _mm256_permute2x128_si256(t1, t3, 0x31);
        a[i] = row0;
        a[i+1] = row1;
        a[i+2] = row2;
        a[i+3] = row3;
    }
    for(int i=0;i<8;i+=4) {
        __m256i row0 = _mm256_loadu_si256( (__m256i const*)( b_8x4 + i ) );
        __m256i row1 = _mm256_loadu_si256( (__m256i const*)( b_8x4 + i+8 ) );
        __m256i row2 = _mm256_loadu_si256( (__m256i const*)( b_8x4 + i+16 ) );
        __m256i row3 = _mm256_loadu_si256( (__m256i const*)( b_8x4 + i+24 ) );
        // t0: [ row1[2], row0[2], row1[0], row0[0] ]
        __m256i t0 = _mm256_unpacklo_epi64(row0, row1);
        // t1: [ row1[3], row0[3], row1[1], row0[1] ]
        __m256i t1 = _mm256_unpackhi_epi64(row0, row1);
        // t2: [ row3[2], row2[2], row3[0], row2[0] ]
        __m256i t2 = _mm256_unpacklo_epi64(row2, row3);
        // t3: [ row3[3], row2[3], row3[1], row2[1] ]
        __m256i t3 = _mm256_unpackhi_epi64(row2, row3);
        // row0: [ row3[0], row2[0], row1[0], row0[0] ]
        row0 = _mm256_permute2x128_si256(t0, t2, 0x20);
        // row1: [ row3[1], row2[1], row1[1], row0[1] ]
        row1 = _mm256_permute2x128_si256(t1, t3, 0x20);
        // row2: [ row3[2], row2[2], row1[2], row0[2] ]
        row2 = _mm256_permute2x128_si256(t0, t2, 0x31);
        // row3: [ row3[3], row2[3], row1[3], row0[3] ]
        row3 = _mm256_permute2x128_si256(t1, t3, 0x31);
        b[i] = row0;
        b[i+1] = row1;
        b[i+2] = row2;
        b[i+3] = row3;
    }

    _polymul_d8( c , a , b );

    // ring reduction
    for(int i=0;i<7;i++) { c[i] ^= _gf2ext64_mul_4x4_avx2(c[8+i], reduce_const ); }

    for(int i=0;i<8;i+=4) {
        __m256i row0 = c[i+0];
        __m256i row1 = c[i+1];
        __m256i row2 = c[i+2];
        __m256i row3 = c[i+3];
        // t0: [ row1[2], row0[2], row1[0], row0[0] ]
        __m256i t0 = _mm256_unpacklo_epi64(row0, row1);
        // t1: [ row1[3], row0[3], row1[1], row0[1] ]
        __m256i t1 = _mm256_unpackhi_epi64(row0, row1);
        // t2: [ row3[2], row2[2], row3[0], row2[0] ]
        __m256i t2 = _mm256_unpacklo_epi64(row2, row3);
        // t3: [ row3[3], row2[3], row3[1], row2[1] ]
        __m256i t3 = _mm256_unpackhi_epi64(row2, row3);
        // row0: [ row3[0], row2[0], row1[0], row0[0] ]
        row0 = _mm256_permute2x128_si256(t0, t2, 0x20);
        // row1: [ row3[1], row2[1], row1[1], row0[1] ]
        row1 = _mm256_permute2x128_si256(t1, t3, 0x20);
        // row2: [ row3[2], row2[2], row1[2], row0[2] ]
        row2 = _mm256_permute2x128_si256(t0, t2, 0x31);
        // row3: [ row3[3], row2[3], row1[3], row0[3] ]
        row3 = _mm256_permute2x128_si256(t1, t3, 0x31);
        _mm256_storeu_si256( (__m256i*)( c_8x4 + i ) , row0 );
        _mm256_storeu_si256( (__m256i*)( c_8x4 + i+8 ) , row1 );
        _mm256_storeu_si256( (__m256i*)( c_8x4 + i+16 ) , row2 );
        _mm256_storeu_si256( (__m256i*)( c_8x4 + i+24 ) , row3 );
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
    __m256i _1_0_1_0 = _mm256_set_epi64x(1, 0, 1, 0);
    __m256i off = _mm256_set1_epi64x(offset_gf) ^ _1_0_1_0;
    for(unsigned i=0;i<n_batch/2;i+=2) {
        __m256i rc0 = _mm256_castsi128_si256( _mm_load_si128( (__m128i const*)( &cantor_to_gf264_2x[i]) ) );
        __m256i reduce_const0 = off ^ _mm256_permute4x64_epi64(rc0, 0x50);  // 01_01 , 00_00
        _polyring_mul_x4( c0+i*2*8 , a0+i*2*8 , b0+i*2*8 , reduce_const0 );
    }
}

