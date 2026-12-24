#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "hal.h"
#include "parameters.h"
#include "gf2x.h"
#include "reduce.h"

static uint64_t random_word(void) {
    static uint64_t state = UINT64_C(0x4d595df4d0f33173);
    state ^= state >> 12;
    state ^= state << 25;
    state ^= state >> 27;
    return state * UINT64_C(0x2545f4914f6cdd1d);
}

static void schoolbook_mul(uint32_t *r, const uint32_t *a, const uint32_t *b, size_t n) {
    memset(r, 0, 2 * n * sizeof(*r));
    for (size_t i = 0; i < n; i++) {
        for (unsigned bit = 0; bit < 32; bit++) {
            uint32_t mask = UINT32_C(0) - ((a[i] >> bit) & 1U);
            if (bit == 0) {
                for (size_t j = 0; j < n; j++) {
                    r[i + j] ^= b[j] & mask;
                }
            } else {
                for (size_t j = 0; j < n; j++) {
                    r[i + j] ^= (b[j] << bit) & mask;
                    r[i + j + 1] ^= (b[j] >> (32 - bit)) & mask;
                }
            }
        }
    }
}

static int test_multiplication(void) {
    uint64_t a[VEC_N_SIZE_64] = {0};
    uint64_t b[VEC_N_SIZE_64] = {0};
    uint64_t actual[VEC_N_SIZE_64] = {0};
    uint64_t product[VEC_N_SIZE_64 * 2] = {0};
    uint64_t expected[VEC_N_SIZE_64] = {0};

    for (size_t i = 0; i < VEC_N_SIZE_64; i++) {
        a[i] = random_word();
        b[i] = random_word();
    }
    if (PARAM_N % 64 != 0) {
        uint64_t mask = (UINT64_C(1) << (PARAM_N % 64)) - 1;
        a[VEC_N_SIZE_64 - 1] &= mask;
        b[VEC_N_SIZE_64 - 1] &= mask;
    }

    PQCLEAN_HQC192_CLEAN_vect_mul(actual, a, b);
    schoolbook_mul((uint32_t *)product, (const uint32_t *)a,
                   (const uint32_t *)b, VEC_N_SIZE_64 * 2);
    reduce((uint32_t *)expected, (const uint32_t *)product);

    for (size_t i = 0; i < VEC_N_SIZE_64; i++) {
        if (actual[i] != expected[i]) {
            char message[128];
            snprintf(message, sizeof(message),
                     "FAIL index=%lu actual=%08lx%08lx expected=%08lx%08lx",
                     (unsigned long)i,
                     (unsigned long)(actual[i] >> 32), (unsigned long)(uint32_t)actual[i],
                     (unsigned long)(expected[i] >> 32), (unsigned long)(uint32_t)expected[i]);
            hal_send_str(message);
            return 1;
        }
    }

    hal_send_str("random multiplication vs schoolbook: PASS");
    hal_send_str("\n*** ALL GOOD ***\n");
    return 0;
}

int main(void) {
    hal_setup(CLOCK_BENCHMARK);
    return test_multiplication();
}
