#!/usr/bin/env bash
# A helper of run.sh (not a fixture): renders report forms that no cheap run can print, from the captured reports of today's CLI
# (captured/*.txt) and the printf formats of the printers, so that run.sh can feed them to the keys proof's reading.
#   tools/render.sh <captured dir> <out dir>
# Written into <out dir>:
#   m3.<tag>.diff.txt, m3.<tag>.conf.txt   the same results in the form before 804a84dc (frontend/diff Report.print and
#                                          ConformanceCommand.report at 804a84dc^: no `not run`, no `stop fail`, no second totals line);
#                                          M3's reading read these right
#   unit.diff.txt                          today's per-unit form (Report.print with more than METHOD_LINES = 400 methods): 401 methods in
#                                          two units, one of which did not pass and so also has a per-method line
# Bash's printf takes the same %-Ns/%Nd conversions as java.util.Formatter does for these arguments.
set -u
cap="$1"; out="$2"; mkdir -p "$out"
for tag in base sel fresh; do
  {
    echo "diff, profile smoke"
    printf '%-12s %7s %9s %8s %9s %9s  %s\n' result rows mismatch timeouts "jvm ms" "model ms" "method (unit)"
    awk '/^(pass|fail|error|not-modeled) / { kept = sub(/ \(memoized\)$/, ""); name = $0; for (i = 1; i <= 8; i++) sub(/^[^ ]+ +/, "", name)
           printf "%-12s %7d %9d %8d %9d %9d  %s%s\n", $1, $2, $3, $4, $7, $8, name, kept ? " (memoized)" : "" }' "$cap/$tag.diff.txt"
    grep -E '^[0-9]+ method\(s\) in ' "$cap/$tag.diff.txt"
  } > "$out/m3.$tag.diff.txt"
  {
    echo "conformance, profile smoke"
    printf '%-14s %-8s %9s %9s %8s %10s %10s %s\n' operation result rows mismatch timeouts "jvm ms" "model ms" ""
    awk '$2 ~ /^(pass|fail|error)$/ && NF >= 9 { printf "%-14s %-8s %9d %9d %8d %10d %10d %s\n", $1, $2, $3, $4, $5, $8, $9, ($10 == "(memoized)") ? "(memoized)" : "" }' "$cap/$tag.conf.txt"
    grep -E '^[0-9]+ operation\(s\) run, ' "$cap/$tag.conf.txt"
  } > "$out/m3.$tag.conf.txt"
done
{
  echo "diff, profile smoke"
  printf '%-8s %8s %7s %9s %8s %8s %9s %9s %9s  %s\n' methods pass rows mismatch timeouts "not run" "stop fail" "jvm ms" "model ms" unit
  printf '%-8d %8d %7d %9d %8d %8d %9d %9d %9d  %s\n' 200 200 12000 0 0 0 0 5100 900 generated/g/Unit0 201 200 12060 3 0 0 0 5200 950 generated/g/Unit1
  printf '%-12s %7d %9d %8d %8d %9d %9d %9d  %s (%s)\n' fail 60 3 0 0 0 31 8 'g.Unit1#m17(I)I' generated/g/Unit1
  echo "401 method(s) in 2 unit(s): 400 pass, 1 fail, 0 not modeled, 0 error(s); 24060 row(s), 3 mismatch(es); 0 memoized"
  echo "0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches"
} > "$out/unit.diff.txt"
