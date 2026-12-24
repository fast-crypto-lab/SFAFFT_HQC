#include "dencoder_gf2t16.h"
#include "parameters.h"

#if defined(_M4_ASM_)

void encode_gf2t16_hqc1_asm(uint32_t *gfv32, const uint32_t *bitvec);
void decode_gf2t16_hqc1_asm(uint32_t *bitvec, const uint32_t *gfv);

void encode_gf2t16_hqc1(uint32_t *gfv32, const uint32_t *bitvec)
{
    encode_gf2t16_hqc1_asm(gfv32, bitvec);
}

void decode_gf2t16_hqc1(uint32_t *bitvec, const uint32_t *gfv)
{
    decode_gf2t16_hqc1_asm(bitvec, gfv);
}

#else

/* encode: 16 output <- 9 input. 27 XOR sequence */
void encode_gf2t16_hqc1(uint32_t *gfv32, const uint32_t *bitvec)
{
    const unsigned n_2 = 64;
    for(unsigned i=0;i<n_2;i++){
        uint32_t x0=bitvec[n_2*0+i], x1=bitvec[n_2*1+i], x2=bitvec[n_2*2+i], x3=bitvec[n_2*3+i];
        uint32_t x4=bitvec[n_2*4+i], x5=bitvec[n_2*5+i], x6=bitvec[n_2*6+i], x7=bitvec[n_2*7+i];
        uint32_t x8=bitvec[n_2*8+i], x9=0, x10=0, x11=0;
        uint32_t x12=0, x13=0, x14=0, x15=0;
        uint32_t *o = gfv32;

        x12 ^= x7;
        x4 ^= x8;
        x15 ^= x7;
        x7 ^= x3;
        x12 ^= x6;
        x8 ^= x1;
        x0 ^= x4;
        x8 ^= x6;
        x0 ^= x7;
        o[0] = x0;
        x6 ^= x4;
        x10 ^= x2;
        x10 ^= x1;   o[4] = x10;
        x2 ^= x7;
        x9 ^= x7;
        o[11] = x7;
        x13 ^= x15;   o[9] = x13;
        x15 ^= x5;   o[14] = x15;
        x14 ^= x3;
        x1 ^= x5;   o[8] = x1;
        x14 ^= x12;   o[1] = x14;
        x5 ^= x9;   o[10] = x5;
        o[13] = x9;
        x11 ^= x3;   o[12] = x11;
        x8 ^= x13;
        x2 ^= x15;   o[7] = x2;
        x4 ^= x8;   o[6] = x4;
        x8 ^= x2;   o[5] = x8;
        x12 ^= x10;   o[3] = x12;
        x6 ^= x10;   o[2] = x6;
        o[15] = x3;
        gfv32 += 16;
    }
}

/* decode: 16 output <- 16 input. 39 XOR sequence */
void decode_gf2t16_hqc1(uint32_t *bitvec, const uint32_t *gfv)
{
    const unsigned n_2 = 64;
    for(unsigned i=0;i<n_2;i++){
        const uint32_t *g = gfv + 16*i;
        uint32_t x0=g[0], x1=g[1], x2=g[2], x3=g[3];
        uint32_t x4=g[4], x5=g[5], x6=g[6], x7=g[7];
        uint32_t x8=g[8], x9=g[9], x10=g[10], x11=g[11];
        uint32_t x12=g[12], x13=g[13], x14=g[14], x15=g[15];

        x1 ^= x3;
        x8 ^= x14;
        x1 ^= x12;
        x6 ^= x1;
        x6 ^= x8;
        x14 ^= x9;
        x5 ^= x11;
        x9 ^= x11;
        x8 ^= x7;
        x3 ^= x6;
        x0 ^= x5;
        x11 ^= x14;
        x12 ^= x15;   bitvec[n_2*11 + i] = x12;
        x0 ^= x6;
        x6 ^= x2;
        x2 ^= x4;
        x4 ^= x8;
        x8 ^= x13;
        x4 ^= x10;   bitvec[n_2*10 + i] = x4;
        x7 ^= x9;
        x11 ^= x10;   bitvec[n_2*9 + i] = x11;
        x10 ^= x12;
        x0 ^= x10;   bitvec[n_2*0 + i] = x0;
        x10 ^= x13;   bitvec[n_2*5 + i] = x10;
        x1 ^= x14;
        x13 ^= x15;
        x9 ^= x15;   bitvec[n_2*15 + i] = x9;
        x3 ^= x13;
        x1 ^= x8;   bitvec[n_2*14 + i] = x1;
        x2 ^= x11;
        x5 ^= x8;
        x2 ^= x5;   bitvec[n_2*4 + i] = x2;
        x13 ^= x11;   bitvec[n_2*7 + i] = x13;
        x5 ^= x6;   bitvec[n_2*6 + i] = x5;
        x6 ^= x9;   bitvec[n_2*8 + i] = x6;
        x8 ^= x7;   bitvec[n_2*1 + i] = x8;
        x14 ^= x10;   bitvec[n_2*13 + i] = x14;
        x3 ^= x2;   bitvec[n_2*12 + i] = x3;
        x7 ^= x10;   bitvec[n_2*2 + i] = x7;
        bitvec[n_2*3 + i] = x15;
    }
}
#endif
