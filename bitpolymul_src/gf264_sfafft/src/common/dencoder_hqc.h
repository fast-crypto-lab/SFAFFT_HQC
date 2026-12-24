
#ifndef _DENCODE_HQC_H_
#define _DENCODE_HQC_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif


/// Field:  GF(2)[X] / ( X^64 + X^4 + X^3 + X + 1 )

//const uint64_t beta = 0x229d4c1d527504b;

static const uint64_t fafft_hqc_enc_constants[6] __attribute__((aligned(32))) = {
0x229d4c1d527504b, 0x5354ba08ae903015, 0xbc7651be1a3c37df, 0xd439233b434d6cc, 0x4f3927523e4cf1eb, 0xfd6a46d9068b0ed9,
};

static const uint64_t fafft_hqc_enc_s_negative_i_beta[12] __attribute__((aligned(32))) = {
0x229d4c1d527504b, 0xa8be60cd0d25232e, 0x576cafabf664c896, 0x35b124ce94c2be2, 0x79b9ae831f73436,
0xb43bfa0c345e234c, 0x41616747b89dd390, 0x483f372aeeb50ac,
0xb3f7a0f202f907ce, 0xf1efbae7b2161a08, 0xf39f72a13168a646, 0x6cfd72cfa702d10e,
};

/// @brief encode: fast truncated addFFT for stages of encoded_hqc_fft_constants[]
/// 
/// @param[out] rfx          output buffer for encoded data (must have space for at least n_u64 64-bit elements)
/// @param[in]  n_u64        number of 64-bit elements in the output buffer (must be >= 8)
/// @param[in]  fx           input buffer for source data (must have space for at least (n_u64)*src_bits bits)
/// @param[in]  src_bits     number of bits in each source element (must be <= 64)
/// 
/// @warning caller must assert n_u64 >= 8
void encode_64_hqc( uint64_t * rfx , unsigned n_u64, const uint8_t * fx , unsigned src_bits );

/// @brief decode: fast inverse truncated addFFT for stages of encoded_hqc_fft_constants[]
/// 
/// @param[out] rfx          output buffer for decoded data (must have space for at least n_u64 64-bit elements)
/// @param[in]  fx           input buffer for source data (must have space for at least (n_u64)*64 bits)
/// @param[in]  n_u64        number of 64-bit elements in the input/output buffer (must be >= 8)
/// 
/// @warning caller must assert n_u64 >= 8
void decode_64_hqc( uint8_t * rfx , const uint64_t * fx , unsigned n_u64 );


/// @brief (8-batched) encode bit-vector input of size (8*n*src_bits) bits into 8*n gf264 elements
/// @param gfv0 [out] 8xbatch of gf264 vector (of length n)
/// @param n [in] number of (8x) input (partial) gf264 elements
/// @param bitvec [in] input of a bit vector of 8x n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf264 elements, optimizing for src_bits=32.
void encode_gf264_b8_hqc( uint64_t * gfv0 , unsigned n, const uint8_t * bitvec , unsigned src_bits );

/// @brief reverse operation of encode_gf264_b8_hqc()
/// @param bitvec [out] output of a bit vector of size n*8*8 bytes  (n*8 gf264 elements)
/// @param gfv0 [in] 8xbatch of gf264 vector (of length n)
/// @param n [in] number of (8x) input gf264 elements.
void decode_gf264_b8_hqc( uint8_t * bitvec  , const uint64_t * gfv0 , unsigned n );




#ifdef  __cplusplus
}
#endif


#endif
