#!/bin/bash
# bench_run.sh for Apple Silicon. Same matrix, same WHAT modes, same output
# files -- env.txt, raw.log, results.tsv, results.csv, table.tex -- so both feed
# bench_archive_results.sh. Runs from anywhere, the repository root included:
#
#   sudo -v && ./benchmarktool/bench_run_m1.sh              # KEM
#   WHAT=mul ./benchmarktool/bench_run_m1.sh                # vect_mul
#   CONFIGS="gf264_sfafft/neon_pmull64" PROJS=hqc-1 ./benchmarktool/bench_run_m1.sh
#   CYCLES=systime ./benchmarktool/bench_run_m1.sh          # ns, and no sudo needed
#   PROFILE=1 ./benchmarktool/bench_run_m1.sh               # + polymul cycles inside each KEM op (see bench_run.sh)
#
# macOS differs from Linux in ways that matter here:
#
#   1. The cycle counter goes through kperf (benchmark/m1cycles.c), which only
#      root may configure, so measurement runs under sudo. The build does not.
#      CYCLES=systime reads clock_gettime instead and needs no privilege.
#   2. There is no CPU affinity and no setarch, so nothing is pinned and ASLR
#      stays on. env.txt records that; medians move between runs more than they
#      do on Linux, which is what REPEAT is for.
#   3. Turbo and SMT have no user-visible knobs -- Apple Silicon has neither --
#      so bench_quiesce.sh does not apply.
#   4. A fanless Mac throttles under a long sweep. COOLDOWN seconds of idle are
#      inserted between configurations, and each measurement then waits for the
#      thermal pressure to read Nominal, giving up after THERMAL_WAIT seconds.

set -u

HERE=$(cd "$(dirname "$0")" && pwd)
HQCFFT="${HQCFFT:-$HERE/../hqc-fft}"
[ -f "$HQCFFT/Makefile" ] && grep -q '^TARGET' "$HQCFFT/Makefile" 2>/dev/null || {
    echo "no hqc-fft at $HQCFFT; set HQCFFT to it" >&2; exit 1; }

[ "$(uname -s)" = Darwin ] && [ "$(uname -m)" = arm64 ] || {
    echo "this script is for Apple Silicon; use bench_run.sh" >&2; exit 1; }

# The M1 has the crypto extension, so the GF(2^64) library's PMULL64 path is the
# one to measure here; gf256x2_sfafft/neon is the baseline-NEON code that the
# Cortex-A72 needs and runs here too.
CONFIGS="${CONFIGS:-gf264_sfafft/neon_pmull64 hqc_official/neon_pmull64}"
PROJS="${PROJS:-hqc-1 hqc-3 hqc-5}"
WHAT="${WHAT:-kem}"
CYCLES="${CYCLES:-hw}"
PROFILE="${PROFILE:-0}"

case "$WHAT" in
    kem) BIN=hqc-test;  OPS="keygen encaps decaps"; LINETAGS="Keygen Encaps Decaps" ;;
    mul) BIN=gf2x-test; OPS="vect_mul";             LINETAGS="result" ;;
    *)   echo "WHAT=\"$WHAT\" is not recognised. Use kem or mul" >&2; exit 1 ;;
esac
if [ "$PROFILE" = 1 ]; then
    [ "$WHAT" = kem ] || { echo "PROFILE=1 applies to WHAT=kem only" >&2; exit 1; }
    OPS="$OPS keygen_mul encaps_mul decaps_mul"
    LINETAGS="$LINETAGS Keygen_polymul Encaps_polymul Decaps_polymul"
fi

COOLDOWN="${COOLDOWN:-5}"
REPEAT="${REPEAT:-3}"
THERMAL_RETRY="${THERMAL_RETRY:-5}"
THERMAL_WAIT="${THERMAL_WAIT:-120}"
OUT="${OUT:-bench-$WHAT$([ "$PROFILE" = 1 ] && echo -prof)-$(hostname -s)-$(date +%Y%m%d)}"
CC="${CC:-cc}"

# kperf needs root; clock_gettime does not.
if [ "$CYCLES" = hw ]; then
    SUDO=sudo
    sudo -v || { echo "root is required for the kperf cycle counter (or use CYCLES=systime)" >&2; exit 1; }
else
    SUDO=""
fi

mkdir -p "$OUT" || exit 1
. "$HERE/bench_lib.sh"

thermal_pressure() {
    sudo powermetrics --samplers thermal -n1 -i 200 2>/dev/null |
        sed -n 's/.*pressure level: *//p' | sed 's/[[:space:]]*$//' | tail -1
}
throttled=0
thermal_wait() {
    waited=0
    while :; do
        level=$(thermal_pressure)
        case "$level" in
            Nominal) return 0 ;;
            "")      echo "  thermal: pressure unavailable, not waiting" >&2; return 0 ;;
        esac
        if [ "$waited" -ge "$THERMAL_WAIT" ]; then
            echo "  thermal: still $level after ${waited}s" >&2; return 1
        fi
        echo "  thermal: $level, waiting ${THERMAL_RETRY}s (${waited}s so far)"
        sleep "$THERMAL_RETRY"; waited=$((waited + THERMAL_RETRY)); throttled=1
    done
}

{
    echo "date:      $(date +%Y-%m-%dT%H:%M:%S%z)"
    echo "host:      $(hostname -s)"
    echo "cpu:       $(sysctl -n machdep.cpu.brand_string 2>/dev/null)"
    echo "cpus:      $(sysctl -n hw.perflevel0.logicalcpu 2>/dev/null) performance + $(sysctl -n hw.perflevel1.logicalcpu 2>/dev/null) efficiency, not pinned (macOS has no affinity)"
    echo "what:      $WHAT ($BIN, ops: $OPS)"
    echo "configs:   $CONFIGS"
    echo "projs:     $PROJS"
    echo "cycles:    $CYCLES$([ "$CYCLES" = hw ] && echo ' (kperf, under sudo)')"
    echo "profile:   $PROFILE$([ "$PROFILE" = 1 ] && echo ' (polymul cycles per KEM op; totals carry the timer overhead)')"
    echo "turbo:     n/a (Apple Silicon)"
    echo "smt:       n/a (Apple Silicon)"
    echo "governor:  n/a (Apple Silicon)"
    echo "aslr:      ON -- no setarch on macOS, so medians vary between runs"
    echo "repeat:    $REPEAT"
    echo "cooldown:  ${COOLDOWN}s between configurations, then up to ${THERMAL_WAIT}s for Nominal"
    echo "thermal:   $(thermal_pressure) pressure at start"
    echo "cc:        $CC -- $($CC --version 2>/dev/null | head -1)"
    echo "os:        $(sw_vers -productName) $(sw_vers -productVersion) ($(sw_vers -buildVersion))"
    echo "branch:    $(git rev-parse --abbrev-ref HEAD 2>/dev/null)"
    echo "commit:    $(git rev-parse HEAD 2>/dev/null)"
    echo "worktree:  $(git diff --quiet HEAD 2>/dev/null && echo clean || echo DIRTY)"
    echo "method:    $BIN, median over TEST_RUN executions, best of $REPEAT runs"
} | tee "$OUT/env.txt"
printf '%s\n' $OPS >"$OUT/cols.txt"
echo

echo "=== build ==="
for cfg in $CONFIGS; do
    tgt=${cfg%%/*}; plt=${cfg##*/}
    for proj in $PROJS; do
        tag="$tgt-$plt-$proj"
        make -C "$HQCFFT" clean >/dev/null 2>&1
        if make -C "$HQCFFT" -j"$(sysctl -n hw.logicalcpu)" CC="$CC" \
             TARGET="$tgt" PLATFORM="$plt" PROJ="$proj" CYCLES="$CYCLES" \
             PROFILE="$PROFILE" "$BIN" >"$OUT/$tag.build.log" 2>&1; then
            cp "$HQCFFT/bin/$BIN" "$OUT/$tag.bin"
        else
            echo "BUILD-FAIL $tag  (see $OUT/$tag.build.log)"
        fi
    done
done
make -C "$HQCFFT" clean >/dev/null 2>&1
echo "built $(ls "$OUT"/*.bin 2>/dev/null | wc -l | tr -d ' ') binaries"

echo
echo "=== measure (serial, ${COOLDOWN}s cooldown${SUDO:+, under sudo}) ==="
: >"$OUT/raw.log"
aborted=""

extract() { awk -v tag="$1" '$1==tag":"{ n=split($0,a,/[(),]/); print $2, a[3], $3 }'; }

on_interrupt() {
    trap - INT; echo
    rows=$(wc -l <"$OUT/raw.log" 2>/dev/null | tr -d ' '); rows=${rows:-0}
    keep=$((rows - rows % REPEAT))
    [ "$keep" -lt "$rows" ] && { head -n "$keep" "$OUT/raw.log" >"$OUT/raw.log.part" && mv "$OUT/raw.log.part" "$OUT/raw.log"; }
    if [ "$keep" -gt 0 ]; then
        echo "stopped:   interrupted after $((keep / REPEAT)) configurations" >>"$OUT/env.txt"
        bench_report "$OUT"
        echo "interrupted after $((keep / REPEAT)) configurations; report covers those only"
    else
        echo "stopped:   interrupted before the first measurement" >>"$OUT/env.txt"
        echo "interrupted before the first measurement; no report written"
    fi
    exit 130
}
trap on_interrupt INT

for cfg in $CONFIGS; do
    tgt=${cfg%%/*}; plt=${cfg##*/}
    for proj in $PROJS; do
        tag="$tgt-$plt-$proj"
        [ -f "$OUT/$tag.bin" ] || continue
        sleep "$COOLDOWN"
        thermal_wait || { aborted=$tag; break 2; }
        r=1
        while [ "$r" -le "$REPEAT" ]; do
            out=$($SUDO "$OUT/$tag.bin" 2>/dev/null)
            row="$tgt	$plt	$proj"; unit=""; disp=""; pairs=""
            for lt in $LINETAGS; do
                set -- $(echo "$out" | extract "$lt"); mean=${1:-nan}; med=${2:-nan}; u=${3:-?}
                [ -z "$unit" ] && unit=$u
                pairs="$pairs	$mean	$med"; disp="$disp $lt=$med"
            done
            printf '%s\t%s%s\n' "$row" "$unit" "$pairs" >>"$OUT/raw.log"
            echo "$tag  run$r $disp $unit"
            r=$((r + 1))
        done
    done
done

echo "thermal:   $(thermal_pressure) pressure at end" >>"$OUT/env.txt"
[ -n "$aborted" ] && echo "aborted:   at $aborted, thermal pressure did not return to Nominal" >>"$OUT/env.txt"
trap - INT

bench_report "$OUT"
echo
echo "wrote $OUT/{env.txt,raw.log,results.tsv,results.csv,table.tex}"
if [ -n "$aborted" ]; then
    echo "STOPPED at $aborted: thermal pressure stayed above Nominal for ${THERMAL_WAIT}s."
    echo "The files above hold only the configurations measured before that point."
    exit 1
elif [ "$throttled" = 1 ]; then
    echo "the run waited out at least one throttling episode; raise COOLDOWN for a cleaner sweep"
fi
