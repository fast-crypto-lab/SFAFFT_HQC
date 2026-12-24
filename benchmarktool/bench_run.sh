#!/bin/bash
# Benchmark the HQC matrix -- (target, platform) x parameter set -- with the
# methodology the paper reports: the median of hqc-test's TEST_RUN executions,
# taken as the best of REPEAT runs. Emits the raw log, a CSV, and LaTeX rows.
#
# Runs from anywhere, the repository root included:
#
#   ./benchmarktool/bench_run.sh                    # KEM: keygen, encaps, decaps
#   WHAT=mul ./benchmarktool/bench_run.sh           # ring multiplication (vect_mul)
#   CONFIGS="gf264_sfafft/avx2" ./benchmarktool/bench_run.sh
#   PROJS="hqc-1" ./benchmarktool/bench_run.sh
#   CYCLES=systime ./benchmarktool/bench_run.sh     # wall-clock ns, no enable_ccr
#   PIN=4 ./benchmarktool/bench_run.sh              # pin to a different core
#   OUT=bench-epyc ./benchmarktool/bench_run.sh     # name the output directory
#   PROFILE=1 ./benchmarktool/bench_run.sh          # + polymul cycles inside each KEM op
#
# WHAT selects what is measured, both across the same (target,platform)xproj
# matrix: "kem" runs hqc-test and reports keygen, encaps and decaps; "mul" runs
# gf2x-test and reports vect_mul, HQC's ring multiplication, which is how the
# SFAFFT backends compare against the official Toom-Cook-Karatsuba one. For the
# standalone polynomial-multiplication microbenchmark that sweeps lengths, see
# bench_run_polymul.sh; on Apple Silicon use bench_run_m1.sh.
#
# PROFILE=1 (WHAT=kem only) builds with hqc-fft's PROFILE=1, which times the
# polynomial multiplications inside each KEM operation (benchmark/kem_prof.h),
# and adds the columns keygen_mul, encaps_mul, decaps_mul: the multiplication
# cycles of that operation, shared input transforms included. Their share of
# the operation is keygen_mul/keygen etc. The instrumented binaries carry a few
# extra rdtsc reads per operation, so the totals of a PROFILE=1 run are not the
# ones to report; take those from a plain run.
#
# CONFIGS is a list of <target>/<platform> pairs; the default is chosen from the
# host architecture. See hqc-fft/Makefile for the valid pairs. On x86-64 a
# config naming avx2gfni is dropped when the CPU has no GFNI.
#
# Turbo boost and SMT must be off for publishable numbers (see bench_quiesce.sh);
# the script refuses otherwise unless ALLOW_NOISY=1. Each measurement also runs
# with ASLR off via setarch -R: layout fixes which cache sets the working set
# lands in for a process's lifetime, so with randomization on a run's median can
# sit tens of percent from the next run's. On aarch64 the default CYCLES=hw path
# reads PMCCNTR_EL0 and needs the enable_ccr module loaded; CYCLES=systime is the
# no-module fallback.

set -u

# Paths are resolved from this script's location, so the driver runs from
# anywhere -- the repository root included.
HERE=$(cd "$(dirname "$0")" && pwd)
HQCFFT="${HQCFFT:-$HERE/../hqc-fft}"
[ -f "$HQCFFT/Makefile" ] && grep -q '^TARGET' "$HQCFFT/Makefile" 2>/dev/null || {
    echo "no hqc-fft at $HQCFFT; set HQCFFT to it" >&2; exit 1; }

ARCH=$(uname -m)
case "$ARCH" in
    x86_64)          DEF="gf264_sfafft/avx2 gf256x2_sfafft/avx2gfni hqc_official/avx2" ;;
    aarch64)         DEF="gf256x2_sfafft/neon hqc_official/neon" ;;
    *)               DEF="gf264_sfafft/ref hqc_official/ref" ;;
esac
CONFIGS="${CONFIGS:-$DEF}"
PROJS="${PROJS:-hqc-1 hqc-3 hqc-5}"
WHAT="${WHAT:-kem}"
CYCLES="${CYCLES:-hw}"
PROFILE="${PROFILE:-0}"

# OPS are the reported column names; LINETAGS are the prefixes of the lines
# hqc-test / gf2x-test print those values on (both via report() in benchmark.h:
# "Keygen:  <mean> <unit> /1000 (q1,med,q3)").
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
PIN="${PIN:-0}"
REPEAT="${REPEAT:-3}"
OUT="${OUT:-bench-$WHAT$([ "$PROFILE" = 1 ] && echo -prof)-$(hostname -s)-$(date +%Y%m%d)}"
CC="${CC:-cc}"

read_or() { [ -r "$1" ] && cat "$1" || echo "$2"; }

turbo_state() {
    if [ -r /sys/devices/system/cpu/intel_pstate/no_turbo ]; then
        [ "$(cat /sys/devices/system/cpu/intel_pstate/no_turbo)" = 1 ] && echo off || echo ON
    elif [ -r /sys/devices/system/cpu/cpufreq/boost ]; then
        [ "$(cat /sys/devices/system/cpu/cpufreq/boost)" = 0 ] && echo off || echo ON
    else echo unknown; fi
}
smt_state() {
    if [ -r /sys/devices/system/cpu/smt/control ]; then
        case "$(cat /sys/devices/system/cpu/smt/control)" in
            off|notsupported|notimplemented) echo off ;;
            *) echo ON ;;
        esac
    else echo unknown; fi
}
TURBO=$(turbo_state); SMT=$(smt_state)

# setarch -R sets a personality flag on the one launched process. No privilege,
# leaves kernel.randomize_va_space alone, nothing else affected -- so there is no
# machine state to restore.
if setarch "$ARCH" -R true 2>/dev/null; then
    NOASLR="setarch $ARCH -R"
    ASLR="off for the benchmark process only (setarch -R); system setting untouched"
else
    NOASLR=""
    ASLR="on -- setarch -R unavailable, medians will not be reproducible between runs"
    echo "setarch -R does not work here; numbers will vary between runs" >&2
fi

# taskset pins the CPU but not memory placement, so on a multi-socket box some
# runs allocate on the far node and pay the interconnect hop. --membind fixes
# that; per-process, like setarch -R, so nothing to restore.
NUMANODE=$(ls -d /sys/devices/system/cpu/cpu$PIN/node* 2>/dev/null | head -1); NUMANODE=${NUMANODE##*/node}
if [ -n "$NUMANODE" ] && [ "$(ls -d /sys/devices/system/node/node* 2>/dev/null | wc -l)" -gt 1 ] \
   && command -v numactl >/dev/null 2>&1; then
    MEMBIND="numactl --membind=$NUMANODE"
    NUMA="$(ls -d /sys/devices/system/node/node* | wc -l | tr -d ' ') nodes, memory bound to node $NUMANODE"
else
    MEMBIND=""; NUMA="single node or numactl unavailable, not bound"
fi

# A gfni build compiles on any x86 CPU but SIGILLs at run time without the
# instruction set; drop such configs before building rather than crashing.
if ! grep -qw gfni /proc/cpuinfo 2>/dev/null; then
    kept=""; drop=""
    for c in $CONFIGS; do case "$c" in *avx2gfni|*gfni) drop="$drop $c" ;; *) kept="$kept $c" ;; esac; done
    if [ -n "$drop" ]; then CONFIGS="$kept"; GFNI_NOTE="  (dropped:$drop -- no gfni in /proc/cpuinfo)"; echo "gfni not supported by this CPU; dropping$drop" >&2; fi
fi
GFNI_NOTE="${GFNI_NOTE:-}"
[ -n "${CONFIGS// /}" ] || { echo "no config left to measure" >&2; exit 1; }

if [ "$CYCLES" = hw ] && [ "$ARCH" = aarch64 ] && ! lsmod 2>/dev/null | grep -qw enable_ccr; then
    echo "CYCLES=hw on aarch64 needs the enable_ccr module (PMCCNTR_EL0 reads SIGILL without it)." >&2
    echo "Load it (see benchmark/enable_ccr/README.md) or use CYCLES=systime." >&2
    exit 1
fi

mkdir -p "$OUT" || exit 1
. "$HERE/bench_lib.sh"

{
    echo "date:      $(date -Is)"
    echo "host:      $(hostname -f 2>/dev/null || hostname)"
    echo "cpu:       $(sed -n 's/^model name[[:space:]]*: //p' /proc/cpuinfo | head -1)"
    echo "cpus:      $(nproc) online, pinned to CPU $PIN"
    echo "what:      $WHAT ($BIN, ops: $OPS)"
    echo "configs:   $CONFIGS$GFNI_NOTE"
    echo "projs:     $PROJS"
    echo "cycles:    $CYCLES"
    echo "profile:   $PROFILE$([ "$PROFILE" = 1 ] && echo ' (polymul cycles per KEM op; totals carry the timer overhead)')"
    echo "turbo:     $TURBO"
    echo "smt:       $SMT"
    echo "governor:  $(read_or /sys/devices/system/cpu/cpu$PIN/cpufreq/scaling_governor unknown)"
    echo "aslr:      $ASLR"
    echo "numa:      $NUMA"
    echo "repeat:    $REPEAT"
    echo "cc:        $CC -- $($CC --version 2>/dev/null | head -1)"
    echo "os:        $(. /etc/os-release 2>/dev/null && echo "$PRETTY_NAME")"
    echo "branch:    $(git rev-parse --abbrev-ref HEAD 2>/dev/null)"
    echo "commit:    $(git rev-parse HEAD 2>/dev/null)"
    echo "worktree:  $(git diff --quiet HEAD 2>/dev/null && echo clean || echo DIRTY)"
    echo "method:    $BIN, median over TEST_RUN executions, best of $REPEAT runs"
} | tee "$OUT/env.txt"
printf '%s\n' $OPS >"$OUT/cols.txt"
echo

if [ "$TURBO" != off ] || [ "$SMT" != off ]; then
    echo "turbo=$TURBO smt=$SMT -- both must be off for publishable numbers." >&2
    if [ "${ALLOW_NOISY:-0}" != 1 ]; then
        echo "Refusing to run. Set ALLOW_NOISY=1 to measure anyway." >&2; exit 1
    fi
    echo "ALLOW_NOISY=1: measuring anyway, do not publish these." >&2
fi

# The Makefile builds into bin/ and bin/build/, shared across configs, so builds
# cannot overlap; build one at a time and keep each binary.
echo "=== build ==="
for cfg in $CONFIGS; do
    tgt=${cfg%%/*}; plt=${cfg##*/}
    for proj in $PROJS; do
        tag="$tgt-$plt-$proj"
        make -C "$HQCFFT" clean >/dev/null 2>&1
        if make -C "$HQCFFT" -j"$(nproc)" CC="$CC" TARGET="$tgt" PLATFORM="$plt" PROJ="$proj" CYCLES="$CYCLES" \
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
echo "=== measure (serial, pinned to CPU $PIN) ==="
: >"$OUT/raw.log"

# extract() pulls "<mean> <median> <unit>" from a report() line whose first
# field is "<tag>:", e.g. "Keygen:  49192.092000 cycles /1000 (47647,47845,48270)"
# -> "49192.092000 47845 cycles" (median is the middle of the triple).
extract() { awk -v tag="$1" '$1==tag":"{ n=split($0,a,/[(),]/); print $2, a[3], $3 }'; }

# Ctrl-C otherwise leaves the report disagreeing with raw.log; keep whole repeat
# groups and report what was measured, then exit 128+SIGINT.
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
        r=1
        while [ "$r" -le "$REPEAT" ]; do
            out=$($NOASLR $MEMBIND taskset -c "$PIN" "$OUT/$tag.bin" 2>/dev/null)
            row="$tgt	$plt	$proj"; unit=""; disp=""; pairs=""
            for lt in $LINETAGS; do
                set -- $(echo "$out" | extract "$lt"); mean=${1:-nan}; med=${2:-nan}; u=${3:-?}
                [ -z "$unit" ] && unit=$u
                pairs="$pairs	$mean	$med"; disp="$disp $lt=$med"
            done
            printf '%s\t%s%s\n' "$row" "$unit" "$pairs" >>"$OUT/raw.log"
            echo "$tag  run$r $disp $unit"
            pairs=""
            r=$((r + 1))
        done
    done
done

trap - INT
bench_report "$OUT"
echo
echo "wrote $OUT/{env.txt,raw.log,results.tsv,results.csv,table.tex}"
