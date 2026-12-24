//
//
// public domain

#include "parameters.h"
#include <stddef.h>
#include <stdint.h>
#include "gfmul_fft.h"
#include "ringmul.h"

#include <string.h>

void fafft_input(uint32_t * a_out, const uint8_t * a_in)
{
	uint8_t a_padded[4608] = { 0 };
	memcpy(a_padded, a_in, VEC_N_SIZE_BYTES);
	ringmul_mp65536_input_4608U8(a_out, a_padded);
}

void fafft_output(uint8_t * c, const uint32_t * a, const uint32_t * b)
{
	ringmul_mp65536_mul((uint32_t *)c, a, b);
}

void crt_combine(uint8_t *c, const uint8_t *a, const uint8_t *b,
                 const uint32_t *a_fft, const uint32_t *b_fft)
{
	uint32_t product_fft[65536 / 32];
	uint8_t product_8192[8192 / 8];

	ringmul_mp65536_mul(product_fft, a_fft, b_fft);
	ringmul_mul_1024(product_8192, a, b);
	icrt_rmp65536_r8192(c, product_fft, product_8192);
}

void crt_full(uint8_t *c, const uint8_t *a, const uint8_t *b)
{
	uint32_t a_fft[65536 / 32];
	uint32_t b_fft[65536 / 32];

	fafft_input(a_fft, a);
	fafft_input(b_fft, b);
	crt_combine(c, a, b, a_fft, b_fft);
}
