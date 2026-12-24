/*
 * Per-stage profile of polymul_addfft(). Build with `make profile`, which
 * defines _PROFILE_ for the library so that its stages accumulate into
 * prof_cycles[] (benchmark/stage_prof.h). This program owns the sampling: it
 * reads the accumulators around every multiplication and reports the median
 * (and quartiles) per stage over TEST_NUM multiplications.
 */
#include <stdlib.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>

#include "polymul.h"

#if !defined(_PROFILE_)
#error "build this program with `make profile` (-D_PROFILE_)"
#endif
#include "stage_prof.h"
#include "benchmark.h"

#define TEST_NUM (1000)

static const char *stage_name[PROF_STAGES] = {
    "bc", "encode", "btfy", "pt mul", "ibtfy", "decode", "ibc",
};

/* cycles per multiplication, one sample per run; static: PROF_STAGES x TEST_NUM x 8 bytes */
static uint64_t rec[PROF_STAGES][TEST_NUM];
static uint64_t rec_total[TEST_NUM];

void profile_polymul(unsigned len_u64)
{
    uint64_t a[POLYMUL_MAX_INPUT_U64];
    uint64_t b[POLYMUL_MAX_INPUT_U64];
    uint64_t c1[POLYMUL_MAX_INPUT_U64 * 2];
    uint64_t before[PROF_STAGES];
    char mesg[256];

    if (len_u64 > POLYMUL_MAX_INPUT_U64) {
        printf("polynomial size > MAX_INPUT_U64(%d)\n", POLYMUL_MAX_INPUT_U64);
        return;
    }
    printf("profiling polymul() for input size %u u64, %d runs\n", len_u64, TEST_NUM);
    printf("(cycles per multiplication; bc/encode/btfy cover both operands)\n");

    for (int j = 0; j < TEST_NUM; j++) {
        for (unsigned i = 0; i < len_u64; i++) {
            a[i] = ((uint64_t)rand()) ^ (((uint64_t)rand()) << 32);
            b[i] = ((uint64_t)rand()) ^ (((uint64_t)rand()) << 32);
        }
        memcpy(before, prof_cycles, sizeof(before));
        uint64_t t0 = rdtsc();
        polymul_addfft(c1, a, b, len_u64 * 8);
        rec_total[j] = rdtsc() - t0;
        for (int s = 0; s < PROF_STAGES; s++) {
            rec[s][j] = prof_cycles[s] - before[s];
        }
    }

    for (int s = 0; s < PROF_STAGES; s++) {
        report(mesg, sizeof(mesg), rec[s], TEST_NUM);
        printf("PROF %-6s: %s\n", stage_name[s], mesg);
    }
    report(mesg, sizeof(mesg), rec_total, TEST_NUM);
    printf("PROF %-6s: %s\n", "total", mesg);
    printf("\n");
}

int main(void)
{
    profile_polymul(256);
    profile_polymul(512);
    profile_polymul(1024);
    return 0;
}
