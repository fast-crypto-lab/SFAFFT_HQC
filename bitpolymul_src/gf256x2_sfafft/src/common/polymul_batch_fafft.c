

#include "polymul.h"
#include "polymul_batch_fafft.h"

#include "string.h"
#include "bc_16.h"
#include "bc_32.h"
#include "bc_64.h"
#include "dencoder_gf256x2.h"
#include "btfy_gf256x2_batch.h"
#include "polyring_gf256x2_mul.h"
#include "cidx_to_gf256x2.h"

// Per-stage cycle accumulators (benchmark/stage_prof.h, `make profile`);
// PROF_STAGE(id, call) is plain `call` unless _PROFILE_ is defined.
#if defined(_PROFILE_)
#include "stage_prof.h"
#else
#define PROF_STAGE(id, call) do { call; } while (0)
#endif


// 0 -> -1
// 1 -> 0
// 2 -> 1 ...
static inline
unsigned log_floor(unsigned a)
{
    for(unsigned i=0;i<32;i++){
        if(0==a) return i-1;
        a &=  ~(1<<i);
    }
    return 32;
}


//pa2_len = 2*len(pa)
//batch = 32
//fafft_param_len = pa2_len//batch
//print( f'pa2_len: {pa2_len} , batch: {batch} , fafft_param_len: {fafft_param_len}' )

// def fafft_param(  len_btfy:int , enc_idx:int = (1<<(gf.size_bit//2))) -> tuple[int,int,int]:
//     bitlen = len_btfy                    # length of butterflies
//     n_stage = log_2(bitlen)              # number of plain butterfly stages
//     enc_stage = log_2(gf.size_bit)       # Froebinuis order = extention degree
//     gfm_btfy_stage = n_stage - enc_stage # number of btfy stages after encode
//     gfm_btfy_len = bitlen//gf.size_bit   # equally split bitlen into gf.size_bit pieces
//     btfy_idx = enc_idx<< gfm_btfy_stage      # XXX
//     return (bitlen,n_stage,enc_stage,gfm_btfy_stage,gfm_btfy_len,btfy_idx,enc_idx)

///////////////////

// @brief polymul_input_transform() transforms the input bit polynomial a into the FFT domain, which is stored in a_fft. The size of a_fft is POLYMUL_EXP_RATIO times of a, and the size of a is n_bytes bytes. The output a_fft is used for the subsequent polymul_fafft_mul_batch32() or polymul_fafft_mul_batch64() function.
// @param a_fft [out] the output of the FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param a [in] the input bit polynomial a, which is of size n_bytes bytes
// @param n_bytes [in] the size of the input bit polynomial a, which is in bytes
void polymul_fafft_transform_batch16( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes )
{
    uint16_t buffer[MAX_POLYMUL_BATCH16_INPUT_BYTES/2];

    unsigned n = n_bytes;
    unsigned n_u16 = n_bytes/2;
    unsigned fafft_bitlen = n_u16*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }
    memcpy( buffer , a , n );
    PROF_STAGE(PROF_BC,     bc_16( buffer , n_u16 ));
    uint8_t * gfv0 = a_fft;
    uint8_t * gfv1 = gfv0 + gfm_btfy_len*16;
    PROF_STAGE(PROF_ENCODE, encode_gf256x2_b16( gfv0 , gfv1 , gfm_btfy_len , buffer , 8 ));
    PROF_STAGE(PROF_BTFY,   btfy_gf256x2_batch16( gfv0, gfv1, gfm_btfy_stage , si_a ));
}

// @brief Multiply two bit polynomials in the FFT domain, where a_fft and b_fft are the FFT transform of the input bit polynomials a and b, respectively. The output c is the bit polynomial of degree < 2*n_bytes*8, which is the result of polymul(a,b).
// @param c [out] c = a_fft * b_fft, which is a bit polynomial of degree < 2*n_bytes*8
// @param a_fft [in] FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param b_fft [in] FFT transform of the input bit polynomial b, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param n_bytes [input] size of the bit polynomial a
void polymul_fafft_mul_batch16( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft , unsigned n_bytes )
{
    uint8_t c0[MAX_POLYMUL_BATCH16_INPUT_BYTES*2];
    uint8_t c1[MAX_POLYMUL_BATCH16_INPUT_BYTES*2];

    unsigned n_u16 = n_bytes/2;
    unsigned fafft_bitlen = n_u16*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    uint8_t * a0 = (uint8_t *)a_fft;
    uint8_t * a1 = a0 + gfm_btfy_len*16;
    uint8_t * b0 = (uint8_t *)b_fft;
    uint8_t * b1 = b0 + gfm_btfy_len*16;
    PROF_STAGE(PROF_PTMUL,  polyring_d16_mul_batch( c0, c1, a0, a1, b0, b1, gfm_btfy_len , si_a[0] ));
    PROF_STAGE(PROF_IBTFY,  ibtfy_gf256x2_batch16( c0, c1, gfm_btfy_stage , si_a ));
    uint16_t buffer[MAX_POLYMUL_BATCH16_INPUT_BYTES];
    PROF_STAGE(PROF_DECODE, decode_gf256x2_b16( buffer  , c0, c1, gfm_btfy_len ));
    PROF_STAGE(PROF_IBC,    ibc_16( buffer , n_u16*2 ));
    memcpy( c , buffer , n_bytes*2 );
}

///////////////////

// @brief polymul_input_transform() transforms the input bit polynomial a into the FFT domain, which is stored in a_fft. The size of a_fft is POLYMUL_EXP_RATIO times of a, and the size of a is n_bytes bytes. The output a_fft is used for the subsequent polymul_fafft_mul_batch32() or polymul_fafft_mul_batch64() function.
// @param a_fft [out] the output of the FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param a [in] the input bit polynomial a, which is of size n_bytes bytes
// @param n_bytes [in] the size of the input bit polynomial a, which is in bytes
void polymul_fafft_transform_batch32( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes )
{
    uint32_t buffer[MAX_POLYMUL_BATCH32_INPUT_BYTES/4];

    unsigned n = n_bytes;
    unsigned n_u32 = n_bytes/4;
    unsigned fafft_bitlen = n_u32*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }
    memcpy( buffer , a , n );
    PROF_STAGE(PROF_BC,     bc_32( buffer , n_u32 ));
    uint8_t * gfv0 = a_fft;
    uint8_t * gfv1 = gfv0 + gfm_btfy_len*32;
    PROF_STAGE(PROF_ENCODE, encode_gf256x2_b32( gfv0 , gfv1 , gfm_btfy_len , buffer , 8 ));
    PROF_STAGE(PROF_BTFY,   btfy_gf256x2_batch32( gfv0, gfv1, gfm_btfy_stage , si_a ));
}


// @brief Multiply two bit polynomials in the FFT domain, where a_fft and b_fft are the FFT transform of the input bit polynomials a and b, respectively. The output c is the bit polynomial of degree < 2*n_bytes*8, which is the result of polymul(a,b).
// @param c [out] c = a_fft * b_fft, which is a bit polynomial of degree < 2*n_bytes*8
// @param a_fft [in] FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param b_fft [in] FFT transform of the input bit polynomial b, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param n_bytes [input] size of the bit polynomial a
void polymul_fafft_mul_batch32( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft , unsigned n_bytes )
{
    uint8_t c0[MAX_POLYMUL_BATCH32_INPUT_BYTES*2];
    uint8_t c1[MAX_POLYMUL_BATCH32_INPUT_BYTES*2];

    unsigned n_u32 = n_bytes/4;
    unsigned fafft_bitlen = n_u32*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    uint8_t * a0 = (uint8_t *)a_fft;
    uint8_t * a1 = a0 + gfm_btfy_len*32;
    uint8_t * b0 = (uint8_t *)b_fft;
    uint8_t * b1 = b0 + gfm_btfy_len*32;

    PROF_STAGE(PROF_PTMUL,  polyring_d32_mul_batch( c0, c1, a0, a1, b0, b1, gfm_btfy_len , si_a[0] ));
    PROF_STAGE(PROF_IBTFY,  ibtfy_gf256x2_batch32( c0, c1, gfm_btfy_stage , si_a ));
    uint32_t buffer[MAX_POLYMUL_BATCH32_INPUT_BYTES/2];
    PROF_STAGE(PROF_DECODE, decode_gf256x2_b32( buffer  , c0, c1, gfm_btfy_len ));
    PROF_STAGE(PROF_IBC,    ibc_32( buffer , n_u32*2 ));
    memcpy( c , buffer , n_bytes*2 );
}

///////////////////

// @brief polymul_input_transform() transforms the input bit polynomial a into the FFT domain, which is stored in a_fft. The size of a_fft is POLYMUL_EXP_RATIO times of a, and the size of a is n_bytes bytes. The output a_fft is used for the subsequent polymul_fafft_mul_batch32() or polymul_fafft_mul_batch64() function.
// @param a_fft [out] the output of the FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param a [in] the input bit polynomial a, which is of size n_bytes bytes
// @param n_bytes [in] the size of the input bit polynomial a, which is in bytes
void polymul_fafft_transform_batch64( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes )
{
    uint64_t buffer[MAX_POLYMUL_BATCH64_INPUT_BYTES/8];

    unsigned n = n_bytes;
    unsigned n_u64 = n_bytes/8;
    unsigned fafft_bitlen = n_u64*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    memcpy( buffer , a , n );
    PROF_STAGE(PROF_BC,     bc_64( buffer , n_u64 ));
    uint8_t * gfv0 = a_fft;
    uint8_t * gfv1 = gfv0 + gfm_btfy_len*64;
    PROF_STAGE(PROF_ENCODE, encode_gf256x2_b64( gfv0 , gfv1 , gfm_btfy_len , buffer , 8 ));
    PROF_STAGE(PROF_BTFY,   btfy_gf256x2_batch64( gfv0, gfv1, gfm_btfy_stage , si_a ));
}

// @brief Multiply two bit polynomials in the FFT domain, where a_fft and b_fft are the FFT transform of the input bit polynomials a and b, respectively. The output c is the bit polynomial of degree < 2*n_bytes*8, which is the result of polymul(a,b).
// @param c [out] c = a_fft * b_fft, which is a bit polynomial of degree < 2*n_bytes*8
// @param a_fft [in] FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param b_fft [in] FFT transform of the input bit polynomial b, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param n_bytes [input] size of the bit polynomial a
void polymul_fafft_mul_batch64( uint8_t * c , const uint8_t * a_fft , const uint8_t * b_fft , unsigned n_bytes )
{
    uint8_t c0[MAX_POLYMUL_BATCH64_INPUT_BYTES*2];
    uint8_t c1[MAX_POLYMUL_BATCH64_INPUT_BYTES*2];

    unsigned n_u64 = n_bytes/8;
    unsigned fafft_bitlen = n_u64*2;
    // enc_stage = 4 for gf2t16
    unsigned gfm_btfy_len = fafft_bitlen>>4; // fafft_bitlen//16
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint16_t btfy_idx = 1<<(8+gfm_btfy_stage);
    uint16_t si_a[16] = {0}; for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    uint8_t * a0 = (uint8_t *)a_fft;
    uint8_t * a1 = a0 + gfm_btfy_len*64;
    uint8_t * b0 = (uint8_t *)b_fft;
    uint8_t * b1 = b0 + gfm_btfy_len*64;
    PROF_STAGE(PROF_PTMUL,  polyring_d64_mul_batch( c0, c1, a0, a1, b0, b1, gfm_btfy_len , si_a[0] ));
    PROF_STAGE(PROF_IBTFY,  ibtfy_gf256x2_batch64( c0, c1, gfm_btfy_stage , si_a ));
    uint64_t buffer[MAX_POLYMUL_BATCH64_INPUT_BYTES/4];
    PROF_STAGE(PROF_DECODE, decode_gf256x2_b64( buffer  , c0, c1, gfm_btfy_len ));
    PROF_STAGE(PROF_IBC,    ibc_64( buffer , n_u64*2 ));
    memcpy( c , buffer , n_bytes*2 );
}



