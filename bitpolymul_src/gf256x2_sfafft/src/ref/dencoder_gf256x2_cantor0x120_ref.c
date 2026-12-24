#include "dencoder_gf256x2.h"

static uint16_t _enc_mat[16] = {
0x1, 0x1ac, 0x2a, 0x2a08, 0x2, 0x243, 0x54, 0x5410, 0x6, 0x6c5, 0xfc, 0xfc30, 0xc, 0xc91, 0xe3, 0xe360
};

static uint16_t _dec_mat[16] = {
0x1, 0x10, 0x110, 0x1110, 0x5411, 0x1104, 0x5541, 0x454, 0x552, 0x5570, 0x774, 0x7730, 0xa936, 0x3358, 0xfad3, 0x5dec
};



/// @brief (16-batched) encode bit-vector input of size (16*n*src_bits) bits into 16*n gf256x2 elements
/// @param gfv0 [out] 16xbatch of gf256x2 vector (of length n)
/// @param gfv1 [out] 16xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (16x) input (partial) gf256x2 elements
/// @param bitvec [in] input of a bit vector of 16x size n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf256x2 elements, optimizing for src_bits=8.
void encode_gf256x2_b16( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint16_t * bitvec , unsigned src_bits )
{
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<16;j++) gfv0[j] = 0;
        for(int j=0;j<16;j++) gfv1[j] = 0;
        for(unsigned j=0;j<src_bits;j++) {
            uint16_t src_bit_j = bitvec[n*j];
            uint8_t dest_byte0 = _enc_mat[j];
            uint8_t dest_byte1 = _enc_mat[j] >> 8;
            for(int k=0;k<16;k++) {
                uint8_t bi = -((src_bit_j>>k)&1); // couble be vunreliable for sca
                gfv0[k] ^= (bi&dest_byte0);
                gfv1[k] ^= (bi&dest_byte1);
            }
        }
        gfv0 += 16;
        gfv1 += 16;
        bitvec += 1;
    }
}

/// @brief reverse operation of encode_gf256x2_b16()
/// @param bitvec [out] output of a bit vector of size n*16*16 bits  (n*16 gf256x2 elements)
/// @param gfv0 [in] 16xbatch of gf256x2 vector (of length n)
/// @param gfv1 [in] 16xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (16x) input gf256x2 elements.
void decode_gf256x2_b16( uint16_t * bitvec  , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint16_t buffer[16];
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<16;j++) buffer[j] = 0;
        for(unsigned j=0;j<16;j++) {
            uint16_t src_bit = 0;
            if (j<8) for(int k=0;k<16;k++) { src_bit |= (((uint16_t)(gfv0[k]>>j)&1) << k); }
            else for(int k=0;k<16;k++) { src_bit |= (((uint16_t)(gfv1[k]>>(j-8))&1) << k); }
            uint16_t dest_bits = _dec_mat[j]; // dest_gf2t16
            for(int k=0;k<16;k++) {
                uint16_t k_idx = 1<<k;
                if(dest_bits&k_idx) {
                    buffer[k] ^= src_bit;
                    dest_bits ^= k_idx;
                    if(0==dest_bits) break;
                }
            }
        }
        gfv0 += 16;
        gfv1 += 16;
        for(int j=0;j<16;j++) bitvec[n*j] = buffer[j];
        bitvec += 1;
    }
}

///////////////

/// @brief (32-batched) encode bit-vector input of size (32*n*src_bits) bits into 32*n gf256x2 elements
/// @param gfv0 [out] 32xbatch of gf256x2 vector (of length n)
/// @param gfv1 [out] 32xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (32x) input (partial) gf256x2 elements
/// @param bitvec [in] input of a bit vector of 32x size n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf256x2 elements, optimizing for src_bits=8.
void encode_gf256x2_b32( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint32_t * bitvec , unsigned src_bits )
{
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<32;j++) gfv0[j] = 0;
        for(int j=0;j<32;j++) gfv1[j] = 0;
        for(unsigned j=0;j<src_bits;j++) {
            uint32_t src_bit_j = bitvec[n*j];
            uint8_t dest_byte0 = _enc_mat[j];
            uint8_t dest_byte1 = _enc_mat[j] >> 8;
            for(int k=0;k<32;k++) {
                uint8_t bi = -((src_bit_j>>k)&1); // couble be vunreliable for sca
                gfv0[k] ^= (bi&dest_byte0);
                gfv1[k] ^= (bi&dest_byte1);
            }
        }
        gfv0 += 32;
        gfv1 += 32;
        bitvec += 1;
    }
}

/// @brief reverse operation of encode_gf256x2_b32()
/// @param bitvec [out] output of a bit vector of size n*32*16 bits  (n*32 gf256x2 elements)
/// @param gfv0 [in] 32xbatch of gf256x2 vector (of length n)
/// @param gfv1 [in] 32xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (32x) input gf256x2 elements.
void decode_gf256x2_b32( uint32_t * bitvec  , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint32_t buffer[16];
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<16;j++) buffer[j] = 0;
        for(unsigned j=0;j<16;j++) {
            uint32_t src_bit = 0;
            if (j<8) for(int k=0;k<32;k++) { src_bit |= (((uint32_t)(gfv0[k]>>j)&1) << k); }
            else for(int k=0;k<32;k++) { src_bit |= (((uint32_t)(gfv1[k]>>(j-8))&1) << k); }
            uint16_t dest_bits = _dec_mat[j]; // dest_gf2t16
            for(int k=0;k<16;k++) {
                uint16_t k_idx = 1<<k;
                if(dest_bits&k_idx ) {
                    buffer[k] ^= src_bit;
                    dest_bits ^= k_idx;
                    if(0==dest_bits) break;
                }
            }
        }
        gfv0 += 32;
        gfv1 += 32;
        for(int j=0;j<16;j++) bitvec[n*j] = buffer[j];
        bitvec += 1;
    }
}


//////////////////////////////////////////////////////////


/// @brief (64-batched) encode bit-vector input of size (64*n*src_bits) bits into 2x 32*n gf256x2 elements
/// @param gfv0 [out] 64xbatch of gf256x2 vector (of length n)
/// @param gfv1 [out] 64xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (64x) input (partial) gf256x2 elements
/// @param bitvec [in] input of a bit vector of 64x size n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf256x2 elements, optimizing for src_bits=8.
void encode_gf256x2_b64( uint8_t * gfv0, uint8_t * gfv1, unsigned n, const uint64_t * bitvec , unsigned src_bits )
{
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<64;j++) gfv0[j] = 0;
        for(int j=0;j<64;j++) gfv1[j] = 0;
        for(unsigned j=0;j<src_bits;j++) {
            uint64_t src_bit_j = bitvec[n*j];
            uint8_t dest_byte0 = _enc_mat[j];
            uint8_t dest_byte1 = _enc_mat[j] >> 8;
            for(int k=0;k<64;k++) {
                uint8_t bi = -((src_bit_j>>k)&1); // couble be vunreliable for sca
                gfv0[k] ^= (bi&dest_byte0);
                gfv1[k] ^= (bi&dest_byte1);
            }
        }
        gfv0 += 64;
        gfv1 += 64;
        bitvec += 1;
    }
}


/// @brief reverse operation of encode_gf256x2_b64
/// @param bitvec [out] output of a bit vector of size n*64*16 bits  (n*64 gf256x2 elements)
/// @param gfv0 [in] 64xbatch of gf256x2 vector (of length n)
/// @param gfv1 [in] 64xbatch of gf256x2 vector (of length n)
/// @param n [in] number of (64x) input gf256x2 elements.
void decode_gf256x2_b64( uint64_t * bitvec , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint64_t buffer[16];
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<16;j++) buffer[j] = 0;
        for(unsigned j=0;j<16;j++) {
            uint64_t src_bit = 0;
            if (j<8) for(int k=0;k<64;k++) { src_bit |= (((uint64_t)(gfv0[k]>>j)&1) << k); }
            else for(int k=0;k<64;k++) { src_bit |= (((uint64_t)(gfv1[k]>>(j-8))&1) << k); }
            uint16_t dest_bits = _dec_mat[j]; // dest_gf2t16
            for(int k=0;k<16;k++) {
                uint16_t k_idx = 1<<k;
                if(dest_bits&k_idx ) {
                    buffer[k] ^= src_bit;
                    dest_bits ^= k_idx;
                    if(0==dest_bits) break;
                }
            }
        }
        gfv0 += 64;
        gfv1 += 64;
        for(int j=0;j<16;j++) bitvec[n*j] = buffer[j];
        bitvec += 1;
    }
}

