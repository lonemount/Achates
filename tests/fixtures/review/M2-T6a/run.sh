#!/usr/bin/env bash
# Reviewer fixtures for M2-T6a (the goldens of the M2 fixtures: tests/fixtures/expected/{ir,lean}/{javac,ecj,kotlinc,assembler}/**).
# Usage, from anywhere:
#   tests/fixtures/review/M2-T6a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script (scripts/gate.sh,
# review_fixtures). Needs java and javac (the pinned JDK 21), bin/achates (fixtures build|ir|lean) and the CLI's install
# (frontend/cli/build/install/achates/lib: the pinned ASM, Jackson and kotlin-stdlib jars and the lift, structure, ir and
# fixture jars), and the class files of `achates fixtures build --out build/fixtures` (the gate's build; the script builds the
# fixtures it judges when they are missing).
#
# The judge (tools/M2Goldens.java) reads each golden a second time from the documents, with the tools of the earlier M2 reviews
# and two of this one:
#   1. the IR: the entries are the judged methods of the fixture's header (docs/fixture-format.md 4 and 8, read here), the run
#      set is 7.1's closure, and the document is the M2-T1e review's second reading (Relift2 from docs/ir-spec.md, then 7.1 with
#      L19's linking from the text): it must equal the golden byte for byte; the golden is canonical and valid under Spec2 and
#      its records are the run set; each judged method's record has the header's verdict (a body for ACCEPT; for REJECT a
#      refusal whose codes and details are the header's `reason:` by fixture-format 3.2). A golden that does not exist follows the
#      gate's rule (scripts/gate.sh's golden step, `achates fixtures golden`; fixture-format 3.1): for a fixture of the current
#      milestone (STATUS.md's `**Milestone:**` line; the fixture's `milestone` field) it is listed as `missing` and does not fail,
#      since a milestone's own goldens come while it runs (M3's are M3-T15a's; a fixture under a waiting entry has none); for a
#      fixture of an earlier milestone it fails. Every golden that exists is judged, whatever its milestone;
#   2. the Lean: the five modules must equal, byte for byte, what tools/Reemit2.java writes from docs/naming.md ("Generated
#      code", "Names", "The shape of a method", "Control flow (M2)", "The entry and the registry"): a second emitter, written
#      from the text and the M1-S1 reviewer's Reemit, that never calls the product's emitter;
#   3. planted errors: copies of goldens with one error each (an offset, a reason detail, a local's name, an operation, a loop
#      parameter, a tag, a join parameter, a `partial_fixpoint`, a `_root_.`; since M5-T2c step 4d an UNKNOWN_EXTERNAL at a fill
#      that E2 links in a FLOAT caller and the arraycopy of a MONITOR caller linked) must each be reported;
#   4. EmitShapes.java (this directory, an M2 fixture; its goldens came with M3-S1) is judged live under javac and ecj: what
#      `achates fixtures ir` and `achates fixtures lean` write for it today must be the second reading and the second emitter's
#      text, and agree with the JVM (section 4) on its class files;
#   5. the rule of check 1 on a golden that does not exist, both ways, on EmitShapes.java against an empty golden tree with the
#      milestone given by hand (`-Dmilestone`, so the check does not move with STATUS.md): under M2 and M1 the fixture's two
#      goldens are listed and the judge exits 0; under M3 they fail; with the IR goldens present and no Lean package, the IR is
#      judged and the package is listed (M2) or fails (M3).
#   6. (M4-T4b reviewer step) Reemit2 on documents of M4 before any golden holds an object (the spec's M4 examples, review/M4-T4a's
#      documents, the M4-T2b probes), block by block against the product (review/M1-S1's tools/m4/ObjectsBlocks.java).
#   7. (M5-T1d dry run) the static reads of every golden of every compiler by L38 and 2.7: tools/l38/Reads6a.java over review/M1-S1's
#      Statics5 (the rows at each getstatic, CLINIT_SIDE_EFFECT at one alone, `constants`: keys, order, records); checks 1 and 2 leave
#      the records of M5 out (review/M2-T1a's M5Scope), so this is where their reads are read. Plants in copies must each be reported.
#   8. (M6-G3 reviewer's step on the sets) a stop fixture (docs/fixture-format.md 14) has no golden: every call of the judge takes the
#      stop fixtures from the `stop` field of `achates fixtures list --json` over the three roots it walks (-Dstops), lists no missing
#      golden of one, judges none, and fails a golden IR, Lean package or manifest at a stop fixture's path (stale, SF6). Every stop
#      fixture of the tree under -Dmilestone=M7 (the switch that would fail a missing golden of an M6 fixture): no FAIL, no missing;
#      the same without the field (-Dstops=, the reading before M6-G3): a FAIL for each; and a golden IR and Lean package copied to the
#      first stop fixture's path in a copy of the golden tree (-Dexpected.*): both stale.
# With --deep (`make deep`) check 1 also runs section 4 of docs/ir-spec.md against the JVM on every golden (Spec2's interpreter
# on the golden document against the class files, 300 inputs a method, the header's bounds): about 20 CPU minutes. The gate
# part runs every other check in full (the plants and the live fixture are pinned checks) on C1-only JVMs with the serial
# collector (the flags the gate gives the CLI), about 30 CPU s alone before the gate's rule, 22 after it.
# The gate's rule (M5-t0cost-f2): checks 1 and 2 judge every (fixture, compiler) pair, and the pairs grow with every fixture (1,661
# at M5's end, 12 CPU s). In the gate they judge a list that does not grow with the corpus: of the pairs the walk lists (headers
# only), the GATE_PAIRS that M2Goldens.pick chooses (-Dpick: the smallest SHA-256 of "M2-T6a:", the compiler, ":" and the path
# under tests/fixtures); the listing must still hold at least 528 pairs. --deep judges every pair. Check 7 (Reads6a) reads every
# golden in both: it wants reads of each outcome, and one outcome has a single read in the tree (1.6 CPU s).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
GATE_PAIRS=500   # the (fixture, compiler) pairs checks 1 and 2 judge in the gate (the header, "The gate's rule")
jvm=(); jc=()
if [ "$deep" = 0 ]; then
  jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
  for o in "${jvm[@]}"; do jc+=("-J$o"); done
  JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "M2-T6a review: FAIL $t is not on PATH" >&2; exit 1; }
done
for s in M2-T1a M2-T1d M2-T1e M1-S1; do
  [ -d "$here/../$s/tools" ] || { echo "M2-T6a review: FAIL no $here/../$s/tools" >&2; exit 1; }
done
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M2-T6a review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M2-T6a review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M2-T6a review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M2-T6a review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
# C2-S1-r: the judge orders milestone tokens by PLAN section 14's road, never by number (docs/fixture-format.md section 3.1): it calls
# achates.fixture.Milestone of the install, the one place the road is written. Here that list is held against the format's sentence
# (review/C2-S1-r/tools/road.sh), so that the judge does not follow a road the format does not state.
. "$here/../C2-S1-r/tools/road.sh"
road_load "$root" || { echo "M2-T6a review: FAIL the road of milestone tokens cannot be read (review/C2-S1-r/tools/road.sh)" >&2; exit 1; }
cp=""
for j in "$lib"/*.jar; do cp="$cp${cp:+:}$j"; done
stdlib="$(ls "$lib"/kotlin-stdlib-*.jar | head -1)"
[ -n "$stdlib" ] || { echo "M2-T6a review: FAIL no kotlin-stdlib jar in $lib" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # bin/achates --version above built it when stale; the live runs must not start Gradle beside the gate
# M6-G3: the stop fixtures, by the `stop` field of the harness's own list of the roots the judge walks (no build read: --built names none)
"$achates" fixtures list --root "$root" --json --built "$tmp/no-build" "$root/tests/fixtures/java" "$root/tests/fixtures/kotlin" "$root/tests/fixtures/review" \
  > "$tmp/fixture-list.json" 2> "$tmp/fixture-list.err" \
  && python3 -c 'import json, sys; [print(f["key"]) for f in json.load(open(sys.argv[1], encoding="utf-8"))["fixtures"] if any("stop" in p for p in f["parts"])]' "$tmp/fixture-list.json" > "$tmp/stops.txt" \
  || { tail -2 "$tmp/fixture-list.err" >&2; echo "M2-T6a review: FAIL achates fixtures list --json (the stop fixtures, check 8)" >&2; exit 1; }

javac "${jc[@]}" -proc:none -cp "$cp" -d "$tmp/tools" "$here"/../M2-T1a/tools/*.java "$here"/../M2-T1d/tools/*.java "$here"/../M2-T1e/tools/Linked.java \
  "$here"/../M1-S1/tools/Reemit.java "$here"/../M1-S1/tools/m4/ObjectsBlocks.java "$here"/tools/*.java \
  "$here"/../M1-S1/tools/Statics5.java "$here"/tools/l38/Reads6a.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M2-T6a review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
judge() {   # judge <mode> <tmp dir> [-D...] [fixtures...]
  local mode="$1" dir="$2"; shift 2
  local props=()
  while [ $# -gt 0 ] && [[ "$1" == -D* ]]; do props+=("$1"); shift; done
  java "${jvm[@]}" -Xss256m -Dkotlin.stdlib="$stdlib" -Dstops="$tmp/stops.txt" -Dflags="$here/../M6-T1c/expected/flags-fx.tsv" "${props[@]}" -cp "$cp:$tmp/tools" M2Goldens "$mode" "$root" "$dir" "$reserved" "$@"
}
report() {   # report <what> <log> <least goldens judged> <missing wanted: a count, or - for any (the listed goldens of the current milestone)> <least JVM runs>
  local summary; summary="$(grep ' goldens judged ' "$2" | tail -1)"
  if ! grep -q '^FAIL' "$2" && [[ "$summary" =~ ^([0-9]+)\ goldens\ judged\ \(.*\),\ ([0-9]+)\ missing,\ ([0-9]+)\ JVM\ runs,\ 0\ failures$ ]] \
     && [ "${BASH_REMATCH[1]}" -ge "$3" ] && { [ "$4" = - ] || [ "${BASH_REMATCH[2]}" = "$4" ]; } && [ "${BASH_REMATCH[3]}" -ge "$5" ]; then echo "ok   $1 ($summary)"
  else grep '^FAIL' "$2" | head -40; grep -v '^ok   \|^FAIL\|^missing ' "$2" | head -20; fail "$1: '$summary' (wanted at least $3 judged, $4 missing, at least $5 JVM runs, 0 failures)"; fi
}

# The fixtures judged live (check 4) need their class files; the gate's build has them, a run alone may not. Their goldens are
# judged by check 1 like any other (a golden that does not exist follows the milestone rule there).
live=("$here/EmitShapes.java")
for f in "${live[@]}"; do
  rel="${f#"$root/tests/fixtures/"}"; stem="${rel%.java}"
  [ -d "$root/build/fixtures/javac/$stem" ] && [ -d "$root/build/fixtures/ecj/$stem" ] || "$achates" fixtures build --out "$root/build/fixtures" "$f" > "$tmp/build.txt" 2>&1 \
    || { cat "$tmp/build.txt"; fail "achates fixtures build of $rel"; }
done

echo "== 1 and 2. every golden: the IR against the second reading, the Lean against the second emitter"
if [ "$deep" = 1 ]; then judge both "$tmp/all" -Djvm=all -Dinputs=300 > "$tmp/all.txt" 2>&1 &
else judge both "$tmp/all" "-Dpick=$GATE_PAIRS" > "$tmp/all.txt" 2>&1 & fi
pid1=$!

echo "== 3. planted errors in copies of goldens"
# One error in each of nine goldens, in a copy of expected/ that holds only those goldens; the judge must report each.
copy="$tmp/planted"
plant() {   # plant <compiler> <stem> <ir|lean/Module> <sed script> <what>
  local c="$1" stem="$2" kind="$3" script="$4" what="$5" src dst
  if [ "$kind" = ir ]; then src="$root/tests/fixtures/expected/ir/$c/$stem.ir.json"; dst="$copy/ir/$c/$stem.ir.json"
  else src="$root/tests/fixtures/expected/lean/$c/$stem/${kind#lean/}.lean"; dst="$copy/lean/$c/$stem/${kind#lean/}.lean"; fi
  mkdir -p "$(dirname "$dst")"
  [ -d "$copy/lean/$c/$stem" ] || { mkdir -p "$copy/lean/$c/$stem"; cp "$root/tests/fixtures/expected/lean/$c/$stem"/*.lean "$copy/lean/$c/$stem/"; }
  [ -f "$copy/ir/$c/$stem.ir.json" ] || { mkdir -p "$(dirname "$copy/ir/$c/$stem.ir.json")"; cp "$root/tests/fixtures/expected/ir/$c/$stem.ir.json" "$copy/ir/$c/$stem.ir.json"; }
  sed "$script" "$src" > "$dst"
  cmp -s "$src" "$dst" && fail "could not plant '$what' in $c/$stem: the pattern is gone"
  planted="$planted $what"
}
planted=""
plant javac     java/tricky/LabeledContinue       ir '0,/"op":"icmpge"/s/"op":"icmpge"/"op":"icmpgt"/'                     "a comparison icmpge written icmpgt (LabeledContinue, javac)"
plant javac     review/M2-T1e/RefJoin             ir '0,/"code":"UNKNOWN_EXTERNAL","detail":"java/s/"code":"UNKNOWN_EXTERNAL","detail":"java/"code":"UNKNOWN_EXTERNAL","detail":"xava/' "a callee id in an UNKNOWN_EXTERNAL detail (RefJoin, javac)"
plant kotlinc   kotlin/tricky/KtStep              ir '0,/"at":7,/s/"at":7,/"at":8,/'                                           "an offset of a reason (KtStep, kotlinc)"
plant assembler review/M2-T2b/NopCuts             ir '0,/{"name":"t1","type":"I"}/s/{"name":"t1","type":"I"}/{"name":"t9","type":"I"}/' "a temporary renamed in the locals (NopCuts, assembler)"
plant javac     review/M2-T3b/Tags                lean/Funs '0,/\.ok (x, s, 1)/s/\.ok (x, s, 1)/.ok (x, s, 2)/'                    "a tag of a loop exit (Tags, javac)"
plant javac     review/M2-T2a/SwitchBreaks        lean/Funs '0,/join1 x y acc$/s/join1 x y acc$/join1 x acc y/'                 "the arguments of a join function reordered (SwitchBreaks, javac)"
plant ecj       java/tricky/LabeledContinue       lean/Funs '0,/^partial_fixpoint$/s/^partial_fixpoint$//'                       "a partial_fixpoint dropped (LabeledContinue, ecj)"
plant kotlinc   kotlin/tricky/ForBreakContinue    lean/Funs '0,/let _ ← _root_\./s/let _ ← _root_\./let _ ← /'                    "a _root_. dropped from a call (ForBreakContinue, kotlinc)"
plant javac     java/spec/CallChain               lean/Main '0,/("spec.CallChain#e1(I)I"/s/("spec.CallChain#e1(I)I"/("spec.CallChain#e0(I)I"/' "a registry id (CallChain, javac)"
# M4-T2a step-5 fourth attempt (A11 to A13): the three readings repaired then, each planted where the activation's goldens exist (before it
# the plant is a note): L37's IDENTITY written as M2's UNKNOWN_EXTERNAL, and an UNKNOWN_EXTERNAL beside IDENTITY at the identity call; an extra
# record of the trusted document that is no instance callee of L33 and L34; and the order of definitions where a local join point's body is
# met after the code that follows its definition (naming, "Recursion and the order of definitions": the text the second emitter got wrong)
m4fixtures=(); m4expected=()
m4plant() {   # m4plant <compiler> <stem> <source extension> <ir|lean/Module> <sed script> <what>
  if [ -f "$root/tests/fixtures/expected/ir/$1/$2.ir.json" ]; then
    local c
    for c in javac ecj kotlinc assembler; do   # the fixture's other compilers go into the copy as they are: the judge lists no golden as missing
      [ -f "$root/tests/fixtures/expected/ir/$c/$2.ir.json" ] && [ ! -f "$copy/ir/$c/$2.ir.json" ] || continue
      mkdir -p "$(dirname "$copy/ir/$c/$2.ir.json")" "$copy/lean/$c/$2"
      cp "$root/tests/fixtures/expected/ir/$c/$2.ir.json" "$copy/ir/$c/$2.ir.json"; cp "$root/tests/fixtures/expected/lean/$c/$2"/*.lean "$copy/lean/$c/$2/"
    done
    plant "$1" "$2" "$4" "$5" "$6"; m4expected+=("$2.$3:$1")
    [[ " ${m4fixtures[*]-} " == *" $root/tests/fixtures/$2.$3 "* ]] || m4fixtures+=("$root/tests/fixtures/$2.$3")
  else echo "     note: no golden $1/$2 yet (before M4-T2a's activation): the plant '$6' waits"; fi
}
m4plant javac java/ownership/OwnIdentityHashCode java ir '0,\|{"code":"IDENTITY","at":1,"line":22}|s||{"code":"UNKNOWN_EXTERNAL","detail":"java.lang.System#identityHashCode(Ljava/lang/Object;)I","at":1,"line":22}|' \
  "L37's IDENTITY of the identity call written as M2's UNKNOWN_EXTERNAL (OwnIdentityHashCode, javac)"
m4plant ecj java/ownership/OwnIdentityHashCode java ir '0,\|{"code":"IDENTITY","at":5,"line":20}|s||&,\n        {"code":"UNKNOWN_EXTERNAL","detail":"java.lang.System#identityHashCode(Ljava/lang/Object;)I","at":5,"line":20}|' \
  "an UNKNOWN_EXTERNAL beside IDENTITY at the identity call (OwnIdentityHashCode, ecj)"
m4plant javac java/ownership/OwnRecordEquals java ir 's|"ownership.Pair#equals(Ljava/lang/Object;)Z"|"ownership.Pair#equals2(Ljava/lang/Object;)Z"|' \
  "a refused extra record that is no instance callee (OwnRecordEquals, javac)"
# M5-T2c step 4d (the activation's gate): E2's array rows in callers that the scan refuses (review/M2-T1d/tools/Blocks.e2), where the
# activation's goldens exist: an UNKNOWN_EXTERNAL at floatFill's fill, which E2 items 1 and 2 link (L19: a refused caller's calls by (a)
# to (c) alone), and syncCopy's arraycopy linked, which E2 item 3 forbids in a caller that step 1 refuses
m4plant javac review/M5-T2c/JdkRefusedCallers java ir '0,\|{"code":"FLOAT","detail":"f2i","at":2,"line":36}|s||&,\n        {"code":"UNKNOWN_EXTERNAL","detail":"java.util.Arrays#fill([II)V","at":6,"line":36}|' \
  "an UNKNOWN_EXTERNAL at a fill that E2 links in a FLOAT caller (JdkRefusedCallers, javac)"
m4plant ecj review/M5-T2c/JdkRefusedCallers java ir '/"id": "review.JdkRefusedCallers#syncCopy/,/]/{s/{"code":"MONITOR"},/{"code":"MONITOR"}/;/UNKNOWN_EXTERNAL/d}' \
  "the arraycopy of a MONITOR caller linked (JdkRefusedCallers, ecj)"
# M6-F1b reviewer step: the readings brought to M6-F1b's goldens (README), each planted: a J row read as another (7.2 KU1; the second
# reading's E2 and Spec2's model), a K row left UNKNOWN_EXTERNAL on a platform owner (KU2), a kotlinc document's unsigned flag dropped (the
# second reading takes review/M6-T1c's pin of the reader, -Dflags), a true flag in an ECJ document (V-FLAG-1 as KN5 amends it), a marker
# helper's marker as a `Unit` parameter (naming, "Default-argument markers (M6)"), an M6
# row's Lean call written as another row (naming, "Unsigned boundaries and external rows (M6)")
m4plant javac java/spec/JdkUnsignedInt java ir '0,/"java.lang.Integer#divideUnsigned(II)I"/s//"java.lang.Integer#remainderUnsigned(II)I"/' \
  "a call of Integer.divideUnsigned written as remainderUnsigned (JdkUnsignedInt, javac)"
m4plant kotlinc kotlin/tricky/KtUnsignedRangeOutside kt ir '0,\|{"code":"UNKNOWN_EXTERNAL","detail":"kotlin.internal.UProgressionUtilKt#getProgressionLastElement-Nkh28Cs(III)I","at":7,"line":114}|s||&,\n        {"code":"UNKNOWN_EXTERNAL","detail":"kotlin.UnsignedKt#uintCompare(II)I","at":15,"line":114}|' \
  "K's uintCompare left UNKNOWN_EXTERNAL on the platform owner (KtUnsignedRangeOutside, kotlinc)"
m4plant kotlinc kotlin/tricky/KtUnsignedConv kt ir '/"id": "tricky.KtUnsignedConvKt#i2u(I)I"/,/"ret"/s/"unsigned":true/"unsigned":false/' \
  "i2u's unsigned result flag dropped (KtUnsignedConv, kotlinc)"
m4plant ecj java/spec/JdkUnsignedInt java ir '0,/"unsigned":false/s//"unsigned":true/' \
  "a true unsigned flag in an ECJ document (JdkUnsignedInt, ecj)"
m4plant kotlinc kotlin/tricky/KtDefaultArgs kt lean/Funs '/^def tricky\.KtDefaultArgsKt\.«scale\$default»/s/ : _root_\.JResult/ (p3 : _root_.Unit) : _root_.JResult/' \
  "scale\$default's marker written as a Unit parameter (KtDefaultArgs, kotlinc)"
m4plant ecj java/spec/JdkUnsignedLong java lean/Funs '0,/_root_\.Jdk\.Long\.divideUnsigned/s//_root_.Jdk.Long.remainderUnsigned/' \
  "a call of Long.divideUnsigned written as remainderUnsigned in the Lean (JdkUnsignedLong, ecj)"
m4plant kotlinc kotlin/tricky/KtWhenManyRanges kt lean/Funs '/^-- tricky\.KtWhenManyRangesKt#bucket40(I)I outline 0$/,/^$/{H;d}; /^-- tricky\.KtWhenManyRangesKt#bucket40(I)I outline 1$/,/^$/{/^$/{p;x;s/^\n//}}' \
  "bucket40's outline0 written after outline1, its body's jp32 walked at its definition (KtWhenManyRanges, kotlinc)"
# the untouched ecj variant of CallChain goes into the copy as it is: a plant hits one golden only
mkdir -p "$copy/ir/ecj/java/spec" "$copy/lean/ecj/java/spec/CallChain"
cp "$root/tests/fixtures/expected/ir/ecj/java/spec/CallChain.ir.json" "$copy/ir/ecj/java/spec/"
cp "$root/tests/fixtures/expected/lean/ecj/java/spec/CallChain"/*.lean "$copy/lean/ecj/java/spec/CallChain/"
judge both "$tmp/plantwork" -Dexpected.ir="$copy/ir" -Dexpected.lean="$copy/lean" \
  "$root/tests/fixtures/java/tricky/LabeledContinue.java" "$root/tests/fixtures/review/M2-T1e/RefJoin.java" "$root/tests/fixtures/kotlin/tricky/KtStep.kt" \
  "$root/tests/fixtures/review/M2-T2b/NopCuts.asm" "$root/tests/fixtures/review/M2-T3b/Tags.java" "$root/tests/fixtures/review/M2-T2a/SwitchBreaks.java" \
  "$root/tests/fixtures/kotlin/tricky/ForBreakContinue.kt" "$root/tests/fixtures/java/spec/CallChain.java" ${m4fixtures[@]+"${m4fixtures[@]}"} > "$tmp/planted.txt" 2>&1 &
pid3=$!

echo "== 4. EmitShapes.java live: fixtures ir and fixtures lean against the second reading and the second emitter"
"$achates" fixtures ir --out "$tmp/live/ir" "${live[@]}" > "$tmp/live-ir.txt" 2>&1 || { cat "$tmp/live-ir.txt"; fail "achates fixtures ir on the live fixtures"; }
"$achates" fixtures lean --out "$tmp/live/lean" "${live[@]}" > "$tmp/live-lean.txt" 2>&1 || { cat "$tmp/live-lean.txt"; fail "achates fixtures lean on the live fixtures"; }
judge both "$tmp/livework" -Djvm=all -Dinputs=300 -Dexpected.ir="$tmp/live/ir" -Dexpected.lean="$tmp/live/lean" "${live[@]}" > "$tmp/live.txt" 2>&1
rc4=$?
report "EmitShapes.java live under javac and ecj: the tool's documents are the second reading's, its modules the second emitter's, and section 4 agrees with the JVM" "$tmp/live.txt" 2 0 2000
[ "$rc4" = 0 ] || fail "the live judge exits $rc4"

echo "== 5. a golden that does not exist: listed for a fixture of the current milestone or later, failed for one of an earlier milestone"
# EmitShapes.java is of M2. Against an empty golden tree, the judge under -Dmilestone=M2 and M1 lists its two goldens (one a
# compiler) and exits 0; under -Dmilestone=M3 it fails them. With the real IR goldens and no Lean package: the IR is judged
# (2 judged) and the package is listed under M2, failed under M3. The milestone is given by hand so the check does not move
# when STATUS.md's line does; nothing here reads a fixture of another set.
mkdir -p "$tmp/empty/ir" "$tmp/empty/lean"
rule() {   # rule <milestone> <expected.ir> <expected.lean> <mode> <listed|failed> <what>
  local log="$tmp/rule-$1-$4-$5.txt" rc wantRc wantSummary
  judge "$4" "$tmp/rulework" -Dmilestone="$1" -Dexpected.ir="$2" -Dexpected.lean="$3" "${live[@]}" > "$log" 2>&1; rc=$?
  if [ "$5" = listed ]; then
    if [ "$rc" = 0 ] && [ "$(grep -c '^missing review/M2-T6a/EmitShapes.java (\(javac\|ecj\)): no golden .* (listed, not failed: a fixture of M2, the current milestone is M'"${1#M}"'; ' "$log")" = 2 ] \
       && ! grep -q '^FAIL' "$log" && grep -q ', 2 missing, 0 JVM runs, 0 failures$' "$log"; then echo "ok   $6: both goldens listed, none failed, exit 0 (-Dmilestone=$1)"
    else grep -v '^ok   ' "$log" | head -10; fail "$6: wanted two 'missing' lines, no FAIL and exit 0 under -Dmilestone=$1 (exit $rc)"; fi
  else
    if [ "$rc" != 0 ] && [ "$(grep -c '^FAIL review/M2-T6a/EmitShapes.java (\(javac\|ecj\)): no golden .* (a fixture of M2, earlier than the current milestone M'"${1#M}"':' "$log")" = 2 ] \
       && ! grep -q '^missing' "$log" && grep -q ', 0 missing, 0 JVM runs, 2 failures$' "$log"; then echo "ok   $6: both goldens failed, none listed, exit $rc (-Dmilestone=$1)"
    else grep -v '^ok   ' "$log" | head -10; fail "$6: wanted two FAIL lines, no 'missing' and a non-zero exit under -Dmilestone=$1 (exit $rc)"; fi
  fi
}
rule M2 "$tmp/empty/ir" "$tmp/empty/lean" ir listed "no IR golden of an M2 fixture at M2 (the current milestone)"
rule M1 "$tmp/empty/ir" "$tmp/empty/lean" ir listed "no IR golden of an M2 fixture at M1 (a later milestone than the current: deferred, listed)"
rule M3 "$tmp/empty/ir" "$tmp/empty/lean" ir failed "no IR golden of an M2 fixture at M3 (an earlier milestone than the current)"
rule M2 "$root/tests/fixtures/expected/ir" "$tmp/empty/lean" both listed "the IR goldens of an M2 fixture judged, no Lean package, at M2"
rule M3 "$root/tests/fixtures/expected/ir" "$tmp/empty/lean" both failed "the IR goldens of an M2 fixture judged, no Lean package, at M3"
for m in M2 M3; do
  grep -q '^2 goldens judged (ecj 1, javac 1), ' "$tmp/rule-$m-both-"*.txt && [ "$(grep -c '^ok   review/M2-T6a/EmitShapes.java (\(javac\|ecj\)): the golden IR is the second reading' "$tmp/rule-$m-both-"*.txt)" = 2 ] \
    || fail "with no Lean package under -Dmilestone=$m the two IR goldens are not judged as before"
done

wait "$pid1"; rc1=$?
wait "$pid3"; rc3=$?
if [ "$deep" = 1 ]; then
  report "the goldens (528 at M2-T6a): IR = the second reading, Lean = the second emitter, canonical, valid, the header's verdicts, section 4 against the JVM" "$tmp/all.txt" 528 - 500000
else
  # the gate's rule: the listing holds at least the 528 of M2-T6a, the rule picked its fixed count, and every pair picked is judged or listed missing
  pl="$(sed -n 's/^pairs listed \([0-9]*\), picked \([0-9]*\) by the gate.s rule$/\1 \2/p' "$tmp/all.txt")"
  pn="${pl% *}"; pk="${pl#* }"
  if [ -n "$pl" ] && [ "$pn" -ge 528 ] && [ "$pk" = "$(( pn < GATE_PAIRS ? pn : GATE_PAIRS ))" ]; then echo "ok   the gate's rule: $pk of the $pn (fixture, compiler) pairs (528 at M2-T6a, 992 with the fixtures of M3-T1c and M3-T4b active)"
  else fail "the gate's rule: wanted 'pairs listed N, picked min(N, $GATE_PAIRS)' with N at least 528; got '$(grep '^pairs listed ' "$tmp/all.txt")'"; pk=528; fi
  # a picked pair of a stop fixture is neither judged nor missing (check 8): it is a `stop ` line
  report "the goldens of the $pk pairs the gate's rule picks: IR = the second reading, Lean = the second emitter, canonical, valid, the header's verdicts" "$tmp/all.txt" "$(( pk - $(grep -c '^missing ' "$tmp/all.txt") - $(grep -c '^stop ' "$tmp/all.txt") ))" - 0
fi
[ "$rc1" = 0 ] || fail "the judge of the goldens exits $rc1"
# M5-T2c reviewer step: the JdkExternal_Template.lean of every judged golden equals the text's (tools/JdkTemplate.java; a difference is a FAIL
# line of the judge above), and some are judged; review/M5-T2c judges the templates of all goldens, the public ones included
ntemplates="$(sed -n 's/^templates (M5-T2c reviewer step): \([0-9]*\) JdkExternal_Template.lean judged byte for byte, [0-9]* Lean package(s) that need none and have none$/\1/p' "$tmp/all.txt")"
if [ -n "$ntemplates" ] && [ "$ntemplates" -gt 0 ]; then echo "ok   the external templates of the judged goldens: $(grep '^templates (M5-T2c' "$tmp/all.txt" | sed 's/^templates (M5-T2c reviewer step): //')"
else fail "the external templates: '$(grep '^templates (M5-T2c' "$tmp/all.txt")', wanted some judged"; fi
listed="$(grep -c '^missing ' "$tmp/all.txt")"
if [ "$listed" != 0 ]; then
  echo "     $listed golden(s) of fixtures of the current milestone or later do not exist yet: listed, not failed (the gate's rule; the lines of the judge):"
  grep '^missing ' "$tmp/all.txt" | sed 's/^/     /'
fi

[ "$rc3" != 0 ] || fail "the judge exits 0 on the planted goldens"
# every (fixture, compiler) pair of the planted fixtures has its goldens in the copy (the plants copy them): no golden of these M2
# fixtures is missing there, so every FAIL of the planted run is a plant's
grep -q ', 0 missing, ' "$tmp/planted.txt" || fail "the planted copy lacks a golden of a planted fixture: '$(grep ' goldens judged ' "$tmp/planted.txt" | tail -1)'"
n="$(grep -c '^FAIL' "$tmp/planted.txt")"
expectedFails=0
for f in java/tricky/LabeledContinue.java:javac review/M2-T1e/RefJoin.java:javac kotlin/tricky/KtStep.kt:kotlinc review/M2-T2b/NopCuts.asm:assembler review/M2-T3b/Tags.java:javac review/M2-T2a/SwitchBreaks.java:javac java/tricky/LabeledContinue.java:ecj kotlin/tricky/ForBreakContinue.kt:kotlinc java/spec/CallChain.java:javac ${m4expected[@]+"${m4expected[@]}"}; do
  expectedFails=$((expectedFails + 1))
  if grep -q "^FAIL ${f%%:*} (${f##*:})" "$tmp/planted.txt"; then echo "ok   planted error in ${f%%:*} (${f##*:}): the judge reports it"
  else fail "planted error in ${f%%:*} (${f##*:}): the judge does not report it"; fi
done
# the untouched variants of the planted fixtures (the other compiler of each) stay ok: a plant hits one golden only
if grep '^ok   ' "$tmp/planted.txt" | grep -q 'CallChain.java (ecj).*byte for byte' && grep '^ok   ' "$tmp/planted.txt" | grep -q 'CallChain.java (ecj).*five Lean modules'; then echo "ok   the untouched goldens beside the planted ones still pass (CallChain under ecj)"
else fail "the untouched golden CallChain (ecj) beside the planted ones does not pass"; fi
if [ -f "$copy/ir/javac/review/M5-T2c/JdkRefusedCallers.ir.json" ]; then   # M5-T2c step 4d: each by the IR's second reading, not only by the Lean
  for w in 'FAIL review/M5-T2c/JdkRefusedCallers.java (javac): the golden IR differs from the second reading at review.JdkRefusedCallers#floatFill([IF)I: the trusted record has UNKNOWN_EXTERNAL:java.util.Arrays#fill([II)V@6, at a call that E2 links' \
           'FAIL review/M5-T2c/JdkRefusedCallers.java (ecj): the golden IR differs from the second reading at review.JdkRefusedCallers#syncCopy([I[II)I: the second reading'"'"'s reason UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V@5 is not in the trusted record'; do
    if grep -qF "$w" "$tmp/planted.txt"; then echo "ok   the second reading of the IR reports the plant: ${w#FAIL }"
    else fail "the second reading of the IR does not report: $w"; fi
  done
fi
if [ "${#m4expected[@]}" -gt 0 ]; then   # the extra record of the record's equals, untouched under ecj, is read as M4's (A12)
  if grep '^ok   ' "$tmp/planted.txt" | grep -q 'OwnRecordEquals.java (ecj).*byte for byte'; then echo "ok   the untouched golden OwnRecordEquals (ecj) beside the planted javac one passes: its refused Pair#equals is an instance callee"
  else fail "the untouched golden OwnRecordEquals (ecj) beside the planted javac one does not pass"; fi
fi

# M6-F1b reviewer step: each plant of M6-F1b's readings is reported where its reading stands, and the untouched javac JdkUnsignedLong passes
for w in 'FAIL java/spec/JdkUnsignedInt.java (javac): the golden IR differs from the second reading at spec.JdkUnsignedInt#' \
         'FAIL kotlin/tricky/KtUnsignedRangeOutside.kt (kotlinc): the golden IR differs from the second reading at tricky.KtUnsignedRangeOutsideKt#forStep-feOb9K0(II)I' \
         'FAIL kotlin/tricky/KtUnsignedConv.kt (kotlinc): the golden IR differs from the second reading at tricky.KtUnsignedConvKt#i2u(I)I' \
         'FAIL java/spec/JdkUnsignedInt.java (ecj): Spec2 reports [V-FLAG-1 spec.JdkUnsignedInt#atLeast(II)Z /methods/0/params/0: a true flag in a document with a method of another compiler than kotlinc' \
         'FAIL kotlin/tricky/KtDefaultArgs.kt (kotlinc): Funs.lean' \
         'FAIL java/spec/JdkUnsignedLong.java (ecj): Funs.lean'; do
  if grep -qF "$w" "$tmp/planted.txt"; then echo "ok   M6-F1b: the judge reports the plant: ${w#FAIL }"
  else fail "M6-F1b: the judge does not report: $w"; fi
done
if grep '^ok   ' "$tmp/planted.txt" | grep -q 'JdkUnsignedLong.java (javac).*byte for byte'; then echo "ok   M6-F1b: the untouched golden JdkUnsignedLong (javac) beside the planted ecj one passes"
else fail "M6-F1b: the untouched golden JdkUnsignedLong (javac) beside the planted ecj one does not pass"; fi
# the M6 rows' models (Spec2.jdkM6, from the table of docs/ir-spec.md's "Unsigned flags and external calls (M6)") against the JVM on one golden,
# and the other reading of the unsigned comparisons (s_w, -Dm6alt=signedCompare) against it: section 4 must disagree
judge ir "$tmp/m6work" -Djvm=all -Dinputs=300 --compilers javac "$root/tests/fixtures/java/spec/JdkUnsignedInt.java" > "$tmp/m6jvm.txt" 2>&1; rc=$?
if [ "$rc" = 0 ] && grep -qE '^1 goldens judged \(javac 1\), 0 missing, [1-9][0-9]* JVM runs, 0 failures$' "$tmp/m6jvm.txt"; then echo "ok   M6-F1b: section 4 with the M6 rows' models agrees with the JVM on JdkUnsignedInt (javac): $(tail -1 "$tmp/m6jvm.txt")"
else grep '^FAIL' "$tmp/m6jvm.txt" | head -5; fail "M6-F1b: section 4 with the M6 rows' models on JdkUnsignedInt (javac) (exit $rc): $(tail -1 "$tmp/m6jvm.txt")"; fi
judge ir "$tmp/m6work" -Djvm=all -Dinputs=300 -Dm6alt=signedCompare --compilers javac "$root/tests/fixtures/java/spec/JdkUnsignedInt.java" > "$tmp/m6alt.txt" 2>&1; rc=$?
if [ "$rc" != 0 ] && grep -qF 'FAIL java/spec/JdkUnsignedInt.java (javac): section 4 on the golden against the JVM' "$tmp/m6alt.txt"; then echo "ok   M6-F1b: power: the signed reading of compareUnsigned (-Dm6alt=signedCompare) disagrees with the JVM"
else fail "M6-F1b: the signed reading of compareUnsigned does not disagree with the JVM (exit $rc)"; fi
# L29's two-argument checkNotNull (ir-spec L29, "M6 adds one exact row"): ObjSealedField's golden (kotlinc) is the second reading's, and
# with three signatures (-Dalt=l29three, the reading before) the second reading has an UNKNOWN_EXTERNAL there that the golden lacks
judge ir "$tmp/m6work" --compilers kotlinc "$root/tests/fixtures/kotlin/spec/ObjSealedField.kt" > "$tmp/m6l29.txt" 2>&1; rc=$?
judge ir "$tmp/m6work" -Dalt=l29three --compilers kotlinc "$root/tests/fixtures/kotlin/spec/ObjSealedField.kt" > "$tmp/m6l29alt.txt" 2>&1; rc2=$?
if [ "$rc" = 0 ] && grep -q ', 0 failures$' "$tmp/m6l29.txt" && [ "$rc2" != 0 ] \
   && grep -qF "FAIL kotlin/spec/ObjSealedField.kt (kotlinc): the golden IR differs from the second reading at spec.ObjSealedFieldKt#repeatRead(Lspec/Holder;)I: the second reading's reason UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V@23 is not in the trusted record" "$tmp/m6l29alt.txt"; then
  echo "ok   M6-F1b: ObjSealedField (kotlinc) is the second reading's with L29's fourth signature, and with three (-Dalt=l29three) its call is seen"
else grep '^FAIL' "$tmp/m6l29.txt" "$tmp/m6l29alt.txt" | head -5 | cut -c1-300; fail "M6-F1b: L29's fourth signature on ObjSealedField (exit $rc, the reading before exit $rc2)"; fi
# a marker helper's Bridge entry (the reading before, -Dalt=markerEntry) is seen on KtDefaultArgs, whose golden this reader passes
judge lean "$tmp/m6work" "$root/tests/fixtures/kotlin/tricky/KtDefaultArgs.kt" > "$tmp/m6mark.txt" 2>&1; rc=$?
judge lean "$tmp/m6work" -Dalt=markerEntry "$root/tests/fixtures/kotlin/tricky/KtDefaultArgs.kt" > "$tmp/m6markalt.txt" 2>&1; rc2=$?
if [ "$rc" = 0 ] && grep -q ', 0 failures$' "$tmp/m6mark.txt" && [ "$rc2" != 0 ] \
   && grep -qxF 'FAIL kotlin/tricky/KtDefaultArgs.kt (kotlinc): docs/naming.md refuses this document: Ljava/lang/Object;' "$tmp/m6markalt.txt"; then
  echo "ok   M6-F1b: KtDefaultArgs's Lean passes, and a Bridge entry for its marker helpers (-Dalt=markerEntry: the marker's type has no Lean type) is seen"
else grep '^FAIL' "$tmp/m6mark.txt" "$tmp/m6markalt.txt" | head -5 | cut -c1-300; fail "M6-F1b: KtDefaultArgs's Lean (exit $rc) or the marker helpers' Bridge entry (exit $rc2)"; fi

echo "== 5b. C2-T1x reviewer step: a REJECT of a lifted record is the mutual-block bound's, read in the manifest golden"
# docs/ownership.md section 7 (FIXPOINT_BLOCK, the checker's code): a method with a function in a block above the bound is REJECTED though
# the lifter lifted it, and its callers leave by UNKNOWN_EXTERNAL. M2Goldens.boundRejection holds a REJECT part of a lifted record to the
# manifest golden: REJECTED there, the header's reasons, each reason the bound's own or a called method's that is rejected so. Three
# fixtures under both compilers with the goldens (control), then with copies of the manifests where, under javac, the block's method is
# ACCEPTED (LocalsRoPast), the caller's UNKNOWN_EXTERNAL names a method it does not call (RingMaxPast), and the block's reason is
# another code (WidePast). Before C2-T1x's goldens the plants wait.
bfix=(java/ownership/MutualBoundLocalsRoPast java/ownership/MutualBoundRingMaxPast java/ownership/MutualBoundWidePast)
bm="$tmp/bound/manifest"; bhave=1; bsrc=()
for s in "${bfix[@]}"; do
  bsrc+=("$root/tests/fixtures/$s.java")
  for c in javac ecj; do
    if [ -f "$root/tests/fixtures/expected/manifest/$c/$s.manifest.json" ]; then mkdir -p "$bm/$c/$(dirname "$s")"; cp "$root/tests/fixtures/expected/manifest/$c/$s.manifest.json" "$bm/$c/$s.manifest.json"; else bhave=0; fi
  done
done
if [ "$bhave" = 1 ]; then
  bplant() {   # bplant <stem> <sed script>: one change in the javac manifest's copy
    local f="$bm/javac/$1.manifest.json" before; before="$(cksum < "$f")"
    sed -i "$2" "$f"; [ "$before" != "$(cksum < "$f")" ] || fail "could not plant in the manifest copy of $1: the pattern is gone"
  }
  bplant "${bfix[0]}" '0,/"status": "REJECTED"/s//"status": "ACCEPTED"/'
  bplant "${bfix[1]}" '0,/{"code":"UNKNOWN_EXTERNAL","detail":"ownership.MutualBoundRingMaxPast#f0(/s//{"code":"UNKNOWN_EXTERNAL","detail":"ownership.MutualBoundRingMaxPast#f1(/'
  bplant "${bfix[2]}" '0,/{"code":"FIXPOINT_BLOCK",/s//{"code":"ALIAS_STORE",/'
  judge ir "$tmp/boundwork-control" "${bsrc[@]}" > "$tmp/bound-control.txt" 2>&1; crc=$?
  judge ir "$tmp/boundwork-plant" -Dexpected.manifest="$bm" "${bsrc[@]}" > "$tmp/bound-plant.txt" 2>&1; rc=$?
  if [ "$crc" = 0 ] && ! grep -q '^FAIL' "$tmp/bound-control.txt" && [ "$(grep -c 'lifted and REJECTED in the manifest golden by the mutual-block bound' "$tmp/bound-control.txt")" = 6 ] && [ "$rc" != 0 ] \
     && grep -qF 'MutualBoundLocalsRoPast.java (javac): ownership.MutualBoundLocalsRoPast#run(II)I is REJECT in the header (FIXPOINT_BLOCK), lifted in the golden; the manifest golden has it ACCEPTED' "$tmp/bound-plant.txt" \
     && grep -q 'MutualBoundRingMaxPast.java (javac): ownership.MutualBoundRingMaxPast#entry(II)I is REJECT in the header (UNKNOWN_EXTERNAL), lifted in the golden; not a rejection by the mutual-block bound: .*#f1(I*)I, which it does not call' "$tmp/bound-plant.txt" \
     && grep -q "MutualBoundWidePast.java (javac): ownership.MutualBoundWidePast#f0(I*)I is REJECT in the header (FIXPOINT_BLOCK), lifted in the golden; the manifest golden's reasons are not the header's" "$tmp/bound-plant.txt" \
     && grep -q 'MutualBoundWidePast.java (javac): ownership.MutualBoundWidePast#entry(II)I is REJECT in the header (UNKNOWN_EXTERNAL), lifted in the golden; not a rejection by the mutual-block bound: .*reason ALIAS_STORE is none the bound gives' "$tmp/bound-plant.txt" \
     && ! grep -q '^FAIL .*(ecj)' "$tmp/bound-plant.txt"; then
    echo "ok   a REJECT of a lifted record stands by the manifest golden's mutual-block rejection (three fixtures, both compilers); a block method ACCEPTED there, a caller's UNKNOWN_EXTERNAL of a method it does not call, and another code in the block's place are each reported under javac, and ecj's untouched manifests pass"
  else grep -h '^FAIL' "$tmp/bound-control.txt" "$tmp/bound-plant.txt" | cut -c1-260 | head -8; fail "the mutual-block bound's plants: control exit $crc, plant exit $rc (wanted 0 with six lines of the bound, then four reports under javac and none under ecj)"; fi
else echo "     note: the goldens of ${bfix[*]} are not all there (before C2-T1x's): the mutual-block bound's plants wait"; fi

echo "== 6. M4-T4b reviewer step: Reemit2 on documents of M4, block by block (the object forms before the goldens hold any)"
# Reemit2 learns the object forms through review/M1-S1's Reemit (the structures of Types by its own reading of docs/ownership.md section 3, the
# formats of Bridge, the overload suffix of M4 and `new`, a record of M3 or M4 outside this reader as a body of M3 is): check 2 judges the goldens
# of M4 so from M4-T2a's activation; here review/M1-S1's ObjectsBlocks runs it against the product emitter on the spec's six M4 examples,
# review/M4-T4a's 17 documents and the M4-T2b probes (review/M3-T4a/tools/objdocs.py)
if command -v python3 > /dev/null && PYTHONDONTWRITEBYTECODE=1 python3 "$here/../M3-T4a/tools/objdocs.py" "$tmp/objdocs" spec probes > "$tmp/objdocs.txt" 2>&1; then
  java "${jvm[@]}" -Dsecond=Reemit2 -cp "$cp:$tmp/tools" ObjectsBlocks "$reserved" "$tmp/objdocs/spec" "$here/../M4-T4a/documents" "$tmp/objdocs/probes" > "$tmp/objects.txt" 2>&1
  grep '^DIFF ' "$tmp/objects.txt" | head -10
  summary="$(grep '^objects judged ' "$tmp/objects.txt")"
  # at least the documents of this branch's base (141: the probes grow with main's M4-T2b set), every one the same
  if [[ "$summary" =~ ^objects\ judged\ ([0-9]+),\ same\ ([0-9]+),\ differ\ 0,\ product\ refused\ 2,\ until\ M4-T16d\ ([0-9]+),\ records\ written\ ([0-9]+),\ formats\ ([0-9]+)$ ]] \
     && [ "${BASH_REMATCH[1]}" -ge 141 ] && [ "${BASH_REMATCH[1]}" = "${BASH_REMATCH[2]}" ] && [ "${BASH_REMATCH[4]}" -ge 12 ] && [ "${BASH_REMATCH[5]}" -ge 104 ] \
     && grep -qx 'product refused: j02_two_rounds_over_the_limit_noproto n03_value_constructor_on_a_parameter_rests_on_L33_nomodel' "$tmp/objects.txt"; then echo "ok   $summary"
  else fail "Reemit2 on documents of M4: wanted at least 141 judged, all the same, 2 refused (M4-T2b's j02 and n03), at least 12 records of M2 and 104 formats; got '$summary'"; fi
else cat "$tmp/objdocs.txt" 2>/dev/null | tail -5; fail "python3 and review/M3-T4a/tools/objdocs.py (the documents of M4)"; fi

echo "== 7. M5-T1d dry run: the static reads of every golden by L38 and 2.7 (tools/l38/Reads6a.java over review/M1-S1's Statics5)"
# Checks 1 and 2 leave the records of M5 out (review/M2-T1a's M5Scope: a static place, a CLINIT_SIDE_EFFECT row, or a read to which the
# trusted record does not give M2's generic row). Here every golden of every compiler is read by L38 as the text gives it: the rows at each
# getstatic, CLINIT_SIDE_EFFECT at one alone, and constants (2.7: exactly the keys that the lifted records' static places name, sorted by
# the UTF-8 bytes of the three components, each the record of the extraction). Then plants in copies, each reported; the four of the
# constants files are notes until the activation of M5-T1d writes their goldens.
java "${jvm[@]}" -cp "$cp:$tmp/tools" Reads6a "$root" > "$tmp/reads.txt" 2>&1; rc7=$?
summary7="$(grep '^static reads (M5-T1d dry run, L38 by Statics5): ' "$tmp/reads.txt")"
if [ "$rc7" = 0 ] && ! grep -q '^FAIL' "$tmp/reads.txt" && [[ "$summary7" =~ \ ([0-9]+)\ reads\ \(([0-9]+)\ unlinked,\ ([0-9]+)\ refused\ by\ a\ stage,\ ([0-9]+)\ extracted\),.*,\ 0\ failures$ ]] \
   && [ "${BASH_REMATCH[2]}" -gt 0 ] && [ "${BASH_REMATCH[3]}" -gt 0 ] && [ "${BASH_REMATCH[4]}" -gt 0 ]; then echo "ok   ${summary7#static reads (M5-T1d dry run, L38 by Statics5): }"
else grep '^FAIL' "$tmp/reads.txt" | head -20; fail "the static reads of the goldens by L38: '$summary7' (exit $rc7; wanted no failure and some reads of each outcome)"; fi
l38="$tmp/l38plants"; l38want=()
l38plant() {   # l38plant <compiler> <stem> <sed script> <the FAIL text wanted, after "FAIL <stem> (<compiler>): ">...
  local c="$1" stem="$2" src="$root/tests/fixtures/expected/ir/$1/$2.ir.json" dst="$l38/$1/$2.ir.json" w
  if [ ! -f "$src" ]; then echo "     note: no golden $c/$stem yet (before M5-T1d's activation): its plant waits"; return; fi
  mkdir -p "$(dirname "$dst")"; sed "$3" "$src" > "$dst"
  if cmp -s "$src" "$dst"; then fail "could not plant in $c/$stem: the pattern is gone"; return; fi
  shift 3; for w in "$@"; do l38want+=("FAIL $stem ($c): $w"); done
}
l38plant kotlinc kotlin/spec/UnsupAssert 's/{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":10,"line":16}/{"code":"MUTABLE_STATIC","at":10,"line":16}/' \
  'spec.UnsupAssertKt#check(I)I: static read(s) not what L38 gives: at 10 (kotlin/_Assertions.ENABLED:Z) L38 gives UNSUPPORTED_INSN:getstatic, the golden has MUTABLE_STATIC'
l38plant javac java/spec/UnsupAssert 's/{"code":"CLINIT_SIDE_EFFECT","at":0,"line":19}/{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":19}/' \
  'spec.UnsupAssert#check(I)I: static read(s) not what L38 gives: at 0 (spec/UnsupAssert.$assertionsDisabled:Z) L38 gives CLINIT_SIDE_EFFECT, the golden has UNSUPPORTED_INSN:getstatic'
l38plant kotlinc kotlin/ownership/OwnStaticArrayWrite 's/{"code":"CLINIT_SIDE_EFFECT","at":4,"line":28}/{"code":"CLINIT_SIDE_EFFECT","at":5,"line":28}/' \
  'ownership.OwnStaticArrayWrite#bump(I)V: CLINIT_SIDE_EFFECT at 5, which is not a getstatic of the method' \
  'ownership.OwnStaticArrayWrite#bump(I)V: static read(s) not what L38 gives: at 4 (ownership/OwnStaticArrayWrite.TABLE:[I) L38 gives CLINIT_SIDE_EFFECT, the golden has no row'
l38plant javac java/spec/StaticClinitNullRow 's/{"code":"NULL_ELEMENTS","at":0,"line":40}/{"code":"CLINIT_SIDE_EFFECT","at":0,"line":40}/' \
  'spec.StaticClinitNullRow#rowLength(I)I: static read(s) not what L38 gives: at 0 (spec/StaticClinitNullRow.ROWS:[[I) L38 gives NULL_ELEMENTS, the golden has CLINIT_SIDE_EFFECT'
l38plant kotlinc kotlin/spec/StaticTableRead 's/"elements":\["3","1","4","1"\]/"elements":["3","1","5","1"]/' \
  "the constant [spec.StaticTableReadKt TABLE [I] is not 2.7's record:"
l38plant javac java/spec/StaticTableScalar 's/{"class":"spec.StaticTableScalar","name":"B","type":"B","value":"-100"},{"class":"spec.StaticTableScalar","name":"C","type":"C","value":"65000"}/{"class":"spec.StaticTableScalar","name":"C","type":"C","value":"65000"},{"class":"spec.StaticTableScalar","name":"B","type":"B","value":"-100"}/' \
  "the constants' keys [spec.StaticTableScalar C C, spec.StaticTableScalar B B,"
l38plant ecj java/spec/StaticTableScalar '/^  "constants": /d; s/^  \],$/  ]/' \
  'no constants member, and lifted records load [spec.StaticTableScalar B B, spec.StaticTableScalar C C,'
java "${jvm[@]}" -cp "$cp:$tmp/tools" Reads6a "$root" "$l38" > "$tmp/reads-planted.txt" 2>&1; rc7p=$?
[ "$rc7p" != 0 ] || fail "Reads6a exits 0 on the planted goldens"
for w in "${l38want[@]}"; do
  if grep -qF -- "$w" "$tmp/reads-planted.txt"; then echo "ok   Reads6a reports the plant: ${w#FAIL }" | cut -c1-240
  else fail "Reads6a does not report: $w"; fi
done
[ "$(grep -c '^FAIL' "$tmp/reads-planted.txt")" = "${#l38want[@]}" ] || { grep '^FAIL' "$tmp/reads-planted.txt" | head; fail "Reads6a on the plants: $(grep -c '^FAIL' "$tmp/reads-planted.txt") FAIL lines, wanted ${#l38want[@]} (one a planted error)"; }

echo "== 8. M6-G3: the stop fixtures have no golden (docs/fixture-format.md 14, SF6), by the list's stop field"
mapfile -t stopfx < "$tmp/stops.txt"
if [ "${#stopfx[@]}" -gt 0 ]; then
  paths=(); for k in "${stopfx[@]}"; do paths+=("$root/tests/fixtures/$k"); done
  n="${#stopfx[@]}"
  judge both "$tmp/stopwork" -Dmilestone=M7 "${paths[@]}" > "$tmp/stop-m7.txt" 2>&1; rc=$?
  if [ "$rc" = 0 ] && ! grep -q '^FAIL\|^missing ' "$tmp/stop-m7.txt" && [ "$(grep -c '^stop ' "$tmp/stop-m7.txt")" = "$n" ] && grep -q '^0 goldens judged (), 0 missing, 0 JVM runs, 0 failures$' "$tmp/stop-m7.txt"; then
    echo "ok   the $n stop fixture(s) under -Dmilestone=M7: none judged, none missing, no FAIL, exit 0"
  else grep '^FAIL\|^missing \|goldens judged' "$tmp/stop-m7.txt" | head -5; fail "the stop fixtures under -Dmilestone=M7: exit $rc, wanted $n 'stop' lines and nothing else"; fi
  judge both "$tmp/stopwork" -Dmilestone=M7 -Dstops= "${paths[@]}" > "$tmp/stop-m7-nofield.txt" 2>&1; rc=$?
  if [ "$rc" != 0 ] && [ "$(grep -c '^FAIL .*: no golden IR ' "$tmp/stop-m7-nofield.txt")" = "$n" ]; then echo "ok   without the stop field (-Dstops=, the reading before M6-G3) each of them fails at M7: $n FAIL, exit $rc"
  else grep '^FAIL\|goldens judged' "$tmp/stop-m7-nofield.txt" | head -3; fail "without the stop field at M7: exit $rc, wanted $n 'no golden IR' failures"; fi
  k="${stopfx[0]}"; st="${k%.*}"
  mkdir -p "$tmp/stopgold/ir/assembler/$(dirname "$st")" "$tmp/stopgold/lean/assembler/$st"
  cp "$root/tests/fixtures/expected/ir/javac/review/M2-T6a/EmitShapes.ir.json" "$tmp/stopgold/ir/assembler/$st.ir.json"
  cp "$root/tests/fixtures/expected/lean/javac/review/M2-T6a/EmitShapes/"*.lean "$tmp/stopgold/lean/assembler/$st/"
  judge both "$tmp/stopwork" -Dexpected.ir="$tmp/stopgold/ir" -Dexpected.lean="$tmp/stopgold/lean" "$root/tests/fixtures/$k" > "$tmp/stop-stale.txt" 2>&1; rc=$?
  if [ "$rc" != 0 ] && [ "$(grep -c '^FAIL .*: a golden for the stop fixture: .*(stale: ' "$tmp/stop-stale.txt")" = 2 ] && [ "$(grep -c '^FAIL' "$tmp/stop-stale.txt")" = 2 ]; then
    echo "ok   a golden IR and a Lean package copied to the stop fixture $k's path: both stale, exit $rc"
  else grep '^FAIL\|^stop \|goldens judged' "$tmp/stop-stale.txt" | head -4; fail "goldens planted at the stop fixture $k's path: exit $rc, wanted two stale failures"; fi
else fail "check 8: the list holds no stop fixture (the tree's M6-G3 files hold 87)"; fi

echo "M2-T6a review: $fails failed ($([ "$deep" = 1 ] && echo '--deep: section 4 on every golden, the JVM defaults' || echo 'the gate part: C1 JVMs, no JVM runs on the goldens'))"
if [ "$fails" = 0 ]; then echo "M2-T6a review fixtures: all ok"; else echo "M2-T6a review fixtures: FAILED" >&2; exit 1; fi
