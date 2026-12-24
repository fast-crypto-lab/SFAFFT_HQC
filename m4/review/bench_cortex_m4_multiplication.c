/* Host verifies each output digest against independent polynomial multiplication. */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "gf2x.h"
#include "hal.h"
#include "parameters.h"
#include "sha2.h"

#if HQC_LEVEL == 1
#include "ringmul.h"
#define INPUT_BYTES 2240
#define SHORT_BITS 16384
#define TRANSFORM_INPUT ringmul_mp32768_input_2240U8
#define TRANSFORM_MUL ringmul_mp32768_mul
#define VECT_MUL PQCLEAN_HQC128_CLEAN_vect_mul
#elif HQC_LEVEL == 3
#include "ringmul.h"
#define INPUT_BYTES 4608
#define SHORT_BITS 32768
#define TRANSFORM_INPUT ringmul_mp65536_input_4608U8
#define TRANSFORM_MUL ringmul_mp65536_mul
#define VECT_MUL PQCLEAN_HQC192_CLEAN_vect_mul
#elif HQC_LEVEL == 5
#define INPUT_BYTES 8192
#define VECT_MUL PQCLEAN_HQC256_CLEAN_vect_mul
#else
#error "HQC_LEVEL must be 1, 3, or 5"
#endif

#ifndef MULTIPLICATION_SAMPLES
#define MULTIPLICATION_SAMPLES 1000
#endif

static uint64_t a[INPUT_BYTES / 8], b[INPUT_BYTES / 8];
static uint32_t actual[INPUT_BYTES / 2] __attribute__((aligned(8)));
#if HQC_LEVEL != 5
static uint32_t a_fft[SHORT_BITS / 16], b_fft[SHORT_BITS / 16];
#endif

static uint32_t random_word(void) {
    static uint32_t state = 0x6d2b79f5;
    state ^= state << 13;
    state ^= state >> 17;
    state ^= state << 5;
    return state;
}

static void multiply(unsigned bits) {
#if HQC_LEVEL != 5
    if (bits == SHORT_BITS) {
        TRANSFORM_INPUT(a_fft, (const uint8_t *)a);
        TRANSFORM_INPUT(b_fft, (const uint8_t *)b);
        TRANSFORM_MUL(actual, a_fft, b_fft);
        return;
    }
#else
    (void)bits;
#endif
    VECT_MUL((uint64_t *)actual, a, b);
}

static int benchmark(unsigned bits) {
    uint32_t *aw = (uint32_t *)a, *bw = (uint32_t *)b;
    unsigned words = (bits + 31) / 32;
    char line[160], hex[65];
    uint8_t digest[32];
    size_t bytes = bits == PARAM_N ? VEC_N_SIZE_64 * 8 : bits / 4;
    for (unsigned run = 0; run < MULTIPLICATION_SAMPLES; run++) {
        memset(a, 0, sizeof a);
        memset(b, 0, sizeof b);
        for (unsigned i = 0; i < words; i++) {
            aw[i] = random_word();
            bw[i] = random_word();
        }
        if (bits % 32) {
            aw[words - 1] &= (UINT32_C(1) << (bits % 32)) - 1;
            bw[words - 1] &= (UINT32_C(1) << (bits % 32)) - 1;
        }
        memset(actual, 0, sizeof actual);
        uint64_t start = hal_get_time();
        multiply(bits);
        uint64_t cycles = hal_get_time() - start;
        sha256(digest, (const uint8_t *)actual, bytes);
        for (unsigned i = 0; i < sizeof digest; i++)
            snprintf(hex + 2 * i, 3, "%02x", digest[i]);
        snprintf(line, sizeof line, "SAMPLE bits=%u trial=%u cycles=%llu sha256=%s",
                 bits, run, (unsigned long long)cycles, hex);
        hal_send_str(line);
    }
    return 0;
}

int main(void) {
    hal_setup(CLOCK_BENCHMARK);
    hal_send_str("MULTIPLICATION BEGIN");
#if HQC_LEVEL != 5
    if (benchmark(SHORT_BITS)) goto done;
#endif
    if (benchmark(PARAM_N)) goto done;
    hal_send_str("MULTIPLICATION COMPLETE");
done:
    hal_send_str("MULTIPLICATION END");
    for (;;) {}
}
