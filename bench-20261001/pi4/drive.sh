#!/bin/bash
# serial benchmark driver for pi4 (Raspberry Pi 4, Cortex-A72); no turbo knob -> ALLOW_NOISY=1
cd ~/sfafft-bench-20261001 || exit 1
R=results; mkdir -p $R; : > $R/DRIVER.log
export ALLOW_NOISY=1
run() { echo "=== $(date +%T) $*" | tee -a $R/DRIVER.log; "$@" >> $R/DRIVER.log 2>&1 || echo "!!! step failed: $*" | tee -a $R/DRIVER.log; }
run env WHAT=kem OUT=$R/kem          ./benchmarktool/bench_run.sh
run env WHAT=mul OUT=$R/mul          ./benchmarktool/bench_run.sh
run env WHAT=kem PROFILE=1 OUT=$R/kem-prof ./benchmarktool/bench_run.sh
run env WHAT=mul CONFIGS="gf264_sfafft/ref gf256x2_sfafft/ref" OUT=$R/mul-ref ./benchmarktool/bench_run.sh
run env WHAT=kem CONFIGS="gf264_sfafft/ref gf256x2_sfafft/ref" OUT=$R/kem-ref ./benchmarktool/bench_run.sh
run env OUT=$R/polymul      ./benchmarktool/bench_run_polymul.sh
run env LIBS="gf264_sfafft/ref gf256x2_sfafft/ref" OUT=$R/polymul-ref ./benchmarktool/bench_run_polymul.sh
echo "=== $(date +%T) ALL DONE" | tee -a $R/DRIVER.log; touch $R/DONE
