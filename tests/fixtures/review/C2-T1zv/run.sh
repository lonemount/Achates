#!/usr/bin/env bash
# C2-T1zv review: the scalar walk's reuse of a proved quotient (lean/AchatesProof/Tv/Walk.lean, the model's division
# binds in `walk`), changed for class D of docs/runs/c2-t1zu.md.
# The property: `achates_tv` closes the theorem `<fn>.tv` of a covered scalar method exactly when its model agrees with the
# IR's semantics. Each IR division takes the quotient of a model operation that the walk has proved equal to it: two
# divisions of one statement whose operands differ only by a copied local share one quotient, and a model that divides
# another value, another way, or a stale copy is refused at the statement that holds the division.
#   run.sh [--deep] [<repo root>]        CASES='<regex>' keeps the packages whose name it matches whole
# The cases are the rows of expected/cases.tsv (tier, package, kind, source, compilers, entries, plants); the theorems a
# package must have refused are the rows of expected/verdicts.tsv, every other theorem of the package must close
# (tools/judge.py; a row marked `open` is an honest model that main's walk refuses too, round 4). A source `diag:<path>` is a case of docs/runs/c2-t1zu/cases. A planted package is the emitter's
# package with the substitutions of its table made in `Funs.lean` (tools/plant.py).
# Gate: `probes/P.java` planted, under ecj. Twelve wrong models are refused (the model divides the copy where the method
#   divides another local: in a return, an if's condition, a loop's condition, an assignment, a call's argument, a
#   remainder turned into a quotient of the copy, a quotient of an earlier statement past a join, a nested division, a
#   divisor, a loop body; the copy read after the original was assigned again; two quotients in the other order), and
#   p13, unplanted, closes: the base walk refuses it.
# --deep adds: P planted under javac; under both compilers the honest probes A (the copy on either side, int and long,
#   quotient and remainder, a constant or a local as either operand, a literal zero divisor, the original assigned again,
#   nested divisions, an if's and a loop's condition, an assignment, a return, a call's arguments, a quotient of an earlier
#   statement, loops, a recursive method), C (a recorded quotient before, inside, between and after loops, joins, a
#   switch, more than eight local steps, sixty divisions in one method), D (mutually recursive methods, a constant
#   table, conversions of the copy), B (the same shapes in methods with an array: the reference walk) and P unplanted;
#   the twelve cases and controls of the diagnosis, which all close now; and the validation check
#   (scripts/tv-check.sh) on every unplanted package.
# Round 2 (lean/AchatesProof/Tv/ReferenceWalk.lean, `bindDivisions`: after one bound division the reference walk
#   reassociates a head that stands under the model's continuation, round 1's observation O1). --deep adds, under both
#   compilers and with the validation check on the unplanted ones: F (O1's ten methods), G (28 honest methods with two
#   or more divisions in one statement of a method with an array), Q (15 more) and Q planted (fourteen wrong models,
#   each refused; q14 closes); and R (fifteen honest methods that the walk of round 2 still stops: findings F1 and F2
#   of round 2) with R planted (five of them wrong). R and R planted fail until the walk is repaired
#   (repair/ReferenceWalk.patch). Round 3 applies that repair: R and R planted pass.
# Round 3 (`loopParameterNames`: the reference walk reads a loop helper's parameter `<package>_` as the IR local named
#   like the package, round 2's observation O4). --deep adds, with the validation check on the unplanted ones: N (O4's
#   three methods, a case now), S (24 honest methods with a scalar local `t` in package `t`) and S planted (fifteen
#   wrong models through the renamed local, each refused), Y (seven with an array named `t` that the loop keeps), all
#   under both compilers, and W (another package's first component, ecj); and X (fourteen honest methods, nine of
#   which the walk of round 3 still stops with O4's message: findings F3 and F4 of round 3) with X planted (seven of
#   them wrong). X and X planted fail until the walk is repaired (repair/ReferenceWalk-round3.patch).
#   probes/V.java is no case (round 3's observation O6).
# Round 4 (the change is narrowed: `loopParameterNames` leaves it, and observation O4 with findings F3 and F4 is a
#   task of its own; ReferenceWalk.lean differs from main's in `bindDivisions` only). N, W, S and X now expect the
#   refusal main's walk gives an honest model whose loop or join helper takes the renamed local, `no IR local for
#   loop parameter t_`: the rows marked `open` in expected/verdicts.tsv, 1, 1, 19 and 10 methods. The validation check
#   must refuse such a package whole. S planted and X planted expect every wrong model refused (most by the same stop,
#   which comes first; round 3's rows are kept in expected/verdicts-o4.tsv for that task). Y is unchanged. --deep
#   adds Z (seven honest methods where the divisions that stay meet a local spelled `t_` that no lookup by name reads;
#   all close) and Z planted (five wrong models, each refused for its own reason), under both compilers.
# No timed assertion. Gate about 20 CPU seconds; --deep in ten parts by CASES (README.md), the longest about six
# minutes on two cores.
# Needs java, javac, python3, bin/achates (built, with its install's ecj) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "C2-T1zv review: FAIL $t is not on PATH" >&2; exit 1; }
done
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
export ACHATES_NO_REBUILD=1
A="$root/bin/achates"
"$A" --version > /dev/null || { echo "C2-T1zv review: FAIL bin/achates does not run" >&2; exit 1; }
ecj="$(ls "$root"/frontend/cli/build/install/achates/lib/ecj-*.jar 2> /dev/null | head -1)"
[ -n "$ecj" ] || { echo "C2-T1zv review: FAIL no ecj jar in the CLI's install" >&2; exit 1; }
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/c2-t1zv-review.XXXXXX")"
echo "C2-T1zv review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }

# one <name> <kind> <source> <compiler> <entries> <plants>: emit, plant, build `Tv`, judge; at --deep the check
one() {
  local name="$1" kind="$2" source="$3" compiler="$4" entries="$5" plants="$6" d label rc line args e
  label="$name"; [ "$compiler" = "-" ] || label="$name ($compiler)"
  d="$work/$name-$compiler"; mkdir -p "$d/classes"
  case "$source" in diag:*) source="$root/docs/runs/c2-t1zu/cases/${source#diag:}" ;; *) source="$here/$source" ;; esac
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
  [ "$deep" = 1 ] && [ "$plants" = "-" ] || return 0
  bash "$root/scripts/tv-check.sh" --package "$d/pkg" --manifest "$d/mf.json" --ir "$d/ir.json" > "$d/tvcheck.out" 2> "$d/tvcheck.err"; rc=$?
  line="$(grep '^tv-check: ' "$d/tvcheck.out" | tail -1)"
  if awk -F'\t' -v n="$name" '$1 == n { f = 1 } END { exit !f }' "$here/expected/verdicts.tsv"; then
    # an unplanted package with rows marked `open`: the check refuses the package whole and validates nothing of it
    if [ "$rc" = 1 ] && [ -z "$line" ] && grep -q $'^refused\t<package>\tpackage\\.build\t' "$d/tvcheck.out"; then
      pass "$label, the validation check: the package is refused (package.build), nothing validated"
    else
      fail "$label, the validation check" "exit $rc, ${line:-$(head -1 "$d/tvcheck.out" | cut -c1-200)}, want the package refused"
    fi
    return 0
  fi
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

if [ "$fails" = 0 ]; then echo "C2-T1zv review: ok"; else echo "C2-T1zv review: $fails FAIL"; fi
[ "$fails" = 0 ]
