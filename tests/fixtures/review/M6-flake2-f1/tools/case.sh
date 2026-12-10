#!/usr/bin/env bash
# case.sh <root> <supervisor classes> <runs> <scratch>: run the root's orphan reading case alone (orphan_budget_self_test of
# scripts/gate-budget-test.sh, its mode list cut to `reading`, as the triage and the builder ran it), on the given compiled
# GateSupervisor. Nothing of the case is rewritten but the mode list: the worker, the tier, the 200 plain workers, the release and
# the three assertions are the root's. Prints one line per run:
#   case run=<n> daemon=<ok|FAIL> own-us=<daemon-own-us> final-us=<daemon final-us>
# where daemon is the verdict of the case's own assertion 'a daemon ending mid-tier retains its final own CPU in the daemon row'
# (the one under review; the other two are the gate self-test's business and are not judged here). Exits 2 when the case cannot
# be selected or prints no verdict for that assertion.
set -uo pipefail
root="$1"; classes="$2"; runs="$3"; scratch="$4"
cd "$root" || exit 2
set -- --library
. scripts/gate.sh
sed 's/^  for mode in reading exit; do$/  for mode in reading; do/' scripts/gate-budget-test.sh > "$scratch/reading.sh"
if [[ "$(grep -c '^  for mode in reading; do$' "$scratch/reading.sh")" != 1 ]]; then
  echo "case.sh: the case's mode list 'for mode in reading exit' is not in scripts/gate-budget-test.sh" >&2; exit 2
fi
. "$scratch/reading.sh"
TABLE_CLASSES="$classes"
check() { printf 'assertion %s: %s\n' "$([[ "$2" == 0 ]] && echo ok || echo FAIL)" "$1"; }
for ((run = 1; run <= runs; run++)); do
  mkdir -p "$scratch/run$run"
  out="$(orphan_budget_self_test "$scratch/run$run" 2>&1)"
  verdict="$(sed -n 's/^assertion \(ok\|FAIL\): a daemon ending mid-tier retains its final own CPU in the daemon row$/\1/p' <<< "$out")"
  if [[ "$verdict" != ok && "$verdict" != FAIL ]]; then
    printf 'case.sh: run %s printed no verdict of the daemon assertion:\n%s\n' "$run" "$out" >&2; exit 2
  fi
  own="$(sed -n 's/^orphan .* daemon-own-us=\([0-9]*\).*/\1/p' <<< "$out")"
  final="$(sed -n 's/^daemon final-us=\([0-9]*\).*/\1/p' <<< "$out")"
  printf 'case run=%s daemon=%s own-us=%s final-us=%s\n' "$run" "$verdict" "${own:--}" "${final:--}"
done
