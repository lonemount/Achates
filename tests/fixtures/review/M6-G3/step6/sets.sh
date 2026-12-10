#!/usr/bin/env bash
# M6-G3, the reviewer's step on the review sets (section 7, step 6): every review set's run.sh (its gate part) once, alone, one after
# another, from the checkout; a table of the exit, the wall and the CPU (user + sys of the set's own processes) and the 1-minute load
# before and after. Not a set (no run.sh here); its output is records/sets.tsv.
#   sets.sh <repo root> <out dir> [set...]      (default: every tests/fixtures/review/*/run.sh, in name order)
set -u
root="$(cd "$1" && pwd)"; mkdir -p "$2"; out="$(cd "$2" && pwd)"; shift 2
cd "$root"
if [ "$#" = 0 ]; then set -- $(ls tests/fixtures/review/*/run.sh | awk -F/ '{print $4}'); fi
for s in "$@"; do
  read -r l1 _ < /proc/loadavg
  ( TIMEFORMAT='TIME %R %U %S'; time bash "tests/fixtures/review/$s/run.sh" . ) > "$out/$s.log" 2> "$out/$s.err"
  rc=$?
  read -r l2 _ < /proc/loadavg
  printf '%s\t%s\t%s\t%s\t%s\n' "$s" "$rc" "$(grep '^TIME ' "$out/$s.err" | tail -1)" "$l1" "$l2" >> "$out/table.tsv"
done
