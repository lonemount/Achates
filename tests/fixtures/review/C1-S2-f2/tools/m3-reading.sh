# A helper of run.sh (not a fixture), sourced: M3's reading of the keys proof, verbatim from scripts/gate.sh on main at 78ed871e
# (unchanged since dd64f08f, M3-T13d), renamed *_m3 so that it can sit beside the branch's functions. It read the conformance report
# right throughout and the differential's right until 804a84dc; run.sh holds the new reading to "not looser than this" on those reports.

# keys_rows <file>: the result rows of a `achates diff` or `achates conformance` run, "<name>\t<result rows mismatches timeouts>\t<kept|run>".
keys_rows_m3() {
  awk '
    /^(pass|fail|error|not-modeled) +[0-9]+ +[0-9]+ +[0-9]+ +[0-9]+ +[0-9]+ / { kept = ($0 ~ /\(memoized\)$/) ? "kept" : "run"; printf "%s %s\t%s %s %s %s\t%s\n", $7, $8, $1, $2, $3, $4, kept; next }
    /^[A-Za-z0-9_-]+ +(pass|fail|error) +[0-9]+ +[0-9]+ +[0-9]+ +[0-9]+ +[0-9]+/ { kept = ($0 ~ /\(memoized\)$/) ? "kept" : "run"; printf "%s\t%s %s %s %s\t%s\n", $1, $2, $3, $4, $5, kept }
  ' "$1"
}
# keys_stale <what> <selection rows> <fresh rows>: print the counts; fail when a result the selection kept is not the fresh one.
keys_stale_m3() {
  awk -F'\t' -v what="$1" '
    FNR == NR { fresh[$1] = $2; next }
    { total++; if ($3 != "kept") { run++; next }
      kept++
      if (!($1 in fresh)) { print "STALE: " $1 ": kept, and absent from the fresh run"; bad++ }
      else if (fresh[$1] != $2) { print "STALE: " $1 ": kept [" $2 "], fresh [" fresh[$1] "]"; bad++ } }
    END { printf "  %s: %d result(s), %d kept from the store, %d run; %d kept result(s) differ from the fresh run\n", what, total, kept, run, bad; exit bad > 0 }
  ' "$3" "$2"
}
# keys_changed <rows a> <rows b>: the number of names whose result differs between the two runs.
keys_changed_m3() { awk -F'\t' 'FNR == NR { a[$1] = $2; next } ($1 in a) && a[$1] != $2 { n++ } END { print n + 0 }' "$1" "$2"; }
# keys_build_m3 <selection build report> <fresh build report>: M3's build comparison, the lines of keys_plant on main at 78ed871e
# ("the build: a package that the selection run left alone (hit) must not fail in the fresh run"), its expectations left out.
# Exit 1 when it fails the proof (no fresh report, or a hit of the selection that failed in the fresh run), 0 when it passes.
keys_build_m3() {
  local hits failed stale
  [ -s "$2" ] || return 1
  hits="$(awk '$1 == "hit" { print $2 }' "$1" | sort -u | grep -v '^$' || true)"
  failed="$(awk '$1 == "failed" { n = split($2, p, "/"); print p[n-3] "/" p[n-2] "/" p[n-1] "/" p[n] }' "$2" | sort -u | grep -v '^$' || true)"
  hits="$(printf '%s\n' "$hits" | awk -F/ 'NF { print $(NF-3) "/" $(NF-2) "/" $(NF-1) "/" $NF }')"
  stale="$(comm -12 <(printf '%s\n' "$hits") <(printf '%s\n' "$failed") | grep -v '^$' || true)"
  [ -z "$stale" ]
}
