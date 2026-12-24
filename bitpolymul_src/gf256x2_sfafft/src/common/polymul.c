#include "stdint.h"
#include "string.h"

#include "polymul.h"


// code for debug

static inline
void mul32_ref( uint32_t * c0 , uint32_t * c1 , uint32_t a , uint32_t b )
{
    uint32_t a0 = a&0x11111111;
    uint32_t a1 = (a>>1)&0x11111111;
    uint32_t a2 = (a>>2)&0x11111111;
    uint32_t a3 = (a>>3)&0x11111111;
    uint32_t b0 = b&0x11111111;
    uint32_t b1 = (b>>1)&0x11111111;
    uint32_t b2 = (b>>2)&0x11111111;
    uint32_t b3 = (b>>3)&0x11111111;

    uint64_t ab0, ab1, ab2, ab3;
    ab0 = ((uint64_t)a0) * b0; ab0 &= 0x1111111111111111ULL;
    ab1 = ((uint64_t)a0) * b1; ab1 &= 0x1111111111111111ULL;
    ab2 = ((uint64_t)a0) * b2; ab2 &= 0x1111111111111111ULL;
    ab3 = ((uint64_t)a0) * b3; ab3 &= 0x1111111111111111ULL;
    ab1 += ((uint64_t)a1) * b0; ab1 &= 0x1111111111111111ULL;
    ab2 += ((uint64_t)a1) * b1; ab2 &= 0x1111111111111111ULL;
    ab3 += ((uint64_t)a1) * b2; ab3 &= 0x1111111111111111ULL;
    ab0 += (((uint64_t)a1) * b3)<<4; ab0 &= 0x1111111111111111ULL;
    ab2 += ((uint64_t)a2) * b0; ab2 &= 0x1111111111111111ULL;
    ab3 += ((uint64_t)a2) * b1; ab3 &= 0x1111111111111111ULL;
    ab0 += (((uint64_t)a2) * b2)<<4; ab0 &= 0x1111111111111111ULL;
    ab1 += (((uint64_t)a2) * b3)<<4; ab1 &= 0x1111111111111111ULL;
    ab3 += ((uint64_t)a3) * b0; ab3 &= 0x1111111111111111ULL;
    ab0 += (((uint64_t)a3) * b1)<<4; ab0 &= 0x1111111111111111ULL;
    ab1 += (((uint64_t)a3) * b2)<<4; ab1 &= 0x1111111111111111ULL;
    ab2 += (((uint64_t)a3) * b3)<<4; ab2 &= 0x1111111111111111ULL;

    ab0 |= (ab1<<1) | (ab2<<2) | (ab3<<3);
    c0[0] = ab0&0xffffffff;
    c1[0] = ab0>>32;
}


static void polymul_u32( uint32_t * c , const uint32_t * a , const uint32_t * b , unsigned len_u32 )
{
    unsigned len = len_u32;
    for(unsigned i=0;i<len*2;i++) c[i] = 0;
    for(unsigned i=0;i<len;i++){
        for(unsigned j=0;j<len;j++){
            uint32_t ai = a[i];
            uint32_t bj = b[j];
            uint32_t c0;
            uint32_t c1;
            mul32_ref( &c0 , &c1 , ai , bj );
            c[i+j]   ^= c0;
            c[i+j+1] ^= c1;
        }
    }
}





////  code start from here

#include "polymul_batch_fafft.h"


// sizeof a_fft = sizeof a * POLYMUL_EXP_RATIO
// n_bytes: size of the bit polynomial a
void polymul_input_transform( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes )
{
    if( n_bytes < 1024 ) {
        memcpy( a_fft , a , n_bytes );
        return;
    }
    else if( n_bytes <= 2048 ) {
        polymul_fafft_transform_batch16( a_fft , a , n_bytes );
        return;
    }
    else if( n_bytes <= 4096 ) {
        polymul_fafft_transform_batch32( a_fft , a , n_bytes );
        return;
    }
    else {
        polymul_fafft_transform_batch64( a_fft , a , n_bytes );
        return;
    }
}


// c = a_fft * b_fft
// n_bytes: size of the bit polynomial a
void polymul_output( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft , unsigned n_bytes )
{
    if( n_bytes < 1024 ) {
        if( n_bytes <= 4 ) {
            uint32_t a0[1] = {0}; memcpy( a0 , a_fft , n_bytes );
            uint32_t b0[1] = {0}; memcpy( b0 , b_fft , n_bytes );
            uint32_t c0[2] = {0};
            polymul_u32( c0 , a0 , b0 , 1 );
            memcpy( c , c0 , n_bytes*2 );
        }
        else {
            polymul_u32( (uint32_t*)c , (uint32_t*)a_fft , (uint32_t*)b_fft , n_bytes/4 );
        }
        return;
    }
    else if( n_bytes <= 2048 ) {
        polymul_fafft_mul_batch16( c , a_fft , b_fft , n_bytes );
        return;
    }
    else if( n_bytes <= 4096 ) {
        polymul_fafft_mul_batch32( c , a_fft , b_fft , n_bytes );
        return;
    }
    else {
        polymul_fafft_mul_batch64( c ,  a_fft , b_fft , n_bytes );
        return;
    }
}


///////////////////////////


void polymul_addfft( uint8_t * c , const uint8_t * a , const uint8_t * b, unsigned n_bytes )
{
    uint64_t a1[POLYMUL_MAX_INPUT_BYTES*POLYMUL_EXP_RATIO/8] __attribute__ ((aligned (32)));
    uint64_t b1[POLYMUL_MAX_INPUT_BYTES*POLYMUL_EXP_RATIO/8] __attribute__ ((aligned (32)));

    polymul_input_transform( (uint8_t*)a1 , a , n_bytes );
    polymul_input_transform( (uint8_t*)b1 , b , n_bytes );
    polymul_output( c , (uint8_t*)a1 , (uint8_t*)b1 , n_bytes );
}

