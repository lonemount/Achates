#!/usr/bin/env bash
# Reviewer fixtures for M12-T5d (the automation's stage 4: static places and extracted constants, the JDK rows and the unsigned
# rows, dispatch by hierarchy, nullable and unsigned boundaries, marker helpers, closed trees; lean/AchatesProof/Tv/**, achates_tv,
# the covered set in frontend/emit's tv-covered.txt, the theorems TvEmitter writes and the table Ir.helpers). Usage, from anywhere:
#   tests/fixtures/review/M12-T5d/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs python3, git, lake (scripts/lake.sh),
# java and bin/achates; --deep needs javac and the CLI's install (frontend/cli/build/install/achates/lib). Not a timed set: no
# check has a wall-clock limit (a theorem that does not close fails deterministically at Lean's default heartbeats).
#
# The property (docs/notes/m12-t1.md sections 6, 7 and 9; plan/M12-tasks.md, M12-T5d with M12-T5a's acceptance and the
# marker-helper items): for every accepted method whose construct kinds are all in the covered set and whose lifted callees are
# eligible (a marker helper is eligible without a record or theorem of its own; since round 2's repair, decision "M12-T5d, marker
# helpers" items 10 to 19, each eligible marker helper has one line `achates_tv_helper _root_.Ir.doc "<id>" _root_.<f>` before its
# callers' theorems, which proves a relational helper's certificate once under its own budget), `achates lean` writes `theorem <lean>.tv :
# Sem.tv Ir.doc "<id>" <lean> [writes] [words] := by achates_tv`, and `achates_tv` closes it, with standard axioms only, exactly
# when the model agrees with the IR's semantics on every entry of A (divergence on both sides included, and on the slots and the
# heap after a call: the written parameters' post-states, the unwritten references unchanged, the read slots kept); a planted
# emitter bug in an unsigned boundary, a closed tree's default arm, a static slot's value or index, a JDK row's mapped function
# or argument order, a cha call's target, a tree's test or injection, a nullable value's null path or a marker helper's written
# positions makes it fail with the tactic's failure line at the planted statement (a caller of a planted relational callee at its
# call; a caller of a planted scalar marker callee at the callee's statement, its path under the caller's id; a planted helper
# row fails the helper's own command, and its caller at its call);
# a plant that leaves the method's behaviour on every admitted input unchanged (the default arm of an exhaustive chain on a
# non-null subject; a symmetric row's arguments swapped) closes, as pinned; the overlap shapes stay uncovered (call.overlap); a
# marker helper's row in both tables, or a row word the call's input cannot meet, fails the caller's theorem; what the entry
# refuses (the marker declaration omitted, a variant outside the list, an external row, a flag outside kotlinc) yields no theorem.
#
#   PATCHES  tools/patches.py: the fourteen emitter plants under patches/ (the M3-T18 form, one line of Translator.java,
#            ConstantEmitter.java, ObjectTypes.java or TvEmitter.java): the mask 255 written 127 (1), an unsigned shift written
#            signed (2), the exhaustive chain's default arm throwing another class (3), a negative constant's sign dropped (4),
#            an array constant's rows swapped (5), the unsigned division rows calling the remainder rows (6), a JDK row's
#            arguments reversed (7), compareUnsigned written as the signed compare (8), a cha call of area() running perim()
#            (9), a tree's test leaving the last variant out (10), a test's arms swapped (11), a null comparison with the other
#            operator (12), an injection tagging the next variant (13), a marker helper's written positions dropped (14); each
#            applies strictly outside any repository to the one file it names; the changed lines hash to expected/changed-lines.sha256.
#   COVERED  tools/covered.py: tv-covered.txt holds the stage's nine kinds at stage 4, stages 1 to 3's kinds at theirs, and
#            neither call.overlap nor call.external (in no stage).
#   GOLDENS  tools/goldens.py (PLAN 11.6): against `main`, the changed goldens are Tv.lean files and the five Ir.lean of the
#            marker packages, each Tv.lean changed by the header's stage, records turned covered (a stage-4 kind, or a callee
#            that turned covered) and their theorem lines (writes and words from Ir.lean's entries), the records reordered
#            callee-first and nothing else; no record or theorem removed; each Ir.lean by a `def helpers` block alone; 1,747
#            fixture goldens, 1,881 theorems added, plus the nine suite products' headers. (Only when `main` is a revision of
#            this repository below HEAD and the diff is this task's; skipped with a note.)
#   REFUSED  (--deep) tools/refused.py: the entry's refusals on the set's document, each a one-patch variant: the marker
#            declaration omitted (V-TYP-1), a class below the root outside its list (UNSUPPORTED_TYPE, no record), the same
#            class listed without the root as its super (V-SEAL-3), a call of Math.floorMod (V-CALL-2), a flag outside kotlinc
#            (V-FLAG-1). ALONE (--deep) tools/alone.py: a marker helper's id in both tables fails its caller, in a package of its
#            own (a duplicate id refuses every reference call of a package).
#   PACKAGE  tools/gen.py --gate: one document (achates-ir/0.1, kotlinc) over the stage's constructs, each shape as a control
#            twin rv.Ctl and a planted twin rv.Plant (its callees, classes and constants its own); `achates check` and
#            `achates lean` (every method accepted and covered but the overlap shapes and the checker's one refusal);
#            tools/plant.py applies the pinned text of each plant (expected/plants.tsv, the mutant emitters' exact output,
#            tools/mutants.py, and the two Lean plants of the marker helpers) to the rv.Plant models and tables, each twin by
#            one patch; one `lake build Tv` (theorems one at a time); tools/helpers.py: no record or theorem of a marker method,
#            one achates_tv_helper line per eligible marker method of the document (named in this script per part), naming its
#            Funs function, after its callees' and before its callers' theorems, no other such line; tools/judge.py: every
#            rv.Ctl theorem closes with standard axioms (#print axioms), every rv.Plant theorem fails with the failure line of
#            expected/verdicts.tsv or closes as pinned, every helper command raises no error but the one pinned to fail (with
#            its pinned prefix), and the package builds.
#   --deep:  tools/gen.py (every shape in both twins: 164 methods, 152 theorems), the same chain, REFUSED and ALONE; then
#            tools/mutants.py over the same document: each patch applied by git apply, compiled against the installed CLI's
#            jars and run over it, its changed product lines exactly the pins of its plants, in both twins, nothing else.
#            Round 1's finding F1 (docs/reviews/M12-T5d.md): in this 164-method document the control theorems of the callers
#            and constructors exceed Lean's default heartbeats (a theorem's cost grows with the document), so the deep part is
#            red until the repair; the gate part's document is small enough to close.
#            Round 2 (F2, F3; both --deep, red until their repairs): tools/markers.py, a document of ten scalar and ten
#            array-writing marker helpers (no theorem of their own) with callers of one, of one ten times and of the ten distinct
#            helpers, built as written: every caller closes at the default heartbeats; tools/pad.py + tools/mini.py, the set's
#            document plus 300 trivial methods whose ids sort before every used record (`rv.Ctl#pad…`, 470 methods): rdK, rdT,
#            absI and areaNew close at the default heartbeats in one sequential build (with the padding sorted after them,
#            `rv.Z#pad…`, they do today: the cost that grows is the position of a record in Ir.doc.methods).
#            Round 3 (F4, F5; both --deep, red until their repairs; docs/reviews/M12-T5d.md): tools/padr.py, the same 470
#            methods with padding that calls rv.Ctl#rdK and reads rv.CtlK.K (a non-empty row each in the document's call and
#            read indexes, which round 2's padding did not have): rdK, rdT, absI, areaNew and k close; tools/padc.py, the
#            set's document plus 300 classes no used method names (470 methods, 313 classes): the same five close.
#            tools/rec.py (passes): marker helpers in a recursive component with their own method, clean and planted.
#            M12-S7's review (2026-11-16; docs/reviews/M12-S7.md, O4): the sizes named in the three rounds below are the
#            ones each round filed; steps 8 to 10 and 12 now run at 200 methods (30 padding methods or classes; 43 classes),
#            22 value classes among 35, and one value candidate among 68. At the filed sizes (470 methods, 313 classes, 66
#            value classes, 112 classes) the first theorem of a build reaches the default heartbeats on main (d95cafe33) and
#            on M12-S7 alike, since the totality certificates of M12-T7a; they closed on 2026-11-11. The largest recorded
#            document has 68 methods and 75 classes, a real chunk at most 34 and 24: beyond about three times that a
#            failure is a measurement (the person's size rule), and the measurements are in the review file.
#            C2-T1n's review (2026-11-27; task item 5, decision "C2-T1m", item 1 (e)): steps 8 to 10 and 12 run at the filed
#            sizes again (470 methods, 313 classes, 66 value classes among 79, one value candidate among 112): the branch
#            computes what a theorem needs before it, by commands over bounded parts, and the theorems must close.
#            Round 4 (both --deep, pass; docs/reviews/M12-T5d.md): step 12, tools/padv.py, the class theorems (twenty of the
#            set's: allocations, field reads, the tree's tests, cha calls, the nullable and unsigned fields) in step 10's
#            document, and in documents whose classes are what real ones have and padc.py's are not: two groups of a closed
#            tree with a nested node, value classes, a subclass and a self-typed holder (35 classes, with the eight covered
#            readers of the first group), 66 value classes among 79, one value candidate among 112 (mkHold, the theorem
#            that reads the document's value layout). Step 13, tools/names.py: classes whose names are a prefix of one
#            another beside a class named outside ASCII: the three readers close, a planted field fails at its line.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
tmp="$(mktemp -d "$root/build/review-M12-T5d.XXXXXX")" || { echo "FAIL no temporary directory"; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT

echo "== 1. the patches, by text"
python3 -I "$here/tools/patches.py" "$root" "$here" || fail "tools/patches.py"
echo "== 2. the covered set holds the stage's constructs and no kind of no stage"
python3 -I "$here/tools/covered.py" "$root" || fail "tools/covered.py"
echo "== 3. the golden change against main (PLAN 11.6)"
if git -C "$root" rev-parse --verify -q main > /dev/null 2>&1 && git -C "$root" merge-base --is-ancestor "$(git -C "$root" rev-parse main)" HEAD 2> /dev/null; then
  if [ "$(git -C "$root" diff --name-only main...HEAD -- tests/fixtures/expected lean/ProofRegression/Models | grep -c '/Tv.lean$')" = 1756 ]; then
    python3 -I "$here/tools/goldens.py" "$root" main 1747 1881 5 || fail "tools/goldens.py"
  else
    echo "  (main has moved past the M12-T5d change: the golden diff is not this task's; skipped)"
  fi
else
  echo "  (no main revision below HEAD: skipped)"
fi
echo "== 4. the package: control twins close, planted twins fail with the design's failure line, the overlap shapes stay uncovered"
if [ "$deep" = 1 ]; then python3 -I "$here/tools/gen.py" "$tmp/Rv.ir.json"; else python3 -I "$here/tools/gen.py" --gate "$tmp/Rv.ir.json"; fi
(cd "$tmp" && "$root/bin/achates" check --out Rv.manifest.json Rv.ir.json > check.log 2>&1) || fail "achates check: $(tail -1 "$tmp/check.log")"
(cd "$tmp" && "$root/bin/achates" lean --manifest=Rv.manifest.json --out=pkg Rv.ir.json > lean.log 2>&1) || fail "achates lean: $(tail -1 "$tmp/lean.log")"
uncovered="$(grep -B2 '^-- tv-covered: no$' "$tmp/pkg/Tv.lean" | grep -o 'tv-method: "[^"]*"' | sed 's/tv-method: //' | sort | tr '\n' ' ')"
if [ "$deep" = 1 ]; then want='"rv.Ctl#callOverlap(I)I" "rv.Ctl#slotRef(I)I" "rv.Ctl#twoLoads(I)I" "rv.Ctl#twoSlots(I)I" "rv.Plant#callOverlap(I)I" "rv.Plant#slotRef(I)I" "rv.Plant#twoLoads(I)I" "rv.Plant#twoSlots(I)I" '; else want=''; fi
if [ "$uncovered" != "$want" ]; then fail "the uncovered methods are [$uncovered], expected [$want]"; fi
if [ "$deep" = 1 ] && [ "$(grep -c '^-- tv-kinds: .*call\.overlap' "$tmp/pkg/Tv.lean")" != 6 ]; then fail "six records carry call.overlap (twoSlots, twoLoads, slotRef, in both twins)"; fi
if [ "$deep" = 1 ] && ! grep -q 'not emitted rv.Plant#slotReader()I: \[ALIAS_ARGS\]' "$tmp/lean.log"; then fail "the slot-reading callee's caller is not the checker's refusal"; fi
if ! grep -q '^def helpers' "$tmp/pkg/Ir.lean"; then fail "Ir.lean has no helpers table"; fi
# the marker helpers' form (decision "M12-T5d, marker helpers" items 10 to 19, round 2's repair): no record or theorem of a marker
# method; one achates_tv_helper line per eligible marker method of the document, at its proof-order place, naming its Funs function
if [ "$deep" = 1 ]; then
  helpers=('rv.Ctl#fill$default([ILjava/lang/Object;)V' 'rv.Ctl#len$default([ILjava/lang/Object;)I' 'rv.Ctl#mask$default(ILjava/lang/Object;)I' 'rv.Ctl#rdK$default(ILjava/lang/Object;)I'
           'rv.Plant#fill$default([ILjava/lang/Object;)V' 'rv.Plant#len$default([ILjava/lang/Object;)I' 'rv.Plant#mask$default(ILjava/lang/Object;)I' 'rv.Plant#rdK$default(ILjava/lang/Object;)I')
else
  helpers=('rv.Ctl#mask$default(ILjava/lang/Object;)I' 'rv.Plant#fill$default([ILjava/lang/Object;)V')
fi
python3 -I "$here/tools/helpers.py" "$tmp/pkg" "${helpers[@]}" || fail "tools/helpers.py (the marker helpers' lines)"
python3 -I "$here/tools/plant.py" "$tmp/pkg" "$tmp/planted" "$here" || fail "tools/plant.py (re-pin expected/plants.tsv)"
"$root/scripts/lake.sh" -C "$tmp/planted" build Tv > "$tmp/planted.log" 2>&1
python3 -I "$here/tools/judge.py" "$tmp/planted.log" "$tmp/planted/Tv.lean" "$here" || fail "tools/judge.py"
if [ "$deep" = 1 ]; then
  echo "== 5. the entry's refusals yield no theorem"
  python3 -I "$here/tools/refused.py" "$root" "$tmp" || fail "tools/refused.py"
  echo "== 6. a marker helper's id in both tables fails its caller (tools/alone.py, a package of its own)"
  python3 -I "$here/tools/alone.py" "$tmp/pkg" "$tmp/alone" "$here" || fail "tools/alone.py"
  echo "== 7. a caller of ten distinct marker helpers closes at the default heartbeats (round 2, F2: tools/markers.py)"
  python3 -I "$here/tools/markers.py" "$root" "$tmp/markers" || fail "tools/markers.py"
  echo "== 8. the theorems of the document padded to 470 methods close, the padding sorted before the used records (round 2, F3)"
  python3 -I "$here/tools/pad.py" "$root" "$tmp/Rv.ir.json" "$tmp/pad300" 300 "rv.Ctl#pad" || fail "tools/pad.py"
  python3 -I "$here/tools/mini.py" "$tmp/pad300/pkg" "$tmp/pad300/four" "rv.Ctl#rdK(I)I" "rv.Ctl#rdT(I)I" "rv.Ctl#absI(I)I" "rv.Ctl#areaNew(I)I" || fail "tools/mini.py"
  "$root/scripts/lake.sh" -C "$tmp/pad300/four" build Tv > "$tmp/pad300/four.log" 2>&1
  if [ "$(grep -c 'depends on axioms: \[propext, Classical.choice, Quot.sound\]' "$tmp/pad300/four.log")" != 4 ] || grep -q 'error:' "$tmp/pad300/four.log"; then
    grep 'error:' "$tmp/pad300/four.log" | cut -c1-200 | sed 's/^/  /'
    fail "the four theorems of the 470-method document (rdK, rdT, absI, areaNew) do not all close with the standard axioms"
  else echo "ok pad300: rdK, rdT, absI and areaNew close with the standard axioms at 470 methods"; fi
  five=("rv.Ctl#rdK(I)I" "rv.Ctl#rdT(I)I" "rv.Ctl#absI(I)I" "rv.Ctl#areaNew(I)I" "rv.Ctl#k()I")
  closes() {  # closes <dir> <what>: the five theorems of <dir>/pkg in one sequential build, each with the standard axioms
    python3 -I "$here/tools/mini.py" "$1/pkg" "$1/five" "${five[@]}" || { fail "tools/mini.py"; return; }
    "$root/scripts/lake.sh" -C "$1/five" build Tv > "$1/five.log" 2>&1
    if [ "$(grep -c 'depends on axioms: \[propext, Classical.choice, Quot.sound\]' "$1/five.log")" != 5 ] || grep -q 'error:' "$1/five.log"; then
      grep 'error:' "$1/five.log" | cut -c1-200 | sed 's/^/  /'
      fail "the five theorems (rdK, rdT, absI, areaNew, k) of $2 do not all close with the standard axioms"
    else echo "ok: rdK, rdT, absI, areaNew and k close with the standard axioms in $2"; fi
  }
  echo "== 9. the theorems of the 470-method document close when the padding calls and reads a static (round 3, F4)"
  python3 -I "$here/tools/padr.py" "$root" "$tmp/Rv.ir.json" "$tmp/padr300" 300 "rv.Ctl#pad" both || fail "tools/padr.py"
  closes "$tmp/padr300" "the 470-method document whose padding has call and read rows"
  echo "== 10. the theorems of the document with 300 more classes close (round 3, F5)"
  python3 -I "$here/tools/padc.py" "$root" "$tmp/Rv.ir.json" "$tmp/padc300" 300 || fail "tools/padc.py"
  closes "$tmp/padc300" "the document of 470 methods and 313 classes"
  echo "== 11. marker helpers in a recursive component with their method: clean closes, planted fails (round 3: tools/rec.py)"
  python3 -I "$here/tools/rec.py" "$root" "$tmp/rec" || fail "tools/rec.py"
  echo "== 12. the class theorems close in documents with value classes and closed trees (round 4: tools/padv.py)"
  closesAll() {  # closesAll <dir> <label> <what> <id>...: the named theorems of <dir>/pkg in one sequential build, each with the standard axioms
    local d="$1" lab="$2" what="$3"; shift 3
    python3 -I "$here/tools/mini.py" "$d/pkg" "$d/$lab" "$@" || { fail "tools/mini.py"; return; }
    "$root/scripts/lake.sh" -C "$d/$lab" build Tv > "$d/$lab.log" 2>&1
    if [ "$(grep -c 'depends on axioms: \[propext, Classical.choice, Quot.sound\]' "$d/$lab.log")" != "$#" ] || grep -q 'error:' "$d/$lab.log"; then
      grep 'error:' "$d/$lab.log" | cut -c1-200 | sed 's/^/  /'
      fail "the $# theorems of $what do not all close with the standard axioms"
    else echo "ok: $# theorems close with the standard axioms in $what"; fi
  }
  classIds=("${five[@]}" 'rv.Ctl#areaOf(Lrv/CtlBase;)I' 'rv.Ctl#callNullRet(I)I' 'rv.Ctl#getB(Lrv/CtlUBox;)I' 'rv.Ctl#getLen(Lrv/CtlNHold;)I'
            'rv.Ctl#getU(Lrv/CtlUBox;)I' 'rv.Ctl#isA(Lrv/CtlS;)I' 'rv.Ctl#isB(Lrv/CtlS;)I' 'rv.Ctl#tag(Lrv/CtlS;)I' 'rv.Ctl#mkA(I)I' 'rv.Ctl#tagN(Lrv/CtlS;)I'
            'rv.Ctl#mkB(I)I' 'rv.Ctl#mkHold(I)I' 'rv.Ctl#mkUBox(IB)I' 'rv.Ctl#nullOr([II)I' 'rv.Ctl#tagNull()I')
  closesAll "$tmp/padc300" twenty "step 10's document of 313 classes" "${classIds[@]}"
  python3 -I "$here/tools/padv.py" "$root" "$tmp/Rv.ir.json" "$tmp/padv-struct" 2 struct || fail "tools/padv.py struct"
  mapfile -t useIds < <(grep -o 'tv-method: "rv.Z#useCp00[^"]*"' "$tmp/padv-struct/pkg/Tv.lean" | sed 's/tv-method: //; s/"//g')
  if [ "${#useIds[@]}" != 8 ] || [ "$(grep -A2 'tv-method: "rv.Z#useCp00' "$tmp/padv-struct/pkg/Tv.lean" | grep -c '^-- tv-covered: yes$')" != 8 ]; then
    fail "padv struct: the first group's covered readers are ${#useIds[@]}, expected eight (the tree's six classes and the two value classes)"
  fi
  closesAll "$tmp/padv-struct" all "the document with two groups of structured classes (35 classes)" "${classIds[@]}" "${useIds[@]}"
  python3 -I "$here/tools/padv.py" "$root" "$tmp/Rv.ir.json" "$tmp/padv-value" 6 value || fail "tools/padv.py value"
  closesAll "$tmp/padv-value" hold "the document of 79 classes, 66 of them value classes" 'rv.Ctl#mkHold(I)I'
  python3 -I "$here/tools/padv.py" "$root" "$tmp/Rv.ir.json" "$tmp/padv-one" 9 one || fail "tools/padv.py one"
  closesAll "$tmp/padv-one" hold "the document of 112 classes, one of them a value candidate" 'rv.Ctl#mkHold(I)I'
  echo "== 13. classes named by a prefix of one another, beside a name outside ASCII: readers close, a planted field fails (round 4: tools/names.py)"
  python3 -I "$here/tools/names.py" "$root" "$tmp/Rv.ir.json" "$tmp/names" || fail "tools/names.py"
  nameIds=('rv.Ctl#rdP0(Lrv/Pre;)I' 'rv.Ctl#rdP1(Lrv/Pre$X;)I' 'rv.Ctl#rdP2(Lrv/PreX;)I')
  closesAll "$tmp/names" three "the document with the prefix-named classes" "${nameIds[@]}"
  python3 -I "$here/tools/mini.py" "$tmp/names/planted" "$tmp/names/plantedthree" "${nameIds[@]}" || fail "tools/mini.py"
  "$root/scripts/lake.sh" -C "$tmp/names/plantedthree" build Tv > "$tmp/names/plantedthree.log" 2>&1
  if [ "$(grep -c 'depends on axioms: \[propext, Classical.choice, Quot.sound\]' "$tmp/names/plantedthree.log")" != 1 ] \
     || [ "$(grep -cE "^error: .*Tv\.lean:[0-9]+:[0-9]+: achates_tv: rv\.Ctl#rdP[12]\(Lrv/Pre\\\$?X;\)I: stuck at statement /body/1 \(assign\), forward" "$tmp/names/plantedthree.log")" != 2 ] \
     || ! grep -q "'rv.Ctl.rdP0.tv' depends on axioms: \[propext, Classical.choice, Quot.sound\]" "$tmp/names/plantedthree.log"; then
    grep 'error:' "$tmp/names/plantedthree.log" | cut -c1-200 | sed 's/^/  /'
    fail "the planted readers rdP1 and rdP2 do not both fail at /body/1 (assign) with rdP0 closing"
  else echo "ok names: rdP0 closes; the planted rdP1 and rdP2 fail at statement /body/1 (assign)"; fi
  echo "== deep. each patch's mutant emitter writes exactly the pinned plants"
  python3 -I "$here/tools/mutants.py" "$root" "$here" "$tmp" || fail "tools/mutants.py"
fi
echo "M12-T5d: $fails failure(s)"
[ "$fails" = 0 ]
