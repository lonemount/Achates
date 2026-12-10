#!/usr/bin/env bash
# Select an existing self-test's source and assertions, without changing them.
# Ranges refer to the gate sources committed with this record; no hook uses this driver.
set -uo pipefail
selected="$1"
. scripts/gate.sh
bad=0
check() {
  if [[ "$2" == 0 ]]; then printf 'ok: %s\n' "$1"
  else printf 'FAIL: %s, load=%s\n' "$1" "$(< /proc/loadavg)"; bad=1; fi
}
run_selected() {
  local out rc start scratch baseline pid initial mode control
  case "$selected" in
    foreground) eval "$(sed -n '1791,1796p' scripts/gate.sh)";;
    bg-two|bg-slow|pool|queue-fail|early-fail|cancel)
      eval "$(sed -n '2137,2139p' scripts/gate.sh)"
      case "$selected" in
        bg-two) eval "$(sed -n '2140,2142p;2145,2150p' scripts/gate.sh)";;
        bg-slow) eval "$(sed -n '2144p;2155,2158p' scripts/gate.sh)";;
        pool) eval "$(sed -n '2160,2166p' scripts/gate.sh)";;
        queue-fail) eval "$(sed -n '2192,2198p' scripts/gate.sh)";;
        early-fail) eval "$(sed -n '2204,2208p' scripts/gate.sh)";;
        cancel) eval "$(sed -n '2209,2215p' scripts/gate.sh)";;
      esac
      rm -rf "$bgm" "$bgc" "$bgp";;
    lock-*)
      eval "$(sed -n '2447,2461p' scripts/gate.sh)"
      case "$selected" in
        lock-serial) eval "$(sed -n '2462,2467p' scripts/gate.sh)";;
        lock-nested) eval "$(sed -n '2469,2473p' scripts/gate.sh)";;
        lock-stop) eval "$(sed -n '2475,2479p' scripts/gate.sh)";;
        lock-daemon) eval "$(sed -n '2481,2484p' scripts/gate.sh)";;
        *) return 2;;
      esac
      rm -rf "$lk";;
    budget-*)
      selected="${selected#budget-}"
      scratch="$(mktemp -d)"
      eval "$(sed -n '138,216p' scripts/gate-budget-test.sh | sed 's/for mode in detached exit unbound reading detached-limit; do/for mode in "$selected"; do/')"
      rm -rf "$scratch";;
    table-*)
      selected="${selected#table-}"
      # The generated tier, selected mode and its entire assertion block.
      eval "$(sed -n '2,104p' scripts/gate-table-test.sh | sed 's/for mode in legacy substitution pipeline wait return unbound subshell completed; do/for mode in "$selected"; do/')
}"
      table_self_test;;
    loaded-*)
      . scripts/gate-table-test.sh
      selected="${selected#loaded-}"
      eval "$(declare -f loaded_table_self_test | sed 's/for mode in limit noverdict;/for mode in "$selected";/')"
      loaded_table_self_test;;
    *) return 2;;
  esac
}
TABLE_CLASSES="$(mktemp -d)"
/usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" scripts/GateSupervisor.java || exit 1
run_selected
rc=$?
rm -rf "$TABLE_CLASSES"
[[ "$rc" == 0 && "$bad" == 0 ]]
