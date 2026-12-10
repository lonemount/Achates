#!/usr/bin/env bash
# Reviewer fixtures for M12-T5a (the automation's stage 1: lean/AchatesProof/Tv/**, achates_tv, the covered set in
# frontend/emit's tv-covered.txt, the theorems TvEmitter writes). Round 1 filed F1-F3 (resolved); round 2 adds the constructs F3
# activated (binop at the int and long edges, if, switch, a stuck statement inside an arm) and files F4. Usage, from anywhere:
#   tests/fixtures/review/M12-T5a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs python3, git, lake (scripts/lake.sh),
# java and bin/achates; --deep needs javac and the CLI's install (frontend/cli/build/install/achates/lib). Not a timed set: no
# check has a wall-clock limit (a theorem that does not close fails deterministically at Lean's default heartbeats).
#
# The property (docs/notes/m12-t1.md sections 7 and 9; plan/M12-tasks.md, M12-T5a): for every accepted method whose construct
# kinds are all in the covered set, `achates lean` writes `theorem <lean>.tv : Sem.tv Ir.doc "<id>" <lean> [writes] [words] := by
# achates_tv`, and `achates_tv` closes it, with standard axioms only, exactly when the model agrees with the IR's semantics on
# every entry; a planted emitter bug of the stage's constructs makes it fail with the tactic's failure line, which names the
# stuck statement; and the covered set holds the stage's constructs (the entry's list), narrowed by kind only with a reason.
#
#   PATCHES  tools/patches.py: the nine emitter plants under patches/ (the M3-T18 form: a constant divisor's check dropped,
#            a constant's negation folded away, i2b written as i2s, a user exception written as its superclass, in_range's
#            position off by one, a negative constant's sign dropped; round 2: a binop's operands swapped, a comparison's
#            operands swapped, a switch key off by one) each apply strictly outside any repository to the one file they name;
#            the changed lines hash to expected/changed-lines.sha256.
#   COVERED  tools/covered.py: tv-covered.txt holds the entry's constructs at stage 1 (F3, resolved in round 2).
#   PACKAGE  tools/gen.py --gate: one document (achates-ir/0.1) with the stage's constructs over int and long and their edges,
#            blocks and breaks, a divisor check, a throw of a user class, in_range parameters, each method as a control twin
#            rv.Ctl and a planted twin rv.Plant; `achates check` and `achates lean` (every method accepted and covered);
#            tools/plant.py applies the pinned text of each plant (expected/plants.tsv, the mutant emitters' exact output,
#            tools/mutants.py) to the rv.Plant models; one `lake build Tv` of 17 theorems (about 25 CPU s); tools/judge.py:
#            every rv.Ctl theorem closes with standard axioms (#print axioms), every rv.Plant theorem fails with the failure
#            line of expected/verdicts.tsv (the design's: the stuck statement's path and kind, inside an if arm and a switch
#            case too; F2, resolved in round 2), every rv.Gap theorem closes, and the package builds. F4 (round 2, rv.Gap#keys3,
#            a case of three keys) and F8 (round 3, rv.Gap#body250, a straight line of 250 statements, which the IR writer keeps
#            inline, at most 256: the tactic's metadata and boundary `simp` steps traversed the record past Lean's default
#            recursion depth; Tv.lean now carries `set_option maxRecDepth 16384` from the emitter, as Funs.lean and Ir.lean do)
#            are resolved. Round 4 adds rv.Gap#divJoin (a quotient live across a join, divisions in arms and cases and after
#            each join, a division repeated in one expression) and rv.Gap#shadowJoin (a live local shadowed in an arm, in one
#            case of a switch with an empty default, and after each join), the shapes the F6 and F7 repairs touch.
#   --deep:  tools/gen.py (every method: 23 shapes in both twins and the fourteen rv.Gap methods, a binary chain, an if chain of
#            depth 4, a switch of 4 cases, cases of three and of seven keys, a line of 400 assignments, 140 fresh locals, 64
#            divisions, 140 live locals across 140 reassignments, a 250-statement inline body, a 64-deep expression, the two
#            join shapes above and rot800, 140 locals all live reassigned in rotation across 660 statements, the most real
#            code reaches, whose theorems must close), the same chain; then tools/mutants.py over the document of gen.py
#            --mutants (the twins and the round 1 and 2 gap methods; the closing-only pins of rounds 3 and 4 are out of it):
#            each patch compiled against the installed CLI's jars and run over it, its changed product lines exactly the pins
#            of its plants, in both twins, nothing else (the link from each patch to the text the gate part plants). About
#            3 min wall (rot800 about 70 s of it). F4 (keys7), F5 (chain400), F6 (round 3: rv.Gap#fresh400 and rv.Gap#live150
#            (401 and 150 locals; since C2-T1zc fresh140 and live140) reached the default heartbeats: a read's `lookup` was unified at Meta level through the whole names list, and
#            every live name projected again at each shadowing), F7 (rv.Gap#divs400, now divs64, reached the heartbeats: the scans over
#            every earlier division and check, and the continuation carried whole past every bind) and F8 (rv.Gap#deep64, a
#            64-deep expression, the most the IR allows, at the end of a 185-statement inline body: "maximum recursion depth")
#            are resolved (round 4).
#   Sizes (C2-T1zc, decision "C2-T1zb"; the person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the
#   generated test cases are closer to real life code and don't go too extreme which wastes resources"): --deep's three
#   length methods above the size envelope came to its numbers (fresh400 to fresh140, divs400 to divs64, live150 to
#   live140); each still must close at the default limits, the comparisons are what they were (README.md, "Sizes").
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
mkdir -p "$root/build"   # M12-S3a: the copy of the declaration's proof (reads_prove) has no build/ yet
tmp="$(mktemp -d "$root/build/review-M12-T5a.XXXXXX")" || { echo "FAIL no temporary directory"; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT

echo "== 1. the patches, by text"
python3 "$here/tools/patches.py" "$root" "$here" || fail "tools/patches.py"
echo "== 2. the covered set holds the stage's constructs"
python3 "$here/tools/covered.py" "$root" || fail "tools/covered.py (F3)"
echo "== 3. the package: control twins close, planted twins fail with the design's failure line"
if [ "$deep" = 1 ]; then python3 "$here/tools/gen.py" "$tmp/Rv.ir.json"; else python3 "$here/tools/gen.py" --gate "$tmp/Rv.ir.json"; fi
(cd "$tmp" && "$root/bin/achates" check --out Rv.manifest.json Rv.ir.json > check.log 2>&1) || fail "achates check: $(tail -1 "$tmp/check.log")"
(cd "$tmp" && "$root/bin/achates" lean --manifest=Rv.manifest.json --out=pkg Rv.ir.json > lean.log 2>&1) || fail "achates lean: $(tail -1 "$tmp/lean.log")"
uncovered="$(grep -c '^-- tv-covered: no$' "$tmp/pkg/Tv.lean")"
if [ "$deep" = 1 ]; then
  if [ "$uncovered" = 0 ]; then echo "  (the rv.Gap theorems are written: their closing is judged)"; else echo "  ($uncovered rv.Gap methods are uncovered, F3: their theorems are not written)"; fi
elif [ "$uncovered" != 0 ]; then fail "a method of the stage's covered constructs is not covered"; fi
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
echo "M12-T5a: $fails failure(s)"
[ "$fails" = 0 ]
