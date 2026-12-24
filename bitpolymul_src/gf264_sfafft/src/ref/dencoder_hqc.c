
#include "dencoder_hqc.h"

static uint64_t _enc_mat[64] = {
0x1, 0x229d4c1d527504b, 0x5354ba08ae903015, 0xe75c6459d78dba8d,
0xbc7651be1a3c37df, 0x186e3048b5e00ff0, 0x5cc353874e345f7c, 0x4b8a6ca663eeee94,
0xd439233b434d6cc, 0xfaa89e899499037e, 0xe6d5725a1819b032, 0xb73605ad89035b4f,
0xb70097364201dad1, 0x1c7580e7295ba823, 0xa68e816f81e4c663, 0xf25b5af67d2140b3,
0x4f3927523e4cf1eb, 0xa0c38b1c5508b306, 0xfc048c480597d384, 0xf911e5bbaa0087cd,
0xb14a02cfdde2118e, 0xb4504ad1e197bf16, 0xaa91b67df8ae1e59, 0xbf87043ca6c4c7d5,
0xe2f3209f9e18cbff, 0x1e80a4813e5b0118, 0xe23065cad785041b, 0x45c28622b70d4a4e,
0xb9acaa3e372f9c17, 0xe56713649646243f, 0xe0b33bebc1c96f98, 0xa65973599317304,
0xfd6a46d9068b0ed9, 0x5cfdbbfaa6b65798, 0xbd2ccc9f759b2b24, 0x3da8614f6845765,
0xf00302bb3b9a1fbf, 0xa508f339a7e24182, 0x4fc378529932753, 0x41c6abe25d47fc05,
0x45f1c243790af2c7, 0xad4b3d92bf4a6860, 0xc7e2edd3222c0a8, 0xe04844e2617da3e5,
0xe02e1d30b55687d7, 0x501f4ce8a51cc21d, 0xe74fedf3cab2c1df, 0xbe4347b73c43800e,
0x486e8560e3964f19, 0xf5b5c0c519aa1730, 0xc68b3b35319679e, 0x5f24e3e98a94cb1,
0xf6bc38197f0f39d4, 0xbd444a1446fe8ca8, 0x538653eaf7ee7d6a, 0x73f5d31790b64f68,
0xa082c4ab2ba3ed5d, 0x5c2ba26cf5737bc4, 0xa72dc4823d6db1c9, 0xc0e05473be34cc0d,
0x5f40439424bed9d0, 0xe0a1e24bcf295a67, 0xe048e445e86e4e34, 0x9df02b9dc14ff64b,
};

static uint64_t _dec_mat[64] = {
0x1, 0xec37ad9d7fa5ce67, 0x9d5af26f9f220cfc, 0x5257950fe0cc0cf2,
0x8b420af3f55c7ce0, 0x21ff97e9c23d4d1, 0x1ac9e744ba3bc688, 0xa8208b87b1cf2c17,
0xc6fe58224e27a078, 0xa5f373f9483fe16e, 0x607e8908213a2cea, 0x8d580a781561d4b9,
0xaa4636bbae6a8292, 0x456c1e04e1b58cbc, 0xdf478c09e98b747b, 0xe96772ebd2768f6c,
0x2531e8bc7abdc670, 0x317f84a092e4938, 0x405564b752510ffd, 0xad5504bd23be91db,
0x69fb149adcc717ae, 0x6469ea650e27c635, 0xf09ea439ec67b69b, 0xc801ba2a72edb3d1,
0xc2b12da6deab3616, 0xda2079cd1f9ec3de, 0x4602d90262a744b3, 0xa5e711f91e457667,
0xfe39f2679043422d, 0xb789c7bd9a9e8be4, 0xa1c9329d8e3d94a5, 0x4150f839b9c0cc97,
0x4776218fd6cb8b44, 0xba120d206067fd87, 0xcc494d7412d147a, 0xc3cf3fc1ecba219d,
0x14457e82280e85d4, 0x2321b701e42a9f7a, 0xf69f53b3f3f968f0, 0xa2c2d3376cd0fc60,
0xdd71105889b937ee, 0x81a9bae986b67961, 0x5016e1181c00c52e, 0x8f98ffca69a3fec,
0x141b9bfeb7df061d, 0x4c81d9b60c4224a6, 0xb7875b1653babbd7, 0x74269076fbdf88fb,
0x740b0769fe124038, 0xb2bc6ef89a1e0289, 0xd79e21ab396cfcdf, 0x4fcba72d7e19bfca,
0x257a2c92d3ae60af, 0x58d97a479d887cbb, 0x4625578d6fba9bec, 0x29e9157c6e44ba4d,
0xfa470edd867ec613, 0xbe3ffda9013fb04f, 0x5bbe44352a95c108, 0x2dd5971bcee085b7,
0x113086418a1307e5, 0xb89e01ad4a74c2dc, 0x107e074acf57d744, 0x889754fc02addf5e,
};



static inline
void collect_inputbits_x8( uint8_t* dest , const uint8_t * src , unsigned src_bits , unsigned offset )
{
    for(unsigned j=0;j<src_bits;j++){
        dest[j] = src[j*offset];
    }
}

static inline
void linear_map_x8( uint64_t * rrx8 , const uint8_t * inbits , unsigned src_bits , const uint64_t * mat )
{
    uint64_t rr[8] = {0};
    for(unsigned j=0;j<src_bits;j++){
        uint8_t v = inbits[j];
        for(int k=0;k<8;k++) rr[k] ^= (-((v>>k)&1))&mat[j];
    }
    for(int k=0;k<8;k++) {
        rrx8[k] = rr[k];
    }
}


// sizeof output = n_u64 x 64 bits  // assert(n_u64>=8)
void encode_64_hqc( uint64_t * rfx , unsigned n_u64, const uint8_t * fx , unsigned src_bits )
{
    unsigned batch = n_u64/8;  // process 8 elements at a time
    for(unsigned i=0;i<batch;i++){ // process 8 elements at a time
        uint8_t inbits[64];
        collect_inputbits_x8( inbits , ((const uint8_t *)fx)+i , src_bits , batch );

        linear_map_x8( rfx+i*8 , inbits , src_bits , _enc_mat );
    }
}

#define SWAPMOVE(R1,R2,TMP,MASK,N_BITS) do { \
  TMP = (R2^(R1>>(N_BITS)))&(MASK); \
  R2 = R2^TMP; \
  R1 = R1^(TMP<<(N_BITS)); \
} while(0)

static void transpose_8x8( uint8_t * mat0 )
{
    uint8_t tmp;
    SWAPMOVE(mat0[0],mat0[4],tmp,0x0f,4);
    SWAPMOVE(mat0[1],mat0[5],tmp,0x0f,4);
    SWAPMOVE(mat0[2],mat0[6],tmp,0x0f,4);
    SWAPMOVE(mat0[3],mat0[7],tmp,0x0f,4);

    SWAPMOVE(mat0[0],mat0[2],tmp,0x33,2);
    SWAPMOVE(mat0[1],mat0[3],tmp,0x33,2);
    SWAPMOVE(mat0[4],mat0[6],tmp,0x33,2);
    SWAPMOVE(mat0[5],mat0[7],tmp,0x33,2);

    SWAPMOVE(mat0[0],mat0[1],tmp,0x55,1);
    SWAPMOVE(mat0[2],mat0[3],tmp,0x55,1);
    SWAPMOVE(mat0[4],mat0[5],tmp,0x55,1);
    SWAPMOVE(mat0[6],mat0[7],tmp,0x55,1);
}


// sizeof output = sizeof input // assert(n_u64>=8)
void decode_64_hqc( uint8_t * rfx , const uint64_t * fx , unsigned n_u64 )
{
    unsigned step = n_u64/8;
    for(unsigned i=0;i<step;i++){  // processing 8 elements for one iteration
        const uint64_t * inp = fx+i*8;
        uint64_t rr[8] = {0};
        for(int j=0;j<64;j++) {
            for(int k=0;k<8;k++) { rr[k] ^= (-((inp[k]>>j)&1))&_dec_mat[j]; }  // linear map for 8 elements
        }

        // output
        uint8_t * ptr = ((uint8_t *)rfx)+i;
        for(int k=0;k<8;k++) {
            uint8_t mat0[8];
            uint8_t * p8 = ((uint8_t*)&rr[0])+k;  // processing k-th byte of 64-bit elements
            for(int j=0;j<8;j++) { mat0[j] = p8[j*8]; }
            transpose_8x8(mat0);
            for(int j=0;j<8;j++){
                ptr[(k * 8 + j) * step] = mat0[j];
            }
        }
    }
}





/// @brief (8-batched) encode bit-vector input of size (8*n*src_bits) bits into 8*n gf264 elements
/// @param gfv0 [out] 8xbatch of gf264 vector (of length n)
/// @param n [in] number of (8x) input (partial) gf264 elements
/// @param bitvec [in] input of a bit vector of 8x n*src_bits bits.
/// @param src_bits [in] number of meaningful bits of gf264 elements, optimizing for src_bits=32.
void encode_gf264_b8_hqc( uint64_t * gfv0 , unsigned n, const uint8_t * bitvec , unsigned src_bits )
{
    for(unsigned i=0;i<n;i++){
        uint8_t inbits[64];
        for(unsigned j=0;j<src_bits;j++){ inbits[j] = bitvec[j*n + i]; }
        linear_map_x8( gfv0+i*8 , inbits , src_bits , _enc_mat );
    }
}

/// @brief reverse operation of encode_gf264_b8_hqc()
/// @param bitvec [out] output of a bit vector of size n*8*8 bytes  (n*8 gf264 elements)
/// @param gfv0 [in] 8xbatch of gf264 vector (of length n)
/// @param n [in] number of (8x) input gf264 elements.
void decode_gf264_b8_hqc( uint8_t * bitvec  , const uint64_t * gfv0 , unsigned n )
{
    for(unsigned i=0;i<n;i++){  // processing 8 elements for one iteration
        const uint64_t * inp = gfv0+i*8;
        uint64_t rr[8] = {0};
        for(int j=0;j<64;j++) {
            for(int k=0;k<8;k++) { rr[k] ^= (-((inp[k]>>j)&1))&_dec_mat[j]; }  // linear map for 8 elements
        }

        // output
        uint8_t * ptr = bitvec+i;
        for(int k=0;k<8;k++) {
            uint8_t mat0[8];
            uint8_t * p8 = ((uint8_t*)&rr[0])+k;  // processing k-th byte of 64-bit elements
            for(int j=0;j<8;j++) { mat0[j] = p8[j*8]; }
            transpose_8x8(mat0);
            for(int j=0;j<8;j++){
                ptr[(k * 8 + j) * n] = mat0[j];
            }
        }
    }
}
