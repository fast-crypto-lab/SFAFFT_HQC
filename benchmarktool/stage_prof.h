/*
 * stage_prof.h -- per-stage cycle accumulators for the polynomial multiplication.
 *
 *   library side  PROF_STAGE(id, call) adds the cycles taken by `call` to
 *                 prof_cycles[id]. Nothing else: no sampling, no storage, no
 *                 reporting. With _PROFILE_ undefined it is just `call`.
 *
 *   measuring side (tests/polymul-profile-test.c) reads prof_cycles[] before
 *                 and after each multiplication it times, keeps as many samples
 *                 as it wants, and computes its own statistics.
 *
 * The library sources include this header only under _PROFILE_ (the `make
 * profile` target), so a plain build neither needs the benchmark include path
 * nor changes its object code.
 *
 * prof_cycles[] is a weak definition so that every program linking an
 * instrumented library finds it without defining it itself.
 */
#ifndef STAGE_PROF_H
#define STAGE_PROF_H

#include <stdint.h>

/* stages of polymul_fafft(), in execution order */
enum {
    PROF_BC = 0,   /* basis conversion of one operand            (run per operand) */
    PROF_ENCODE,   /* Encode of one operand                      (run per operand) */
    PROF_BTFY,     /* forward butterflies of one operand         (run per operand) */
    PROF_PTMUL,    /* point-wise multiplication                                   */
    PROF_IBTFY,    /* inverse butterflies                                         */
    PROF_DECODE,   /* Decode                                                      */
    PROF_IBC,      /* inverse basis conversion                                    */
    PROF_STAGES
};

#if defined(_PROFILE_)

#include "benchmark.h"

__attribute__((weak)) uint64_t prof_cycles[PROF_STAGES];

#define PROF_STAGE(id, call) do { \
        uint64_t _prof_t0 = rdtsc(); \
        call; \
        prof_cycles[(id)] += rdtsc() - _prof_t0; \
    } while (0)

#else

#define PROF_STAGE(id, call) do { call; } while (0)

#endif

#endif /* STAGE_PROF_H */
