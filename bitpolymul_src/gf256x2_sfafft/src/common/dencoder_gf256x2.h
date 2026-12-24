
#ifndef _DENCODE_GF256X2_H_
#define _DENCODE_GF256X2_H_


#include <stdint.h>

// static const uint16_t _cidx_to_gf256x2[16] __attribute__((aligned(32))) = {
//   0x1, 0xbc, 0x5c, 0xc, 0xae, 0x5a, 0xe, 0x84,
//   0x1f6, 0xbc5c, 0x5c18, 0xc7e, 0xae46, 0x5a68, 0xe02, 0x8456,
// };


//
// fafft beta: 0x1ac = 0x1f6 ^ 0x5a
// beta cidx : 0x120
//

static const uint16_t fafft_enc_constants[4] __attribute__((aligned(32))) = { 0x1ac, 0x2a, 0x2, 0x6 };

// cidx: (0x120), (0x120<<1), ... , (0x120<<7)        // s_{-i}(beta) = beta_cidx << i
static const uint16_t fafft_enc_s_negative_i_beta[8] __attribute__((aligned(32))) = {
0x1ac, 0xbc52, 0x5c9c, 0xd88, 0x121a, 0x670, 0x27c, 0x2a10,
};


#ifdef  __cplusplus
extern  "C" {
#endif

/// @brief (16-batched) encode bit-vector input of size (16*n*src_bits) bits into 16*n gf256x2 elements
/// @param gfv0 [out] 16xbatch of gf256x2 vector (of length n)
/// @param gfv1 [out] 16xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (16x) input (partial) gf256x2 elements
/// @param bitvec [in] input of a bit vector of 16x size n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf256x2 elements, optimizing for src_bits=8.
void encode_gf256x2_b16( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint16_t * bitvec , unsigned src_bits );

/// @brief reverse operation of encode_gf256x2_b16()
/// @param bitvec [out] output of a bit vector of size n*16*16 bits  (n*16 gf256x2 elements)
/// @param gfv0 [in] 16xbatch of gf256x2 vector (of length n)
/// @param gfv1 [in] 16xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (16x) input gf256x2 elements.
void decode_gf256x2_b16( uint16_t * bitvec  , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n );

///////////////

/// @brief (32-batched) encode bit-vector input of size (32*n*src_bits) bits into 32*n gf256x2 elements
/// @param gfv0 [out] 32xbatch of gf256x2 vector (of length n)
/// @param gfv1 [out] 32xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (32x) input (partial) gf256x2 elements
/// @param bitvec [in] input of a bit vector of 32x size n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf256x2 elements, optimizing for src_bits=8.
void encode_gf256x2_b32( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint32_t * bitvec , unsigned src_bits );

/// @brief reverse operation of encode_gf256x2_b32()
/// @param bitvec [out] output of a bit vector of size n*32*16 bits  (n*32 gf256x2 elements)
/// @param gfv0 [in] 32xbatch of gf256x2 vector (of length n)
/// @param gfv1 [in] 32xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (32x) input gf256x2 elements.
void decode_gf256x2_b32( uint32_t * bitvec  , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n );

///////////////

/// @brief (64-batched) encode bit-vector input of size (64*n*src_bits) bits into 2x 32*n gf256x2 elements
/// @param gfv0 [out] 32xbatch of gf256x2 vector (of length n)
/// @param gfv1 [out] 32xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (64x) input (partial) gf256x2 elements
/// @param bitvec [in] input of a bit vector of 64x size n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf256x2 elements, optimizing for src_bits=8.
void encode_gf256x2_b64( uint8_t * gfv0, uint8_t * gfv1, unsigned n, const uint64_t * bitvec , unsigned src_bits );

/// @brief reverse operation of encode_gf256x2_b64
/// @param bitvec [out] output of a bit vector of size n*64*16 bits  (n*64 gf256x2 elements)
/// @param gfv0 [in] 32xbatch of gf256x2 vector (of length n)
/// @param gfv1 [in] 32xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (64x) input gf256x2 elements.
void decode_gf256x2_b64( uint64_t * bitvec , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n );



#ifdef  __cplusplus
}
#endif


#endif

