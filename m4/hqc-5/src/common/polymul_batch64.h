#ifndef POLYMUL_BATCH64_H
#define POLYMUL_BATCH64_H

#include <stddef.h>
#include <stdint.h>

#define POLYMUL_BATCH64_INPUT_BYTES 8192
#define POLYMUL_BATCH64_TRANSFORM_BYTES (2 * POLYMUL_BATCH64_INPUT_BYTES)

void polymul_batch64_transform(uint64_t *out, const uint8_t *in, size_t in_bytes);
void polymul_batch64_mul(uint8_t *out, const uint64_t *a, const uint64_t *b);

#endif
