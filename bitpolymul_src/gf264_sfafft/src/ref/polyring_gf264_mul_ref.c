#include <stdint.h>

#include "polyring_gf264_mul.h"

#include "cantor_to_gf264.h"

#include "gf264.h"


static inline
void _polyringmul_d8( uint64_t * c , uint64_t * a_8_0 , uint64_t * b_8_1 , uint64_t reduce_const )
{
#if 1
    uint64_t stack_ab_12_0[12];
    uint64_t stack_c_10_0[10];
    uint64_t c_15_1[15];

    stack_ab_12_0[0] = a_8_0[0] ^ a_8_0[4];
    stack_ab_12_0[1] = a_8_0[1] ^ a_8_0[5];
    stack_ab_12_0[2] = a_8_0[2] ^ a_8_0[6];
    stack_ab_12_0[3] = a_8_0[3] ^ a_8_0[7];
    stack_ab_12_0[4] = b_8_1[0] ^ b_8_1[4];
    stack_ab_12_0[5] = b_8_1[1] ^ b_8_1[5];
    stack_ab_12_0[6] = b_8_1[2] ^ b_8_1[6];
    stack_ab_12_0[7] = b_8_1[3] ^ b_8_1[7];
    stack_ab_12_0[8] = stack_ab_12_0[0] ^ stack_ab_12_0[2];
    stack_ab_12_0[9] = stack_ab_12_0[1] ^ stack_ab_12_0[3];
    stack_ab_12_0[10] = stack_ab_12_0[4] ^ stack_ab_12_0[6];
    stack_ab_12_0[11] = stack_ab_12_0[5] ^ stack_ab_12_0[7];
    stack_c_10_0[7] = gf264_mul( stack_ab_12_0[8] , stack_ab_12_0[10] );
    stack_c_10_0[9] = gf264_mul( stack_ab_12_0[9] , stack_ab_12_0[11] );
    stack_c_10_0[8] = gf264_mul( stack_ab_12_0[8] ^ stack_ab_12_0[9] , stack_ab_12_0[10] ^ stack_ab_12_0[11] );
    stack_c_10_0[8] ^= stack_c_10_0[7];
    stack_c_10_0[8] ^= stack_c_10_0[9];
    stack_c_10_0[0] = gf264_mul( stack_ab_12_0[0] , stack_ab_12_0[4] );
    stack_c_10_0[2] = gf264_mul( stack_ab_12_0[1] , stack_ab_12_0[5] );
    stack_c_10_0[1] = gf264_mul( stack_ab_12_0[0] ^ stack_ab_12_0[1] , stack_ab_12_0[4] ^ stack_ab_12_0[5] );
    stack_c_10_0[1] ^= stack_c_10_0[0];
    stack_c_10_0[1] ^= stack_c_10_0[2];
    stack_c_10_0[4] = gf264_mul( stack_ab_12_0[2] , stack_ab_12_0[6] );
    stack_c_10_0[6] = gf264_mul( stack_ab_12_0[3] , stack_ab_12_0[7] );
    stack_c_10_0[5] = gf264_mul( stack_ab_12_0[2] ^ stack_ab_12_0[3] , stack_ab_12_0[6] ^ stack_ab_12_0[7] );
    stack_c_10_0[5] ^= stack_c_10_0[4];
    stack_c_10_0[5] ^= stack_c_10_0[6];
    stack_c_10_0[7] ^= stack_c_10_0[0] ^ stack_c_10_0[4];
    stack_c_10_0[8] ^= stack_c_10_0[1] ^ stack_c_10_0[5];
    stack_c_10_0[9] ^= stack_c_10_0[2] ^ stack_c_10_0[6];
    stack_c_10_0[2] ^= stack_c_10_0[7];
    stack_c_10_0[3] = stack_c_10_0[8];
    stack_c_10_0[4] ^= stack_c_10_0[9];
    stack_ab_12_0[0] = a_8_0[0] ^ a_8_0[2];
    stack_ab_12_0[1] = a_8_0[1] ^ a_8_0[3];
    stack_ab_12_0[2] = b_8_1[0] ^ b_8_1[2];
    stack_ab_12_0[3] = b_8_1[1] ^ b_8_1[3];
    stack_c_10_0[7] = gf264_mul( stack_ab_12_0[0] , stack_ab_12_0[2] );
    stack_c_10_0[9] = gf264_mul( stack_ab_12_0[1] , stack_ab_12_0[3] );
    stack_c_10_0[8] = gf264_mul( stack_ab_12_0[0] ^ stack_ab_12_0[1] , stack_ab_12_0[2] ^ stack_ab_12_0[3] );
    stack_c_10_0[8] ^= stack_c_10_0[7];
    stack_c_10_0[8] ^= stack_c_10_0[9];
    c_15_1[0] = gf264_mul( a_8_0[0] , b_8_1[0] );
    c_15_1[2] = gf264_mul( a_8_0[1] , b_8_1[1] );
    c_15_1[1] = gf264_mul( a_8_0[0] ^ a_8_0[1] , b_8_1[0] ^ b_8_1[1] );
    c_15_1[1] ^= c_15_1[0];
    c_15_1[1] ^= c_15_1[2];
    c_15_1[4] = gf264_mul( a_8_0[2] , b_8_1[2] );
    c_15_1[6] = gf264_mul( a_8_0[3] , b_8_1[3] );
    c_15_1[5] = gf264_mul( a_8_0[2] ^ a_8_0[3] , b_8_1[2] ^ b_8_1[3] );
    c_15_1[5] ^= c_15_1[4];
    c_15_1[5] ^= c_15_1[6];
    stack_c_10_0[7] ^= c_15_1[0] ^ c_15_1[4];
    stack_c_10_0[8] ^= c_15_1[1] ^ c_15_1[5];
    stack_c_10_0[9] ^= c_15_1[2] ^ c_15_1[6];
    c_15_1[2] ^= stack_c_10_0[7];
    c_15_1[3] = stack_c_10_0[8];
    c_15_1[4] ^= stack_c_10_0[9];
    stack_ab_12_0[0] = a_8_0[4] ^ a_8_0[6];
    stack_ab_12_0[1] = a_8_0[5] ^ a_8_0[7];
    stack_ab_12_0[2] = b_8_1[4] ^ b_8_1[6];
    stack_ab_12_0[3] = b_8_1[5] ^ b_8_1[7];
    stack_c_10_0[7] = gf264_mul( stack_ab_12_0[0] , stack_ab_12_0[2] );
    stack_c_10_0[9] = gf264_mul( stack_ab_12_0[1] , stack_ab_12_0[3] );
    stack_c_10_0[8] = gf264_mul( stack_ab_12_0[0] ^ stack_ab_12_0[1] , stack_ab_12_0[2] ^ stack_ab_12_0[3] );
    stack_c_10_0[8] ^= stack_c_10_0[7];
    stack_c_10_0[8] ^= stack_c_10_0[9];
    c_15_1[8] = gf264_mul( a_8_0[4] , b_8_1[4] );
    c_15_1[10] = gf264_mul( a_8_0[5] , b_8_1[5] );
    c_15_1[9] = gf264_mul( a_8_0[4] ^ a_8_0[5] , b_8_1[4] ^ b_8_1[5] );
    c_15_1[9] ^= c_15_1[8];
    c_15_1[9] ^= c_15_1[10];
    c_15_1[12] = gf264_mul( a_8_0[6] , b_8_1[6] );
    c_15_1[14] = gf264_mul( a_8_0[7] , b_8_1[7] );
    c_15_1[13] = gf264_mul( a_8_0[6] ^ a_8_0[7] , b_8_1[6] ^ b_8_1[7] );
    c_15_1[13] ^= c_15_1[12];
    c_15_1[13] ^= c_15_1[14];
    stack_c_10_0[7] ^= c_15_1[8] ^ c_15_1[12];
    stack_c_10_0[8] ^= c_15_1[9] ^ c_15_1[13];
    stack_c_10_0[9] ^= c_15_1[10] ^ c_15_1[14];
    c_15_1[10] ^= stack_c_10_0[7];
    c_15_1[11] = stack_c_10_0[8];
    c_15_1[12] ^= stack_c_10_0[9];
    stack_c_10_0[0] ^= c_15_1[0] ^ c_15_1[8];
    stack_c_10_0[1] ^= c_15_1[1] ^ c_15_1[9];
    stack_c_10_0[2] ^= c_15_1[2] ^ c_15_1[10];
    stack_c_10_0[3] ^= c_15_1[3] ^ c_15_1[11];
    stack_c_10_0[4] ^= c_15_1[4] ^ c_15_1[12];
    stack_c_10_0[5] ^= c_15_1[5] ^ c_15_1[13];
    stack_c_10_0[6] ^= c_15_1[6] ^ c_15_1[14];
    c_15_1[4] ^= stack_c_10_0[0];
    c_15_1[5] ^= stack_c_10_0[1];
    c_15_1[6] ^= stack_c_10_0[2];
    c_15_1[7] = stack_c_10_0[3];
    c_15_1[8] ^= stack_c_10_0[4];
    c_15_1[9] ^= stack_c_10_0[5];
    c_15_1[10] ^= stack_c_10_0[6];

#else

    uint64_t tmp[8] __attribute__((aligned(32)));
    uint64_t bi[8] __attribute__((aligned(32)));

    uint64_t c_15_1[15] = {0};
    for(int i=0;i<8;i++) {
        for(int j=0;j<8;j++) { bi[j] = b_8_1[i]; }
        gf264v_mul( tmp , a_8_0 , bi , 8 );
        for(int j=0;j<8;j++) { c_15_1[i+j] ^= tmp[j]; }
    }
#endif

    for(int i=0;i<7;i++) { c[i] = c_15_1[i] ^ gf264_mul(c_15_1[8+i], reduce_const); }
    c[7] = c_15_1[7];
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
    for(unsigned i=0;i<n_batch;i+=2) {
        uint64_t reduce_const0 = offset_gf ^ cantor_to_gf264_2x[i>>1];
        _polyringmul_d8( c0+i*8 , a0+i*8 , b0+i*8 , reduce_const0 );
        _polyringmul_d8( c0+i*8+8 , a0+i*8+8 , b0+i*8+8 , reduce_const0^1 );
    }
}

