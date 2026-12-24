
#include "polyring_mul.h"
#include "parameters.h"
#include "gfv_tower.h"


static void transpose_16x16_u32( uint32_t * mat )
{
    for(int i=0;i<8;i++){
        uint32_t v0=mat[i], v1=mat[i+8];
        uint32_t t=(v0^(v1<<8))&0xff00ff00u; v0^=t; v1^=t>>8;
        mat[i]=v0; mat[i+8]=v1;
    }
    for(int d=0;d<16;d+=8) for(int i=0;i<4;i++){
        uint32_t v0=mat[d+i], v1=mat[d+i+4];
        uint32_t t=(v0^(v1<<4))&0xf0f0f0f0u; v0^=t; v1^=t>>4;
        mat[d+i]=v0; mat[d+i+4]=v1;
    }
    for(int d=0;d<16;d+=4) for(int i=0;i<2;i++){
        uint32_t v0=mat[d+i], v1=mat[d+i+2];
        uint32_t t=(v0^(v1<<2))&0xccccccccu; v0^=t; v1^=t>>2;
        mat[d+i]=v0; mat[d+i+2]=v1;
    }
    for(int d=0;d<16;d+=2){
        uint32_t v0=mat[d], v1=mat[d+1];
        uint32_t t=(v0^(v1<<1))&0xaaaaaaaau; v0^=t; v1^=t>>1;
        mat[d]=v0; mat[d+1]=v1;
    }
}


static void _kara_polymul_2( uint32_t * c , const uint32_t * a , const uint32_t * b )
{
    uint32_t a0a1[16];
    uint32_t b0b1[16];
    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[16+j];
        b0b1[j] = b[j]^b[16+j];
    }
    gf216v_mul( c+16 , a0a1 , b0b1 );
    gf216v_mul( c , a , b );
    gf216v_mul( c+32 , a+16 , b+16 );

    for(int j=0;j<16;j++) { c[16+j] ^= c[j]^c[32+j]; }
}

static void _kara_polymul_4( uint32_t * c , const uint32_t * a , const uint32_t * b )
{
    uint32_t c_mid[48];
    uint32_t a0a1[32];
    uint32_t b0b1[32];

    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[32+j];
        b0b1[j] = b[j]^b[32+j];
        a0a1[16+j] = a[16+j]^a[48+j];
        b0b1[16+j] = b[16+j]^b[48+j];
    }

    _kara_polymul_2( c_mid , a0a1 , b0b1 );
    _kara_polymul_2( c , a , b );
    _kara_polymul_2( c+64 , a+32 , b+32 );

    for(int j=0;j<16;j++) {
        uint32_t c32 = c[32+j];
        uint32_t c64 = c[64+j];
        c[32+j] = c32^c_mid[j]^c[j]^c64;
        c[48+j] = c_mid[16+j]^c[16+j]^c[80+j];
        c[64+j] = c64^c_mid[32+j]^c32^c[96+j];
    }
}

static void _kara_polymul_8( uint32_t * c , const uint32_t * a , const uint32_t * b )
{
    uint32_t c_mid[112];
    uint32_t a0a1[64];
    uint32_t b0b1[64];

    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[64+j];
        b0b1[j] = b[j]^b[64+j];
        a0a1[16+j] = a[16+j]^a[80+j];
        b0b1[16+j] = b[16+j]^b[80+j];
        a0a1[32+j] = a[32+j]^a[96+j];
        b0b1[32+j] = b[32+j]^b[96+j];
        a0a1[48+j] = a[48+j]^a[112+j];
        b0b1[48+j] = b[48+j]^b[112+j];
    }

    _kara_polymul_4( c_mid , a0a1 , b0b1 );
    _kara_polymul_4( c , a , b );
    _kara_polymul_4( c+128 , a+64 , b+64 );

    for(int j=0;j<16;j++) {
        uint32_t c64 = c[64+j];
        uint32_t c80 = c[80+j];
        uint32_t c96 = c[96+j];
        uint32_t c128 = c[128+j];
        uint32_t c144 = c[144+j];
        uint32_t c160 = c[160+j];
        uint32_t c192 = c[192+j];
        uint32_t c208 = c[208+j];
        uint32_t c224 = c[224+j];
        c[64+j]  = c64^c_mid[j]^c[j]^c128;
        c[80+j]  = c80^c_mid[16+j]^c[16+j]^c144;
        c[96+j]  = c96^c_mid[32+j]^c[32+j]^c160;
        c[112+j] = c_mid[48+j]^c[48+j]^c[176+j];
        c[128+j] = c128^c_mid[64+j]^c64^c192;
        c[144+j] = c144^c_mid[80+j]^c80^c208;
        c[160+j] = c160^c_mid[96+j]^c96^c224;
    }
}

static void _kara_polymul_16( uint32_t * c , const uint32_t * a , const uint32_t * b )
{
    uint32_t c_mid[240];
    uint32_t a0a1[128];
    uint32_t b0b1[128];

    for(int j=0;j<16;j++) {
        a0a1[j] = a[j]^a[128+j];
        b0b1[j] = b[j]^b[128+j];
        a0a1[16+j] = a[16+j]^a[144+j];
        b0b1[16+j] = b[16+j]^b[144+j];
        a0a1[32+j] = a[32+j]^a[160+j];
        b0b1[32+j] = b[32+j]^b[160+j];
        a0a1[48+j] = a[48+j]^a[176+j];
        b0b1[48+j] = b[48+j]^b[176+j];
        a0a1[64+j] = a[64+j]^a[192+j];
        b0b1[64+j] = b[64+j]^b[192+j];
        a0a1[80+j] = a[80+j]^a[208+j];
        b0b1[80+j] = b[80+j]^b[208+j];
        a0a1[96+j] = a[96+j]^a[224+j];
        b0b1[96+j] = b[96+j]^b[224+j];
        a0a1[112+j] = a[112+j]^a[240+j];
        b0b1[112+j] = b[112+j]^b[240+j];
    }

    _kara_polymul_8( c_mid , a0a1 , b0b1 );
    _kara_polymul_8( c , a , b );
    _kara_polymul_8( c+256 , a+128 , b+128 );

    for(int j=0;j<16;j++) {
        uint32_t c128 = c[128+j];
        uint32_t c144 = c[144+j];
        uint32_t c160 = c[160+j];
        uint32_t c176 = c[176+j];
        uint32_t c192 = c[192+j];
        uint32_t c208 = c[208+j];
        uint32_t c224 = c[224+j];
        uint32_t c256 = c[256+j];
        uint32_t c272 = c[272+j];
        uint32_t c288 = c[288+j];
        uint32_t c304 = c[304+j];
        uint32_t c320 = c[320+j];
        uint32_t c336 = c[336+j];
        uint32_t c352 = c[352+j];
        c[128+j] = c128^c_mid[j]^c[j]^c256;
        c[144+j] = c144^c_mid[16+j]^c[16+j]^c272;
        c[160+j] = c160^c_mid[32+j]^c[32+j]^c288;
        c[176+j] = c176^c_mid[48+j]^c[48+j]^c304;
        c[192+j] = c192^c_mid[64+j]^c[64+j]^c320;
        c[208+j] = c208^c_mid[80+j]^c[80+j]^c336;
        c[224+j] = c224^c_mid[96+j]^c[96+j]^c352;
        c[240+j] = c_mid[112+j]^c[112+j]^c[368+j];
        c[256+j] = c256^c_mid[128+j]^c128^c[384+j];
        c[272+j] = c272^c_mid[144+j]^c144^c[400+j];
        c[288+j] = c288^c_mid[160+j]^c160^c[416+j];
        c[304+j] = c304^c_mid[176+j]^c176^c[432+j];
        c[320+j] = c320^c_mid[192+j]^c192^c[448+j];
        c[336+j] = c336^c_mid[208+j]^c208^c[464+j];
        c[352+j] = c352^c_mid[224+j]^c224^c[480+j];
    }
}

static inline void gf216v_mul_0xbccc(uint32_t *out, const uint32_t *in);
static inline void gf216v_mul_0xbcec(uint32_t *out, const uint32_t *in);
static inline void gf216v_mul_0xbc80(uint32_t *out, const uint32_t *in);
static inline void gf216v_mul_0xbca0(uint32_t *out, const uint32_t *in);

#if defined(_M4_ASM_)
void gf216v_mul_0xbccc_asm(uint32_t *out, const uint32_t *in);
void gf216v_mul_0xbcec_asm(uint32_t *out, const uint32_t *in);
void gf216v_mul_0xbc80_asm(uint32_t *out, const uint32_t *in);
void gf216v_mul_0xbca0_asm(uint32_t *out, const uint32_t *in);
static inline void gf216v_mul_0xbccc(uint32_t *out, const uint32_t *in){gf216v_mul_0xbccc_asm(out,in);}
static inline void gf216v_mul_0xbcec(uint32_t *out, const uint32_t *in){gf216v_mul_0xbcec_asm(out,in);}
static inline void gf216v_mul_0xbc80(uint32_t *out, const uint32_t *in){gf216v_mul_0xbc80_asm(out,in);}
static inline void gf216v_mul_0xbca0(uint32_t *out, const uint32_t *in){gf216v_mul_0xbca0_asm(out,in);}
#else
static inline void gf216v_mul_0xbccc(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[i];
    x[13]^=x[8];x[15]^=x[12];x[12]^=x[13];x[4]^=x[15];
    x[12]^=x[11];x[11]^=x[2];x[7]^=x[11];x[8]^=x[1];
    x[1]^=x[0];x[0]^=x[12];x[11]^=x[0];out[7]=x[11];x[8]^=x[7];
    x[0]^=x[15];x[2]^=x[13];x[1]^=x[9];x[9]^=x[14];
    x[14]^=x[3];x[13]^=x[5];x[15]^=x[6];x[7]^=x[13];out[0]=x[7];
    x[10]^=x[0];x[5]^=x[3];x[3]^=x[1];x[5]^=x[15];out[9]=x[5];
    x[0]^=x[8];x[2]^=x[3];out[6]=x[2];x[8]^=x[4];out[14]=x[8];x[3]^=x[4];
    x[15]^=x[13];x[13]^=x[4];x[4]^=x[9];x[9]^=x[11];
    x[14]^=x[12];out[5]=x[14];x[15]^=x[9];out[3]=x[15];x[9]^=x[10];x[1]^=x[4];
    x[3]^=x[7];out[12]=x[3];x[6]^=x[0];x[6]^=x[1];out[8]=x[6];x[4]^=x[15];out[11]=x[4];
    x[12]^=x[9];out[4]=x[12];x[10]^=x[6];out[13]=x[10];x[0]^=x[5];out[10]=x[0];x[9]^=x[0];out[15]=x[9];
    x[13]^=x[0];out[2]=x[13];x[1]^=x[9];out[1]=x[1];
}

static inline void gf216v_mul_0xbcec(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[i];
    x[13]^=x[7];x[6]^=x[13];x[5]^=x[6];x[4]^=x[12];
    x[14]^=x[2];x[0]^=x[3];x[3]^=x[5];x[1]^=x[5];
    x[5]^=x[11];x[15]^=x[13];x[13]^=x[3];x[11]^=x[7];
    x[11]^=x[4];x[2]^=x[8];x[8]^=x[6];x[6]^=x[9];
    x[8]^=x[0];x[4]^=x[0];x[6]^=x[15];x[0]^=x[1];
    x[15]^=x[14];x[14]^=x[4];x[7]^=x[0];x[0]^=x[9];out[15]=x[0];
    x[9]^=x[10];x[10]^=x[5];x[4]^=x[2];x[5]^=x[2];out[0]=x[5];
    x[2]^=x[13];x[13]^=x[12];out[9]=x[13];x[4]^=x[8];out[8]=x[4];x[12]^=x[8];out[7]=x[12];
    x[1]^=x[11];x[8]^=x[9];x[9]^=x[3];x[9]^=x[11];out[1]=x[9];
    x[14]^=x[13];out[11]=x[14];x[1]^=x[5];out[14]=x[1];x[7]^=x[15];out[10]=x[7];x[3]^=x[6];
    x[2]^=x[0];out[6]=x[2];x[3]^=x[2];out[2]=x[3];x[8]^=x[7];out[4]=x[8];x[6]^=x[14];out[3]=x[6];
    x[11]^=x[3];out[12]=x[11];x[10]^=x[6];out[13]=x[10];x[15]^=x[11];out[5]=x[15];
}

static inline void gf216v_mul_0xbc80(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[i];
    x[2]^=x[10];x[7]^=x[4];x[5]^=x[7];x[14]^=x[9];
    x[4]^=x[8];x[1]^=x[9];x[4]^=x[13];x[10]^=x[8];
    x[9]^=x[11];x[13]^=x[12];x[14]^=x[6];x[8]^=x[15];
    x[15]^=x[7];x[11]^=x[6];x[13]^=x[9];x[12]^=x[10];
    x[13]^=x[2];x[11]^=x[4];out[0]=x[11];x[6]^=x[2];x[6]^=x[15];out[8]=x[6];
    x[2]^=x[4];x[4]^=x[5];x[8]^=x[5];out[2]=x[8];x[7]^=x[1];
    x[5]^=x[9];x[7]^=x[13];out[14]=x[7];x[15]^=x[14];out[3]=x[15];x[1]^=x[3];
    x[3]^=x[15];x[1]^=x[4];out[6]=x[1];x[4]^=x[12];x[12]^=x[0];
    x[0]^=x[1];x[13]^=x[14];x[10]^=x[13];out[5]=x[10];x[12]^=x[6];out[13]=x[12];
    x[13]^=x[0];out[10]=x[13];x[5]^=x[3];out[9]=x[5];x[9]^=x[4];out[1]=x[9];x[3]^=x[2];out[4]=x[3];
    x[0]^=x[11];x[0]^=x[10];out[12]=x[0];x[4]^=x[12];out[11]=x[4];x[14]^=x[0];out[7]=x[14];
    x[2]^=x[14];out[15]=x[2];
}

static inline void gf216v_mul_0xbca0(uint32_t *out, const uint32_t *in)
{
    uint32_t x[16]; for(int i=0;i<16;i++) x[i]=in[i];
    x[7]^=x[15];x[5]^=x[3];x[12]^=x[0];x[1]^=x[12];
    x[12]^=x[9];x[3]^=x[12];x[9]^=x[14];x[12]^=x[4];
    x[4]^=x[11];x[15]^=x[8];x[8]^=x[13];x[15]^=x[6];out[2]=x[15];
    x[6]^=x[11];x[6]^=x[14];x[11]^=x[0];x[13]^=x[10];
    x[0]^=x[9];x[10]^=x[7];x[10]^=x[4];x[9]^=x[7];out[3]=x[9];
    x[7]^=x[1];x[1]^=x[8];x[8]^=x[4];out[0]=x[8];x[4]^=x[2];
    x[2]^=x[6];x[6]^=x[5];out[9]=x[6];x[5]^=x[3];x[14]^=x[11];
    x[11]^=x[13];x[1]^=x[5];out[6]=x[1];x[5]^=x[11];out[1]=x[5];x[11]^=x[4];
    x[13]^=x[0];x[4]^=x[15];x[12]^=x[1];out[7]=x[12];x[10]^=x[2];out[8]=x[10];
    x[13]^=x[10];out[13]=x[13];x[0]^=x[4];x[3]^=x[10];x[3]^=x[12];out[4]=x[3];
    x[11]^=x[7];out[14]=x[11];x[7]^=x[6];out[15]=x[7];x[0]^=x[5];out[11]=x[0];x[4]^=x[7];out[12]=x[4];
    x[2]^=x[12];out[5]=x[2];x[14]^=x[3];out[10]=x[14];
}

#endif

// 0 ... 31
static const uint32_t gf256_bitslice[8] = {
0xaaaaaaaa,
0xf0ff0f0,
0x33cc33cc,
0xf0f0f0f0,
0xff00ff00,
0x0,
0x0,
0x0,
};

#define POLYRING_BODY(MULFN)                                                  \
    uint32_t a[32*16], b[32*16], c[64*16], tmp[16];                          \
    for(int i=0;i<16;i++){                                                    \
        for(int j=0;j<16;j++) tmp[j]=polyring_a_x32[j*16+i];                 \
        transpose_16x16_u32(tmp);                                            \
        for(int j=0;j<16;j++) a[j*16+i]=tmp[j];                              \
    }                                                                        \
    for(int i=0;i<16;i++){                                                    \
        for(int j=0;j<16;j++) tmp[j]=polyring_b_x32[j*16+i];                 \
        transpose_16x16_u32(tmp);                                            \
        for(int j=0;j<16;j++) b[j*16+i]=tmp[j];                              \
    }                                                                        \
    _kara_polymul_16(c,a,b);                                                 \
    for(int i=0;i<15;i++){                                                    \
        uint32_t *src_gf = c+16*16+i*16;                                      \
        uint32_t ta[16], tb[16];                                             \
        MULFN(ta, src_gf);                                                    \
        gf216v_mul_gf256(tb, src_gf, gf256_bitslice);                              \
        for(int j=0;j<16;j++) c[i*16+j] ^= ta[j]^tb[j];                      \
    }                                                                        \
    for(int i=0;i<16;i++){                                                    \
        for(int j=0;j<16;j++) tmp[j]=c[j*16+i];                              \
        transpose_16x16_u32(tmp);                                            \
        for(int j=0;j<16;j++) polyring_c_x32[j*16+i]=tmp[j];                 \
    }
 
 
static inline void polyring_d16_mul_x32_u32_bccc(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{ POLYRING_BODY(gf216v_mul_0xbccc) }

static inline void polyring_d16_mul_x32_u32_bcec(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{ POLYRING_BODY(gf216v_mul_0xbcec) }

static inline void polyring_d16_mul_x32_u32_bc80(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{ POLYRING_BODY(gf216v_mul_0xbc80) }

static inline void polyring_d16_mul_x32_u32_bca0(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{ POLYRING_BODY(gf216v_mul_0xbca0) }

void polyring_d16_mul_x32(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32)
{
    polyring_d16_mul_x32_u32_bccc(polyring_c_x32 +   0, polyring_a_x32 +   0, polyring_b_x32 +   0);
    polyring_d16_mul_x32_u32_bcec(polyring_c_x32 + 256, polyring_a_x32 + 256, polyring_b_x32 + 256);
    polyring_d16_mul_x32_u32_bc80(polyring_c_x32 + 512, polyring_a_x32 + 512, polyring_b_x32 + 512);
    polyring_d16_mul_x32_u32_bca0(polyring_c_x32 + 768, polyring_a_x32 + 768, polyring_b_x32 + 768);
}
 
#undef POLYRING_BODY
