
#ifndef _DENCODE_H_
#define _DENCODE_H_


#include <stdint.h>


#ifdef  __cplusplus
extern  "C" {
#endif

#define _DENCODER_MIN_N_GF264_  (8)

/// Field:  GF(2)[X] / ( X^64 + X^4 + X^3 + X + 1 )

//const uint64_t cantor_basis[64] __attribute__((aligned(32))) = {
// 0x1, 0x19C9369F278ADC02, 0xA181E7D66F5FF794, 0x5DB84357CE785D08, 0xB973D466F5C9D0CA, 0x521AC889831A075E, 0x33CE8BEDDC8A656, 0xB5846C4E07B91010,
// 0x4087B8CBB37A32EC, 0xD0D3888C0AE17C, 0xAFD5AC70237F2222, 0xE3F5AF99CC3AAAF8, 0x5A1DB3B16A0B58B8, 0x9947C54FE7EE248, 0xE8EAF0E0068F544, 0xA2A113500B4B4F5A,
// 0xE96F9805D6CE0BB0, 0x53496F8B5C9EDD4C, 0xAD325CB6F4AC2A9E, 0x4A8DCF8BD7EDE826, 0xA3E9C552B6434210, 0x5FA92AD9C9BC7ED0, 0xA389F910CD7734DE, 0xE916F3DFCA4609D8,
// 0xF89578714BD28F96, 0x564DDA59237A3352, 0xAD33BC6CC75AED38, 0x57A3104FCD0E5F34, 0xB0F502E4CD60039A, 0xEB42E79F91F49F8C, 0x54E5BF3774B3F850, 0xB66864E6EC14B4D2,
// 0xED57CE778F0D6244, 0x523AAF9D6148BA24, 0xA8FCBFAAC14940C6, 0xE503EACFCEF77780, 0xF3746C7B5183A372, 0xEC50D77D2F416218, 0xF9CDF54569FE87E6, 0xE576269915705E2C,
// 0xEE2A197148FA8C72, 0x49E31453575F365A, 0xB86698D88ADD0BC0, 0x4F35FB218E7F37C0, 0xA306FEEA8A242832, 0x5E5F06A9DAEAD6E6, 0xBE13089ECC784EA0, 0xFE1A10738739C892,
// 0xE2266CEB0C5BC774, 0xF490E6ED40D1DD1A, 0xF3F5F515077E92F0, 0x467C20312E7EB0F0, 0xB06CAA4295D350C2, 0x5C5916D98A583C16, 0xA04DE5B4C7A1CEAC, 0x41430183D6E85EC0,
// 0xB361D8DABE3B3632, 0x4357375D88B88B56, 0xB057DCC8A19FBC9C, 0xF26E1791BE4B37C2, 0xE9F744031BFE63E4, 0xE50803875E9AB776, 0x44EE098F4D56753E, 0x9DC338F8399031B4,
//};

// cidx: 2**32 , 2**31, 2**30, 2**29, 2**28, 2**27
static const uint64_t fafft_enc_constants[6] __attribute__((aligned(32))) = {
0xED57CE778F0D6244, 0xB66864E6EC14B4D2, 0x54E5BF3774B3F850, 0xEB42E79F91F49F8C, 0xB0F502E4CD60039A, 0x57A3104FCD0E5F34,
};

// cidx: 2**33, 2**34, 2**35, ...
static const uint64_t fafft_enc_s_negative_i_beta[18] __attribute__((aligned(32))) = {
0xED57CE778F0D6244, 0x523AAF9D6148BA24, 0xA8FCBFAAC14940C6, 0xE503EACFCEF77780, 0xF3746C7B5183A372, 0xEC50D77D2F416218, 0xF9CDF54569FE87E6, 0xE576269915705E2C,
0xEE2A197148FA8C72, 0x49E31453575F365A, 0xB86698D88ADD0BC0, 0x4F35FB218E7F37C0, 0xA306FEEA8A242832, 0x5E5F06A9DAEAD6E6, 0xBE13089ECC784EA0, 0xFE1A10738739C892,
0xE2266CEB0C5BC774, 0xF490E6ED40D1DD1A,
};

/// @brief encode: fast truncated addFFT for stages of encoded_fft_constants[]
/// 
/// @param[out] rfx          output buffer for encoded data (must have space for at least n_u64 64-bit elements)
/// @param[in]  n_u64        number of 64-bit elements in the output buffer (must be >= 8)
/// @param[in]  fx           input buffer for source data (must have space for at least (n_u64)*src_bits bits)
/// @param[in]  src_bits     number of bits in each source element (must be <= 64)
/// 
/// @warning caller must assert n_u64 >= 8
void encode_64( uint64_t * rfx , unsigned n_u64, const uint8_t * fx , unsigned src_bits );

/// @brief decode: fast inverse truncated addFFT for stages of encoded_fft_constants[]
/// 
/// @param[out] rfx          output buffer for decoded data (must have space for at least n_u64 64-bit elements)
/// @param[in]  fx           input buffer for source data (must have space for at least (n_u64)*64 bits)
/// @param[in]  n_u64        number of 64-bit elements in the input/output buffer (must be >= 8)
/// 
/// @warning caller must assert n_u64 >= 8
void decode_64( uint8_t * rfx , const uint64_t * fx , unsigned n_u64 );


/// @brief (8-batched) encode bit-vector input of size (8*n*src_bits) bits into 8*n gf264 elements
/// @param gfv0 [out] 8xbatch of gf264 vector (of length n)
/// @param n [in] number of (8x) input (partial) gf264 elements
/// @param bitvec [in] input of a bit vector of 8x n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf264 elements, optimizing for src_bits=32.
void encode_gf264_b8( uint64_t * gfv0 , unsigned n, const uint8_t * bitvec , unsigned src_bits );

/// @brief reverse operation of encode_gf264_b8()
/// @param bitvec [out] output of a bit vector of size n*8*8 bytes  (n*8 gf264 elements)
/// @param gfv0 [in] 8xbatch of gf264 vector (of length n)
/// @param n [in] number of (8x) input gf264 elements.
void decode_gf264_b8( uint8_t * bitvec  , const uint64_t * gfv0 , unsigned n );



#ifdef  __cplusplus
}
#endif


#endif
