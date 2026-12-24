
#include <stdint.h>
#include <string.h>

#include "gf256.h"
#include "cidx_to_gf256x2.h"

#include "btfy_gf256x2_batch.h"

/////////////////////////////    neon  code   /////////////////////////////////////

#include "arm_neon.h"
#include "gf256v_neon.h"
#include "cidx_to_gf256x2_neon.h"


// batch 16

static inline
void bu_gf256x2_b16_neon( uint8x16_t * v0l , uint8x16_t * v1l , uint8x16_t *v0h ,  uint8x16_t *v1h , uint8x16_t a0 , uint8x16_t a1 , unsigned len )
{
	for(unsigned i=0;i<len;i++) {
        uint8x16_t v0li = vld1q_u8( (uint8_t*)(v0l + i) );
        uint8x16_t v1li = vld1q_u8( (uint8_t*)(v1l + i) );
        uint8x16_t v0hi = vld1q_u8( (uint8_t*)(v0h + i) );
        uint8x16_t v1hi = vld1q_u8( (uint8_t*)(v1h + i) );

        uint8x16x2_t vhi_x_a = _gf256x2v_mul(v0hi, v1hi, a0, a1);

        v0li ^= vhi_x_a.val[0];
        v1li ^= vhi_x_a.val[1];
        v0hi ^= v0li;
        v1hi ^= v1li;

        vst1q_u8( (uint8_t*)(v0l + i) , v0li );
        vst1q_u8( (uint8_t*)(v1l + i) , v1li );
        vst1q_u8( (uint8_t*)(v0h + i) , v0hi );
        vst1q_u8( (uint8_t*)(v1h + i) , v1hi );
    }
}

void btfy_gf256x2_batch16( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
    // // processing offset
    // uint8_t _a0[16];
    // uint8_t _a1[16];
    // int j=0;
    // for(int si=(int)n_stage-1; si>=0; si--) {
    //     uint16_t idx_si = idx_offset >> si;
    //     _a0[j] = idx_si&0xff;
    //     _a1[j] = idx_si>>8;
    //     j++;
    // }
    // uint8x16_t a0_u8x16 = vld1q_u8( _a0 );
    // uint8x16_t a1_u8x16 = vld1q_u8( _a1 );
    // uint8x16_t a0 = cidx_to_gf256x2_l( a0_u8x16 , a1_u8x16 );
    // uint8x16_t a1 = cidx_to_gf256x2_h( a1_u8x16 );

    for(int si=(int)n_stage-1; si>=0; si--) {
        unsigned unit = (1<<(si+1));
        unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        //uint8x16_t siv0 = vdupq_laneq_u8(a0, 0);
        //uint8x16_t siv1 = vdupq_laneq_u8(a1, 0);
        //a0 = vextq_u8(a0, a0, 1);
        //a1 = vextq_u8(a1, a1, 1);
        uint8x16_t siv0 = vdupq_n_u8(si_a[si]&0xff);
        uint8x16_t siv1 = vdupq_n_u8(si_a[si]>>8);

        if (num<=128) {
            for(unsigned j=0;j<num;j++) {
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j<<1] ) ^ siv0;
                bu_gf256x2_b16_neon( (uint8x16_t*)(gfv0 + j*unit*16) , (uint8x16_t*)(gfv1 + j*unit*16) ,
                                    (uint8x16_t*)(gfv0 + j*unit*16+unit*8) , (uint8x16_t*)(gfv1 + j*unit*16+unit*8) ,
                                    siv0j , siv1 , unit>>1 );
            }
        } else {
            uint16_t prev_j_7 = 0;
            for(unsigned j=0;j<num;j++) {
                uint16_t j_7 = j>>7;
                uint16_t j_rem = j&0x7f;
                if (prev_j_7 != j_7) {
                    uint16_t diff = j_7 ^ prev_j_7;
                    uint16_t diff_gf256x2 = cidx_to_gf256x2( diff );

                    siv0 = vdupq_n_u8( diff_gf256x2&0xff )^siv0;
                    siv1 = vdupq_n_u8( diff_gf256x2>>8 )^siv1;

                    prev_j_7 = j_7;
                }
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j_rem<<1] ) ^ siv0;

                bu_gf256x2_b16_neon( (uint8x16_t*)(gfv0 + j*unit*16) , (uint8x16_t*)(gfv1 + j*unit*16) ,
                                    (uint8x16_t*)(gfv0 + j*unit*16+unit*8) , (uint8x16_t*)(gfv1 + j*unit*16+unit*8) ,
                                    siv0j , siv1 , unit>>1 );
            }
        }
    }
}

static inline
void ibu_gf256x2_b16_neon( uint8x16_t * v0l , uint8x16_t * v1l , uint8x16_t *v0h ,  uint8x16_t *v1h , uint8x16_t a0 , uint8x16_t a1 , unsigned len )
{
	for(unsigned i=0;i<len;i++) {
        uint8x16_t v0li = vld1q_u8( (uint8_t*)(v0l + i) );
        uint8x16_t v1li = vld1q_u8( (uint8_t*)(v1l + i) );
        uint8x16_t v0hi = vld1q_u8( (uint8_t*)(v0h + i) );
        uint8x16_t v1hi = vld1q_u8( (uint8_t*)(v1h + i) );

        v0hi ^= v0li;
        v1hi ^= v1li;
        uint8x16x2_t vhi_x_a = _gf256x2v_mul(v0hi, v1hi, a0, a1);
        v0li ^= vhi_x_a.val[0];
        v1li ^= vhi_x_a.val[1];

        vst1q_u8( (uint8_t*)(v0l + i) , v0li );
        vst1q_u8( (uint8_t*)(v1l + i) , v1li );
        vst1q_u8( (uint8_t*)(v0h + i) , v0hi );
        vst1q_u8( (uint8_t*)(v1h + i) , v1hi );
    }
}



void ibtfy_gf256x2_batch16( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
    // // processing offset
    // uint8_t _a0[16];
    // uint8_t _a1[16];
    // int j=0;
    // for(unsigned si=0; si<n_stage; si++) {
    //     uint16_t idx_si = idx_offset >> si;
    //     _a0[j] = idx_si&0xff;
    //     _a1[j] = idx_si>>8;
    //     j++;
    // }
    // uint8x16_t a0_u8x16 = vld1q_u8( _a0 );
    // uint8x16_t a1_u8x16 = vld1q_u8( _a1 );
    // uint8x16_t a0 = cidx_to_gf256x2_l( a0_u8x16 , a1_u8x16 );
    // uint8x16_t a1 = cidx_to_gf256x2_h( a1_u8x16 );

    for(unsigned si=0; si<n_stage; si++) {
        unsigned unit = (1<<(si+1));
        unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        // uint8x16_t siv0 = vdupq_laneq_u8(a0, 0);
        // uint8x16_t siv1 = vdupq_laneq_u8(a1, 0);
        // a0 = vextq_u8(a0, a0, 1);
        // a1 = vextq_u8(a1, a1, 1);
        uint8x16_t siv0 = vdupq_n_u8(si_a[si]&0xff);
        uint8x16_t siv1 = vdupq_n_u8(si_a[si]>>8);

        if (num<=128) {
            for(unsigned j=0;j<num;j++) {
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j<<1] ) ^ siv0;
                ibu_gf256x2_b16_neon( (uint8x16_t*)(gfv0 + j*unit*16) , (uint8x16_t*)(gfv1 + j*unit*16) ,
                                    (uint8x16_t*)(gfv0 + j*unit*16+unit*8) , (uint8x16_t*)(gfv1 + j*unit*16+unit*8) ,
                                    siv0j , siv1 , unit>>1 );
            }
        } else {
            uint16_t prev_j_7 = 0;
            for(unsigned j=0;j<num;j++) {
                uint16_t j_7 = j>>7;
                uint16_t j_rem = j&0x7f;
                if (prev_j_7 != j_7) {
                    uint16_t diff = j_7 ^ prev_j_7;
                    uint16_t diff_gf256x2 = cidx_to_gf256x2( diff );

                    siv0 = vdupq_n_u8( diff_gf256x2&0xff )^siv0;
                    siv1 = vdupq_n_u8( diff_gf256x2>>8 )^siv1;

                    prev_j_7 = j_7;
                }
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j_rem<<1] ) ^ siv0;

                ibu_gf256x2_b16_neon( (uint8x16_t*)(gfv0 + j*unit*16) , (uint8x16_t*)(gfv1 + j*unit*16) ,
                                    (uint8x16_t*)(gfv0 + j*unit*16+unit*8) , (uint8x16_t*)(gfv1 + j*unit*16+unit*8) ,
                                    siv0j , siv1 , unit>>1 );
            }
        }
    }
}



// batch 32

static inline
void bu_gf256x2_b32_neon( uint8x16_t * v0l , uint8x16_t * v1l , uint8x16_t *v0h ,  uint8x16_t *v1h , uint8x16_t a0 , uint8x16_t a1 , unsigned len )
{
	for(unsigned i=0;i<len;i++) {
        uint8x16_t v0li0 = vld1q_u8( (uint8_t*)(v0l + i*2) );
        uint8x16_t v1li0 = vld1q_u8( (uint8_t*)(v1l + i*2) );
        uint8x16_t v0hi0 = vld1q_u8( (uint8_t*)(v0h + i*2) );
        uint8x16_t v1hi0 = vld1q_u8( (uint8_t*)(v1h + i*2) );
        uint8x16_t v0li1 = vld1q_u8( (uint8_t*)(v0l + i*2 + 1) );
        uint8x16_t v1li1 = vld1q_u8( (uint8_t*)(v1l + i*2 + 1) );
        uint8x16_t v0hi1 = vld1q_u8( (uint8_t*)(v0h + i*2 + 1) );
        uint8x16_t v1hi1 = vld1q_u8( (uint8_t*)(v1h + i*2 + 1) );

        uint8x16x2_t vhi0_x_a = _gf256x2v_mul(v0hi0, v1hi0, a0, a1);
        uint8x16x2_t vhi1_x_a = _gf256x2v_mul(v0hi1, v1hi1, a0, a1);

        v0li0 ^= vhi0_x_a.val[0];
        v1li0 ^= vhi0_x_a.val[1];
        v0hi0 ^= v0li0;
        v1hi0 ^= v1li0;
        v0li1 ^= vhi1_x_a.val[0];
        v1li1 ^= vhi1_x_a.val[1];
        v0hi1 ^= v0li1;
        v1hi1 ^= v1li1;

        vst1q_u8( (uint8_t*)(v0l + i*2) , v0li0 );
        vst1q_u8( (uint8_t*)(v1l + i*2) , v1li0 );
        vst1q_u8( (uint8_t*)(v0h + i*2) , v0hi0 );
        vst1q_u8( (uint8_t*)(v1h + i*2) , v1hi0 );
        vst1q_u8( (uint8_t*)(v0l + i*2+1) , v0li1 );
        vst1q_u8( (uint8_t*)(v1l + i*2+1) , v1li1 );
        vst1q_u8( (uint8_t*)(v0h + i*2+1) , v0hi1 );
        vst1q_u8( (uint8_t*)(v1h + i*2+1) , v1hi1 );
    }
}

void btfy_gf256x2_batch32( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
    // // processing offset
    // uint8_t _a0[16];
    // uint8_t _a1[16];
    // int j=0;
    // for(int si=(int)n_stage-1; si>=0; si--) {
    //     uint16_t idx_si = idx_offset >> si;
    //     _a0[j] = idx_si&0xff;
    //     _a1[j] = idx_si>>8;
    //     j++;
    // }
    // uint8x16_t a0_u8x16 = vld1q_u8( _a0 );
    // uint8x16_t a1_u8x16 = vld1q_u8( _a1 );
    // uint8x16_t a0 = cidx_to_gf256x2_l( a0_u8x16 , a1_u8x16 );
    // uint8x16_t a1 = cidx_to_gf256x2_h( a1_u8x16 );

    for(int si=(int)n_stage-1; si>=0; si--) {
        unsigned unit = (1<<(si+1));
        unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        // uint8x16_t siv0 = vdupq_laneq_u8(a0, 0);
        // uint8x16_t siv1 = vdupq_laneq_u8(a1, 0);
        // a0 = vextq_u8(a0, a0, 1);
        // a1 = vextq_u8(a1, a1, 1);
        uint8x16_t siv0 = vdupq_n_u8(si_a[si]&0xff);
        uint8x16_t siv1 = vdupq_n_u8(si_a[si]>>8);

        if (num<=128) {
            for(unsigned j=0;j<num;j++) {
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j<<1] ) ^ siv0;
                bu_gf256x2_b32_neon( (uint8x16_t*)(gfv0 + j*unit*32) , (uint8x16_t*)(gfv1 + j*unit*32) ,
                                    (uint8x16_t*)(gfv0 + j*unit*32+unit*16) , (uint8x16_t*)(gfv1 + j*unit*32+unit*16) ,
                                    siv0j , siv1 , unit>>1 );
            }
        } else {
            uint16_t prev_j_7 = 0;
            for(unsigned j=0;j<num;j++) {
                uint16_t j_7 = j>>7;
                uint16_t j_rem = j&0x7f;
                if (prev_j_7 != j_7) {
                    uint16_t diff = j_7 ^ prev_j_7;
                    uint16_t diff_gf256x2 = cidx_to_gf256x2( diff );

                    siv0 = vdupq_n_u8( diff_gf256x2&0xff )^siv0;
                    siv1 = vdupq_n_u8( diff_gf256x2>>8 )^siv1;

                    prev_j_7 = j_7;
                }
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j_rem<<1] ) ^ siv0;

                bu_gf256x2_b32_neon( (uint8x16_t*)(gfv0 + j*unit*32) , (uint8x16_t*)(gfv1 + j*unit*32) ,
                                    (uint8x16_t*)(gfv0 + j*unit*32+unit*16) , (uint8x16_t*)(gfv1 + j*unit*32+unit*16) ,
                                    siv0j , siv1 , unit>>1 );
            }
        }
    }
}


static inline
void ibu_gf256x2_b32_neon( uint8x16_t * v0l , uint8x16_t * v1l , uint8x16_t *v0h ,  uint8x16_t *v1h , uint8x16_t a0 , uint8x16_t a1 , unsigned len )
{
	for(unsigned i=0;i<len;i++) {
        uint8x16_t v0li0 = vld1q_u8( (uint8_t*)(v0l + i*2) );
        uint8x16_t v1li0 = vld1q_u8( (uint8_t*)(v1l + i*2) );
        uint8x16_t v0hi0 = vld1q_u8( (uint8_t*)(v0h + i*2) );
        uint8x16_t v1hi0 = vld1q_u8( (uint8_t*)(v1h + i*2) );
        uint8x16_t v0li1 = vld1q_u8( (uint8_t*)(v0l + i*2 + 1) );
        uint8x16_t v1li1 = vld1q_u8( (uint8_t*)(v1l + i*2 + 1) );
        uint8x16_t v0hi1 = vld1q_u8( (uint8_t*)(v0h + i*2 + 1) );
        uint8x16_t v1hi1 = vld1q_u8( (uint8_t*)(v1h + i*2 + 1) );

        v0hi0 ^= v0li0;
        v1hi0 ^= v1li0;
        v0hi1 ^= v0li1;
        v1hi1 ^= v1li1;
        uint8x16x2_t vhi0_x_a = _gf256x2v_mul(v0hi0, v1hi0, a0, a1);
        uint8x16x2_t vhi1_x_a = _gf256x2v_mul(v0hi1, v1hi1, a0, a1);
        v0li0 ^= vhi0_x_a.val[0];
        v1li0 ^= vhi0_x_a.val[1];
        v0li1 ^= vhi1_x_a.val[0];
        v1li1 ^= vhi1_x_a.val[1];

        vst1q_u8( (uint8_t*)(v0l + i*2) , v0li0 );
        vst1q_u8( (uint8_t*)(v1l + i*2) , v1li0 );
        vst1q_u8( (uint8_t*)(v0h + i*2) , v0hi0 );
        vst1q_u8( (uint8_t*)(v1h + i*2) , v1hi0 );
        vst1q_u8( (uint8_t*)(v0l + i*2+1) , v0li1 );
        vst1q_u8( (uint8_t*)(v1l + i*2+1) , v1li1 );
        vst1q_u8( (uint8_t*)(v0h + i*2+1) , v0hi1 );
        vst1q_u8( (uint8_t*)(v1h + i*2+1) , v1hi1 );    }
}



void ibtfy_gf256x2_batch32( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
    // // processing offset
    // uint8_t _a0[16];
    // uint8_t _a1[16];
    // int j=0;
    // for(unsigned si=0; si<n_stage; si++) {
    //     uint16_t idx_si = idx_offset >> si;
    //     _a0[j] = idx_si&0xff;
    //     _a1[j] = idx_si>>8;
    //     j++;
    // }
    // uint8x16_t a0_u8x16 = vld1q_u8( _a0 );
    // uint8x16_t a1_u8x16 = vld1q_u8( _a1 );
    // uint8x16_t a0 = cidx_to_gf256x2_l( a0_u8x16 , a1_u8x16 );
    // uint8x16_t a1 = cidx_to_gf256x2_h( a1_u8x16 );

    for(unsigned si=0; si<n_stage; si++) {
        unsigned unit = (1<<(si+1));
        unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        // uint8x16_t siv0 = vdupq_laneq_u8(a0, 0);
        // uint8x16_t siv1 = vdupq_laneq_u8(a1, 0);
        // a0 = vextq_u8(a0, a0, 1);
        // a1 = vextq_u8(a1, a1, 1);
        uint8x16_t siv0 = vdupq_n_u8(si_a[si]&0xff);
        uint8x16_t siv1 = vdupq_n_u8(si_a[si]>>8);

        if (num<=128) {
            for(unsigned j=0;j<num;j++) {
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j<<1] ) ^ siv0;
                ibu_gf256x2_b32_neon( (uint8x16_t*)(gfv0 + j*unit*32) , (uint8x16_t*)(gfv1 + j*unit*32) ,
                                    (uint8x16_t*)(gfv0 + j*unit*32+unit*16) , (uint8x16_t*)(gfv1 + j*unit*32+unit*16) ,
                                    siv0j , siv1 , unit>>1 );
            }
        } else {
            uint16_t prev_j_7 = 0;
            for(unsigned j=0;j<num;j++) {
                uint16_t j_7 = j>>7;
                uint16_t j_rem = j&0x7f;
                if (prev_j_7 != j_7) {
                    uint16_t diff = j_7 ^ prev_j_7;
                    uint16_t diff_gf256x2 = cidx_to_gf256x2( diff );

                    siv0 = vdupq_n_u8( diff_gf256x2&0xff )^siv0;
                    siv1 = vdupq_n_u8( diff_gf256x2>>8 )^siv1;

                    prev_j_7 = j_7;
                }
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j_rem<<1] ) ^ siv0;

                ibu_gf256x2_b32_neon( (uint8x16_t*)(gfv0 + j*unit*32) , (uint8x16_t*)(gfv1 + j*unit*32) ,
                                    (uint8x16_t*)(gfv0 + j*unit*32+unit*16) , (uint8x16_t*)(gfv1 + j*unit*32+unit*16) ,
                                    siv0j , siv1 , unit>>1 );
            }
        }
    }
}



// batch 64

static inline
void bu_gf256x2_b64_neon( uint8x16_t * v0l , uint8x16_t * v1l , uint8x16_t *v0h ,  uint8x16_t *v1h , uint8x16_t a0 , uint8x16_t a1 , unsigned len )
{
	for(unsigned i=0;i<len;i++) {
        uint8x16_t v0li0 = vld1q_u8( (uint8_t*)(v0l + i*4) );
        uint8x16_t v1li0 = vld1q_u8( (uint8_t*)(v1l + i*4) );
        uint8x16_t v0hi0 = vld1q_u8( (uint8_t*)(v0h + i*4) );
        uint8x16_t v1hi0 = vld1q_u8( (uint8_t*)(v1h + i*4) );
        uint8x16_t v0li1 = vld1q_u8( (uint8_t*)(v0l + i*4 + 1) );
        uint8x16_t v1li1 = vld1q_u8( (uint8_t*)(v1l + i*4 + 1) );
        uint8x16_t v0hi1 = vld1q_u8( (uint8_t*)(v0h + i*4 + 1) );
        uint8x16_t v1hi1 = vld1q_u8( (uint8_t*)(v1h + i*4 + 1) );

        uint8x16x2_t vhi0_x_a = _gf256x2v_mul(v0hi0, v1hi0, a0, a1);
        uint8x16x2_t vhi1_x_a = _gf256x2v_mul(v0hi1, v1hi1, a0, a1);

        v0li0 ^= vhi0_x_a.val[0];
        v1li0 ^= vhi0_x_a.val[1];
        v0hi0 ^= v0li0;
        v1hi0 ^= v1li0;
        v0li1 ^= vhi1_x_a.val[0];
        v1li1 ^= vhi1_x_a.val[1];
        v0hi1 ^= v0li1;
        v1hi1 ^= v1li1;

        vst1q_u8( (uint8_t*)(v0l + i*4) , v0li0 );
        vst1q_u8( (uint8_t*)(v1l + i*4) , v1li0 );
        vst1q_u8( (uint8_t*)(v0h + i*4) , v0hi0 );
        vst1q_u8( (uint8_t*)(v1h + i*4) , v1hi0 );
        vst1q_u8( (uint8_t*)(v0l + i*4+1) , v0li1 );
        vst1q_u8( (uint8_t*)(v1l + i*4+1) , v1li1 );
        vst1q_u8( (uint8_t*)(v0h + i*4+1) , v0hi1 );
        vst1q_u8( (uint8_t*)(v1h + i*4+1) , v1hi1 );

        uint8x16_t v0li2 = vld1q_u8( (uint8_t*)(v0l + i*4 + 2) );
        uint8x16_t v1li2 = vld1q_u8( (uint8_t*)(v1l + i*4 + 2) );
        uint8x16_t v0hi2 = vld1q_u8( (uint8_t*)(v0h + i*4 + 2) );
        uint8x16_t v1hi2 = vld1q_u8( (uint8_t*)(v1h + i*4 + 2) );
        uint8x16_t v0li3 = vld1q_u8( (uint8_t*)(v0l + i*4 + 3) );
        uint8x16_t v1li3 = vld1q_u8( (uint8_t*)(v1l + i*4 + 3) );
        uint8x16_t v0hi3 = vld1q_u8( (uint8_t*)(v0h + i*4 + 3) );
        uint8x16_t v1hi3 = vld1q_u8( (uint8_t*)(v1h + i*4 + 3) );

        uint8x16x2_t vhi2_x_a = _gf256x2v_mul(v0hi2, v1hi2, a0, a1);
        uint8x16x2_t vhi3_x_a = _gf256x2v_mul(v0hi3, v1hi3, a0, a1);

        v0li2 ^= vhi2_x_a.val[0];
        v1li2 ^= vhi2_x_a.val[1];
        v0hi2 ^= v0li2;
        v1hi2 ^= v1li2;
        v0li3 ^= vhi3_x_a.val[0];
        v1li3 ^= vhi3_x_a.val[1];
        v0hi3 ^= v0li3;
        v1hi3 ^= v1li3;

        vst1q_u8( (uint8_t*)(v0l + i*4+2) , v0li2 );
        vst1q_u8( (uint8_t*)(v1l + i*4+2) , v1li2 );
        vst1q_u8( (uint8_t*)(v0h + i*4+2) , v0hi2 );
        vst1q_u8( (uint8_t*)(v1h + i*4+2) , v1hi2 );
        vst1q_u8( (uint8_t*)(v0l + i*4+3) , v0li3 );
        vst1q_u8( (uint8_t*)(v1l + i*4+3) , v1li3 );
        vst1q_u8( (uint8_t*)(v0h + i*4+3) , v0hi3 );
        vst1q_u8( (uint8_t*)(v1h + i*4+3) , v1hi3 );
    }
}

void btfy_gf256x2_batch64( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
    // // processing offset
    // uint8_t _a0[16];
    // uint8_t _a1[16];
    // int j=0;
    // for(int si=(int)n_stage-1; si>=0; si--) {
    //     uint16_t idx_si = idx_offset >> si;
    //     _a0[j] = idx_si&0xff;
    //     _a1[j] = idx_si>>8;
    //     j++;
    // }
    // uint8x16_t a0_u8x16 = vld1q_u8( _a0 );
    // uint8x16_t a1_u8x16 = vld1q_u8( _a1 );
    // uint8x16_t a0 = cidx_to_gf256x2_l( a0_u8x16 , a1_u8x16 );
    // uint8x16_t a1 = cidx_to_gf256x2_h( a1_u8x16 );

    for(int si=(int)n_stage-1; si>=0; si--) {
        unsigned unit = (1<<(si+1));
        unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        // uint8x16_t siv0 = vdupq_laneq_u8(a0, 0);
        // uint8x16_t siv1 = vdupq_laneq_u8(a1, 0);
        // a0 = vextq_u8(a0, a0, 1);
        // a1 = vextq_u8(a1, a1, 1);
        uint8x16_t siv0 = vdupq_n_u8(si_a[si]&0xff);
        uint8x16_t siv1 = vdupq_n_u8(si_a[si]>>8);

        if (num<=128) {
            for(unsigned j=0;j<num;j++) {
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j<<1] ) ^ siv0;
                bu_gf256x2_b64_neon( (uint8x16_t*)(gfv0 + j*unit*64) , (uint8x16_t*)(gfv1 + j*unit*64) ,
                                    (uint8x16_t*)(gfv0 + j*unit*64+unit*32) , (uint8x16_t*)(gfv1 + j*unit*64+unit*32) ,
                                    siv0j , siv1 , unit>>1 );
            }
        } else {
            uint16_t prev_j_7 = 0;
            for(unsigned j=0;j<num;j++) {
                uint16_t j_7 = j>>7;
                uint16_t j_rem = j&0x7f;
                if (prev_j_7 != j_7) {
                    uint16_t diff = j_7 ^ prev_j_7;
                    uint16_t diff_gf256x2 = cidx_to_gf256x2( diff );

                    siv0 = vdupq_n_u8( diff_gf256x2&0xff )^siv0;
                    siv1 = vdupq_n_u8( diff_gf256x2>>8 )^siv1;

                    prev_j_7 = j_7;
                }
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j_rem<<1] ) ^ siv0;

                bu_gf256x2_b64_neon( (uint8x16_t*)(gfv0 + j*unit*64) , (uint8x16_t*)(gfv1 + j*unit*64) ,
                                    (uint8x16_t*)(gfv0 + j*unit*64+unit*32) , (uint8x16_t*)(gfv1 + j*unit*64+unit*32) ,
                                    siv0j , siv1 , unit>>1 );
            }
        }
    }
}





static inline
void ibu_gf256x2_b64_neon( uint8x16_t * v0l , uint8x16_t * v1l , uint8x16_t *v0h ,  uint8x16_t *v1h , uint8x16_t a0 , uint8x16_t a1 , unsigned len )
{
	for(unsigned i=0;i<len;i++) {
        uint8x16_t v0li0 = vld1q_u8( (uint8_t*)(v0l + i*4) );
        uint8x16_t v1li0 = vld1q_u8( (uint8_t*)(v1l + i*4) );
        uint8x16_t v0hi0 = vld1q_u8( (uint8_t*)(v0h + i*4) );
        uint8x16_t v1hi0 = vld1q_u8( (uint8_t*)(v1h + i*4) );
        uint8x16_t v0li1 = vld1q_u8( (uint8_t*)(v0l + i*4 + 1) );
        uint8x16_t v1li1 = vld1q_u8( (uint8_t*)(v1l + i*4 + 1) );
        uint8x16_t v0hi1 = vld1q_u8( (uint8_t*)(v0h + i*4 + 1) );
        uint8x16_t v1hi1 = vld1q_u8( (uint8_t*)(v1h + i*4 + 1) );

        v0hi0 ^= v0li0;
        v1hi0 ^= v1li0;
        v0hi1 ^= v0li1;
        v1hi1 ^= v1li1;
        uint8x16x2_t vhi0_x_a = _gf256x2v_mul(v0hi0, v1hi0, a0, a1);
        uint8x16x2_t vhi1_x_a = _gf256x2v_mul(v0hi1, v1hi1, a0, a1);
        v0li0 ^= vhi0_x_a.val[0];
        v1li0 ^= vhi0_x_a.val[1];
        v0li1 ^= vhi1_x_a.val[0];
        v1li1 ^= vhi1_x_a.val[1];

        vst1q_u8( (uint8_t*)(v0l + i*4) , v0li0 );
        vst1q_u8( (uint8_t*)(v1l + i*4) , v1li0 );
        vst1q_u8( (uint8_t*)(v0h + i*4) , v0hi0 );
        vst1q_u8( (uint8_t*)(v1h + i*4) , v1hi0 );
        vst1q_u8( (uint8_t*)(v0l + i*4+1) , v0li1 );
        vst1q_u8( (uint8_t*)(v1l + i*4+1) , v1li1 );
        vst1q_u8( (uint8_t*)(v0h + i*4+1) , v0hi1 );
        vst1q_u8( (uint8_t*)(v1h + i*4+1) , v1hi1 );

        uint8x16_t v0li2 = vld1q_u8( (uint8_t*)(v0l + i*4 + 2) );
        uint8x16_t v1li2 = vld1q_u8( (uint8_t*)(v1l + i*4 + 2) );
        uint8x16_t v0hi2 = vld1q_u8( (uint8_t*)(v0h + i*4 + 2) );
        uint8x16_t v1hi2 = vld1q_u8( (uint8_t*)(v1h + i*4 + 2) );
        uint8x16_t v0li3 = vld1q_u8( (uint8_t*)(v0l + i*4 + 3) );
        uint8x16_t v1li3 = vld1q_u8( (uint8_t*)(v1l + i*4 + 3) );
        uint8x16_t v0hi3 = vld1q_u8( (uint8_t*)(v0h + i*4 + 3) );
        uint8x16_t v1hi3 = vld1q_u8( (uint8_t*)(v1h + i*4 + 3) );

        v0hi2 ^= v0li2;
        v1hi2 ^= v1li2;
        v0hi3 ^= v0li3;
        v1hi3 ^= v1li3;
        uint8x16x2_t vhi2_x_a = _gf256x2v_mul(v0hi2, v1hi2, a0, a1);
        uint8x16x2_t vhi3_x_a = _gf256x2v_mul(v0hi3, v1hi3, a0, a1);
        v0li2 ^= vhi2_x_a.val[0];
        v1li2 ^= vhi2_x_a.val[1];
        v0li3 ^= vhi3_x_a.val[0];
        v1li3 ^= vhi3_x_a.val[1];

        vst1q_u8( (uint8_t*)(v0l + i*4+2) , v0li2 );
        vst1q_u8( (uint8_t*)(v1l + i*4+2) , v1li2 );
        vst1q_u8( (uint8_t*)(v0h + i*4+2) , v0hi2 );
        vst1q_u8( (uint8_t*)(v1h + i*4+2) , v1hi2 );
        vst1q_u8( (uint8_t*)(v0l + i*4+3) , v0li3 );
        vst1q_u8( (uint8_t*)(v1l + i*4+3) , v1li3 );
        vst1q_u8( (uint8_t*)(v0h + i*4+3) , v0hi3 );
        vst1q_u8( (uint8_t*)(v1h + i*4+3) , v1hi3 );
    }
}



void ibtfy_gf256x2_batch64( uint8_t * gfv0, uint8_t * gfv1, unsigned n_stage , const uint16_t *si_a )
{
    if( 0 == n_stage ) return;
    // // processing offset
    // uint8_t _a0[16];
    // uint8_t _a1[16];
    // int j=0;
    // for(unsigned si=0; si<n_stage; si++) {
    //     uint16_t idx_si = idx_offset >> si;
    //     _a0[j] = idx_si&0xff;
    //     _a1[j] = idx_si>>8;
    //     j++;
    // }
    // uint8x16_t a0_u8x16 = vld1q_u8( _a0 );
    // uint8x16_t a1_u8x16 = vld1q_u8( _a1 );
    // uint8x16_t a0 = cidx_to_gf256x2_l( a0_u8x16 , a1_u8x16 );
    // uint8x16_t a1 = cidx_to_gf256x2_h( a1_u8x16 );

    for(unsigned si=0; si<n_stage; si++) {
        unsigned unit = (1<<(si+1));
        unsigned num = (1<<(n_stage-(si+1)));  // n_terms / unit

        // uint8x16_t siv0 = vdupq_laneq_u8(a0, 0);
        // uint8x16_t siv1 = vdupq_laneq_u8(a1, 0);
        // a0 = vextq_u8(a0, a0, 1);
        // a1 = vextq_u8(a1, a1, 1);
        uint8x16_t siv0 = vdupq_n_u8(si_a[si]&0xff);
        uint8x16_t siv1 = vdupq_n_u8(si_a[si]>>8);
        if (num<=128) {
            for(unsigned j=0;j<num;j++) {
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j<<1] ) ^ siv0;
                ibu_gf256x2_b64_neon( (uint8x16_t*)(gfv0 + j*unit*64) , (uint8x16_t*)(gfv1 + j*unit*64) ,
                                    (uint8x16_t*)(gfv0 + j*unit*64+unit*32) , (uint8x16_t*)(gfv1 + j*unit*64+unit*32) ,
                                    siv0j , siv1 , unit>>1 );
            }
        } else {
            uint16_t prev_j_7 = 0;
            for(unsigned j=0;j<num;j++) {
                uint16_t j_7 = j>>7;
                uint16_t j_rem = j&0x7f;
                if (prev_j_7 != j_7) {
                    uint16_t diff = j_7 ^ prev_j_7;
                    uint16_t diff_gf256x2 = cidx_to_gf256x2( diff );

                    siv0 = vdupq_n_u8( diff_gf256x2&0xff )^siv0;
                    siv1 = vdupq_n_u8( diff_gf256x2>>8 )^siv1;

                    prev_j_7 = j_7;
                }
                uint8x16_t siv0j = vdupq_n_u8( _cidx_to_gf256[j_rem<<1] ) ^ siv0;

                ibu_gf256x2_b64_neon( (uint8x16_t*)(gfv0 + j*unit*64) , (uint8x16_t*)(gfv1 + j*unit*64) ,
                                    (uint8x16_t*)(gfv0 + j*unit*64+unit*32) , (uint8x16_t*)(gfv1 + j*unit*64+unit*32) ,
                                    siv0j , siv1 , unit>>1 );
            }
        }
    }
}




