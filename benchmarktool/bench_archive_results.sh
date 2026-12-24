#!/bin/bash
# Commit a benchmark output directory to the bench-results orphan branch.
#
#   ./benchmarktool/bench_archive_results.sh <dir> [<dir> ...]
#
# The branch shares this repository's object store but not its history, so the
# commit hash each env.txt records resolves with plain "git show" while nothing
# on it can reach the code history.  Only the text output is kept: binaries and
# build logs
# are reproducible from the recorded commit and compiler.
#
# The destination is derived from env.txt:
#     <host>/<date>-<label>/<dir>/
# LABEL names what was measured; it defaults to "sweep".
#
#   LABEL=compiler-comparison ./benchmarktool/bench_archive_results.sh cmp-clang cmp-gcc
#
# Set DRY=1 to print what would land and the message it would carry.  It reads
# the branch to work that out, so it creates no worktree and stages nothing.
# Set ALLOW_PARTIAL=1 to archive a sweep that stopped early; the commit message
# then says so for each such directory.

set -eu

BRANCH=bench-results
LABEL="${LABEL:-sweep}"
WT="${WT:-$(git rev-parse --git-dir)/bench-results-worktree}"

[ $# -gt 0 ] || { echo "usage: $0 <results-dir> [...]" >&2; exit 2; }

for d in "$@"; do
    [ -f "$d/env.txt" ] && [ -f "$d/results.tsv" ] || {
        echo "$d: not a benchmark output directory (needs env.txt and results.tsv)" >&2
        exit 1; }
done

field() { sed -n "s/^$2: *//p" "$1/env.txt" | head -1; }

# bench_run*.sh write "aborted:" when the thermal gate gave up and
# "stopped:" when Ctrl-C cut the sweep short.  Empty when the sweep ran to end.
partial_note() { sed -n -E 's/^(aborted|stopped): *//p' "$1/env.txt" | head -1; }

first="$1"
HOST=$(field "$first" host | sed 's/\..*//')
DATE=$(field "$first" date | cut -dT -f1)
COMMIT=$(field "$first" commit)
[ -n "$HOST" ] && [ -n "$DATE" ] || { echo "$first/env.txt: no host or date" >&2; exit 1; }

# Refuse to archive numbers that were taken on a machine that was not quiesced.
for d in "$@"; do
    t=$(field "$d" turbo); s=$(field "$d" smt)
    case "$t" in off|n/a*) ;; *) echo "$d: turbo is '$t', not publishable" >&2; exit 1 ;; esac
    case "$s" in off|n/a*) ;; *) echo "$d: smt is '$s', not publishable" >&2; exit 1 ;; esac
    case "$(field "$d" worktree)" in clean) ;; *) echo "$d: worktree was dirty when measured" >&2; exit 1 ;; esac

    # A sweep that stopped early holds real numbers, but not the matrix that was
    # asked for; archiving it unmarked makes it look complete.
    p=$(partial_note "$d")
    if [ -n "$p" ]; then
        if [ "${ALLOW_PARTIAL:-0}" = 1 ]; then
            echo "$d: partial sweep ($p); ALLOW_PARTIAL=1, archiving it as partial" >&2
        else
            echo "$d: partial sweep ($p); set ALLOW_PARTIAL=1 to archive it anyway" >&2
            exit 1
        fi
    fi

    # bench_report is what makes results.tsv agree with raw.log.  If it never
    # ran, the three report files are whatever an earlier sweep left behind.
    # raw.log carries "repeat:" rows per configuration; sweeps from before that
    # field existed carry one.
    rep=$(field "$d" repeat); rep=${rep:-1}
    rows=$(wc -l <"$d/raw.log" | tr -d ' ')
    reported=$(($(wc -l <"$d/results.tsv" | tr -d ' ') - 1))
    [ "$rows" = "$((reported * rep))" ] || {
        echo "$d: results.tsv has $reported rows and repeat is $rep, so raw.log" >&2
        echo "  should have $((reported * rep)) rows but has $rows;" >&2
        echo "  the report is stale -- regenerate it with" >&2
        echo "  . ./benchmarktool/bench_lib.sh && bench_report $d" >&2
        exit 1; }
done

# Everything below the gates is worked out by reading the branch, so DRY=1 can
# report exactly what would land without creating the worktree or staging.

# "<source file> <path on the branch>" for each file that would be archived.
plan() {
    for d in "$@"; do
        b=$(basename "$d")
        for f in env.txt raw.log results.tsv results.csv table.tex; do
            [ -f "$d/$f" ] && echo "$d/$f $HOST/$DATE-$LABEL/$b/$f"
        done
    done
}

# Of those, the ones the branch does not already hold byte for byte.
changed() {
    plan "$@" | while read -r src rel; do
        git show "$BRANCH:$rel" 2>/dev/null | cmp -s - "$src" || echo "$rel"
    done
}

NCHANGED=$(changed "$@" | wc -l | tr -d ' ')
[ "$NCHANGED" -gt 0 ] || { echo "nothing new to archive"; exit 0; }

MSG=$(mktemp)
{
    echo "Archive $LABEL from $HOST, $DATE"
    echo
    echo "$(field "$first" cpu), $(field "$first" os)."
    echo "turbo $(field "$first" turbo), smt $(field "$first" smt), $(field "$first" cc)."
    echo "Measured at $COMMIT."
    echo
    echo "$NCHANGED files:"
    for d in "$@"; do
        p=$(partial_note "$d")
        echo "  $(basename "$d"): $(($(wc -l <"$d/results.tsv") - 1)) configurations${p:+ -- PARTIAL, $p}"
    done
    echo
    echo "$(field "$first" method)."
} >"$MSG"

echo "--- $BRANCH:$HOST/$DATE-$LABEL"
changed "$@" | sed 's/^/    /'
echo "--- message"
sed 's/^/    /' "$MSG"

if [ "${DRY:-0}" = 1 ]; then
    rm -f "$MSG"
    echo "DRY=1: nothing created, nothing copied, nothing staged"
    exit 0
fi

# A worktree keeps the orphan branch off the main checkout, which never changes.
if [ ! -d "$WT" ]; then
    if git show-ref --verify --quiet "refs/heads/$BRANCH"; then
        git worktree add "$WT" "$BRANCH" >/dev/null
    else
        git worktree add --detach "$WT" HEAD >/dev/null
        git -C "$WT" checkout --orphan "$BRANCH" >/dev/null 2>&1
        git -C "$WT" rm -rf --quiet . >/dev/null 2>&1 || true
        find "$WT" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
        echo "created orphan branch $BRANCH"
    fi
else
    git -C "$WT" checkout "$BRANCH" >/dev/null 2>&1 || true
fi

plan "$@" | while read -r src rel; do
    mkdir -p "$WT/${rel%/*}"
    cp "$src" "$WT/$rel"
done

git -C "$WT" add -A "$HOST"
git -C "$WT" commit -q -F "$MSG"
echo "committed $(git -C "$WT" rev-parse --short HEAD) on $BRANCH"
rm -f "$MSG"
