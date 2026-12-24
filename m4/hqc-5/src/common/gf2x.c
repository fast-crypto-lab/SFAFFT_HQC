#include "gf2x.h"
#include "parameters.h"
#include "reduce.h"
#include "polymul_batch64.h"

#include <stddef.h>
#include <stdint.h>
#include <string.h>

#define BATCH64_TRANSFORM_U64 (POLYMUL_BATCH64_TRANSFORM_BYTES / sizeof(uint64_t))
#define BATCH64_PRODUCT_U32 (POLYMUL_BATCH64_TRANSFORM_BYTES / sizeof(uint32_t))

/**
 * @brief Multiply two polynomials modulo \f$ X^n - 1\f$.
 *
 * This functions multiplies polynomials <b>v1</b> and <b>v2</b>.
 * The multiplication is done modulo \f$ X^n - 1\f$.
 *
 * @param[out] o Product of <b>v1</b> and <b>v2</b>
 * @param[in] v1 Pointer to the first polynomial
 * @param[in] v2 Pointer to the second polynomial
 */
void PQCLEAN_HQC256_CLEAN_vect_mul(uint64_t *o, const uint64_t *v1, const uint64_t *v2) {
	uint64_t v1_fft[BATCH64_TRANSFORM_U64];
	uint64_t v2_fft[BATCH64_TRANSFORM_U64];
	uint32_t product[BATCH64_PRODUCT_U32];

	polymul_batch64_transform(v1_fft, (const uint8_t *)v1, VEC_N_SIZE_BYTES);
	polymul_batch64_transform(v2_fft, (const uint8_t *)v2, VEC_N_SIZE_BYTES);
	polymul_batch64_mul((uint8_t *)product, v1_fft, v2_fft);
	reduce((uint32_t *)o, product);
}
void PQCLEAN_HQC256_CLEAN_vect_mul_2(uint64_t *u, uint64_t* tmp2, const uint64_t *r2, const uint64_t *h, const uint64_t *s)
{
	uint64_t h_fft[BATCH64_TRANSFORM_U64];
	uint64_t s_fft[BATCH64_TRANSFORM_U64];
	uint64_t r2_fft[BATCH64_TRANSFORM_U64];
	uint32_t product[BATCH64_PRODUCT_U32];

	polymul_batch64_transform(h_fft, (const uint8_t *)h, VEC_N_SIZE_BYTES);
	polymul_batch64_transform(s_fft, (const uint8_t *)s, VEC_N_SIZE_BYTES);
	polymul_batch64_transform(r2_fft, (const uint8_t *)r2, VEC_N_SIZE_BYTES);
	polymul_batch64_mul((uint8_t *)product, r2_fft, h_fft);
	reduce((uint32_t *)u, product);
	polymul_batch64_mul((uint8_t *)product, r2_fft, s_fft);
	reduce((uint32_t *)tmp2, product);
}
