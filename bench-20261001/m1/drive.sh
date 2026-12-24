#!/bin/bash
# M1, second pass: our library sweep (gf264_sfafft/neon_pmull64, Table 3's 16384
# and 32768 columns) and the [CCPY26] M1 baseline from its public artifact
# (target fft_m1 for vect_mul and the KEM, gf264_neon's polymulfafft-benchmark
# for the library sweep). The first pass -- kem, kem-prof, mul -- was run by hand
# with benchmarktool/bench_run_m1.sh. Everything reads the kperf cycle counter,
# so the testers run under sudo; nothing is built as root.
#
#   ./bench-20261001/m1/drive.sh            # from anywhere; asks for the password once
#   CCPY=~/ccpy26 OPENSSL=/opt/homebrew/opt/openssl ./bench-20261001/m1/drive.sh
set -u
REPO=$(cd "$(dirname "$0")/../.." && pwd); cd "$REPO" || exit 1
R=$REPO/bench-20261001/m1
CCPY="${CCPY:-$HOME/ccpy26}"
OPENSSL="${OPENSSL:-$(brew --prefix openssl 2>/dev/null || echo /opt/homebrew/opt/openssl)}"
REPEAT="${REPEAT:-3}"
COOLDOWN="${COOLDOWN:-5}"
THERMAL_RETRY="${THERMAL_RETRY:-5}"
THERMAL_WAIT="${THERMAL_WAIT:-120}"
[ -f "$CCPY/hqc-fft/Makefile" ] || { echo "no [CCPY26] checkout at $CCPY; set CCPY" >&2; exit 1; }

sudo -v || exit 1
# keep the sudo timestamp alive for the whole pass
( while kill -0 $$ 2>/dev/null; do sudo -n true; sleep 50; done ) 2>/dev/null &
KEEPALIVE=$!; trap 'kill $KEEPALIVE 2>/dev/null' EXIT

log() { echo "=== $(date +%T) $*" | tee -a "$R/DRIVER2.log"; }
run() { log "$*"; "$@" >> "$R/DRIVER2.log" 2>&1 || echo "!!! step failed: $*" | tee -a "$R/DRIVER2.log"; }
thermal_wait() {
    waited=0
    while :; do
        level=$(sudo powermetrics --samplers thermal -n1 -i 200 2>/dev/null |
                sed -n 's/.*pressure level: *//p' | sed 's/[[:space:]]*$//' | tail -1)
        case "$level" in Nominal|"") return 0 ;; esac
        [ "$waited" -ge "$THERMAL_WAIT" ] && { log "thermal: still $level after ${waited}s"; return 1; }
        sleep "$THERMAL_RETRY"; waited=$((waited + THERMAL_RETRY))
    done
}
: > "$R/DRIVER2.log"

# ---- ours: library sweep. gf264_sfafft only: gf256x2_sfafft/neon is the Pi 4's
# library, and update_experiment_tables.py would file an M1 run of it under the Pi 4.
rm -rf "$R/polymul"
run env LIBS="gf264_sfafft/neon_pmull64" REPEAT="$REPEAT" OUT="$R/polymul" ./benchmarktool/bench_run_polymul.sh

# ---- [CCPY26] fft_m1: gf2x-test (vect_mul) and hqc-test (KEM)
C=$R/ccpy26; rm -rf "$C"; mkdir -p "$C"
{ echo "repo:    https://github.com/ChunTaoPengim/HQC_with_addFFT_tches2026"
  (cd "$CCPY" && git log -1 --format='commit:  %H %ad' --date=short)
  echo "target:  fft_m1 (its Makefile: -O3 -mcpu=apple-m1 -mtune=apple-m1), cc: $(gcc --version 2>/dev/null | head -1)"
  echo "cycles:  kperf via its benchmark/m1cycles.c, under sudo"
  echo "os:      macOS $(sw_vers -productVersion) ($(sw_vers -buildVersion)), $(sysctl -n machdep.cpu.brand_string)"
  echo "method:  $REPEAT runs, not pinned (macOS has no affinity), ASLR on, ${COOLDOWN}s cooldown + Nominal thermal"
  echo "         pressure before each run; per run the tester's median (KEM: the Keygen/Encaps/Decaps"
  echo "         lines, not the cached-key 'c ...' ones), then the minimum over runs; the library"
  echo "         sweep (polymulfafft-benchmark) prints only means"
} > "$C/env.txt"
cd "$CCPY/hqc-fft" || exit 1
for proj in hqc-1 hqc-3 hqc-5; do
    log "ccpy26 fft_m1 $proj"
    make clean >/dev/null 2>&1
    make TARGET=fft_m1 PROJ=$proj > "$C/build-$proj.log" 2>&1 || { log "!!! ccpy26 build failed $proj"; continue; }
    for r in $(seq 1 "$REPEAT"); do
        sleep "$COOLDOWN"; thermal_wait
        sudo ./bin/gf2x-test > "$C/gf2x-$proj-run$r.txt" 2>&1
        sleep "$COOLDOWN"; thermal_wait
        sudo ./bin/hqc-test  > "$C/hqc-$proj-run$r.txt"  2>&1
    done
    grep -h "^result:" "$C"/gf2x-$proj-run*.txt | tee -a "$R/DRIVER2.log"
    grep -h -E "^(Keygen|Encaps|Decaps):|^TEST" "$C"/hqc-$proj-run*.txt | tee -a "$R/DRIVER2.log"
done
make clean >/dev/null 2>&1

# ---- [CCPY26] library sweep (256 and 512 u64 = Table 3's 16384 and 32768 columns)
log "ccpy26 bitpolymul/gf264_neon polymulfafft-benchmark"
cd "$CCPY/bitpolymul/gf264_neon" || exit 1
make clean >/dev/null 2>&1
if make LIBPATH="-L$OPENSSL/lib" polymulfafft-benchmark > "$C/lib-build.log" 2>&1; then
    for r in $(seq 1 "$REPEAT"); do
        sleep "$COOLDOWN"; thermal_wait
        sudo ./polymulfafft-benchmark > "$C/lib-run$r.txt" 2>&1
    done
    grep -h -E "^benchmark" "$C"/lib-run1.txt | cut -c1-80 | tee -a "$R/DRIVER2.log"
else
    log "!!! ccpy26 lib build failed (see $C/lib-build.log)"
fi
make clean >/dev/null 2>&1

cd "$REPO" && run python3 paper3/scripts/ccpy26_results.py "$C" neon_pmull64
log "ALL DONE"; touch "$R/DONE2"
