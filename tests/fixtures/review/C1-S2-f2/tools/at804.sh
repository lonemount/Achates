#!/usr/bin/env bash
# A helper of run.sh --power (not a fixture): would K6 have failed at 804a84dc? The reading the branch adds, written for the columns
# before 804a84dc (its two column lists and its count of numbers changed, nothing else), against the forms before and at that commit.
# Green before means K6 would have passed on the old form; red at means 804a84dc's own gate would have stopped on its first read.
#   tools/at804.sh <repo root> <out dir>      exit 0 when it is so
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
root="$(cd "$1" && pwd)"; w="$(mkdir -p "$2" && cd "$2" && pwd)" || exit 1
cap="$here/captured"
cd "$root" || exit 1
set --
unset ACHATES_IN_CONTAINER
. scripts/gate.sh
set +o pipefail
bash "$here/tools/render.sh" "$cap" "$w/r" || exit 1
fails=0
check() { if [ "$2" = 0 ]; then echo "   ok: $1"; else echo "   FAIL: $1"; fails=$((fails + 1)); fi; }
text="$(declare -f keys_rows | sed -e '1s/^keys_rows /keys_rows_at3 /' \
  -e "s/diff_columns='result|rows|mismatch|timeouts|not run|stop fail|jvm ms|model ms|method (unit)'/diff_columns='result|rows|mismatch|timeouts|jvm ms|model ms|method (unit)'/" \
  -e "s/conf_columns='operation|result|rows|mismatch|timeouts|not run|stop fail|jvm ms|model ms'/conf_columns='operation|result|rows|mismatch|timeouts|jvm ms|model ms'/" \
  -e 's/for ((i = 2; i <= 7; i++))/for ((i = 2; i <= 5; i++))/' -e 's/for (i=2; i<=7; i++)/for (i=2; i<=5; i++)/')"
[ "$(printf '%s\n' "$text" | grep -c "jvm ms|model ms\|i<=5")" -ge 3 ]; check "the reading for the columns before 804a84dc derives from the branch's" "$?"
eval "$text"
for t in base sel fresh; do
  keys_rows_at3 "$w/r/m3.$t.diff.txt" diff > "$w/o.$t.diff" 2> "$w/e.$t.diff" && keys_rows_at3 "$w/r/m3.$t.conf.txt" conf > "$w/o.$t.conf" 2> "$w/e.$t.conf"
  check "before 804a84dc: $t reads ($(wc -l < "$w/o.$t.diff") methods, $(wc -l < "$w/o.$t.conf") operations)" "$?"
done
keys_stale diff "$w/o.sel.diff" "$w/o.fresh.diff" > /dev/null && keys_stale conf "$w/o.sel.conf" "$w/o.fresh.conf" > /dev/null \
  && keys_expect diff none "$w/o.sel.diff" > /dev/null && keys_expect diff all "$w/o.fresh.diff" > /dev/null
check "before 804a84dc: K6's comparisons pass" "$?"
for t in sel fresh; do
  ! keys_rows_at3 "$cap/$t.diff.txt" diff > /dev/null 2> "$w/x.$t" && grep -q "unexpected header\|exactly one named header" "$w/x.$t"
  check "at 804a84dc: the differential's $t report refused at its header" "$?"
  ! keys_rows_at3 "$cap/$t.conf.txt" conf > /dev/null 2> "$w/y.$t" && grep -q "unexpected header\|exactly one named header" "$w/y.$t"
  check "at 804a84dc: conformance's $t report refused at its header" "$?"
done
[ "$fails" = 0 ]
