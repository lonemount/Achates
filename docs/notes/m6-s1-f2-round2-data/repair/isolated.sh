#!/usr/bin/env bash
# Run source blocks and their unchanged checks, one case at a time on L2.
set -uo pipefail
. scripts/gate.sh
. scripts/gate-budget-test.sh
. scripts/gate-table-test.sh
bad=0
check() {
  if [[ "$2" == 0 ]]; then echo "self-test ok: $1"
  else echo "self-test FAIL: $1"; bad=1; fi
}
block() { awk -v s="$2" -v e="$3" '!on && $0 ~ s {on=1} on {print; if (index($0,e)) exit}' "$1"; }
TABLE_CLASSES="$(mktemp -d)"
trap 'rm -rf "$TABLE_CLASSES"' EXIT
/usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" scripts/GateSupervisor.java || exit 2
run_case() {
  local selected="$1" out rc start bgm bgc bgp scratch baseline pid initial mode control lk
  case "$selected" in
    over)
      start="$(now_us)"
      eval "$(block scripts/gate.sh '^  out="\$\( run_tier st-over 2 st_over 2>&1 \)"; rc=\$\?$' 'check "the running step was killed when the budget ran out"')";;
    bg-two|bg-pool|bg-cancel|queue-fail|early-fail|bg-slow)
      eval "$(block scripts/gate.sh '^  local bgm bgc bgp$' 'git add f.txt )')"
      case "$selected" in
        bg-two) eval "$(block scripts/gate.sh '^  st_bg_two\(\)' 'check "background steps run at the same time"')";;
        bg-pool) eval "$(block scripts/gate.sh '^  st_bg_pool\(\)' 'check "a pool runs at most BG_MAX steps at a time, and as many"')";;
        bg-cancel) eval "$(block scripts/gate.sh '^  st_bg_cancel\(\)' 'check "a step still running when an earlier one failed is killed and named"')";;
        queue-fail) eval "$(block scripts/gate.sh '^  st_q_fail\(\)' 'check "a queue stops at the first failure, and the step that waited for it never runs"')";;
        early-fail) eval "$(block scripts/gate.sh '^  st_bg_early\(\)' 'check "a failure is reported when it happens, and the steps before it in the order are not waited for"')";;
        bg-slow)
          eval "$(sed -n '/^  st_bg_slow() {/p' scripts/gate.sh)"
          start="$(now_us)"
          eval "$(block scripts/gate.sh '^  out=.*self_test_limit 10 run_tier st-bg-slow ' 'check "a background step over the budget is killed and named"')";;
      esac
      rm -rf "$bgm" "$bgc" "$bgp";;
    lock)
      eval "$(awk '/^  local lk lkp lka lkb;/ {on=1} on && /^  # the CLI is installed/ {exit} on {print}' scripts/gate.sh)";;
    orphan)
      scratch="$(mktemp -d)"; orphan_budget_self_test "$scratch"; rm -rf "$scratch";;
    budget-*)
      scratch="$(mktemp -d)"; selected="${selected#budget-}"
      eval "$(block scripts/gate-budget-test.sh '^  cat > "\$scratch/tier.sh" <<.EOF.$' 'kill "$baseline"; wait "$baseline"' | sed 's/for mode in detached exit unbound reading detached-limit; do/for mode in "$selected"; do/')"
      rm -rf "$scratch";;
    table)
      table_self_test;;
    *) return 2;;
  esac
}
for round in 1 2 3; do
  for selected in over bg-two bg-pool bg-cancel queue-fail early-fail bg-slow lock orphan budget-detached budget-reading budget-detached-limit table; do
    printf 'round=%s case=%s load=%s\n' "$round" "$selected" "$(< /proc/loadavg)"
    TIMEFORMAT='wall=%R user=%U sys=%S'
    time run_case "$selected"
  done
done
exit "$bad"
