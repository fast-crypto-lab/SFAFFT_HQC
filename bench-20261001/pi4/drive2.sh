#!/bin/bash
# pi4, second pass: our polymul sweeps (hal.o restored, gcc on aarch64) and the [CCPY26] A72 baseline
B=~/sfafft-bench-20261001; R=$B/results; cd $B || exit 1
export ALLOW_NOISY=1
log() { echo "=== $(date +%T) $*" | tee -a $R/DRIVER2.log; }
run() { log "$*"; "$@" >> $R/DRIVER2.log 2>&1 || echo "!!! step failed: $*" | tee -a $R/DRIVER2.log; }
: > $R/DRIVER2.log
rm -rf $R/polymul $R/polymul-ref
run env OUT=$R/polymul ./benchmarktool/bench_run_polymul.sh
run env LIBS="gf264_sfafft/ref gf256x2_sfafft/ref" OUT=$R/polymul-ref ./benchmarktool/bench_run_polymul.sh
# ---- [CCPY26] fft_a72: gf2x-test (vect_mul) and hqc-test (KEM), 3 repeats, pinned, ASLR off
C=$R/ccpy26; rm -rf $C; mkdir -p $C
{ echo "repo: https://github.com/ChunTaoPengim/HQC_with_addFFT_tches2026"; (cd ~/ccpy26 && git log -1 --format='commit: %H %ad' --date=short); echo "target: fft_a72 (TARGET=fft_a72, their Makefile: -O3 -march=native, gcc $(gcc -dumpfullversion))"; echo "cycles: perf_event_open via their hal.c (-DPERF_CYCLES)"; echo "method: 3 runs, pinned to CPU 0, setarch -R; take the minimum"; } > $C/env.txt
cd ~/ccpy26/hqc-fft
for proj in hqc-1 hqc-3 hqc-5; do
  log "ccpy26 fft_a72 $proj"
  make clean >/dev/null 2>&1
  make TARGET=fft_a72 PROJ=$proj > $C/build-$proj.log 2>&1 || { echo "!!! ccpy26 build failed $proj" | tee -a $R/DRIVER2.log; continue; }
  for r in 1 2 3; do
    setarch aarch64 -R taskset -c 0 ./bin/gf2x-test > $C/gf2x-$proj-run$r.txt 2>&1
    setarch aarch64 -R taskset -c 0 ./bin/hqc-test  > $C/hqc-$proj-run$r.txt  2>&1
  done
  grep -h "vect_mul cycles" $C/gf2x-$proj-run*.txt | tee -a $R/DRIVER2.log
  grep -h "keygen cycles\|  enc cycles\|  dec cycles" $C/hqc-$proj-run*.txt | tee -a $R/DRIVER2.log
done
make clean >/dev/null 2>&1
# ---- [CCPY26] library sweep (lengths), gcc instead of their default clang
log "ccpy26 bitpolymul/gf256x2_neon polymul-addfft-benchmark"
cd ~/ccpy26/bitpolymul/gf256x2_neon && make clean >/dev/null 2>&1
if make CC=gcc LD=gcc polymul-addfft-benchmark > $C/lib-build.log 2>&1; then
  for r in 1 2 3; do setarch aarch64 -R taskset -c 0 ./polymul-addfft-benchmark > $C/lib-run$r.txt 2>&1; done
  head -30 $C/lib-run1.txt >> $R/DRIVER2.log
else echo "!!! ccpy26 lib build failed" | tee -a $R/DRIVER2.log; fi
make clean >/dev/null 2>&1
log "ALL DONE"; touch $R/DONE2
