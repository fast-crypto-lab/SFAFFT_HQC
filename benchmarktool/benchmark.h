/*
 * $Id: benchmark.h 1271 2008-06-08 08:06:13Z owenhsin $
 */

#ifndef BENCHMARK_H
#define BENCHMARK_H

// clock_gettime / CLOCK_MONOTONIC are POSIX, invisible under a strict -std=c99
// unless this is set before the first system header. This only helps when
// benchmark.h is the first include; when a .c pulls in other headers first, the
// build must pass -D_POSIX_C_SOURCE=199309L on the command line (the hqc-fft
// Makefile's CYCLES=systime does).
#if defined(CONFIG_BENCH_SYSTIME) && !defined(_POSIX_C_SOURCE)
#define _POSIX_C_SOURCE 199309L
#endif

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <inttypes.h>

// #define CONFIG_BENCH_SYSTIME

#if defined(CONFIG_BENCH_SYSTIME)
#include <time.h>
#define BENCH_UNIT "ns"
#else
#define BENCH_UNIT "cycles"
#endif



#ifdef __cplusplus
extern "C"
{
#endif


#define RECMAX 6

#define BENCHMARK(bm,call) do { \
        bm_start(&(bm)); \
        call; \
        bm_stop(&(bm)); \
    } while (0)

struct benchmark {
    uint64_t start;
    uint64_t stop;
    double record[RECMAX];
    double acc;
    int currec;
    int count;
};


#ifdef __cplusplus
}
#endif


#define _M1CYCLES_

#if defined(_APPLE_SILICON_)&&defined(_M1CYCLES_)
#include "m1cycles.h"
#endif

#if defined(CONFIG_BENCH_SYSTIME)
// Wall-clock nanoseconds from a monotonic clock. rdtsc() keeps its name so
// REC_TIMING and bm_* are identical in both modes; only the unit differs
// (BENCH_UNIT), and a delta of two readings is elapsed nanoseconds. Usable
// without a cycle counter or the enable_ccr module, and fine-grained enough
// for the sub-stage profiling in profile.h.
static inline uint64_t rdtsc(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec;
}
#elif defined(__aarch64__)
static inline uint64_t rdtsc(void) {
    uint64_t val;
    #if defined(_APPLE_SILICON_)
    #if defined(_M1CYCLES_)
    return __m1_rdtsc();
    #else
    // counter-timer virtual count register
    // better than nothing.
    __asm__ __volatile__ ("mrs %0, cntvct_el0" : "=r" (val));
    #endif
    #else
    // performance monitors cycle count register. likely to be banned in user space.
    // see https://github.com/mupq/pqax/tree/main/enable_ccr
    __asm__ __volatile__ ("mrs %0, PMCCNTR_EL0" : "=r" (val));
    #endif  // _APPLE_SILICON_
    return val;
}
#else
/* Copied from http://en.wikipedia.org/wiki/RDTSC */
static inline uint64_t rdtsc(void) {
    uint32_t lo, hi;
    /* We cannot use "=A", since this would use %rax on x86_64 */
    __asm__ __volatile__ ("rdtsc" : "=a" (lo), "=d" (hi));
    return (uint64_t)hi << 32 | lo;
}
#endif  // CONFIG_BENCH_SYSTIME / __aarch64__



static inline void
bm_init(struct benchmark *bm) {
    if (NULL != bm ) memset(bm, 0, sizeof(*bm));
    #if defined(_APPLE_SILICON_)&&defined(_M1CYCLES_)
    __m1_setup_rdtsc();
    #endif
}

static inline void
bm_start(struct benchmark *bm) {
    bm->start = rdtsc();
}

static inline void
bm_stop(struct benchmark *bm) {
    bm->stop = rdtsc();
    bm->record[bm->currec] = bm->stop - bm->start;
    bm->acc += bm->record[bm->currec];
    bm->currec = (bm->currec + 1) % RECMAX;
    ++bm->count;
}

static inline void
bm_dump(char *buf, size_t bufsize, const struct benchmark *bm) {
    int i;
    size_t len;
    const char *unit = BENCH_UNIT;
    const int prec = 0;

    len = snprintf(buf, bufsize, "%.*lf (%s, avg. of %d):", prec, bm->acc / bm->count, unit, bm->count);
    buf += len;
    bufsize -= len;
    for (i = 0; i < RECMAX; ++i) {
        len = snprintf(buf, bufsize, " %.0lf", bm->record[i]);
        buf += len;
        bufsize -= len;
    }
}

static
int _cmp_u64(const void *_a, const void *_b) {
    uint64_t a = *(const uint64_t *)_a;
    uint64_t b = *(const uint64_t *)_b;
    if ( a > b ) {
        return 1;
    } else if ( a == b ) {
        return 0;
    } else {
        return -1;
    }
}

static inline
void report(char *buf, size_t bufsize, uint64_t *recs, unsigned len) {
    qsort((void *)recs, len, sizeof(uint64_t), _cmp_u64);
    uint64_t sum = 0;
    for (unsigned i = 0; i < len; i++) {
        sum += recs[i];
    }
#if 1
    snprintf(buf, bufsize, " %lf %s /%d (%" PRIu64 ",%" PRIu64 ",%" PRIu64 ")", ((double)sum) / ((double)len), BENCH_UNIT, len, recs[len / 4], recs[len / 2], recs[len / 2 + len / 4]);
#else
    snprintf(buf,bufsize," %" PRIu64 " /%u (%" PRIu64 ",%" PRIu64 ",%" PRIu64 ")",recs[len / 2],len,recs[len / 4],recs[len / 2],recs[len / 2 + len / 4]);
#endif
}

#define REC_TIMING(recs,len,call) do { \
        recs[*len]=rdtsc(); \
        call; \
        recs[*len]=rdtsc()-recs[*len]; \
        (*len)++; \
    } while (0)

#endif /* BENCHMARK_H */

