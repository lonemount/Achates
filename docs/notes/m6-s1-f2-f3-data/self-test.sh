#!/usr/bin/env bash
# Repeat the complete affected self-test, including both modes and unchanged checks.
set -uo pipefail
set -- --library
. scripts/gate.sh
. scripts/gate-budget-test.sh
bad=0
check() {
  if [[ "$2" == 0 ]]; then printf 'self-test ok: %s\n' "$1"
  else printf 'self-test FAIL: %s\n' "$1"; bad=1; fi
}
TABLE_CLASSES="$(mktemp -d)"
trap 'rm -rf "$TABLE_CLASSES"' EXIT
/usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" scripts/GateSupervisor.java || exit 2
for round in 1 2 3; do
  scratch="$(mktemp -d)"
  printf 'round=%s load=%s\n' "$round" "$(< /proc/loadavg)"
  TIMEFORMAT='wall=%R user=%U sys=%S'
  time orphan_budget_self_test "$scratch"
  rm -rf "$scratch"
done
exit "$bad"
