#!/usr/bin/env bash
# route.sh <repo root> <out dir> cut|whole
# Drives the root's whole deep tier, `tier_deep` with AFFECTED unset (DEEP_MUTATION and DEEP_GENERATOR `later`), through its real
# `tier_gate`, `install_step`, `fixture_steps` and `review_deep`. Every piece of work is a stand-in that does nothing: the install
# step's command (the install as it is), the background, memo and queued steps, the review sets and every other `step`. The one
# exception is the step under test, "deep verdict: planted worker failures". It runs in the environment the route gave it.
#   cut    the root's scripts/prove-deep-verdict.sh up to and including its first passing control (`reset "$plain"; run ok pass :a`),
#          cut from the root's file when this runs. The prover's own `root=` line becomes the absolute root.
#   whole  the step's command as it is.
# Writes into <out>: gate.env (the two variables as `bg_begin "gradle build"` starts the gate's Gradle build), deep.env (the same at
# the step), deep.cmd (the step's command), deep.log and deep.rc (its output and exit code), prove-cut.sh (the cut prover, written in
# both modes for run.sh's control).
# A route that never reaches the step writes no deep.rc.
set -uo pipefail
rv_root="$1" rv_out="$2" rv_mode="$3"
case "$rv_mode" in cut|whole) ;; *) echo "route.sh: mode cut|whole" >&2; exit 2 ;; esac
set --
cd "$rv_root" || exit 2
. scripts/gate.sh || exit 2   # sourced: it defines the functions and returns before its dispatch

envline() {
  printf 'ACHATES_INSTALL_READY_ROOT=%s\nACHATES_NO_REBUILD=%s\n' \
    "${ACHATES_INSTALL_READY_ROOT-<unset>}" "${ACHATES_NO_REBUILD-<unset>}"
}
run_deep() {
  if [ "$*" != "bash scripts/prove-deep-verdict.sh" ]; then
    echo "route: the step's command is not 'bash scripts/prove-deep-verdict.sh': $*"; return 3
  fi
  awk -v root="$rv_root" '
    !r && $0 == "root=\"$(cd \"$(dirname \"$0\")/..\" && pwd)\"" { print "root=\"" root "\""; r = 1; next }
    { print }
    r && $0 == "reset \"$plain\"; run ok pass :a" { c = 1; exit }
    END { if (!r || !c) exit 3 }' scripts/prove-deep-verdict.sh > "$rv_out/prove-cut.sh" \
    || { echo "route: the prover's root line or its first passing control is not where this set expects it"; return 3; }
  echo 'echo "deep proof prefix: the first passing control passed"' >> "$rv_out/prove-cut.sh"
  if [ "$rv_mode" = cut ]; then bash "$rv_out/prove-cut.sh"; else "$@"; fi
}

# Stand-ins for the work. The tier functions, install_step's export and the order are the root's own.
memo_prepare() { :; }; install_prepare() { :; }; install_key() { echo stand-in; }; memo_key() { echo stand-in; }
gradle_tree() { echo stand-in; }; jdk_closure_tree() { echo stand-in; }; roles_tree() { echo stand-in; }; keys_proof_text() { :; }
bg_begin() { [ "$1" != "gradle build" ] || envline > "$rv_out/gate.env"; }
bg_begin_always() { :; }; bg_begin_after() { :; }; bg_end() { :; }
memo_step() { :; }; q_add() { :; }; q_run() { :; }; review_begin() { :; }; review_end() { :; }
add_row() { :; }; skip() { :; }; review_runs() { :; }; reads_declared_sets() { :; }
step() {
  local name="$1"; shift
  case "$name" in
    "deep verdict: planted worker failures")
      envline > "$rv_out/deep.env"; printf '%s\n' "$*" > "$rv_out/deep.cmd"
      run_deep "$@" > "$rv_out/deep.log" 2>&1; echo "$?" > "$rv_out/deep.rc" ;;
  esac
  return 0
}

unset AFFECTED AFFECTED_SINCE
DEEP_MUTATION=later DEEP_GENERATOR=later tier_deep > "$rv_out/tier.log" 2>&1
exit 0
