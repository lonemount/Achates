#!/usr/bin/env bash
# Select the affected self-test and its unchanged assertions from the live source.
set -uo pipefail
. scripts/gate.sh
bad=0
check() {
  if [[ "$1" == 'prelude work and detached CPU are counted before E' ]]; then
    printf '%s\n' "$out"
  fi
  if [[ "$2" == 0 ]]; then printf 'self-test ok: %s\n' "$1"
  else printf 'self-test FAIL: %s, load=%s\n' "$1" "$(< /proc/loadavg)"; bad=1; fi
}
run_selected() {
  local scratch out rc baseline pid initial mode control selected_source
  scratch="$(mktemp -d)"
  selected_source="$(sed -n '/^  # Real CPU capture/,/^  kill "$baseline"; wait "$baseline" 2>\/dev\/null || :/p' scripts/gate-budget-test.sh)"
  [[ "$selected_source" == *'prelude work and detached CPU are counted before E'* ]] || return 2
  selected_source="${selected_source/for mode in detached exit unbound reading detached-limit; do/for mode in detached; do}"
  eval "$selected_source"
  rm -rf "$scratch"
}
printf 'affinity=%s CLK_TCK=%s host-load=%s\n' "$(taskset -pc $$)" "$(getconf CLK_TCK)" "$(< /proc/loadavg)"
TABLE_CLASSES="$(mktemp -d)"
/usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" scripts/GateSupervisor.java || exit 1
run_selected
rc=$?
rm -rf "$TABLE_CLASSES"
[[ "$rc" == 0 && "$bad" == 0 ]]
