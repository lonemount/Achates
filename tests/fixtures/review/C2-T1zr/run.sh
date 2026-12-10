#!/usr/bin/env bash
# C2-T1zr review: the scalar walk's joins (lean/AchatesProof/Tv/Walk.lean, `joinInputNames`, `joinContinuation`, the helper
# context of `forwardRegion`) and the callee diagnostic of `buildTyped`, changed for the classes J1, J2 and C of
# docs/runs/c2-t1zq.md.
# The property: `achates_tv` closes the theorem `<fn>.tv` of a covered scalar method exactly when its model agrees with the
# IR's semantics. A local that a join's proof no longer compares is one that no statement reads before it is bound again,
# and the proof holds for every value of it: a model that reads a stale value at or after a join is refused at that join
# or at the read. A true correspondence closes whether or not a loop follows the join; a caller's failure names the callee
# whose proof stopped.
#   run.sh [--deep] [<repo root>]        CASES='<regex>' keeps the packages whose name it matches whole
# The cases are the rows of expected/cases.tsv (tier, package, kind, source, compilers, entries, plants); the theorems a
# package must have refused are the rows of expected/verdicts.tsv, every other theorem of the package must close
# (tools/judge.py). A source `diag:<path>` is a case of docs/runs/c2-t1zq/cases. A planted package is the emitter's
# package with the substitutions of its table made in `Funs.lean` (tools/plant.py).
# Gate, one case of each finding of round 1 that fits the gate's cap:
#   F1. `probes/Q.java` under ecj (k1 and k4: the later loop binds the rebound local on every path to its exit and the
#   method reads it after the loop; k2, k3, k5 controls) and `probes/ReturnInLoop.ir.json` (a valid document whose last
#   statement is a loop that returns from inside).
#   F2. `probes/D.java` planted, under ecj: a model wrong in a first helper join, before the jump to the second, is refused
#   with the statement that stopped the walk, not with `tv.helper.scope.mismatch` (d1 a recursive method, d4 a loop block
#   inside one; d2 a loop block of a plain method, d3 unplanted).
# --deep adds:
#   F3. `probes/O.java` under both compilers: an `outlined` statement after the join (thirty-two nested ifs, the fewest
#   the structurer outlines), o1 J1's shape, o3 J2's, o2 a control, o4 the outline's body reading the rebound local;
#   O planted: o4's model reads the stale value.
#   Q and D planted under javac; D unplanted; the honest probes P (joins before loops), R (helper joins of recursive
#   methods), T (last loops), N (nested loops, a switch's join, a labeled block, joins in a row, a join that leaves a
#   loop; n12 is F1's shape through a nested loop) and S (the plants' controls; s12 is F1's shape) under both compilers;
#   S planted (twelve stale values: read after the join past a later loop, inside it, after its continue, after its
#   break, by a call, by a divisor check, of a long, at a recursive method's helper join, at a loop block's helper join,
#   of a local the join dropped), and the backward walk alone on S and S planted (tools/backward.py: `achates_tv`
#   reports one direction's stop); C and C planted (the callee diagnostic: the failing callee is named, never the
#   recursive one called after it); the eleven cases and controls of the diagnosis, which all close now; and the
#   validation check (scripts/tv-check.sh) on every unplanted package whose theorems closed.
#   Round 2: X (an `outlined` statement inside the loop that follows the join: F1's and F3's repairs together) and X
#   planted (x1's model reads the entry's `b` where the method reads the loop's); U and W (honest joins inside loop
#   bodies, whose continuation reaches a back edge; joins that leave an inner loop toward the outer back edge; recursive
#   methods with joins around their own call). probes/V.java is no case (round 2's observation O7).
# repair/Walk.patch is the repair of the three findings as round 1 gives it, word for word (not applied by this script).
# No timed assertion. Gate about 36 CPU seconds; --deep about 20 minutes on two cores at round 1, more with round 2's
# four packages (the check reaches 3.6 GB).
# Needs java, javac, python3, bin/achates (built, with its install's ecj) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "C2-T1zr review: FAIL $t is not on PATH" >&2; exit 1; }
done
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
export ACHATES_NO_REBUILD=1
A="$root/bin/achates"
"$A" --version > /dev/null || { echo "C2-T1zr review: FAIL bin/achates does not run" >&2; exit 1; }
ecj="$(ls "$root"/frontend/cli/build/install/achates/lib/ecj-*.jar 2> /dev/null | head -1)"
[ -n "$ecj" ] || { echo "C2-T1zr review: FAIL no ecj jar in the CLI's install" >&2; exit 1; }
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/c2-t1zr-review.XXXXXX")"
echo "C2-T1zr review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }

# one <name> <kind> <source> <compiler> <entries> <plants>: emit, plant, build `Tv`, judge; at --deep the check
one() {
  local name="$1" kind="$2" source="$3" compiler="$4" entries="$5" plants="$6" d label rc line args e
  label="$name"; [ "$compiler" = "-" ] || label="$name ($compiler)"
  d="$work/$name-$compiler"; mkdir -p "$d/classes"
  case "$source" in diag:*) source="$root/docs/runs/c2-t1zq/cases/${source#diag:}" ;; *) source="$here/$source" ;; esac
  [ -f "$source" ] || { fail "$label" "no source $source"; return; }
  if [ "$kind" = ir ]; then
    cp "$source" "$d/ir.json"
  else
    case "$compiler" in
      ecj) java -jar "$ecj" --release 21 -g -proc:none -encoding UTF-8 -nowarn -Xemacs -d "$d/classes" "$source" ;;
      javac) javac --release 21 -g -proc:none -encoding UTF-8 -d "$d/classes" "$source" ;;
    esac > "$d/compile.out" 2>&1 || { fail "$label" "$compiler: $(tail -1 "$d/compile.out" | cut -c1-200)"; return; }
    args=(); for e in $entries; do args+=("--entry=$e"); done
    "$A" extract --compiler="$compiler" --classpath="$d/classes" --closure "${args[@]}" --out="$d/ir.json" > "$d/extract.out" 2>&1 ||
      { fail "$label" "achates extract: $(tail -1 "$d/extract.out" | cut -c1-200)"; return; }
  fi
  "$A" check --out="$d/mf.json" "$d/ir.json" > "$d/check.out" 2>&1 || { fail "$label" "achates check: $(tail -1 "$d/check.out" | cut -c1-200)"; return; }
  "$A" lean --manifest="$d/mf.json" --out="$d/pkg" "$d/ir.json" > "$d/lean.out" 2>&1 || { fail "$label" "achates lean: $(tail -1 "$d/lean.out" | cut -c1-200)"; return; }
  if [ "$plants" != "-" ]; then
    line="$(python3 -I "$here/tools/plant.py" "$here/expected/$plants" "$d/pkg/Funs.lean" 2>&1)" || { fail "$label" "${line#FAIL }"; return; }
  fi
  bash "$root/scripts/lake.sh" --root "$root" -C "$d/pkg" build Tv > "$d/build.out" 2>&1; rc=$?
  # shellcheck disable=SC2086
  line="$(python3 -I "$here/tools/judge.py" "$name" "$here/expected/verdicts.tsv" "$d/pkg" "$d/build.out" "$rc" $entries 2>&1)" ||
    { fail "$label" "${line#FAIL $name: }"; return; }
  pass "$label: ${line#ok $name: }"
  case "$deep:$name" in 1:S|1:S-planted)
    # shellcheck disable=SC2086
    if python3 -I "$here/tools/backward.py" gen "$d/pkg" ${entries#t.S#g(I)I } > "$d/backward.gen" 2>&1; then
      bash "$root/scripts/lake.sh" --root "$root" -C "$d/pkg" env lean -DautoImplicit=false TvB.lean > "$d/backward.out" 2>&1
      # shellcheck disable=SC2086
      line="$(python3 -I "$here/tools/backward.py" judge "$name" "$here/expected/verdicts.tsv" "$d/backward.out" ${entries#t.S#g(I)I } 2>&1)" &&
        pass "$label: ${line#ok $name: }" || fail "$label, backward alone" "${line#FAIL $name: }"
    else
      fail "$label, backward alone" "$(tail -1 "$d/backward.gen" | cut -c1-200)"
    fi ;;
  esac
  [ "$deep" = 1 ] && [ "$plants" = "-" ] || return 0
  bash "$root/scripts/tv-check.sh" --package "$d/pkg" --manifest "$d/mf.json" --ir "$d/ir.json" > "$d/tvcheck.out" 2> "$d/tvcheck.err"; rc=$?
  line="$(grep '^tv-check: ' "$d/tvcheck.out" | tail -1)"
  if [ "$rc" = 0 ] && printf '%s\n' "$line" | grep -Eq '^tv-check: ([0-9]+) accepted, \1 validated, 0 uncovered$'; then
    pass "$label, the validation check: ${line#tv-check: }"
  else
    fail "$label, the validation check" "exit $rc, ${line:-$(tail -1 "$d/tvcheck.err" | cut -c1-200)}"
  fi
}

while IFS=$'\t' read -r tier name kind source compilers entries plants; do
  [ -n "$tier" ] || continue
  [ "$tier" = gate ] || [ "$deep" = 1 ] || continue
  [ -z "${CASES:-}" ] || [[ "$name" =~ ^(${CASES})$ ]] || continue
  for compiler in ${compilers//,/ }; do
    one "$name" "$kind" "$source" "$compiler" "$entries" "$plants"
  done
done < "$here/expected/cases.tsv"

if [ "$fails" = 0 ]; then echo "C2-T1zr review: ok"; else echo "C2-T1zr review: $fails FAIL"; fi
[ "$fails" = 0 ]
