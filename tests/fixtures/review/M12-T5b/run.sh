#!/usr/bin/env bash
# Reviewer fixtures for M12-T5b (the automation's stage 2: loops, continue, labeled break, outlines, static and exact calls of
# lifted scalar methods, direct and mutual recursion, divergence; lean/AchatesProof/Tv/**, achates_tv, the covered set in
# frontend/emit's tv-covered.txt, the theorems TvEmitter writes). Usage, from anywhere:
#   tests/fixtures/review/M12-T5b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs python3, git, lake (scripts/lake.sh),
# java and bin/achates; --deep needs javac and the CLI's install (frontend/cli/build/install/achates/lib). Not a timed set: no
# check has a wall-clock limit (a theorem that does not close fails deterministically at Lean's default heartbeats).
#
# The property (docs/notes/m12-t1.md sections 4, 7 and 9; plan/M12-tasks.md, M12-T5b): for every accepted method whose
# construct kinds are all in the covered set and whose lifted callees are covered, `achates lean` writes `theorem <lean>.tv :
# Sem.tv Ir.doc "<id>" <lean> [writes] [words] := by achates_tv`, and `achates_tv` closes it, with standard axioms only, exactly
# when the model agrees with the IR's semantics on every entry, divergence on both sides included (the two least fixed points,
# no measure); a planted emitter bug in a loop's state, a continue, a labeled break, an outlined body, a call's arguments or
# result, or a recursive call makes it fail with the tactic's failure line, which names the stuck statement.
#
#   PATCHES  tools/patches.py: the seven emitter plants under patches/ (the M3-T18 form, one line of Translator.java): a
#            region's exit hands back a dummy for the loop's state (1), a continue of an enclosing loop leaves the inner region
#            by its own break (2), so does a labeled break (3), the caller reads the exit tags shifted by one (4), a call
#            passes its first two arguments swapped (5), an assigned call's result is dropped (6), the loop's repeat (its
#            continue and the end of its body) passes its last two arguments swapped (7); each applies strictly outside any
#            repository to the one file it names; the changed lines hash to expected/changed-lines.sha256.
#   COVERED  tools/covered.py: tv-covered.txt holds the entry's seven kinds at stage 2 and stage 1's kinds still.
#   GOLDENS  tools/goldens.py (PLAN 11.6): against `main`, the changed goldens are Tv.lean files only, each changed by the
#            header's stage, records turned covered and their theorem lines, nothing else; 772 fixture goldens, 1,106 theorems
#            added, none removed, plus the eight suite products. (Only when `main` is a revision of this repository; skipped
#            with a note otherwise.)
#   PACKAGE  tools/gen.py --gate: one document (achates-ir/0.1) over the stage's constructs, each shape as a control twin
#            rv.Ctl and a planted twin rv.Plant: a loop's join and back edge, a state written on one path only, a break out of
#            two loops, continue inside a switch and of an outer loop, three nested loops, outlines holding the loop's break, a
#            labeled break and an outer continue, an outline in an outline, direct and mutual recursion (through loops too), a
#            callee that diverges (an empty loop, a nullary recursion) and one that throws, a loop in a recursive method and a
#            recursive call in a loop, a nullary and a void method with a loop, a return inside a loop, two same-typed state
#            components, long state, a switch and a block inside a loop, a loop inside a block, a loop after a join, two loops
#            in sequence, a division in a loop, calls with the result assigned, dropped, widened from B and Z; `achates check`
#            and `achates lean` (every method accepted and covered); tools/plant.py applies the pinned text of each plant
#            (expected/plants.tsv, the mutant emitters' exact output, tools/mutants.py) to the rv.Plant models, each twin by one
#            patch; one `lake build Tv`; tools/judge.py: every rv.Ctl theorem closes with standard axioms (#print axioms), every
#            rv.Plant theorem fails with the failure line of expected/verdicts.tsv (the design's: the stuck statement's path and
#            kind, inside a loop body, an outline, a switch case; or, at a dropped result, the text the tactic gives), and the
#            package builds.
#   --deep:  tools/gen.py (every shape in both twins and the rv.Gap methods, closing tests at the sizes real code reaches: a loop
#            body of 300 statements, eight nested loops, a loop with twelve exits, forty calls in a loop body, 120 live locals
#            rotated in a loop, a cycle of thirty mutually calling methods; ten from M12-S7's review to C2-T1n's), the same chain; then tools/mutants.py over the
#            document of gen.py --mutants (the twins): each patch compiled against the installed CLI's jars and run over it, its
#            changed product lines exactly the pins of its plants, in both twins, nothing else.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
mkdir -p "$root/build"   # M12-S3a: the copy of the declaration's proof (reads_prove) has no build/ yet
tmp="$(mktemp -d "$root/build/review-M12-T5b.XXXXXX")" || { echo "FAIL no temporary directory"; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT

echo "== 1. the patches, by text"
python3 "$here/tools/patches.py" "$root" "$here" || fail "tools/patches.py"
echo "== 2. the covered set holds the stage's constructs"
python3 "$here/tools/covered.py" "$root" || fail "tools/covered.py"
echo "== 3. the golden change against main (PLAN 11.6)"
if git -C "$root" rev-parse --verify -q main > /dev/null 2>&1 && git -C "$root" merge-base --is-ancestor "$(git -C "$root" rev-parse main)" HEAD 2> /dev/null; then
  if [ "$(git -C "$root" diff --name-only main...HEAD -- tests/fixtures/expected lean/ProofRegression/Models | grep -c '/Tv.lean$')" = 780 ]; then
    python3 "$here/tools/goldens.py" "$root" main 772 1106 || fail "tools/goldens.py"
  else
    echo "  (main has moved past the M12-T5b change: the golden diff is not this task's; skipped)"
  fi
else
  echo "  (no main revision below HEAD: skipped)"
fi
echo "== 4. the package: control twins close, planted twins fail with the design's failure line"
if [ "$deep" = 1 ]; then python3 "$here/tools/gen.py" "$tmp/Rv.ir.json"; else python3 "$here/tools/gen.py" --gate "$tmp/Rv.ir.json"; fi
(cd "$tmp" && "$root/bin/achates" check --out Rv.manifest.json Rv.ir.json > check.log 2>&1) || fail "achates check: $(tail -1 "$tmp/check.log")"
(cd "$tmp" && "$root/bin/achates" lean --manifest=Rv.manifest.json --out=pkg Rv.ir.json > lean.log 2>&1) || fail "achates lean: $(tail -1 "$tmp/lean.log")"
uncovered="$(grep -c '^-- tv-covered: no$' "$tmp/pkg/Tv.lean")"
if [ "$uncovered" != 0 ]; then fail "$uncovered method(s) of the stage's covered constructs are not covered"; fi
python3 "$here/tools/plant.py" "$tmp/pkg" "$tmp/planted" "$here" || fail "tools/plant.py (re-pin expected/plants.tsv)"
"$root/scripts/lake.sh" -C "$tmp/planted" build Tv > "$tmp/planted.log" 2>&1
python3 "$here/tools/judge.py" "$tmp/planted.log" "$tmp/planted/Tv.lean" "$here" || fail "tools/judge.py"
if [ "$deep" = 1 ]; then
  echo "== deep. each patch's mutant emitter writes exactly the pinned plants"
  mkdir -p "$tmp/mut"
  python3 "$here/tools/gen.py" --mutants "$tmp/mut/Rv.ir.json"
  (cd "$tmp/mut" && "$root/bin/achates" check --out Rv.manifest.json Rv.ir.json > check.log 2>&1) || fail "achates check (mutants document): $(tail -1 "$tmp/mut/check.log")"
  (cd "$tmp/mut" && "$root/bin/achates" lean --manifest=Rv.manifest.json --out=pkg Rv.ir.json > lean.log 2>&1) || fail "achates lean (mutants document): $(tail -1 "$tmp/mut/lean.log")"
  python3 "$here/tools/mutants.py" "$root" "$here" "$tmp/mut" || fail "tools/mutants.py"
fi
echo "M12-T5b: $fails failure(s)"
[ "$fails" = 0 ]
