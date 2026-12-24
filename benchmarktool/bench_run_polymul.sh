#!/bin/bash
# Benchmark the bit-polynomial multiplication libraries on their own, across the
# lengths their testers sweep. This is the microbenchmark behind the paper's
# polynomial-multiplication table; for the multiplication as HQC actually calls
# it, and for the KEM operations, use bench_run.sh (WHAT=mul / WHAT=kem).
#
#   ./bench_run_polymul.sh                      # this host's default libraries
#   LIBS="gf264_sfafft/ref" ./bench_run_polymul.sh
#   PIN=4 REPEAT=5 ./bench_run_polymul.sh
#   OUT=polymul-epyc ./bench_run_polymul.sh
#
# LIBS is a list of <library>/<proj> pairs. The two libraries do not share a
# PROJ vocabulary -- that is each library's own Makefile, not something this
# script chooses:
#
#   gf264_sfafft     PROJ = ref | avx2 | neon_pmull64
#   gf256x2_sfafft   PROJ = ref | gfni | neon
#
# "make bench" builds the testers with -D_BENCHMARK_; each prints, per length,
#
#   benchmark bitpolymul 280 x u64 = 17920 bits
#   bitmul:  24301.575000 cycles /200 (24091,24134,24193)
#   inp tr:  5419.140000 cycles /200 (5397,5413,5440)
#
# bitmul is the multiplication, inp tr the input transform. Every tester the
# bench target produced is run, and results are keyed by length, so a length
# two testers both cover is simply measured twice and reduced like a repeat.
#
# Turbo and SMT must be off for publishable numbers (bench_quiesce.sh); ASLR is
# disabled per process with setarch -R, and the run is pinned. On aarch64 these
# testers read PMCCNTR_EL0 through benchmark.h, so the enable_ccr module has to
# be loaded (benchmark/enable_ccr/README.md); there is no systime fallback here
# because the libraries' own Makefiles do not carry that switch.

set -u

HERE=$(cd "$(dirname "$0")" && pwd)
SRCROOT="${SRCROOT:-$HERE/../bitpolymul_src}"
[ -d "$SRCROOT/gf264_sfafft" ] || { echo "no bitpolymul_src at $SRCROOT; set SRCROOT" >&2; exit 1; }

ARCH=$(uname -m); OS=$(uname -s)
case "$OS/$ARCH" in
    Linux/x86_64)   DEF="gf264_sfafft/avx2 gf256x2_sfafft/gfni" ;;
    Linux/aarch64)  DEF="gf256x2_sfafft/neon" ;;          # Cortex-A72: no PMULL64
    Darwin/arm64)   DEF="gf264_sfafft/neon_pmull64 gf256x2_sfafft/neon" ;;
    *)              DEF="gf264_sfafft/ref gf256x2_sfafft/ref" ;;
esac
LIBS="${LIBS:-$DEF}"
PIN="${PIN:-0}"
REPEAT="${REPEAT:-3}"
OUT="${OUT:-bench-polymul-$(hostname -s)-$(date +%Y%m%d)}"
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
            off|notsupported|notimplemented) echo off ;; *) echo ON ;;
        esac
    else echo unknown; fi
}
TURBO=$(turbo_state); SMT=$(smt_state)

# Apple Silicon has neither knob, and the testers read the cycle counter through
# kperf (benchmark/m1cycles.c), which only root may configure: run them under sudo.
RUNAS=""
if [ "$OS" = Darwin ]; then
    TURBO="n/a (Apple Silicon)"; SMT="n/a (Apple Silicon)"
    RUNAS=sudo
    sudo -v || { echo "root is required for the kperf cycle counter" >&2; exit 1; }
fi
CPU=$(sed -n 's/^model name[[:space:]]*: //p' /proc/cpuinfo 2>/dev/null | head -1)
[ -n "$CPU" ] || CPU=$(sysctl -n machdep.cpu.brand_string 2>/dev/null)
OSNAME=$(. /etc/os-release 2>/dev/null && echo "$PRETTY_NAME")
[ -n "$OSNAME" ] || OSNAME="$(sw_vers -productName 2>/dev/null) $(sw_vers -productVersion 2>/dev/null)"

if setarch "$ARCH" -R true 2>/dev/null; then
    NOASLR="setarch $ARCH -R"; ASLR="off for the benchmark process only (setarch -R)"
else
    NOASLR=""; ASLR="on -- setarch -R unavailable, medians vary between runs"
fi
if command -v taskset >/dev/null 2>&1; then PINCMD="taskset -c $PIN"; PINNOTE="pinned to CPU $PIN"
else PINCMD=""; PINNOTE="not pinned (no taskset)"; fi

# A gfni build compiles anywhere but SIGILLs without the instruction set.
if ! grep -qw gfni /proc/cpuinfo 2>/dev/null; then
    kept=""; drop=""
    for l in $LIBS; do case "$l" in */gfni) drop="$drop $l" ;; *) kept="$kept $l" ;; esac; done
    [ -n "$drop" ] && { LIBS="$kept"; echo "gfni not supported by this CPU; dropping$drop" >&2; }
fi
[ -n "${LIBS// /}" ] || { echo "no library left to measure" >&2; exit 1; }

if [ "$ARCH" = aarch64 ] && ! lsmod 2>/dev/null | grep -qw enable_ccr; then
    echo "aarch64 needs the enable_ccr module: these testers read PMCCNTR_EL0 and" >&2
    echo "will SIGILL without it. See benchmark/enable_ccr/README.md." >&2
    exit 1
fi

mkdir -p "$OUT" || exit 1
. "$HERE/bench_lib.sh"

{
    echo "date:      $(date -Is 2>/dev/null || date)"
    echo "host:      $(hostname -f 2>/dev/null || hostname)"
    echo "cpu:       $CPU"
    echo "cpus:      $(nproc 2>/dev/null || sysctl -n hw.ncpu) online, $PINNOTE"
    echo "what:      polymul (standalone bit-polynomial multiplication, swept by length)"
    echo "libs:      $LIBS"
    echo "turbo:     $TURBO"
    echo "smt:       $SMT"
    echo "governor:  $(read_or /sys/devices/system/cpu/cpu$PIN/cpufreq/scaling_governor unknown)"
    echo "aslr:      $ASLR"
    echo "repeat:    $REPEAT"
    echo "cc:        $CC -- $($CC --version 2>/dev/null | head -1)"
    echo "os:        $OSNAME"
    echo "branch:    $(git rev-parse --abbrev-ref HEAD 2>/dev/null)"
    echo "commit:    $(git rev-parse HEAD 2>/dev/null)"
    echo "worktree:  $(git diff --quiet HEAD 2>/dev/null && echo clean || echo DIRTY)"
    echo "method:    make bench (-D_BENCHMARK_), median per length, best of $REPEAT runs"
} | tee "$OUT/env.txt"
echo

printf 'bitmul\ninp_tr\n'          >"$OUT/cols.txt"
printf 'library\nplatform\nlength\n' >"$OUT/keys.txt"

if [ "$OS" != Darwin ] && { [ "$TURBO" != off ] || [ "$SMT" != off ]; }; then
    echo "turbo=$TURBO smt=$SMT -- both must be off for publishable numbers." >&2
    [ "${ALLOW_NOISY:-0}" = 1 ] || { echo "Refusing to run. Set ALLOW_NOISY=1 to measure anyway." >&2; exit 1; }
    echo "ALLOW_NOISY=1: measuring anyway, do not publish these." >&2
fi

: >"$OUT/raw.log"

# One binary's output -> one raw.log row per length. "inp tr:" is two fields, so
# it cannot share bench_run.sh's single-tag extractor.
parse() {
    awk -v lib="$1" -v proj="$2" -F' ' '
    /^benchmark bitpolymul/ { len = $3; next }
    $1 == "bitmul:" { bm_mean = $2; unit = $3; split($0, a, /[(),]/); bm_med = a[3]; next }
    $1 == "inp" && $2 == "tr:" {
        it_mean = $3; split($0, a, /[(),]/); it_med = a[3]
        if (len != "") printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n", lib, proj, len, unit, bm_mean, bm_med, it_mean, it_med
        next }'
}

on_interrupt() {
    trap - INT; echo
    if [ -s "$OUT/raw.log" ]; then
        echo "stopped:   interrupted" >>"$OUT/env.txt"; bench_report "$OUT"
        echo "interrupted; the report covers what was measured so far"
    else
        echo "stopped:   interrupted before the first measurement" >>"$OUT/env.txt"
        echo "interrupted before the first measurement; no report written"
    fi
    exit 130
}
trap on_interrupt INT

for spec in $LIBS; do
    lib=${spec%%/*}; proj=${spec##*/}
    dir="$SRCROOT/$lib"
    [ -d "$dir" ] || { echo "no such library: $lib" >&2; continue; }
    tag="$lib-$proj"

    echo "=== build $tag ==="
    if ! make -C "$dir" bench CC="$CC" LD="$CC" PROJ="$proj" >"$OUT/$tag.build.log" 2>&1; then
        echo "BUILD-FAIL $tag  (see $OUT/$tag.build.log)"; continue
    fi
    # Whatever the bench target produced, minus the profiling tester. The glob
    # has no dash before "test": gf256x2's tester is plain "polymul-test", while
    # gf264's are "polymul-pow2len-test" and "polymul-non2len-test".
    bins=$(ls "$dir"/polymul*test 2>/dev/null | grep -v -- '-profile-' || true)
    [ -n "$bins" ] || { echo "no tester built for $tag"; continue; }
    echo "  testers: $(for b in $bins; do basename "$b"; done | tr '\n' ' ')"

    echo "=== measure $tag ($PINNOTE) ==="
    for b in $bins; do
        r=1
        while [ "$r" -le "$REPEAT" ]; do
            $RUNAS $NOASLR $PINCMD "$b" 2>/dev/null | parse "$lib" "$proj" >>"$OUT/raw.log"
            echo "  $(basename "$b")  run$r"
            r=$((r + 1))
        done
    done
    make -C "$dir" clean >/dev/null 2>&1
done

trap - INT
[ -s "$OUT/raw.log" ] || { echo "nothing measured" >&2; exit 1; }
bench_report "$OUT"

echo
echo "wrote $OUT/{env.txt,raw.log,results.tsv,results.csv,table.tex}"
