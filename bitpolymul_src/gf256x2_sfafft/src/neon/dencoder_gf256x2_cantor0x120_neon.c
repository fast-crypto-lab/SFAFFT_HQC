#include "dencoder_gf256x2.h"
#include "arm_neon.h"

//
// Table-lookup (vqtbl1q_u8) implementation, in the style of dencoder.h.
//
// Original matrices (kept for reference; the 4-bit tables below are derived
// from them — see the generator at the bottom of this file):
//
// static const uint16_t _enc_mat[16] = {
//   0x1, 0x1f6, 0x84, 0x847c, 0xe, 0xef3, 0x79, 0x79de,
//   0x5a, 0x5a36, 0x91, 0x9186, 0x21, 0x211f, 0xaf, 0xaf65
// };
// static const uint16_t _dec_mat[16] = {
//   0x1, 0x1140, 0x5014, 0x4144, 0x5411, 0x1001, 0x515, 0x5010,
//   0x5043, 0x72c0, 0xe128, 0x939c, 0xf872, 0x2443, 0x1e6a, 0xb175
// };
//
// Encode: an element's 16 input bits are split into 4 nibbles (bit groups
// j=0..3, 4..7, 8..11, 12..15). For each nibble value v, table entry =
// XOR of _enc_mat[4g+b] over the set bits b of v. Each group g has one
// 16-entry table for the low output byte (gfv0) and one for the high
// output byte (gfv1):  enc_tbls[(g*2+0)*16 + v] / enc_tbls[(g*2+1)*16 + v].
//
// Decode: input nibble sources are s=0: gfv0&0xf, s=1: gfv0>>4,
// s=2: gfv1&0xf, s=3: gfv1>>4, mapping through _dec_mat[4s..4s+3],
// again with separate lo/hi output-byte tables.
//

static const uint8_t enc_gf256x2_4bit_tbls[4*2*16] = {
    0x00,0x01,0xac,0xad,0x2a,0x2b,0x86,0x87,0x08,0x09,0xa4,0xa5,0x22,0x23,0x8e,0x8f,
    0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01,0x2a,0x2a,0x2b,0x2b,0x2a,0x2a,0x2b,0x2b,
    0x00,0x02,0x43,0x41,0x54,0x56,0x17,0x15,0x10,0x12,0x53,0x51,0x44,0x46,0x07,0x05,
    0x00,0x00,0x02,0x02,0x00,0x00,0x02,0x02,0x54,0x54,0x56,0x56,0x54,0x54,0x56,0x56,
    0x00,0x06,0xc5,0xc3,0xfc,0xfa,0x39,0x3f,0x30,0x36,0xf5,0xf3,0xcc,0xca,0x09,0x0f,
    0x00,0x00,0x06,0x06,0x00,0x00,0x06,0x06,0xfc,0xfc,0xfa,0xfa,0xfc,0xfc,0xfa,0xfa,
    0x00,0x0c,0x91,0x9d,0xe3,0xef,0x72,0x7e,0x60,0x6c,0xf1,0xfd,0x83,0x8f,0x12,0x1e,
    0x00,0x00,0x0c,0x0c,0x00,0x00,0x0c,0x0c,0xe3,0xe3,0xef,0xef,0xe3,0xe3,0xef,0xef,
};

static const uint8_t dec_gf256x2_4bit_tbls[4*2*16] = {
    0x00,0x01,0x10,0x11,0x10,0x11,0x00,0x01,0x10,0x11,0x00,0x01,0x00,0x01,0x10,0x11,
    0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01,0x11,0x11,0x11,0x11,0x10,0x10,0x10,0x10,
    0x00,0x11,0x04,0x15,0x41,0x50,0x45,0x54,0x54,0x45,0x50,0x41,0x15,0x04,0x11,0x00,
    0x00,0x54,0x11,0x45,0x55,0x01,0x44,0x10,0x04,0x50,0x15,0x41,0x51,0x05,0x40,0x14,
    0x00,0x52,0x70,0x22,0x74,0x26,0x04,0x56,0x30,0x62,0x40,0x12,0x44,0x16,0x34,0x66,
    0x00,0x05,0x55,0x50,0x07,0x02,0x52,0x57,0x77,0x72,0x22,0x27,0x70,0x75,0x25,0x20,
    0x00,0x36,0x58,0x6e,0xd3,0xe5,0x8b,0xbd,0xec,0xda,0xb4,0x82,0x3f,0x09,0x67,0x51,
    0x00,0xa9,0x33,0x9a,0xfa,0x53,0xc9,0x60,0x5d,0xf4,0x6e,0xc7,0xa7,0x0e,0x94,0x3d,
};

/////////////////////////// encode helpers ///////////////////////////

static const uint8_t _gf256x2_bitsel[16] = {
    1, 2, 4, 8, 16, 32, 64, 128,
    1, 2, 4, 8, 16, 32, 64, 128,
};

// expand a 16-bit mask into 16 bytes of 0xff/0x00
static inline uint8x16_t _expand_bits_16(uint16_t x)
{
    uint8x16_t v = vcombine_u8(vdup_n_u8((uint8_t)x), vdup_n_u8((uint8_t)(x >> 8)));
    return vtstq_u8(v, vld1q_u8(_gf256x2_bitsel));
}

// build per-element nibble indices for 16 elements from 4 bit-planes:
// byte k = bit k of p0 | (bit k of p1)<<1 | (bit k of p2)<<2 | (bit k of p3)<<3
static inline uint8x16_t _nibble_idx_16(uint16_t p0, uint16_t p1, uint16_t p2, uint16_t p3)
{
    uint8x16_t idx;
    idx =               vandq_u8(_expand_bits_16(p0), vdupq_n_u8(1));
    idx = vorrq_u8(idx, vandq_u8(_expand_bits_16(p1), vdupq_n_u8(2)));
    idx = vorrq_u8(idx, vandq_u8(_expand_bits_16(p2), vdupq_n_u8(4)));
    idx = vorrq_u8(idx, vandq_u8(_expand_bits_16(p3), vdupq_n_u8(8)));
    return idx;
}

// accumulate the contribution of nibble group g (input bits 4g..4g+3)
// for a chunk of 16 batched elements
static inline void _enc_group_16(uint8x16_t *acc0, uint8x16_t *acc1, unsigned g,
                                 uint16_t p0, uint16_t p1, uint16_t p2, uint16_t p3)
{
    uint8x16_t idx  = _nibble_idx_16(p0, p1, p2, p3);
    uint8x16_t tbl0 = vld1q_u8(enc_gf256x2_4bit_tbls + (g*2+0)*16);
    uint8x16_t tbl1 = vld1q_u8(enc_gf256x2_4bit_tbls + (g*2+1)*16);
    *acc0 = veorq_u8(*acc0, vqtbl1q_u8(tbl0, idx));
    *acc1 = veorq_u8(*acc1, vqtbl1q_u8(tbl1, idx));
}

/////////////////////////// decode helpers ///////////////////////////

// 8x8 bit transpose of each 64-bit lane (bytes as rows):
// after this, byte j of each lane holds bit j of the 8 input bytes of that lane
static inline uint8x16_t _bit_transpose_8x8_x2(uint8x16_t r)
{
    uint64x2_t x = vreinterpretq_u64_u8(r);
    uint64x2_t t;
    t = vandq_u64(veorq_u64(x, vshrq_n_u64(x, 7)),  vdupq_n_u64(0x00AA00AA00AA00AAULL));
    x = veorq_u64(veorq_u64(x, t), vshlq_n_u64(t, 7));
    t = vandq_u64(veorq_u64(x, vshrq_n_u64(x, 14)), vdupq_n_u64(0x0000CCCC0000CCCCULL));
    x = veorq_u64(veorq_u64(x, t), vshlq_n_u64(t, 14));
    t = vandq_u64(veorq_u64(x, vshrq_n_u64(x, 28)), vdupq_n_u64(0x00000000F0F0F0F0ULL));
    x = veorq_u64(veorq_u64(x, t), vshlq_n_u64(t, 28));
    return vreinterpretq_u8_u64(x);
}

// r holds one byte per element (16 elements). returns 8 bit-planes:
// plane j (uint16 lane j) has bit k = bit j of r[k]
static inline uint16x8_t _bit_planes_16(uint8x16_t r)
{
    uint8x16_t t = _bit_transpose_8x8_x2(r);
    // plane j = t[j] (elements 0-7) | t[8+j]<<8 (elements 8-15)
    uint8x8x2_t z = vzip_u8(vget_low_u8(t), vget_high_u8(t));
    return vreinterpretq_u16_u8(vcombine_u8(z.val[0], z.val[1]));
}

// table-lookup linear map for 16 elements:
// res[k] = XOR over set bits j of element k of _dec_mat[j]; rlo/rhi = low/high bytes
static inline void _dec_map_16(uint8x16_t v0, uint8x16_t v1, uint8x16_t *rlo, uint8x16_t *rhi)
{
    const uint8_t *T = dec_gf256x2_4bit_tbls;
    uint8x16_t m_0xf = vdupq_n_u8(0x0f);
    uint8x16_t n0 = vandq_u8(v0, m_0xf);
    uint8x16_t n1 = vshrq_n_u8(v0, 4);
    uint8x16_t n2 = vandq_u8(v1, m_0xf);
    uint8x16_t n3 = vshrq_n_u8(v1, 4);
    *rlo = veorq_u8(veorq_u8(vqtbl1q_u8(vld1q_u8(T + 0*16), n0),
                             vqtbl1q_u8(vld1q_u8(T + 2*16), n1)),
                    veorq_u8(vqtbl1q_u8(vld1q_u8(T + 4*16), n2),
                             vqtbl1q_u8(vld1q_u8(T + 6*16), n3)));
    *rhi = veorq_u8(veorq_u8(vqtbl1q_u8(vld1q_u8(T + 1*16), n0),
                             vqtbl1q_u8(vld1q_u8(T + 3*16), n1)),
                    veorq_u8(vqtbl1q_u8(vld1q_u8(T + 5*16), n2),
                             vqtbl1q_u8(vld1q_u8(T + 7*16), n3)));
}

// decode one chunk of 16 elements into 16 uint16 bit-plane pieces
static inline void _dec_chunk_16(uint16_t planes[16], const uint8_t *gfv0, const uint8_t *gfv1)
{
    uint8x16_t rlo, rhi;
    _dec_map_16(vld1q_u8(gfv0), vld1q_u8(gfv1), &rlo, &rhi);
    vst1q_u16(planes,     _bit_planes_16(rlo));  // planes 0..7
    vst1q_u16(planes + 8, _bit_planes_16(rhi));  // planes 8..15
}

/////////////////////////// public functions ///////////////////////////

/// @brief (16-batched) encode bit-vector input of size (16*n*src_bits) bits into 16*n gf256x2 elements
void encode_gf256x2_b16( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint16_t * bitvec , unsigned src_bits )
{
    unsigned full = src_bits >> 2;
    unsigned rem  = src_bits & 3;
    for (unsigned i = 0; i < n; i++) {
        uint8x16_t a0 = vdupq_n_u8(0), a1 = vdupq_n_u8(0);
        for (unsigned g = 0; g < full; g++) {
            _enc_group_16(&a0, &a1, g,
                          bitvec[n*(4*g+0)], bitvec[n*(4*g+1)],
                          bitvec[n*(4*g+2)], bitvec[n*(4*g+3)]);
        }
        if (rem) {
            uint16_t p[4] = {0, 0, 0, 0};
            for (unsigned b = 0; b < rem; b++) p[b] = bitvec[n*(4*full+b)];
            _enc_group_16(&a0, &a1, full, p[0], p[1], p[2], p[3]);
        }
        vst1q_u8(gfv0, a0);
        vst1q_u8(gfv1, a1);
        gfv0 += 16;
        gfv1 += 16;
        bitvec += 1;
    }
}

/// @brief reverse operation of encode_gf256x2_b16()
void decode_gf256x2_b16( uint16_t * bitvec  , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint16_t planes[16];
    for (unsigned i = 0; i < n; i++) {
        _dec_chunk_16(planes, gfv0, gfv1);
        for (int j = 0; j < 16; j++) bitvec[n*j] = planes[j];
        gfv0 += 16;
        gfv1 += 16;
        bitvec += 1;
    }
}

/// @brief (32-batched) encode bit-vector input of size (32*n*src_bits) bits into 32*n gf256x2 elements
void encode_gf256x2_b32( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint32_t * bitvec , unsigned src_bits )
{
    unsigned full = src_bits >> 2;
    unsigned rem  = src_bits & 3;
    for (unsigned i = 0; i < n; i++) {
        uint8x16_t a0_0 = vdupq_n_u8(0), a1_0 = vdupq_n_u8(0);   // elements  0..15
        uint8x16_t a0_1 = vdupq_n_u8(0), a1_1 = vdupq_n_u8(0);   // elements 16..31
        for (unsigned g = 0; g < full; g++) {
            uint32_t p0 = bitvec[n*(4*g+0)];
            uint32_t p1 = bitvec[n*(4*g+1)];
            uint32_t p2 = bitvec[n*(4*g+2)];
            uint32_t p3 = bitvec[n*(4*g+3)];
            _enc_group_16(&a0_0, &a1_0, g, (uint16_t)p0, (uint16_t)p1, (uint16_t)p2, (uint16_t)p3);
            _enc_group_16(&a0_1, &a1_1, g, (uint16_t)(p0>>16), (uint16_t)(p1>>16), (uint16_t)(p2>>16), (uint16_t)(p3>>16));
        }
        if (rem) {
            uint32_t p[4] = {0, 0, 0, 0};
            for (unsigned b = 0; b < rem; b++) p[b] = bitvec[n*(4*full+b)];
            _enc_group_16(&a0_0, &a1_0, full, (uint16_t)p[0], (uint16_t)p[1], (uint16_t)p[2], (uint16_t)p[3]);
            _enc_group_16(&a0_1, &a1_1, full, (uint16_t)(p[0]>>16), (uint16_t)(p[1]>>16), (uint16_t)(p[2]>>16), (uint16_t)(p[3]>>16));
        }
        vst1q_u8(gfv0,      a0_0);
        vst1q_u8(gfv0 + 16, a0_1);
        vst1q_u8(gfv1,      a1_0);
        vst1q_u8(gfv1 + 16, a1_1);
        gfv0 += 32;
        gfv1 += 32;
        bitvec += 1;
    }
}

/// @brief reverse operation of encode_gf256x2_b32()
void decode_gf256x2_b32( uint32_t * bitvec  , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint16_t p0[16], p1[16];
    for (unsigned i = 0; i < n; i++) {
        _dec_chunk_16(p0, gfv0,      gfv1);       // elements  0..15
        _dec_chunk_16(p1, gfv0 + 16, gfv1 + 16);  // elements 16..31
        for (int j = 0; j < 16; j++)
            bitvec[n*j] = (uint32_t)p0[j] | ((uint32_t)p1[j] << 16);
        gfv0 += 32;
        gfv1 += 32;
        bitvec += 1;
    }
}

/// @brief (64-batched) encode bit-vector input of size (64*n*src_bits) bits into 2x 32*n gf256x2 elements
void encode_gf256x2_b64( uint8_t * gfv0, uint8_t * gfv1, unsigned n, const uint64_t * bitvec , unsigned src_bits )
{
    unsigned full = src_bits >> 2;
    unsigned rem  = src_bits & 3;
    for (unsigned i = 0; i < n; i++) {
        uint8x16_t a0[4], a1[4];
        for (int c = 0; c < 4; c++) { a0[c] = vdupq_n_u8(0); a1[c] = vdupq_n_u8(0); }
        for (unsigned g = 0; g < full; g++) {
            uint64_t p0 = bitvec[n*(4*g+0)];
            uint64_t p1 = bitvec[n*(4*g+1)];
            uint64_t p2 = bitvec[n*(4*g+2)];
            uint64_t p3 = bitvec[n*(4*g+3)];
            for (int c = 0; c < 4; c++) {
                _enc_group_16(&a0[c], &a1[c], g,
                              (uint16_t)(p0 >> (16*c)), (uint16_t)(p1 >> (16*c)),
                              (uint16_t)(p2 >> (16*c)), (uint16_t)(p3 >> (16*c)));
            }
        }
        if (rem) {
            uint64_t p[4] = {0, 0, 0, 0};
            for (unsigned b = 0; b < rem; b++) p[b] = bitvec[n*(4*full+b)];
            for (int c = 0; c < 4; c++) {
                _enc_group_16(&a0[c], &a1[c], full,
                              (uint16_t)(p[0] >> (16*c)), (uint16_t)(p[1] >> (16*c)),
                              (uint16_t)(p[2] >> (16*c)), (uint16_t)(p[3] >> (16*c)));
            }
        }
        for (int c = 0; c < 4; c++) {
            vst1q_u8(gfv0 + 16*c, a0[c]);
            vst1q_u8(gfv1 + 16*c, a1[c]);
        }
        gfv0 += 64;
        gfv1 += 64;
        bitvec += 1;
    }
}

/// @brief reverse operation of encode_gf256x2_b64()
void decode_gf256x2_b64( uint64_t * bitvec , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint16_t p[4][16];
    for (unsigned i = 0; i < n; i++) {
        for (int c = 0; c < 4; c++)
            _dec_chunk_16(p[c], gfv0 + 16*c, gfv1 + 16*c);
        for (int j = 0; j < 16; j++)
            bitvec[n*j] =  (uint64_t)p[0][j]
                        | ((uint64_t)p[1][j] << 16)
                        | ((uint64_t)p[2][j] << 32)
                        | ((uint64_t)p[3][j] << 48);
        gfv0 += 64;
        gfv1 += 64;
        bitvec += 1;
    }
}

/*
Table generator (run once; output pasted above):

    static void build(const uint16_t *mat, uint8_t *tbls)   // tbls[4*2*16]
    {
        for (int g = 0; g < 4; g++)
        for (int v = 0; v < 16; v++) {
            uint16_t acc = 0;
            for (int b = 0; b < 4; b++)
                if (v & (1 << b)) acc ^= mat[4*g + b];
            tbls[(g*2+0)*16 + v] = (uint8_t)acc;
            tbls[(g*2+1)*16 + v] = (uint8_t)(acc >> 8);
        }
    }
    // build(_enc_mat, enc_gf256x2_4bit_tbls); build(_dec_mat, dec_gf256x2_4bit_tbls);
*/