#ifndef _CIDX_TO_GF256X2_GFNI_H_
#define _CIDX_TO_GF256X2_GFNI_H_


#include <stdint.h>
#include <immintrin.h>

#ifdef  __cplusplus
extern  "C" {
#endif

static inline
__m256i cidx_to_gf256( __m256i cidx )
{
    __m256i mat = _mm256_set1_epi64x( 0x170de7e26122492ULL );
    return _mm256_gf2p8affine_epi64_epi8( cidx , mat , 0 );
}

static inline
__m256i cidx_to_gf256x2_l_from_idxh( __m256i cidx_h )
{
    __m256i mat10 = _mm256_set1_epi64x( 0xd99b2e8f29bb01ULL );
    return _mm256_gf2p8affine_epi64_epi8( cidx_h , mat10 , 0 );
}

static inline
__m256i cidx_to_gf256x2_l( __m256i cidx_l , __m256i cidx_h )
{
    __m256i mat10 = _mm256_set1_epi64x( 0xd99b2e8f29bb01ULL );
    return _mm256_gf2p8affine_epi64_epi8( cidx_h , mat10 , 0 ) ^ cidx_to_gf256(cidx_l);
}

static inline
__m256i cidx_to_gf256x2_h( __m256i cidx_h ) { return cidx_to_gf256(cidx_h); }


#ifdef  __cplusplus
}
#endif


#endif
