# Shared by bench_run.sh and bench_run_m1.sh. Reduces raw.log into
# results.tsv, results.csv and table.tex.
#
# bench_run*.sh write the operation names, one per line, to $OUT/cols.txt
# (e.g. "keygen\nencaps\ndecaps" for the KEM, "vect_mul" for multiplication),
# and append one tab-separated row per run of the binary:
#
#   target  platform  proj  unit  <op1_mean> <op1_med>  <op2_mean> <op2_med> ...
#
# where the *_med columns are the medians the binary itself reports (the middle
# of its (q1,median,q3) triple) and *_mean the means. unit is "cycles" or "ns".
#
# raw.log holds REPEAT rows per configuration. Interference -- an unlucky page
# colouring, a stray interrupt -- only ever makes a run slower, so the smallest
# of the repeats is the best estimate; results.tsv carries one row per
# configuration with each column reduced that way. With REPEAT=1 this is an
# identity.

bench_report() {
    out="$1"
    nops=$(grep -c . "$out/cols.txt")
    # The three key columns are named in keys.txt when a caller wants something
    # other than the default; bench_run_polymul.sh uses library/platform/length.
    [ -f "$out/keys.txt" ] || printf 'target\nplatform\nproj\n' >"$out/keys.txt"

    awk -F'\t' -v OFS='\t' -v nops="$nops" -v colsfile="$out/cols.txt" -v keysfile="$out/keys.txt" '
    BEGIN {
        nk = 0; while ((getline line < keysfile) > 0) if (line != "") keys[++nk] = line
        no = 0; while ((getline line < colsfile) > 0) if (line != "") ops[++no] = line
        # header: keys, then medians for each op, then means
        h = keys[1] OFS keys[2] OFS keys[3] OFS "unit"
        for (i = 1; i <= no; i++) h = h OFS ops[i]
        for (i = 1; i <= no; i++) h = h OFS ops[i] "_mean"
        print h
    }
    function lo(k, c, v) { if (!((k,c) in m) || v < m[k,c]) m[k,c] = v }
    NF < 4 + 2*nops { next }
    {
        key = $1 SUBSEP $2 SUBSEP $3
        if (!(key in seen)) { seen[key]=1; order[++n]=key; tgt[key]=$1; plt[key]=$2; prj[key]=$3; unit[key]=$4 }
        for (c = 5; c <= 4 + 2*nops; c++) lo(key, c, $c + 0)
    }
    END {
        for (i = 1; i <= n; i++) {
            k = order[i]; row = tgt[k] OFS plt[k] OFS prj[k] OFS unit[k]
            for (j = 1; j <= no; j++) row = row OFS m[k, 4 + 2*j]      # medians (even offset)
            for (j = 1; j <= no; j++) row = row OFS m[k, 3 + 2*j]      # means   (odd offset)
            print row
        }
    }' "$out/raw.log" >"$out/results.tsv"

    sed 's/\t/,/g' "$out/results.tsv" >"$out/results.csv"

    # LaTeX rows, one per configuration, thousands grouped, sorted by parameter
    # set. The op medians are the first nops value columns. Adapt the row label
    # and column set to the paper's own table macros.
    { head -1 "$out/results.tsv"; tail -n +2 "$out/results.tsv" | sort -t"$(printf '\t')" -k3,3 -k1,1 -k2,2; } | \
    awk -F'\t' -v nops="$nops" '
    function group(n,   s, r) { s = n + 0; r = ""
        while (length(s) > 3) { r = "\\," substr(s, length(s)-2) r; s = substr(s, 1, length(s)-3) } return s r }
    NR == 1 { next }
    {
        if ($3 != seen) { if (NR > 2) print ""; printf "%% %s (%s)\n", $3, $4; seen = $3 }
        printf "%s/%s", $1, $2
        for (i = 1; i <= nops; i++) printf " & %s", group($(4 + i))
        printf " \\\\\n"
    }' >"$out/table.tex"
}
