/*
 * kem_prof.h -- cycles spent in polynomial multiplication inside the KEM.
 *
 * Reviewer D (TCHES 2027.1, D6) asked for the fraction of the end-to-end KEM
 * runtime attributable to polynomial multiplication. The multiplication is
 * called from hqc_pke_keygen / encrypt / decrypt; KEM_PROF_MUL() wraps each of
 * those calls and adds the elapsed cycles to one accumulator. The KEM
 * benchmark (hqc-fft/tests/hqc-test.c) reads the accumulator before and after
 * each KEM operation, so what it records per operation is exactly the
 * multiplication time of that operation, shared input transforms included.
 *
 * Only compiled in when _PROFILE_KEM_ is defined (hqc-fft: make PROFILE=1).
 * Otherwise KEM_PROF_MUL(call) is just `call` and the binary is unchanged.
 *
 * The accumulator is a weak definition so that every program linking a
 * KEM_PROF_MUL-instrumented hqc.c (hqc-test, hqc-kat, code-test) links without
 * defining it itself.
 */
#ifndef KEM_PROF_H
#define KEM_PROF_H

#if defined(_PROFILE_KEM_)

#include <stdint.h>
#include "benchmark.h"

__attribute__((weak)) uint64_t kem_prof_mul_cycles = 0;

#define KEM_PROF_MUL(call) do { \
        uint64_t _kem_prof_t0 = rdtsc(); \
        call; \
        kem_prof_mul_cycles += rdtsc() - _kem_prof_t0; \
    } while (0)

#else

#define KEM_PROF_MUL(call) do { call; } while (0)

#endif

#endif /* KEM_PROF_H */
