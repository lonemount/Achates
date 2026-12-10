#!/usr/bin/env bash
# F1: R6 must compare the cut whose pass the gate keeps (plan, M5-T10b R4/R6: "the pass is a pass of the cut world, which differs from
# the whole install only by absent entries. R6 compares the two in deep"). The lookup of that cut (reads_loaded_match_hint) recomputes
# each hint's key with the caller's JAVA_OPTS and MEMO_VERSIONS. The gate runs under short_jvm's JAVA_OPTS; `make deep` does not, and
# `gate.sh --prove-reads` leaves MEMO_VERSIONS empty. There no gate pass matches, and the newest hint is compared instead.
#   tools/r6.sh <repo root>     prints one line per check; exit 1 when a check fails
# The planted set: `cli loaded` and `path mode`. With mode `optional` it prints whether Extra.class is a resource (it loads nothing, so
# its trace holds Main alone and its cut lacks Extra: "absent", the whole install "present"); with mode `force` it loads Extra.
#   gate 1 (optional): whole, then the cut of {Main}: both pass, the cut's pass is kept.     hints {Main}
#   gate 2 (force):    the cut of {Main} fails, whole passes and adds Extra (no mark).          hints {Main}, {Main,Extra} (newest)
#   gate 3 (optional): a memo hit on the cut of {Main} (gate 1's pass). The kept world prints "absent", the whole install "present".
# Then R6 three ways: (a) under the gate's JAVA_OPTS and versions (the control: the builder's own self-test case), (c) `bash
# scripts/gate.sh --prove-reads R6` in the planted repository under the gate's JAVA_OPTS (its MEMO_VERSIONS is empty), (b) as `make
# deep` runs it (deep's JAVA_OPTS: the GATE_FRESH=1 gate part, then the comparison). Each must report the difference (exit non-zero,
# "FINDING").
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
fails=0
ok() { echo "   ok: $*"; }
bad() { echo "   FAIL $*"; fails=$((fails + 1)); }
. "$here/plant.sh"
plant_repo "$root" "$work" > "$work/plant.log" 2>&1 || { cat "$work/plant.log"; echo "   FAIL planting"; exit 1; }
# The queue's prefix assignments are this shell's environment when the gate runs the set (M5-T10a's set, README).
unset BG_CPU_CAP_MS BG_TREE BG_NOWAIT BG_ALWAYS BG_PROBE_AFTER GATE_FRESH JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS ACHATES_OPTS
. "$root/scripts/gate.sh"
set +e
cd "$work/repo" || exit 1
export ACHATES_CACHE="$work/cache"
READS_TMP="$work/tmp"; mkdir -p "$READS_TMP"
G_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData"    # short_jvm's, as `scripts/gate.sh gate` exports it
G_VERSIONS="$(tree_versions "$PWD")"
run=tests/fixtures/review/R6/run.sh
plant_set R6 $'cli loaded\npath mode' 'if [[ "$(cat mode)" == force ]]; then bin/achates memo; else bin/achates handled; fi'
refresh() { MEMO_FILES="$(tree_files "$PWD")"; reads_reset; }
mode() { printf '%s\n' "$1" > mode; refresh; }
mode optional
reads_install_prepare > "$work/prepare.log" 2>&1 || { cat "$work/prepare.log"; echo "   FAIL install inventory"; exit 1; }
gate() { JAVA_OPTS="$G_OPTS" MEMO_VERSIONS="$G_VERSIONS" reads_loaded_gate "$run" '' 0 > "$work/gate$1.out" 2>&1; }
runs() { grep -c '^reads run:' "$work/gate$1.out"; }

gate 1; rc=$?
if [[ "$rc" == 0 && "$(runs 1)" == 2 ]] && grep -qx absent "$work/gate1.out" && grep -qx present "$work/gate1.out"; then ok "gate 1: whole prints present, the cut of {Main} prints absent, both pass"
else bad "gate 1 (rc $rc):"; sed 's/^/      /' "$work/gate1.out"; fi
mode force; gate 2; rc=$?
if [[ "$rc" == 0 && "$(runs 2)" == 2 && ! -f "$(reads_loaded_state "$run")/mark" ]]; then ok "gate 2: the stored cut fails, whole passes and adds Extra (no mark)"
else bad "gate 2 (rc $rc):"; sed 's/^/      /' "$work/gate2.out"; fi
mode optional; gate 3; rc=$?
if [[ "$rc" == 0 ]] && grep -q 'cut memoized' "$work/gate3.out"; then ok "gate 3: the gate keeps gate 1's pass of the cut of {Main} (cut memoized)"
else bad "gate 3 (rc $rc):"; sed 's/^/      /' "$work/gate3.out"; fi
hints="$(ls "$(reads_loaded_state "$run")/hints" | wc -l)"
[[ "$hints" == 2 ]] && ok "two hints are stored" || bad "expected two hints, found $hints"

compare() {   # compare <name> <JAVA_OPTS> <MEMO_VERSIONS> [deep]
  local name="$1" rc=0
  if [[ "${4:-}" == deep ]]; then
    JAVA_OPTS="$2" MEMO_VERSIONS="$3" GATE_FRESH=1 reads_loaded_gate "$run" '' 0 > "$work/$name.fresh" 2>&1 \
      || { bad "($name) deep's GATE_FRESH gate part failed:"; sed 's/^/      /' "$work/$name.fresh"; }
  fi
  JAVA_OPTS="$2" MEMO_VERSIONS="$3" reads_loaded_compare "$run" > "$work/$name.out" 2>&1 || rc=$?
  if [[ "$rc" != 0 ]] && grep -q FINDING "$work/$name.out"; then ok "($name) R6 reports the kept cut's difference"
  else
    bad "($name) R6 exit $rc, no FINDING: it compared $(grep -c '^absent$' "$work/$name.out") absent / $(grep -c '^present$' "$work/$name.out") present runs, while the gate keeps the cut that prints absent"
  fi
}
# (a) and (c) record nothing (a comparison and a proof keep no pass and no hint); (b) runs deep's gate part, which records a hint, so last.
compare a-gate "$G_OPTS" "$G_VERSIONS"
rc=0; JAVA_OPTS="$G_OPTS" bash scripts/gate.sh --prove-reads R6 > "$work/c.out" 2>&1 || rc=$?
if [[ "$rc" != 0 ]] && grep -q FINDING "$work/c.out"; then ok "(c-prove-reads) the proof reports the kept cut's difference"
else bad "(c-prove-reads) exit $rc, no FINDING: $(grep -c '^absent$' "$work/c.out") absent / $(grep -c '^present$' "$work/c.out") present runs; $(grep -m1 'reads: R6:' "$work/c.out")"; fi
compare b-deep "" "$G_VERSIONS" deep
[[ "$fails" == 0 ]]
