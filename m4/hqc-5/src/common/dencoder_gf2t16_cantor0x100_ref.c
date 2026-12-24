#include "dencoder_gf2t16.h"
#include "parameters.h"

#if !defined(_M4_ASM_)

void encode_gf2t16_hqc5( uint32_t *gfv0, uint32_t *gfv1, const uint64_t *bitvec )
{
    const unsigned n = 128;
    const uint32_t *bitvec32 = (const uint32_t *)bitvec;
    for(unsigned i=0;i<n;i++){
        uint32_t x0=bitvec32[2*(n*0+i)], x1=bitvec32[2*(n*1+i)], x2=bitvec32[2*(n*2+i)], x3=bitvec32[2*(n*3+i)];
        uint32_t x4=bitvec32[2*(n*4+i)], x5=bitvec32[2*(n*5+i)], x6=bitvec32[2*(n*6+i)], x7=bitvec32[2*(n*7+i)];
        uint32_t x8=0, x9=0, x10=0, x11=0, x12=0, x13=0, x14=0, x15=0;

        x12 ^= x7;
        x15 ^= x7;
        x7 ^= x3;
        x12 ^= x6;
        x8 ^= x1;
        x0 ^= x4;
        x8 ^= x6;
        x0 ^= x7;       gfv0[0] = x0;
        x6 ^= x4;
        x10 ^= x2;
        x10 ^= x1;      gfv0[4] = x10;
        x2 ^= x7;
        x9 ^= x7;       gfv0[11] = x7;
        x13 ^= x15;     gfv0[9] = x13;
        x15 ^= x5;      gfv0[14] = x15;
        x14 ^= x3;
        x1 ^= x5;       gfv0[8] = x1;
        x14 ^= x12;     gfv0[1] = x14;
        x5 ^= x9;       gfv0[10] = x5;
        gfv0[13] = x9;
        x11 ^= x3;      gfv0[12] = x11;
        x8 ^= x13;
        x2 ^= x15;      gfv0[7] = x2;
        x4 ^= x8;       gfv0[6] = x4;
        x8 ^= x2;       gfv0[5] = x8;
        x12 ^= x10;     gfv0[3] = x12;
        x6 ^= x10;      gfv0[2] = x6;
        gfv0[15] = x3;

        x0=bitvec32[2*(n*0+i)+1]; x1=bitvec32[2*(n*1+i)+1]; x2=bitvec32[2*(n*2+i)+1]; x3=bitvec32[2*(n*3+i)+1];
        x4=bitvec32[2*(n*4+i)+1]; x5=bitvec32[2*(n*5+i)+1]; x6=bitvec32[2*(n*6+i)+1]; x7=bitvec32[2*(n*7+i)+1];
        x8=0; x9=0; x10=0; x11=0; x12=0; x13=0; x14=0; x15=0;

        x12 ^= x7;
        x15 ^= x7;
        x7 ^= x3;
        x12 ^= x6;
        x8 ^= x1;
        x0 ^= x4;
        x8 ^= x6;
        x0 ^= x7;       gfv1[0] = x0;
        x6 ^= x4;
        x10 ^= x2;
        x10 ^= x1;      gfv1[4] = x10;
        x2 ^= x7;
        x9 ^= x7;       gfv1[11] = x7;
        x13 ^= x15;     gfv1[9] = x13;
        x15 ^= x5;      gfv1[14] = x15;
        x14 ^= x3;
        x1 ^= x5;       gfv1[8] = x1;
        x14 ^= x12;     gfv1[1] = x14;
        x5 ^= x9;       gfv1[10] = x5;
        gfv1[13] = x9;
        x11 ^= x3;      gfv1[12] = x11;
        x8 ^= x13;
        x2 ^= x15;      gfv1[7] = x2;
        x4 ^= x8;       gfv1[6] = x4;
        x8 ^= x2;       gfv1[5] = x8;
        x12 ^= x10;     gfv1[3] = x12;
        x6 ^= x10;      gfv1[2] = x6;
        gfv1[15] = x3;
        gfv0 += 16;
        gfv1 += 16;
    }
}

void decode_gf2t16_hqc5( uint64_t *bitvec, const uint32_t *gfv0, const uint32_t *gfv1 )
{
    const unsigned n = 128;
    uint32_t *bitvec32 = (uint32_t *)bitvec;
    for(unsigned i=0;i<n;i++){
        uint32_t x0=gfv0[0], x1=gfv0[1], x2=gfv0[2], x3=gfv0[3], x4=gfv0[4], x5=gfv0[5], x6=gfv0[6], x7=gfv0[7];
        uint32_t x8=gfv0[8], x9=gfv0[9], x10=gfv0[10], x11=gfv0[11], x12=gfv0[12], x13=gfv0[13], x14=gfv0[14], x15=gfv0[15];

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
        x12 ^= x15; bitvec32[2*(n*11+i)] = x12;
        x0 ^= x6;
        x6 ^= x2;
        x2 ^= x4;
        x4 ^= x8;
        x8 ^= x13;
        x4 ^= x10;  bitvec32[2*(n*10+i)] = x4;
        x7 ^= x9;
        x11 ^= x10; bitvec32[2*(n*9+i)] = x11;
        x10 ^= x12;
        x0 ^= x10;  bitvec32[2*(n*0+i)] = x0;
        x10 ^= x13; bitvec32[2*(n*5+i)] = x10;
        x1 ^= x14;
        x13 ^= x15;
        x9 ^= x15;  bitvec32[2*(n*15+i)] = x9;
        x3 ^= x13;
        x1 ^= x8;   bitvec32[2*(n*14+i)] = x1;
        x2 ^= x11;
        x5 ^= x8;
        x2 ^= x5;   bitvec32[2*(n*4+i)] = x2;
        x13 ^= x11; bitvec32[2*(n*7+i)] = x13;
        x5 ^= x6;   bitvec32[2*(n*6+i)] = x5;
        x6 ^= x9;   bitvec32[2*(n*8+i)] = x6;
        x8 ^= x7;   bitvec32[2*(n*1+i)] = x8;
        x14 ^= x10; bitvec32[2*(n*13+i)] = x14;
        x3 ^= x2;   bitvec32[2*(n*12+i)] = x3;
        x7 ^= x10;  bitvec32[2*(n*2+i)] = x7;
        bitvec32[2*(n*3+i)] = x15;

        x0=gfv1[0]; x1=gfv1[1]; x2=gfv1[2]; x3=gfv1[3]; x4=gfv1[4]; x5=gfv1[5]; x6=gfv1[6]; x7=gfv1[7];
        x8=gfv1[8]; x9=gfv1[9]; x10=gfv1[10]; x11=gfv1[11]; x12=gfv1[12]; x13=gfv1[13]; x14=gfv1[14]; x15=gfv1[15];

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
        x12 ^= x15; bitvec32[2*(n*11+i)+1] = x12;
        x0 ^= x6;
        x6 ^= x2;
        x2 ^= x4;
        x4 ^= x8;
        x8 ^= x13;
        x4 ^= x10;  bitvec32[2*(n*10+i)+1] = x4;
        x7 ^= x9;
        x11 ^= x10; bitvec32[2*(n*9+i)+1] = x11;
        x10 ^= x12;
        x0 ^= x10;  bitvec32[2*(n*0+i)+1] = x0;
        x10 ^= x13; bitvec32[2*(n*5+i)+1] = x10;
        x1 ^= x14;
        x13 ^= x15;
        x9 ^= x15;  bitvec32[2*(n*15+i)+1] = x9;
        x3 ^= x13;
        x1 ^= x8;   bitvec32[2*(n*14+i)+1] = x1;
        x2 ^= x11;
        x5 ^= x8;
        x2 ^= x5;   bitvec32[2*(n*4+i)+1] = x2;
        x13 ^= x11; bitvec32[2*(n*7+i)+1] = x13;
        x5 ^= x6;   bitvec32[2*(n*6+i)+1] = x5;
        x6 ^= x9;   bitvec32[2*(n*8+i)+1] = x6;
        x8 ^= x7;   bitvec32[2*(n*1+i)+1] = x8;
        x14 ^= x10; bitvec32[2*(n*13+i)+1] = x14;
        x3 ^= x2;   bitvec32[2*(n*12+i)+1] = x3;
        x7 ^= x10;  bitvec32[2*(n*2+i)+1] = x7;
        bitvec32[2*(n*3+i)+1] = x15;
        gfv0 += 16;
        gfv1 += 16;
    }
}

#endif
