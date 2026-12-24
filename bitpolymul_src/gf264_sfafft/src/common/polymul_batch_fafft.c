#include "stdint.h"
#include "string.h"

#include "polymul_batch_fafft.h"

#include "btfy_gf264_batch.h"
#include "gf264.h"
#include "dencoder.h"
#include "bc_8.h"

#include "polyring_gf264_mul.h"


static inline
unsigned log_floor(unsigned a)
{
    for(unsigned i=0;i<32;i++){
        if(0==a) return i-1;
        a &=  ~(1<<i);
    }
    return 32;
}

// Per-stage cycle accumulators (benchmark/stage_prof.h, `make profile`);
// PROF_STAGE(id, call) is plain `call` unless _PROFILE_ is defined.
#if defined(_PROFILE_)
#include "stage_prof.h"
#else
#define PROF_STAGE(id, call) do { call; } while (0)
#endif
// @brief polymul_input_transform() transforms the input bit polynomial a into the FFT domain, which is stored in a_fft. The size of a_fft is POLYMUL_EXP_RATIO times of a, and the size of a is n_bytes bytes. The output a_fft is used for the subsequent polymul_fafft_mul_batch8().
// @param a_fft [out] the output of the FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param a [in] the input bit polynomial a, which is of size n_bytes bytes
// @param n_bytes [in] the size of the input bit polynomial a, which is in bytes. assert(n_bytes % 8 == 0).
void polymul_fafft_transform_batch8( uint8_t * a_fft , const uint8_t * a , unsigned n_bytes )
{
    uint64_t a0[POLYMUL_MAX_INPUT_U64] __attribute__ ((aligned (32)));
    uint64_t a1[POLYMUL_MAX_INPUT_U64*2] __attribute__ ((aligned (32)));

    unsigned n_u64 = (n_bytes + 7)/8;
    unsigned fafft_bitlen = n_u64*16;  // batch 8, so fafft_bitlen = (n_u64*64/8) x2(pad) = n_u64*16
    unsigned gfm_btfy_len = fafft_bitlen>>6; // fafft_bitlen//64
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint64_t btfy_idx = 1ULL<<(32+gfm_btfy_stage);
    uint64_t si_a[18] = {0};
    for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    for(unsigned i=(n_bytes/8);i<n_u64;i++) { a0[i]=0; }
    memcpy( a0 , a , n_bytes );
    PROF_STAGE(PROF_BC,     bc_8( (uint8_t*)a0 , n_u64*8 ));
    PROF_STAGE(PROF_ENCODE, encode_gf264_b8( a1 , gfm_btfy_len , (uint8_t*)a0 , 32 ));
    //btfy_gf264_x8( a1, gfm_btfy_stage , btfy_idx );
    PROF_STAGE(PROF_BTFY,   btfy_gf264_x8( a1, gfm_btfy_stage , si_a ));
    memcpy( a_fft , a1 , gfm_btfy_len*8*8 );
}







// @brief Multiply two bit polynomials in the FFT domain, where a_fft and b_fft are the FFT transform of the input bit polynomials a and b, respectively. The output c is the bit polynomial of degree < 2*n_bytes*8, which is the result of polymul(a,b).
// @param c [out] c = a_fft * b_fft, which is a bit polynomial of degree < 2*n_bytes*8
// @param a_fft [in] FFT transform of the input bit polynomial a, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param b_fft [in] FFT transform of the input bit polynomial b, which is of size n_bytes*POLYMUL_EXP_RATIO bytes
// @param n_bytes [input] size of the bit polynomials a and b. assert(n_bytes % 8 == 0).
void polymul_fafft_mul_batch8( uint8_t * c , const uint8_t * _a_fft , const uint8_t * _b_fft , unsigned n_bytes )
{
    uint64_t a_fft[POLYMUL_MAX_INPUT_U64*2] __attribute__ ((aligned (32)));
    uint64_t b_fft[POLYMUL_MAX_INPUT_U64*2] __attribute__ ((aligned (32)));
    uint64_t c0[POLYMUL_MAX_INPUT_U64*2] __attribute__ ((aligned (32)));
    //uint8_t *c1 = (uint8_t*)a_fft; // reuse a_fft as c1 for temporary storage

    unsigned n_u64 = (n_bytes + 7)/8;
    unsigned fafft_bitlen = n_u64*16;  // batch 8, so fafft_bitlen = (n_u64*64/8) x2(pad) = n_u64*16
    unsigned gfm_btfy_len = fafft_bitlen>>6; // fafft_bitlen//64
    unsigned gfm_btfy_stage = log_floor(gfm_btfy_len);
    //uint64_t btfy_idx = 1ULL<<(32+gfm_btfy_stage);
    uint64_t si_a[18] = {0};
    for(unsigned i=0;i<gfm_btfy_stage;i++) { si_a[i] = fafft_enc_s_negative_i_beta[gfm_btfy_stage-i]; }

    memcpy( a_fft , _a_fft , n_u64*2*8 );
    memcpy( b_fft , _b_fft , n_u64*2*8 );

    //polyring_d8_mul_batch( c0, a_fft, b_fft, gfm_btfy_len , btfy_idx );
    PROF_STAGE(PROF_PTMUL,  polyring_d8_mul_batch( c0, a_fft, b_fft, gfm_btfy_len , si_a[0] )); // followup_fft_constants is defined in dencoder.h
    //ibtfy_gf264_x8( c0, gfm_btfy_stage , btfy_idx );
    PROF_STAGE(PROF_IBTFY,  ibtfy_gf264_x8( c0, gfm_btfy_stage , si_a ));
    PROF_STAGE(PROF_DECODE, decode_gf264_b8( c , c0 , gfm_btfy_len ));
    PROF_STAGE(PROF_IBC,    ibc_8( c , n_u64*2*8 ));
}



