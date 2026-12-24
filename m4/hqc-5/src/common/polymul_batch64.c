#include "polymul_batch64.h"

#include <string.h>

#include "bc_64.h"
#include "btfy_gf2t16.h"
#include "dencoder_gf2t16.h"
#include "polyring_mul.h"

#define BATCH64_U64 (POLYMUL_BATCH64_INPUT_BYTES / sizeof(uint64_t))
#define BATCH64_BITSLICED_U32 (POLYMUL_BATCH64_TRANSFORM_BYTES / sizeof(uint32_t) / 2)

void polymul_batch64_transform(uint64_t *out, const uint8_t *in, size_t in_bytes) {
    uint64_t buffer[BATCH64_U64] = {0};
    uint32_t *out0 = (uint32_t *)out;
    uint32_t *out1 = out0 + BATCH64_BITSLICED_U32;

    memcpy(buffer, in, in_bytes);
    bc_64(buffer, BATCH64_U64);
    encode_gf2t16_hqc5(out0, out1, buffer);
    btfy_gf2t16_batch64_7stage(out0, out1);
}

void polymul_batch64_mul(uint8_t *out, const uint64_t *a, const uint64_t *b) {
    const uint32_t *a0 = (const uint32_t *)a;
    const uint32_t *a1 = a0 + BATCH64_BITSLICED_U32;
    const uint32_t *b0 = (const uint32_t *)b;
    const uint32_t *b1 = b0 + BATCH64_BITSLICED_U32;
    uint32_t c0[BATCH64_BITSLICED_U32];
    uint32_t c1[BATCH64_BITSLICED_U32];

    polyring_d64_mul_x32_bccc(c0, c1, a0, a1, b0, b1);
    polyring_d64_mul_x32_bcec(c0 + 512, c1 + 512,
                             a0 + 512, a1 + 512, b0 + 512, b1 + 512);
    polyring_d64_mul_x32_bc80(c0 + 1024, c1 + 1024,
                             a0 + 1024, a1 + 1024, b0 + 1024, b1 + 1024);
    polyring_d64_mul_x32_bca0(c0 + 1536, c1 + 1536,
                             a0 + 1536, a1 + 1536, b0 + 1536, b1 + 1536);
    ibtfy_gf2t16_batch64_7stage(c0, c1);
    decode_gf2t16_hqc5((uint64_t *)out, c0, c1);
    ibc_64(out, 2 * BATCH64_U64);
}
