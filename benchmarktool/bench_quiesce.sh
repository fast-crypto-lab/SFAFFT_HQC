#!/bin/bash
# Put a machine into the state the paper's measurements were taken in:
# turbo boost off, SMT off, governor at performance.  Handles both the Intel
# (intel_pstate/no_turbo) and AMD/generic (cpufreq/boost) knobs, whose
# polarities are opposite.
#
#   ./bench_quiesce.sh --check     # report only, exit 1 if not ready
#   sudo ./bench_quiesce.sh        # apply, saving the previous state
#   sudo ./bench_quiesce.sh --restore
#
# Run --check as any user; applying and restoring need root.

set -u

STATE="${STATE:-/var/tmp/hqc-bench-state}"
TURBO_INTEL=/sys/devices/system/cpu/intel_pstate/no_turbo
TURBO_BOOST=/sys/devices/system/cpu/cpufreq/boost
SMT=/sys/devices/system/cpu/smt/control
GOV_GLOB='/sys/devices/system/cpu/cpu[0-9]*/cpufreq/scaling_governor'

mode=apply
case "${1:-}" in
    --check|-n) mode=check ;;
    --restore)  mode=restore ;;
    "")         ;;
    *) echo "usage: $0 [--check|--restore]" >&2; exit 2 ;;
esac

# turbo_knob prints "<file> <disabled-value> <enabled-value>" for whichever
# interface this kernel exposes, or nothing.
turbo_knob() {
    if [ -w "$TURBO_INTEL" ] || [ -r "$TURBO_INTEL" ]; then
        echo "$TURBO_INTEL 1 0"
    elif [ -w "$TURBO_BOOST" ] || [ -r "$TURBO_BOOST" ]; then
        echo "$TURBO_BOOST 0 1"
    fi
}

turbo_state() {
    set -- $(turbo_knob)
    [ $# -eq 3 ] || { echo unknown; return; }
    [ "$(cat "$1")" = "$2" ] && echo off || echo ON
}

smt_state() {
    [ -r "$SMT" ] || { echo unknown; return; }
    case "$(cat "$SMT")" in
        off|forceoff)               echo off ;;
        notsupported|notimplemented) echo n/a ;;
        *)                          echo ON ;;
    esac
}

gov_state() { cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null || echo unknown; }

report() {
    printf '  turbo:     %s\n' "$(turbo_state)"
    printf '  smt:       %s\n' "$(smt_state)"
    printf '  governor:  %s\n' "$(gov_state)"
}

need_root() {
    [ "$(id -u)" = 0 ] || { echo "needs root; re-run with sudo" >&2; exit 1; }
}

echo "$(hostname -s): $(sed -n 's/^model name[[:space:]]*: //p' /proc/cpuinfo | head -1)"
echo "current:"
report

if [ "$mode" = check ]; then
    t=$(turbo_state); s=$(smt_state); g=$(gov_state)
    if [ "$t" = off ] && { [ "$s" = off ] || [ "$s" = n/a ]; } && [ "$g" = performance ]; then
        echo "READY"
        exit 0
    fi
    echo "NOT READY -- run: sudo $0"
    exit 1
fi

if [ "$mode" = restore ]; then
    need_root
    [ -r "$STATE" ] || { echo "no saved state at $STATE" >&2; exit 1; }
    # shellcheck disable=SC1090
    . "$STATE"
    set -- $(turbo_knob)
    [ $# -eq 3 ] && [ -n "${SAVED_TURBO:-}" ] && echo "$SAVED_TURBO" >"$1"
    [ -w "$SMT" ] && [ "${SAVED_SMT:-}" != "" ] && \
        case "$SAVED_SMT" in notsupported|notimplemented) ;; *) echo "$SAVED_SMT" >"$SMT" ;; esac
    [ -n "${SAVED_GOV:-}" ] && for f in $GOV_GLOB; do echo "$SAVED_GOV" >"$f" 2>/dev/null; done
    rm -f "$STATE"
    echo "restored:"
    report
    exit 0
fi

need_root

# Save what we are about to change, once; a second apply must not overwrite
# the original values with the already-quiesced ones.
if [ ! -e "$STATE" ]; then
    {
        set -- $(turbo_knob)
        [ $# -eq 3 ] && echo "SAVED_TURBO=$(cat "$1")"
        [ -r "$SMT" ] && echo "SAVED_SMT=$(cat "$SMT")"
        echo "SAVED_GOV=$(gov_state)"
    } >"$STATE"
    echo "saved previous state to $STATE"
else
    echo "keeping earlier saved state in $STATE"
fi

set -- $(turbo_knob)
if [ $# -eq 3 ]; then
    echo "$2" >"$1" && echo "turbo disabled via $(basename "$(dirname "$1")")/$(basename "$1")"
else
    echo "no turbo knob in sysfs -- disable it in the BIOS" >&2
fi

case "$(cat "$SMT" 2>/dev/null)" in
    notsupported|notimplemented) echo "smt: not supported by this CPU, nothing to do" ;;
    "")                          echo "smt: no sysfs control -- disable it in the BIOS" >&2 ;;
    *)                           echo off >"$SMT" && echo "smt disabled" ;;
esac

if grep -qw performance /sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors 2>/dev/null; then
    for f in $GOV_GLOB; do echo performance >"$f" 2>/dev/null; done
    echo "governor set to performance"
else
    echo "governor: 'performance' unavailable, leaving at $(gov_state)" >&2
fi

echo "now:"
report
