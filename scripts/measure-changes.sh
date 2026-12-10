#!/usr/bin/env bash
# The numbers of M3-T13a (decision "M3-plan" item 4; docs/notes/budget5.md): what `make gate` costs after four small changes, in a scratch copy of the
# checkout whose store of results is warm.
#   scripts/measure-changes.sh [--out DIR] [--warm N] [--only note|lifter|emitter|runtime]
# A scratch copy (scripts/gate.sh: scratch_make, with real copies of every build output, so that nothing the runs write is a hard link of the checkout's) runs
# `scripts/gate.sh gate` until it passes (at most N times, default 3: a cold gate does not fit its budget on a loaded host, and what it finished stays in the
# store), then, for each change: the change is made, the gate runs once and the run is measured (wall seconds, CPU seconds of the whole container from the
# cgroup, and the rows of the table of the steps that did not come from the memo), the change is taken back and the gate runs once more, unmeasured, so that
# the next change starts from the warm tree (the build outputs follow the tree). The changes:
#   note     a new file under docs/notes/
#   lifter   a field that nothing reads in frontend/lift's Lifter: the jar changes, no IR does
#   emitter  the emitter writes `Java.isub 0#32 a` for `Java.ineg a` in spec.Arith#neg: one fixture's Lean (two packages) changes, the same value
#   runtime  a definition in lean/AchatesExec/Java/Prim.lean that no method and no operation mentions
# The rows go to DIR/<change>.txt and the summary to standard output. Nothing is committed and the checkout is not touched.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
# shellcheck source=scripts/gate.sh
. scripts/gate.sh

out="$PWD/.achates-cache/measure5"; warm=3; only=""
while [ $# -gt 0 ]; do
  case "$1" in
    --out) shift; out="$(cd "$(dirname "${1:?}")" && pwd)/$(basename "$1")" ;;
    --warm) shift; warm="${1:?}" ;;
    --only) shift; only="${1:?}" ;;
    *) echo "usage: $0 [--out DIR] [--warm N] [--only note|lifter|emitter|runtime]" >&2; exit 2 ;;
  esac
  shift
done
mkdir -p "$out"

cpu_us() { awk '/^usage_usec/ { print $2 }' /sys/fs/cgroup/cpu.stat 2>/dev/null; }
load_line() { echo "load: $(cut -d' ' -f1-3 /proc/loadavg) on $(nproc) cores; cpu pressure $(sed -n 's/^some avg10=\([0-9.]*\) avg60=\([0-9.]*\).*/avg10=\1 avg60=\2/p' /proc/pressure/cpu 2>/dev/null)"; }

s="$(scratch_make "")" || exit 1
trap 'scratch_drop "$s"' EXIT
for d in lean/.lake build frontend/*/build generator/build build-logic/build mutation/build; do
  [ -e "$d" ] || continue
  rm -rf "${s:?}/$d"; cp -a "$d" "$s/$d"
done
# the generated packages hold the absolute path of lean/ in their lakefile and manifest: the copy builds its own, against its own lean/
rm -rf "${s:?}/build/fixtures-lean" "${s:?}/build/gen"
echo "measure-changes: scratch copy $s, rows in $out"

# run_gate <label> <measured: 1|0>: `scripts/gate.sh gate` in the copy; prints wall, CPU and the rows of the steps that were not memoized.
run_gate() {
  local label="$1" measured="$2" c0 c1 t0 t1 rc
  load_line
  c0="$(cpu_us)"; t0="$(date +%s)"
  ( cd "$s" && bash scripts/gate.sh gate ) > "$out/$label.txt" 2>&1; rc=$?
  c1="$(cpu_us)"; t1="$(date +%s)"
  echo "$label: exit $rc, wall $((t1 - t0)) s, container CPU $(( (c1 - c0) / 1000000 )) s ($(grep -E '^total' "$out/$label.txt" | tr -s ' '))"
  if [ "$measured" = 1 ]; then
    echo "  steps that did not come from the memo (step, result, seconds, cpu):"
    awk '/^tier gate: step/ { on = 1; next } on && /^total/ { exit } on && !/memoized/ && !/^ *at +[0-9]/ && !/^probe readings/ { print "   " $0 }' "$out/$label.txt"
  fi
  return "$rc"
}

# the changes: <name>_apply and <name>_revert, in the copy
note_apply()   { echo "a note $(date +%s%N)" > "$s/docs/notes/zz-measure-note.md"; }
note_revert()  { rm -f "$s/docs/notes/zz-measure-note.md"; }
lifter_apply() {
  cp "$s/frontend/lift/src/main/java/achates/lift/Lifter.java" "$out/Lifter.java.orig"
  sed -i 's|^public final class Lifter {$|&\n  private static final int T13A_MEASURE = 1;   // scripts/measure-changes.sh: a change to the lifter that changes no IR|' "$s/frontend/lift/src/main/java/achates/lift/Lifter.java"
  grep -q T13A_MEASURE "$s/frontend/lift/src/main/java/achates/lift/Lifter.java"
}
lifter_revert() { cp "$out/Lifter.java.orig" "$s/frontend/lift/src/main/java/achates/lift/Lifter.java"; }
emitter_apply() {
  local f="$s/frontend/emit/src/main/java/achates/emit/LeanEmitter.java"
  cp "$f" "$out/LeanEmitter.java.orig"
  printf '%s\n' '        files.put("Funs.lean", files.get("Funs.lean").replace("def spec.Arith.neg (a : _root_.JInt) : _root_.JResult _root_.JInt := do\n  .ok (_root_.Java.ineg a)",' \
    '                "def spec.Arith.neg (a : _root_.JInt) : _root_.JResult _root_.JInt := do\n  .ok (_root_.Java.isub 0#32 a)"));   // scripts/measure-changes.sh: one fixture'"'"'s Lean changes' > "$out/emitter.patch"
  sed -i "/^        files.put(\"Main.lean\", main(methods));\$/r $out/emitter.patch" "$f"
  grep -q 'isub 0#32 a' "$f"
}
emitter_revert() { cp "$out/LeanEmitter.java.orig" "$s/frontend/emit/src/main/java/achates/emit/LeanEmitter.java"; }
runtime_apply() {
  local f="$s/lean/AchatesExec/Java/Prim.lean"
  cp "$f" "$out/Prim.lean.orig"
  { cat "$out/Prim.lean.orig"; printf '\n/-- scripts/measure-changes.sh: a definition that no method and no operation mentions. -/\ndef t13aUnused (a : JInt) : JInt := a\n'; } > "$f.planted" && mv "$f.planted" "$f"
}
runtime_revert() { cp "$out/Prim.lean.orig" "$s/lean/AchatesExec/Java/Prim.lean"; }

# the warm-up: the gate on the unchanged tree, until it passes
w=0; passed=0
while [ "$w" -lt "$warm" ]; do
  w=$((w + 1))
  if run_gate "warm$w" 0; then passed=1; break; fi
done
[ "$passed" = 1 ] || echo "the warm-up did not pass in $warm run(s) (a cold gate does not fit its budget on a loaded host); the numbers below follow a store that may not be warm for every step"
run_gate "second" 1

for change in note lifter emitter runtime; do
  [ -z "$only" ] || [ "$only" = "$change" ] || continue
  echo "== change: $change"
  "${change}_apply" || { echo "the change could not be made"; continue; }
  run_gate "$change" 1
  "${change}_revert"
  run_gate "$change-reverted" 0 > /dev/null
done
