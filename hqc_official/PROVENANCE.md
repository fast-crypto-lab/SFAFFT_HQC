# Provenance of this directory

This is a vendored copy of the official HQC implementation, not a pristine one:
it carries a few local changes, listed below. Recording them here is what lets a
reader diff this directory against upstream and see exactly what was touched.

## Upstream

    https://gitlab.com/pqc-hqc/hqc

    base commit  161cd4f  "Update sampling (#15)"   2026-02-10
    (rewritten upstream; now 6fd7ec3 "Update sampling", see below)

Note that the repository's default branch is `next-release`, not `main`;
`origin/main` carries only the `v5.0.0` tag from 2025-08-22. The base commit
above is on `next-release`, two commits after `v5.0.0`.

### Upstream history rewrite (checked 2026-09-30)

`next-release` has been rebased since this copy was taken and `161cd4f` no
longer exists there. The same change is now

    6fd7ec3  "Update sampling"   2026-02-10

which is three commits after `v5.0.0`, because `2b3414d` "Add NTL-based unit
tests for vect_mul" (2026-01-19) was placed before it. The commit after it,
`c522d55` "Update polynomial used in GF(2^8)" (2026-08-03), changes the field
of the Reed-Solomon code, so this copy is based on the last upstream commit
that still uses the `v5.0.0` field. Diffing this tree against `6fd7ec3` shows,
besides the local changes listed below, two kinds of differences that come
from the rewrite rather than from us:

- the files of the NTL unit-test commit are absent here (`CMakeLists.txt`,
  `README.md`, `tests/unit/CMakeLists.txt`, `tests/unit/tests_main.c`,
  `tests/unit/test_vect_mul.cpp`);
- `6fd7ec3` also rewrote the fixed-weight sampling loop to be branch-free
  (`is_less`/`is_equal` in `src/ref/vector.c` and
  `src/x86_64/avx256/vector.c`, with matching tests in
  `tests/unit/test_vector.c`). On 2026-09-30 these three files were replaced
  by their `6fd7ec3` versions, so this copy now carries the branch-free loop;
  the `ref` and `avx256` builds pass all 12 upstream tests (KATs, unit, API)
  afterwards. The KAT files and `src/common/symmetric.c` were identical to
  `6fd7ec3` already. The Arm tree in `hqc-fft/src/armv8` (Apple M1 and
  Cortex-A72 builds) keeps its own NEON `vector.c`; its sampling loop was
  brought to the same branch-free form on the same day, and the KATs of all
  `hqc-fft` targets (x86 natively, Arm cross-built under qemu-user) match
  `kats/ref/` for HQC-1, HQC-3 and HQC-5.

To see the local changes:

```bash
git clone https://gitlab.com/pqc-hqc/hqc.git /tmp/hqc && git -C /tmp/hqc checkout 6fd7ec3
diff -r --exclude=.git /tmp/hqc hqc_official
# expect the rewrite-related differences above in addition to the local changes
```

## Why this is a copy and not a submodule

No single upstream commit describes this tree. `161cd4f` (the sampling update)
and `8734860` (Make HQC compile on arm processor) are siblings, both children of
`3a0f86f`, and neither is an ancestor of the other; the changes below are needed
on top of either. A submodule pins one commit and cannot carry local changes, so
it would have to point at a fork rather than at upstream. A copy plus this file
keeps the provenance auditable without that machinery, and it survives being
downloaded as an archive, which matters for an artifact.

## Local changes

**`src/common/kem.c` -- aligned storage for the message buffer.** `m` in
`crypto_kem_enc()` and `m_prime` in `crypto_kem_dec()` are declared as
`uint64_t` arrays with a `uint8_t *` view, instead of `uint8_t` arrays cast to
`uint64_t *` at the call sites. `hqc_pke_encrypt()` and `hqc_pke_decrypt()` take
them as `uint64_t *`, and on ARMv7 the compiler may then emit LDRD/STRD, which
fault on an address a `uint8_t` array is not required to align. Reading a
`uint64_t` object through a `uint8_t *` is the direction the aliasing rules
allow; the cast upstream uses is the other one.

**`src/ref/hqc-1/parameters.h`, `hqc-3`, `hqc-5` -- `BITMASK` shifts `1ULL`.**
Upstream shifts `1UL`, which is 32 bits on a 32-bit target, so the mask is
undefined for shift counts of 32 and above.

**`src/ref/hqc.c`, `src/x86_64/common/hqc.c` -- the four `vect_mul()` calls
wrapped in `KEM_PROF_MUL()`.** Added 2026-10-01 for the revision: with
`-D_PROFILE_KEM_` (hqc-fft: `make PROFILE=1`) the macro accumulates the cycles
spent in polynomial multiplication so that `hqc-test` can report its share of
each KEM operation (Reviewer D, D6). Without that define the macro expands to
the bare call and the object code is unchanged; the `#include "kem_prof.h"` is
inside the same `#if`, so the upstream CMake build is unaffected.

**`src/ref/hqc.h`, `src/ref/parsing.h`, `src/ref/vector.h` -- `#include
<immintrin.h>` guarded by `#if defined(__i386__) || defined(__x86_64__)`.** The
reference implementation does not use x86 intrinsics, and the header does not
exist on Arm. This is upstream's own fix, taken verbatim from `8734860` "Make
HQC compile on arm processor". That commit is a sibling of the base commit
rather than an ancestor -- both are children of `3a0f86f` -- so it has to be
applied by hand. Only these three hunks are taken from it; the rest of `8734860`
adds `__APPLE__`/`arc4random_buf` paths to test and benchmark helpers this tree
does not build.

