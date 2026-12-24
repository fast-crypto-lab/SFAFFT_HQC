#include "dencoder_gf256x2.h"

static uint16_t _enc_mat[16] = {
0x1, 0x1ac, 0x2a, 0x2a08, 0x2, 0x243, 0x54, 0x5410, 0x6, 0x6c5, 0xfc, 0xfc30, 0xc, 0xc91, 0xe3, 0xe360
};

static uint16_t _dec_mat[16] = {
0x1, 0x10, 0x110, 0x1110, 0x5411, 0x1104, 0x5541, 0x454, 0x552, 0x5570, 0x774, 0x7730, 0xa936, 0x3358, 0xfad3, 0x5dec
};


// GFNI + AVX2 implementation of encode/decode_gf256x2_b16 / _b32 / _b64
//
// 三種 batch 寬度（16 / 32 / 64 lane）用的是「同一條」管線：
//   - 相同的 GFNI affine 常數（矩陣相同，與 batch 寬度無關）
//   - 相同的 collect / scatter 網路
// 原因：bit_transpose 之後 R_r[byte b] = elt(group gw, lane 8*c+r)，
// 而 p-order 區域索引 = gw*lanes + 8*c + r = 8*b + r （因為 lanes = 8 * bytes_per_group），
// 這個式子與 lane 寬度無關，所以 collect/scatter 完全共用。
//

#include <stdint.h>
#include <smmintrin.h>
#include <emmintrin.h>
#include <immintrin.h>

extern uint16_t _enc_mat[16];   // 與你既有檔案共用：
extern uint16_t _dec_mat[16];   // {0x1,0x1f6,...} / {0x1,0x1140,...}

/////////////////////////////////////////////////////////////////////////////
// 共用 GFNI affine 常數（矩陣相同 -> 三種寬度共用）
/////////////////////////////////////////////////////////////////////////////
#define _enc_0  _mm256_set1_epi64x(0x2134420ec0066002ULL)   // gfv0 = affine(src,_enc_0)
#define _enc_1  _mm256_set1_epi64x(0x0228800880088000ULL)   // gfv1 = affine(src,_enc_1)
#define _dec_00 _mm256_set1_epi64x(0x5100a0009e00c000ULL)   // gfv0 -> planes 0..7
#define _dec_10 _mm256_set1_epi64x(0x405194a07f9ee7c0ULL)   // gfv1 -> planes 0..7
#define _dec_01 _mm256_set1_epi64x(0x6c00d00078005000ULL)   // gfv0 -> planes 8..15
#define _dec_11 _mm256_set1_epi64x(0xbf6c8fd0ea78ca50ULL)   // gfv1 -> planes 8..15

/////////////////////////////////////////////////////////////////////////////
// 兩個轉置原語：與你 gf256t4 檔案逐字相同，若已有可刪除此處重複定義
/////////////////////////////////////////////////////////////////////////////
static inline void _byte_transpose_8x8_x4( __m256i * row )
{
    __m256i t0 = _mm256_blend_epi32( row[0] , _mm256_slli_epi64(row[4],32) , 0xaa );
    __m256i t4 = _mm256_blend_epi32( _mm256_srli_epi64(row[0],32) , row[4] , 0xaa );
    __m256i t1 = _mm256_blend_epi32( row[1] , _mm256_slli_epi64(row[5],32) , 0xaa );
    __m256i t5 = _mm256_blend_epi32( _mm256_srli_epi64(row[1],32) , row[5] , 0xaa );
    __m256i t2 = _mm256_blend_epi32( row[2] , _mm256_slli_epi64(row[6],32) , 0xaa );
    __m256i t6 = _mm256_blend_epi32( _mm256_srli_epi64(row[2],32) , row[6] , 0xaa );
    __m256i t3 = _mm256_blend_epi32( row[3] , _mm256_slli_epi64(row[7],32) , 0xaa );
    __m256i t7 = _mm256_blend_epi32( _mm256_srli_epi64(row[3],32) , row[7] , 0xaa );

    __m256i q0 = _mm256_blend_epi16( t0 , _mm256_slli_epi32(t2,16) , 0xaa );
    __m256i q2 = _mm256_blend_epi16( _mm256_srli_epi32(t0,16) , t2 , 0xaa );
    __m256i q1 = _mm256_blend_epi16( t1 , _mm256_slli_epi32(t3,16) , 0xaa );
    __m256i q3 = _mm256_blend_epi16( _mm256_srli_epi32(t1,16) , t3 , 0xaa );
    __m256i q4 = _mm256_blend_epi16( t4 , _mm256_slli_epi32(t6,16) , 0xaa );
    __m256i q6 = _mm256_blend_epi16( _mm256_srli_epi32(t4,16) , t6 , 0xaa );
    __m256i q5 = _mm256_blend_epi16( t5 , _mm256_slli_epi32(t7,16) , 0xaa );
    __m256i q7 = _mm256_blend_epi16( _mm256_srli_epi32(t5,16) , t7 , 0xaa );

    __m256i _00ff = _mm256_set1_epi16(0x00ff);
    row[0] = (q0&_00ff)|_mm256_slli_epi16(q1,8);
    row[1] = _mm256_andnot_si256( _00ff , q1 )|_mm256_srli_epi16(q0,8);
    row[2] = (q2&_00ff)|_mm256_slli_epi16(q3,8);
    row[3] = _mm256_andnot_si256( _00ff , q3 )|_mm256_srli_epi16(q2,8);
    row[4] = (q4&_00ff)|_mm256_slli_epi16(q5,8);
    row[5] = _mm256_andnot_si256( _00ff , q5 )|_mm256_srli_epi16(q4,8);
    row[6] = (q6&_00ff)|_mm256_slli_epi16(q7,8);
    row[7] = _mm256_andnot_si256( _00ff , q7 )|_mm256_srli_epi16(q6,8);
}

static inline void _bit_transpose_8x8_x32( __m256i * row )
{
    __m256i _0x0f = _mm256_set1_epi8(0xf);
    __m256i _0x33 = _mm256_set1_epi8(0x33);
    __m256i _0x55 = _mm256_set1_epi8(0x55);
    __m256i tmp;
    tmp=(_mm256_srli_epi16(row[0],4)^row[4])&_0x0f; row[0]^=_mm256_slli_epi16(tmp,4); row[4]^=tmp;
    tmp=(_mm256_srli_epi16(row[1],4)^row[5])&_0x0f; row[1]^=_mm256_slli_epi16(tmp,4); row[5]^=tmp;
    tmp=(_mm256_srli_epi16(row[2],4)^row[6])&_0x0f; row[2]^=_mm256_slli_epi16(tmp,4); row[6]^=tmp;
    tmp=(_mm256_srli_epi16(row[3],4)^row[7])&_0x0f; row[3]^=_mm256_slli_epi16(tmp,4); row[7]^=tmp;
    tmp=(_mm256_srli_epi16(row[0],2)^row[2])&_0x33; row[0]^=_mm256_slli_epi16(tmp,2); row[2]^=tmp;
    tmp=(_mm256_srli_epi16(row[1],2)^row[3])&_0x33; row[1]^=_mm256_slli_epi16(tmp,2); row[3]^=tmp;
    tmp=(_mm256_srli_epi16(row[4],2)^row[6])&_0x33; row[4]^=_mm256_slli_epi16(tmp,2); row[6]^=tmp;
    tmp=(_mm256_srli_epi16(row[5],2)^row[7])&_0x33; row[5]^=_mm256_slli_epi16(tmp,2); row[7]^=tmp;
    tmp=(_mm256_srli_epi16(row[0],1)^row[1])&_0x55; row[0]^=_mm256_slli_epi16(tmp,1); row[1]^=tmp;
    tmp=(_mm256_srli_epi16(row[2],1)^row[3])&_0x55; row[2]^=_mm256_slli_epi16(tmp,1); row[3]^=tmp;
    tmp=(_mm256_srli_epi16(row[4],1)^row[5])&_0x55; row[4]^=_mm256_slli_epi16(tmp,1); row[5]^=tmp;
    tmp=(_mm256_srli_epi16(row[6],1)^row[7])&_0x55; row[6]^=_mm256_slli_epi16(tmp,1); row[7]^=tmp;
}

/////////////////////////////////////////////////////////////////////////////
// 與 lane 寬度無關的 collect / scatter（處理 8 個 __m256i = 256 個元素）
//   collect:  8 個 bit-slice plane  -> 8 個 p-order byte-slice
//   scatter:  collect 的乾淨反向
/////////////////////////////////////////////////////////////////////////////
static inline void _gf256x2_collect( __m256i * S , const __m256i * planes )
{
    __m256i R[8];
    for(int j=0;j<8;j++) R[j] = planes[j];
    _bit_transpose_8x8_x32( R );
    _byte_transpose_8x8_x4( R );
    __m256i t0,t1,t2,t3,t4,t5,t6,t7;
    t0=_mm256_unpacklo_epi64(R[0],R[1]); t4=_mm256_unpackhi_epi64(R[0],R[1]);
    t1=_mm256_unpacklo_epi64(R[2],R[3]); t5=_mm256_unpackhi_epi64(R[2],R[3]);
    t2=_mm256_unpacklo_epi64(R[4],R[5]); t6=_mm256_unpackhi_epi64(R[4],R[5]);
    t3=_mm256_unpacklo_epi64(R[6],R[7]); t7=_mm256_unpackhi_epi64(R[6],R[7]);
    S[0]=_mm256_permute2x128_si256(t0,t1,0x20);
    S[1]=_mm256_permute2x128_si256(t2,t3,0x20);
    S[2]=_mm256_permute2x128_si256(t4,t5,0x20);
    S[3]=_mm256_permute2x128_si256(t6,t7,0x20);
    S[4]=_mm256_permute2x128_si256(t0,t1,0x31);
    S[5]=_mm256_permute2x128_si256(t2,t3,0x31);
    S[6]=_mm256_permute2x128_si256(t4,t5,0x31);
    S[7]=_mm256_permute2x128_si256(t6,t7,0x31);
}

static inline void _gf256x2_scatter( __m256i * planes , const __m256i * S )
{
    __m256i t0,t1,t2,t3,t4,t5,t6,t7;
    t0=_mm256_permute2x128_si256(S[0],S[4],0x20); t1=_mm256_permute2x128_si256(S[0],S[4],0x31);
    t2=_mm256_permute2x128_si256(S[1],S[5],0x20); t3=_mm256_permute2x128_si256(S[1],S[5],0x31);
    t4=_mm256_permute2x128_si256(S[2],S[6],0x20); t5=_mm256_permute2x128_si256(S[2],S[6],0x31);
    t6=_mm256_permute2x128_si256(S[3],S[7],0x20); t7=_mm256_permute2x128_si256(S[3],S[7],0x31);
    __m256i R[8];
    R[0]=_mm256_unpacklo_epi64(t0,t4); R[1]=_mm256_unpackhi_epi64(t0,t4);
    R[2]=_mm256_unpacklo_epi64(t1,t5); R[3]=_mm256_unpackhi_epi64(t1,t5);
    R[4]=_mm256_unpacklo_epi64(t2,t6); R[5]=_mm256_unpackhi_epi64(t2,t6);
    R[6]=_mm256_unpacklo_epi64(t3,t7); R[7]=_mm256_unpackhi_epi64(t3,t7);
    _byte_transpose_8x8_x4( R );
    _bit_transpose_8x8_x32( R );
    for(int j=0;j<8;j++) planes[j]=R[j];
}

/////////////////////////////////////////////////////////////////////////////
// 一個共用巨集：產生某寬度的 encode/decode（lane=batch 寬度, ut=bitvec 元素型別）
//   一個 window = 256 個元素 = G groups，G = 256/lane
/////////////////////////////////////////////////////////////////////////////
#define GF256X2_GFNI(lane, ut)                                                                    \
static void encode_gf256x2_b##lane##_gfni( uint8_t * gfv0 , uint8_t * gfv1 ,                       \
                                           unsigned n , const ut * bitvec )                        \
{                                                                                                 \
    const unsigned G = 256/lane;                                                                  \
    unsigned nw = n/G;                                                                            \
    for(unsigned w=0;w<nw;w++){                                                                   \
        unsigned g0base = w*G;                                                                    \
        __m256i planes[8], S[8];                                                                  \
        for(int j=0;j<8;j++)                                                                      \
            planes[j] = _mm256_loadu_si256( (const __m256i*)(bitvec + (size_t)n*j + g0base) );    \
        _gf256x2_collect( S , planes );                                                           \
        uint8_t * o0 = gfv0 + (size_t)g0base*lane;                                                \
        uint8_t * o1 = gfv1 + (size_t)g0base*lane;                                                \
        for(int m=0;m<8;m++){                                                                     \
            __m256i s = S[m];                                                                     \
            _mm256_storeu_si256( (__m256i*)(o0+m*32), _mm256_gf2p8affine_epi64_epi8(s,_enc_0,0) );\
            _mm256_storeu_si256( (__m256i*)(o1+m*32), _mm256_gf2p8affine_epi64_epi8(s,_enc_1,0) );\
        }                                                                                         \
    }                                                                                             \
}                                                                                                 \
static void decode_gf256x2_b##lane##_gfni( ut * bitvec ,                                           \
                                           const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )\
{                                                                                                 \
    const unsigned G = 256/lane;                                                                  \
    unsigned nw = n/G;                                                                            \
    for(unsigned w=0;w<nw;w++){                                                                   \
        unsigned g0base = w*G;                                                                    \
        const uint8_t * i0 = gfv0 + (size_t)g0base*lane;                                          \
        const uint8_t * i1 = gfv1 + (size_t)g0base*lane;                                          \
        __m256i out0[8], out1[8], pl[8];                                                          \
        for(int m=0;m<8;m++){                                                                     \
            __m256i d0 = _mm256_loadu_si256( (const __m256i*)(i0+m*32) );                         \
            __m256i d1 = _mm256_loadu_si256( (const __m256i*)(i1+m*32) );                         \
            out0[m] = _mm256_gf2p8affine_epi64_epi8(d0,_dec_00,0)                                 \
                    ^ _mm256_gf2p8affine_epi64_epi8(d1,_dec_10,0);                                \
            out1[m] = _mm256_gf2p8affine_epi64_epi8(d0,_dec_01,0)                                 \
                    ^ _mm256_gf2p8affine_epi64_epi8(d1,_dec_11,0);                                \
        }                                                                                         \
        _gf256x2_scatter( pl , out0 );                  /* planes 0..7  */                        \
        for(int j=0;j<8;j++) _mm256_storeu_si256( (__m256i*)(bitvec + (size_t)n*j + g0base), pl[j] );      \
        _gf256x2_scatter( pl , out1 );                  /* planes 8..15 */                        \
        for(int j=0;j<8;j++) _mm256_storeu_si256( (__m256i*)(bitvec + (size_t)n*(j+8) + g0base), pl[j] );  \
    }                                                                                             \
}

GF256X2_GFNI(16, uint16_t)
GF256X2_GFNI(32, uint32_t)
GF256X2_GFNI(64, uint64_t)

/////////////////////////////////////////////////////////////////////////////
// scalar fallback（即你提供的參考實作；省略 b16，與前一檔相同）
/////////////////////////////////////////////////////////////////////////////
static void encode_gf256x2_b16_ref( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n,
    const uint16_t * bitvec , unsigned src_bits )
{
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<16;j++) gfv0[j] = 0;
        for(int j=0;j<16;j++) gfv1[j] = 0;
        for(unsigned j=0;j<src_bits;j++) {
            uint16_t src_bit_j = bitvec[n*j];
            uint8_t dest_byte0 = _enc_mat[j];
            uint8_t dest_byte1 = _enc_mat[j] >> 8;
            for(int k=0;k<16;k++) {
                uint8_t bi = -((src_bit_j>>k)&1);
                gfv0[k] ^= (bi&dest_byte0);
                gfv1[k] ^= (bi&dest_byte1);
            }
        }
        gfv0 += 16; gfv1 += 16; bitvec += 1;
    }
}
 
static void decode_gf256x2_b16_ref( uint16_t * bitvec , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint16_t buffer[16];
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<16;j++) buffer[j] = 0;
        for(unsigned j=0;j<16;j++) {
            uint16_t src_bit = 0;
            if (j<8) for(int k=0;k<16;k++) { src_bit |= (((uint16_t)(gfv0[k]>>j)&1) << k); }
            else     for(int k=0;k<16;k++) { src_bit |= (((uint16_t)(gfv1[k]>>(j-8))&1) << k); }
            uint16_t dest_bits = _dec_mat[j];
            for(int k=0;k<16;k++) {
                uint16_t k_idx = 1<<k;
                if(dest_bits&k_idx) {
                    buffer[k] ^= src_bit;
                    dest_bits ^= k_idx;
                    if(0==dest_bits) break;
                }
            }
        }
        gfv0 += 16; gfv1 += 16;
        for(int j=0;j<16;j++) bitvec[n*j] = buffer[j];
        bitvec += 1;
    }
}
static void encode_gf256x2_b32_ref( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n,
    const uint32_t * bitvec , unsigned src_bits )
{
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<32;j++) gfv0[j]=0;
        for(int j=0;j<32;j++) gfv1[j]=0;
        for(unsigned j=0;j<src_bits;j++) {
            uint32_t s=bitvec[n*j]; uint8_t d0=_enc_mat[j], d1=_enc_mat[j]>>8;
            for(int k=0;k<32;k++){ uint8_t bi=-((s>>k)&1); gfv0[k]^=bi&d0; gfv1[k]^=bi&d1; }
        }
        gfv0+=32; gfv1+=32; bitvec+=1;
    }
}
static void decode_gf256x2_b32_ref( uint32_t * bitvec, const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint32_t buf[16];
    for(unsigned i=0;i<n;i++){
        for(int j=0;j<16;j++) buf[j]=0;
        for(unsigned j=0;j<16;j++){
            uint32_t sb=0;
            if(j<8) for(int k=0;k<32;k++) sb|=(((uint32_t)(gfv0[k]>>j)&1)<<k);
            else    for(int k=0;k<32;k++) sb|=(((uint32_t)(gfv1[k]>>(j-8))&1)<<k);
            uint16_t db=_dec_mat[j];
            for(int k=0;k<16;k++){ uint16_t ki=1<<k; if(db&ki){ buf[k]^=sb; db^=ki; if(!db) break; } }
        }
        gfv0+=32; gfv1+=32; for(int j=0;j<16;j++) bitvec[n*j]=buf[j]; bitvec+=1;
    }
}
static void encode_gf256x2_b64_ref( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n,
    const uint64_t * bitvec , unsigned src_bits )
{
    for(unsigned i=0;i<n;i++) {
        for(int j=0;j<64;j++) gfv0[j]=0;
        for(int j=0;j<64;j++) gfv1[j]=0;
        for(unsigned j=0;j<src_bits;j++) {
            uint64_t s=bitvec[n*j]; uint8_t d0=_enc_mat[j], d1=_enc_mat[j]>>8;
            for(int k=0;k<64;k++){ uint8_t bi=-((s>>k)&1); gfv0[k]^=bi&d0; gfv1[k]^=bi&d1; }
        }
        gfv0+=64; gfv1+=64; bitvec+=1;
    }
}
static void decode_gf256x2_b64_ref( uint64_t * bitvec, const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    uint64_t buf[16];
    for(unsigned i=0;i<n;i++){
        for(int j=0;j<16;j++) buf[j]=0;
        for(unsigned j=0;j<16;j++){
            uint64_t sb=0;
            if(j<8) for(int k=0;k<64;k++) sb|=(((uint64_t)(gfv0[k]>>j)&1)<<k);
            else    for(int k=0;k<64;k++) sb|=(((uint64_t)(gfv1[k]>>(j-8))&1)<<k);
            uint16_t db=_dec_mat[j];
            for(int k=0;k<16;k++){ uint16_t ki=1<<k; if(db&ki){ buf[k]^=sb; db^=ki; if(!db) break; } }
        }
        gfv0+=64; gfv1+=64; for(int j=0;j<16;j++) bitvec[n*j]=buf[j]; bitvec+=1;
    }
}

/* ===== 9-source-bit 版本:encode 讀 9 個 plane、decode 只輸出 9 個 plane =====
 * encode: out = affine(低 8 bit) XOR (bit8 · _enc_mat[8])
 * decode: 完整 16x16 反矩陣,但只寫回 plane 0..8(其餘 7 個 plane 對「合法
 *         的 encode 輸出」必為 0;若輸入是一般 16-bit 值如乘法結果,勿用此版)   */
#define GF256X2_GFNI9(lane, ut)                                                                    \
static void encode_gf256x2_b##lane##_gfni9( uint8_t * gfv0 , uint8_t * gfv1 ,                       \
                                            unsigned n , const ut * bitvec )                        \
{                                                                                                  \
    const unsigned G = 256/lane; unsigned nw = n/G;                                                \
    const __m256i zero = _mm256_setzero_si256();                                                   \
    const __m256i one8 = _mm256_set1_epi8(1);                                                       \
    const __m256i c0 = _mm256_set1_epi8( (char)(_enc_mat[8] & 0xff) );                             \
    const __m256i c1 = _mm256_set1_epi8( (char)(_enc_mat[8] >> 8)   );                             \
    for(unsigned w=0;w<nw;w++){                                                                     \
        unsigned g0base = w*G;                                                                      \
        __m256i planes[8], S[8], p8[8], M8[8];                                                      \
        for(int j=0;j<8;j++)                                                                        \
            planes[j] = _mm256_loadu_si256( (const __m256i*)(bitvec + (size_t)n*j + g0base) );      \
        _gf256x2_collect( S , planes );                                                             \
        p8[0] = _mm256_loadu_si256( (const __m256i*)(bitvec + (size_t)n*8 + g0base) );              \
        for(int j=1;j<8;j++) p8[j] = zero;                                                          \
        _gf256x2_collect( M8 , p8 );          /* 第9個plane -> element順序的0/0xff mask */          \
        uint8_t * o0 = gfv0 + (size_t)g0base*lane;                                                  \
        uint8_t * o1 = gfv1 + (size_t)g0base*lane;                                                  \
        for(int m=0;m<8;m++){                                                                       \
            __m256i s    = S[m];                                                                    \
            __m256i mask = _mm256_sub_epi8( zero , _mm256_and_si256(M8[m], one8) );                 \
            __m256i r0 = _mm256_gf2p8affine_epi64_epi8(s,_enc_0,0) ^ _mm256_and_si256(mask,c0);     \
            __m256i r1 = _mm256_gf2p8affine_epi64_epi8(s,_enc_1,0) ^ _mm256_and_si256(mask,c1);     \
            _mm256_storeu_si256( (__m256i*)(o0+m*32), r0 );                                         \
            _mm256_storeu_si256( (__m256i*)(o1+m*32), r1 );                                         \
        }                                                                                           \
    }                                                                                               \
}                                                                                                   \

GF256X2_GFNI9(16, uint16_t)
GF256X2_GFNI9(32, uint32_t)
GF256X2_GFNI9(64, uint64_t)

/////////////////////////////////////////////////////////////////////////////
// 對外介面：dispatcher
/////////////////////////////////////////////////////////////////////////////
void encode_gf256x2_b16( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint16_t * bitvec , unsigned src_bits )
{
    if( 0==(n&0xf) ){
        if( 8==src_bits ){ encode_gf256x2_b16_gfni ( gfv0,gfv1,n,bitvec ); return; }
        if( 9==src_bits ){ encode_gf256x2_b16_gfni9( gfv0,gfv1,n,bitvec ); return; }
    }
    encode_gf256x2_b16_ref( gfv0,gfv1,n,bitvec,src_bits );
}
void encode_gf256x2_b32( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint32_t * bitvec , unsigned src_bits )
{
    if( 0==(n&0x7) ){
        if( 8==src_bits ){ encode_gf256x2_b32_gfni ( gfv0,gfv1,n,bitvec ); return; }
        if( 9==src_bits ){ encode_gf256x2_b32_gfni9( gfv0,gfv1,n,bitvec ); return; }
    }
    encode_gf256x2_b32_ref( gfv0,gfv1,n,bitvec,src_bits );
}
void encode_gf256x2_b64( uint8_t * gfv0 , uint8_t * gfv1 , unsigned n, const uint64_t * bitvec , unsigned src_bits )
{
    if( 0==(n&0x3) ){
        if( 8==src_bits ){ encode_gf256x2_b64_gfni ( gfv0,gfv1,n,bitvec ); return; }
        if( 9==src_bits ){ encode_gf256x2_b64_gfni9( gfv0,gfv1,n,bitvec ); return; }
    }
    encode_gf256x2_b64_ref( gfv0,gfv1,n,bitvec,src_bits );
}
 
void decode_gf256x2_b16( uint16_t * bitvec , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    if ( 0==(n&0xf) ) {
        decode_gf256x2_b16_gfni( bitvec , gfv0 , gfv1 , n );
        return;
    }
    decode_gf256x2_b16_ref( bitvec , gfv0 , gfv1 , n );
}

void decode_gf256x2_b32( uint32_t * bitvec , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    if( 0==(n&0x7) ) { decode_gf256x2_b32_gfni(bitvec,gfv0,gfv1,n); return; }
    decode_gf256x2_b32_ref(bitvec,gfv0,gfv1,n);
}
void decode_gf256x2_b64( uint64_t * bitvec , const uint8_t * gfv0, const uint8_t * gfv1, unsigned n )
{
    if( 0==(n&0x3) ) { decode_gf256x2_b64_gfni(bitvec,gfv0,gfv1,n); return; }
    decode_gf256x2_b64_ref(bitvec,gfv0,gfv1,n);
}