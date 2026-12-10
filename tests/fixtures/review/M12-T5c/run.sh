#!/usr/bin/env bash
# Reviewer fixtures for M12-T5c (the automation's stage 3: arrays, objects, fields, stores, checks, allocation, constructors,
# written parameters and calls over references; lean/AchatesProof/Tv/**, achates_tv, the covered set in frontend/emit's
# tv-covered.txt, the theorems TvEmitter writes). Usage, from anywhere:
#   tests/fixtures/review/M12-T5c/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs python3, git, lake (scripts/lake.sh),
# java and bin/achates; --deep needs javac and the CLI's install (frontend/cli/build/install/achates/lib). Not a timed set: no
# check has a wall-clock limit (a theorem that does not close fails deterministically at Lean's default heartbeats).
#
# The property (docs/notes/m12-t1.md sections 6, 7 and 9; plan/M12-tasks.md, M12-T5c with M12-T5a's acceptance): for every
# accepted method whose construct kinds are all in the covered set and whose lifted callees are covered, `achates lean` writes
# `theorem <lean>.tv : Sem.tv Ir.doc "<id>" <lean> [writes] [words] := by achates_tv`, and `achates_tv` closes it, with standard
# axioms only, exactly when the model agrees with the IR's semantics on every entry of A (divergence on both sides included, and
# on the heap after the call: the written parameters' post-states, the unwritten references unchanged, the read slots and the
# entry's value-class objects kept); a planted emitter bug in a written parameter's write-back, a field's name, an element
# store's index, a dropped or reordered bounds check, a new array's size, a multidimensional allocation's counts, a call's bound
# components, a constructor's returned receiver, or a class's binder order makes it fail with the tactic's failure line at the
# planted statement (or the first conjunct's metadata mismatch), and a call whose reference arguments resolve to one root stays
# uncovered (call.overlap), its callers with it.
#
#   PATCHES  tools/patches.py: the twelve emitter plants under patches/ (the M3-T18 form, one line of Translator.java or
#            ObjectTypes.java): a write-back hands back the argument's entry value (1), the write-backs are bound in reverse
#            order (2), a store into x writes y (3), a read of x reads y (4), an element store writes the next element (5), a
#            bounds check is written as a null check (6), a bounds check is hoisted above the statements before it (7), a new
#            array has one element more (8), a multidimensional allocation takes its last count first (9), a call's result and
#            write-backs are bound in reverse order (10), a constructor returns its entry receiver (11), a class's binders are
#            written in reverse record order (12); each applies strictly outside any repository to the one file it names; the
#            changed lines hash to expected/changed-lines.sha256.
#   COVERED  tools/covered.py: tv-covered.txt holds the stage's seventeen kinds at stage 3, stages 1, 2 and 4's kinds at theirs
#            (stage 4 since M12-T5d), and neither call.overlap nor call.external (in no stage).
#   GOLDENS  tools/goldens.py (PLAN 11.6): against `main`, the changed goldens are Tv.lean files only, each changed by the
#            header's stage, records turned covered and their theorem lines, nothing else; every record turned covered has
#            only stage 1 to 3 kinds; 1,558 fixture goldens, 4,933 theorems added, none removed, plus the nine suite products.
#            (Only when `main` is a revision of this repository below HEAD and the diff is this task's; skipped with a note.)
#   PACKAGE  tools/gen.py --gate: one document (achates-ir/0.1, assembler) over the stage's constructs, each shape as a control
#            twin rv.Ctl and a planted twin rv.Plant (its callees and classes its own); `achates check` and `achates lean`
#            (every method accepted and covered but the overlap shapes); tools/plant.py applies the pinned text of each plant
#            (expected/plants.tsv, the mutant emitters' exact output, tools/mutants.py) to the rv.Plant models, each twin by
#            one patch; one `lake build Tv` (theorems one at a time); tools/judge.py: every rv.Ctl theorem closes with standard
#            axioms (#print axioms), every rv.Plant theorem fails with the failure line of expected/verdicts.tsv, and the package
#            builds. The gate part: 21 theorems (9 controls, 12 planted by patches 1 to 6 and 8 to 10).
#            tools/uncovered.py (since M12-S7's review; before it one string of ids in document order): which records are
#            uncovered (none in the gate part; with --deep the four overlap ids), why (a kind outside the covered set, which
#            is call.overlap alone, or an uncovered callee, exactly), and every record's place in the order the emitter
#            defines (plan M12-T4 item 2, callee-first: a callee's record before its caller's, a recursive component adjacent
#            and in document order); with --deep the same judge refuses four doctored record lists.
#   --deep:  tools/gen.py (every shape in both twins, the rv.Gap methods at the sizes real code reaches: twelve stores per
#            loop pass, twelve fields, a chain of eight calls with write-backs), the same chain (92 theorems, 32 planted, all
#            twelve patches); then tools/mutants.py over the document of gen.py --mutants (the twins): each patch applied by
#            git apply, compiled against the installed CLI's jars and run over it, its changed product lines exactly the pins of
#            its plants, in both twins, nothing else.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
mkdir -p "$root/build"   # M12-S3a: the copy of the declaration's proof (reads_prove) has no build/ yet
tmp="$(mktemp -d "$root/build/review-M12-T5c.XXXXXX")" || { echo "FAIL no temporary directory"; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT

echo "== 1. the patches, by text"
python3 "$here/tools/patches.py" "$root" "$here" || fail "tools/patches.py"
echo "== 2. the covered set holds the stage's constructs and no later kind"
python3 "$here/tools/covered.py" "$root" || fail "tools/covered.py"
echo "== 3. the golden change against main (PLAN 11.6)"
if git -C "$root" rev-parse --verify -q main > /dev/null 2>&1 && git -C "$root" merge-base --is-ancestor "$(git -C "$root" rev-parse main)" HEAD 2> /dev/null; then
  if [ "$(git -C "$root" diff --name-only main...HEAD -- tests/fixtures/expected lean/ProofRegression/Models | grep -c '/Tv.lean$')" = 1567 ]; then
    python3 "$here/tools/goldens.py" "$root" main 1558 4933 || fail "tools/goldens.py"
  else
    echo "  (main has moved past the M12-T5c change: the golden diff is not this task's; skipped)"
  fi
else
  echo "  (no main revision below HEAD: skipped)"
fi
echo "== 4. the package: control twins close, planted twins fail with the design's failure line, the overlap shapes stay uncovered"
if [ "$deep" = 1 ]; then python3 "$here/tools/gen.py" "$tmp/Rv.ir.json"; else python3 "$here/tools/gen.py" --gate "$tmp/Rv.ir.json"; fi
(cd "$tmp" && "$root/bin/achates" check --out Rv.manifest.json Rv.ir.json > check.log 2>&1) || fail "achates check: $(tail -1 "$tmp/check.log")"
(cd "$tmp" && "$root/bin/achates" lean --manifest=Rv.manifest.json --out=pkg Rv.ir.json > lean.log 2>&1) || fail "achates lean: $(tail -1 "$tmp/lean.log")"
# Which methods are uncovered, why, and the records' order as the emitter defines it (callees first): tools/uncovered.py.
if [ "$deep" = 1 ]; then want=('rv.Ctl#callOverlap([[I)I' 'rv.Ctl#twoRows([[I)I' 'rv.Plant#callOverlap([[I)I' 'rv.Plant#twoRows([[I)I'); else want=(); fi
python3 "$here/tools/uncovered.py" "$root" "$tmp/Rv.ir.json" "$tmp/pkg/Tv.lean" "${want[@]}" || fail "tools/uncovered.py"
if [ "$deep" = 1 ] && ! grep -q '^-- tv-kinds: .*call\.overlap' "$tmp/pkg/Tv.lean"; then fail "no record carries call.overlap"; fi
if [ "$deep" = 1 ] && ! grep -q 'not emitted rv.Plant#overlap(\[I)I: \[ALIAS_ARGS\]' "$tmp/lean.log"; then fail "the aliased call is not the checker's refusal"; fi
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
echo "M12-T5c: $fails failure(s)"
[ "$fails" = 0 ]
