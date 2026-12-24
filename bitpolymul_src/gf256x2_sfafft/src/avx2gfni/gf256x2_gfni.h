#ifndef _GF256X2_GFNI_H_
#define _GF256X2_GFNI_H_


#include <stdint.h>
#include <immintrin.h>

#ifdef  __cplusplus
extern  "C" {
#endif


typedef struct {
__m256i v0;
__m256i v1;
} ymm_gf256x2_t;


// gf256x2 multiplication using gfni:

inline __attribute__((always_inline))
ymm_gf256x2_t gf256x2_mul_avx2gfni( __m256i aa0 , __m256i aa1 , __m256i bb0 , __m256i bb1 , __m256i _0x20 )
{
    __m256i rr2 = _mm256_gf2p8mul_epi8(aa1, bb1);
    __m256i rr0 = _mm256_gf2p8mul_epi8(aa0, bb0);
    __m256i rr1 = _mm256_gf2p8mul_epi8(aa0^aa1, bb0^bb1)^rr0;
    rr0 ^= _mm256_gf2p8mul_epi8(rr2, _0x20);

    ymm_gf256x2_t res;
    res.v0 = rr0;
    res.v1 = rr1;
    return res;
}

#ifdef  __cplusplus
}
#endif


#endif
