#!/usr/bin/env bash
# Reviewer fixtures for M3-T4a (docs/naming.md, "Control flow (M2)": the ten open points of the M2-T6a review written into the text;
# "Fuel (the fallback of D2)" and "Sealed definitions" with partial_fixpoint as the form). Usage, from anywhere:
#   tests/fixtures/review/M3-T4a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet (M3); the gate runs this script (scripts/gate.sh, review_runs).
# Needs java and javac (the pinned JDK 21), bin/achates (gen, extract, check, lean) and the CLI's install (frontend/cli/build/install/achates/lib:
# the emit, ir and value jars the tools and the generator link against).
#
# The property: the text of "Control flow (M2)" is enough to write the emitter from. tools/Reemit3.java is a second emitter written
# from that text alone (Reemit2 of the M2-T6a review with the paragraphs the branch changed read again; not from the builder's note
# or its patch), and it must give the product's bytes:
#   1. on every Lean golden (tests/fixtures/expected/lean, 532 at this review; in the gate, the goldens the gate's rule picks: below);
#      since M6-G4 (fixture-format.md section 15) a document fixture's IR golden (under document/) has no Lean package: Flow counts it
#      apart ("document goldens N, with a Lean package 0", N at least 8, in checks 1 and 7), and a planted package at its path is seen;
#   2. on the random control-flow documents of the emitter's own tests (frontend/emit's RandomFlow, compiled here from its source:
#      if, switch with 0 to 3 cases, block, loop, break, continue, return from any depth, calls, recursion, outlined blocks; both
#      name pools), emitted by the product in-process: 1-method documents, seeds 0 to 199; 3-method, 200 to 299; 9-method, 0 to 59;
#      with --deep the builder's ranges (1-method 0 to 2,999; 9-method 0 to 1,499; 5-method 3,000 to 4,499: 12,000 documents);
#   3. on the structurer's shapes: 30 programs of `achates gen` (seed 7, the m2 feature set: conditions, loops, switches, calls,
#      recursion) compiled with javac, lifted as one document with `achates extract --closure`, checked with `achates check` and emitted with `achates lean --manifest` (M3-T3c);
#   4. power: the M2-T6a reviewer's Reemit2 (the reading of the text as it was) differs from the product on the same documents, so
#      the documents reach the shapes the ten readings govern;
#   5. the other reading of "in the same block" ("Recursion and the order of definitions": the body of a local join point walked after
#      everything that follows its definition in the whole function, not in its indented block; -Dalt=jpWhole) differs from the
#      product: the sentence is load-bearing, and the text must keep the word unambiguous (the verdict asks for it);
#   6. the second part of the task, as text pins on docs/naming.md: partial_fixpoint is the form and what `achates lean` writes,
#      fuel the named fallback that `achates lean` does not offer, the sentence "It is the form that always builds" gone, no sentence
#      calling fuel the default, and "Sealed definitions" keeping its rule and citing decision "D2 sealed".
#   7. (M4-T4b reviewer step) every golden in full by review/M4-T4a's Reemit4 over the product checker's facts (tools/CheckerFacts.java),
#      the bodies of M3 included (in the gate, the goldens the gate's rule picks: below), and a planted golden seen; (M6-T4c reviewer step
#      on F3's text) docs/naming.md "Closed class trees" ("Inline spelling", "Injection", "The test", "Projection") in Reemit4: (c)
#      documents/m6f/Forms.ir.json (lifted from documents/m6f/src/Forms.java with the entries beside it; --deep lifts it again with javac
#      and wants the same bytes: each form at a local's value, a condition's operand, toBool's argument and a result's component) and
#      Example.ir.json (by hand, the text's example tree) through the product in-process against Reemit4 in full (Flow m6); (d) the text's
#      ten example lines are the product's and Reemit4's lines there (Flow examples); (e) power: each of the three forms written another
#      way (the layout, the parentheses, the type's place: Reemit4's -Dalt=f3<Form><Way>) differs on Forms; (f) check 11's goldens with a
#      marked record in full in every gate, and each reading on the goldens that hold its form; (g) the sentences read, pinned;
#      (M6-T4e reviewer step on F1's text) docs/naming.md "Paths through boundary nodes" in Reemit4 (MethodEmitter.SumPath, boundary):
#      (h) documents/m6n (Example1v, Example1o, Example2 and Nulls by hand, from src/examples.py, over the text's two example trees; Paths
#      lifted from src/Paths.java with javac, PathsK from src/PathsK.kt with the install's kotlinc, the entries beside them; --deep writes
#      and lifts them again and wants the same bytes) through the product in-process against Reemit4 in full (Flow m6): sum-path reads and
#      reconstructions at a node root, through fields, array steps and two node levels, an incompatible variant's arms, a helper shared
#      across arms, a store through a node, a call's write-back (the reconstruction, the written result projected back, E2's guard around
#      it, E2's maybe line through a node), the boundary injections (a result, a tuple component, a call argument, a field store's value, a
#      node into an ancestor node, a null constant crossing unequal class types); since the reviewer step after F2's repair ("After a
#      call" as it now stands: no read again), Example3 (by hand, the text's trees) and Paths' and PathsK's write-backs on node-free paths
#      to a variant (M4's write-back from the last parent, the written result stored as it is or projected back without a further pair,
#      two written arguments, E2's guard around it); since round 2, Paths' write-backs through a node whose index holds a division or a
#      remainder (the index evaluated again after the call: a new step), of a JDK model's written array and of a constructor's argument; (i) the paragraph's twenty-six example lines are the product's and Reemit4's lines
#      for the Example documents, the view numbers from the start the text gives, a block the product writes as a run a run in Reemit4 too
#      (Flow paths); (j) power: a node boundary's block or a call's write-back written another way (Reemit4's -Dalt=f1<Way>: a helper's
#      binder, the helpers' order, the numbering, a node's arms twice, the empty suffix twice, an injection's parentheses; -Dalt=f2<Way>:
#      a read again before a write-back through a node, its numbers reserved without the line, a read again on a node-free path, the
#      projected value's further pair, since round 2 the argument read's index texts reused after the call) differs on Paths, and in (f) on exactly the goldens with a marked record that hold its part; (k) the
#      sentences, pinned;
#   8. (M4-T4b reviewer step) Reemit3 on documents of M4 (the spec's M4 examples, review/M4-T4a's documents), block by block against the
#      product (review/M1-S1's tools/m4/ObjectsBlocks.java): Types, the formats of Bridge, the heads, the names, the records of M2.
#   9. (M4-T16e reviewer step) a block through a method this reader does not write (a body of M3 or M4: "the groups of functions that call
#      each other" count every function of the package), judged as a whole `mutual ... end` group (Reemit3.judgeMixed, also in check 1 and 8):
#      documents/Mixed1-3.ir.json (lifted from documents/src) through the product in-process; the product's text is read the same, nine kinds of
#      planted groups are each seen, and the old reading (those methods in no block) differs on every document; Reemit3 and review/M2-T6a's Reemit2.
#  10. (M6-T1c reviewer step, F2 and O1) M6's forms: (a) documents/m6/M6Read, M6WriteBack and M6Marker.ir.json (lifted from documents/m6/src/*.kt
#      with the entries beside them; --deep lifts them again with the install's kotlinc and wants the same bytes) through the product in-process
#      against Reemit4 over the checker's facts in full and Reemit3 given the checker's manifest (Flow m6): E2's boundary line for an M(p)
#      (docs/naming.md, "A maybe-null path at a boundary (M6, E2)": arguments, returns, a copy and a move, with and without field steps, two in
#      one call, a program local `maybe1`), a write-back to an M(p) argument (F5: docs/naming.md, "A maybe-null argument's write-back (M6,
#      E2)", at a bare root, one and two field steps, two in one call, before a result, at an allocation root, a constructor's, in a loop,
#      in an outline), E3's entry placeholders ("Allocation-root placeholders (M6, E3)"), and M6-T3b's marker helpers ("Default-argument markers (M6)", "Which methods": a function and no registry
#      entry for a helper in S*, by the manifest's reasons, docs/ownership.md 8; Reemit4 holds that S* to the checker's callable methods);
#      (b) the goldens that hold these forms (kotlinc OwnNullReturn and review/M4/KRejects: a maybe line; KRejects and OwnKtDataCopyArray: a
#      helper in and outside S*) in every gate, by check 1's and check 7's readers; (c) power: the test on the root instead of the snapshot
#      (-Dalt=maybeRootTest), the path lines outside the `do` (-Dalt=maybeOutside) and the reading before M6-T3b (-Dalt=markerRejected) each differ;
#      so do (F5 step) the write-back's test on the root (-Dalt=wbRootTest), its reads down the path outside the `do` (-Dalt=wbOutside), the
#      write-back with no conditional (-Dalt=wbUnconditional), placeholders only for a root live at the entry (-Dalt=e3Live), placeholders in
#      every method (-Dalt=e3Always) and none for an M(p) only in an outline (-Dalt=e3BodyOnly); (d) the two entries' forms pinned in
#      docs/naming.md, the sentences Reemit4 is written from.
#  11. (M6-T4c reviewer step after the triage dry run) the closed class trees (docs/ir-spec.md 2.6.1's rule on the records, docs/ownership.md
#      3.1's type classes, docs/naming.md "Closed class trees": one inductive per typed node, its cases the variants by the traversal
#      through `permitted`, written after their structures, an open node writing none but visiting its variants, no format for a node),
#      in review/M1-S1's Reemit.types and formats: (a) documents/m6t/Trees.ir.json (lifted from documents/m6t/src/Trees.java with the
#      entries beside it; --deep lifts it again with javac and wants the same bytes: six trees, a list against the names' order, an
#      intermediate node, an open tree by a variant and by a node's field, a sibling open variant of an intermediate node) through the
#      product in-process against Reemit3 block by block (Types whole), and what the product writes there (Flow trees: four inductives,
#      nine cases); (b) the goldens with a marked record (review/M4's KRejects; review/M6-T4c's seven once M6-T4c's activation writes them)
#      by check 1's reader in every gate; (c) power: seven other readings each differ on documents/m6t (the variants in name order, the
#      inductive before its variants, an intermediate node as a case, the marks not read, a node's fields not read, a node typed by the
#      variants below it, an open node visiting no variant), and on the goldens a node's fields not read (KRejects), the marks not read
#      and the inductive first (each golden with a typed tree, once there is one); (d) the sentences of docs/naming.md read, pinned.
#      M6-T4e's reviewer step before round 1 brings it to M6-T4e's text (promise v4): a typed node has the format of docs/naming.md "Node
#      boundaries (promise v4)" in Bridge (Reemit.nodeFormat; review/M6-T4c's seven goldens hold one each since M6-T4e), and a node-typed
#      field is judged in the fixed point (Reemit.typeClasses): documents/m6t gains a seventh part (a final class holding a typed node, a
#      variant holding another tree's node, a cycle between two trees, a recursive tree: five inductives, eleven cases), the readings gain
#      a node-typed field open (-Dalt=treeNodeFieldOpen, differs on documents/m6t) and no node format (-Dalt=treeNoNodeFormat: by check 7's
#      reader on each golden with a typed tree, (f), since block by block a missing block is no difference), and (d) pins the new sentences.
#      M6-F1b's reviewer step: M6-F1b's sealed goldens (group 5) name every variant before its node (Circle, Rect < Shape), so the search,
#      starting at the records in the order of the document, writes the variants before it reaches the node, and the inductive first in
#      the node's visit (-Dalt=treeInductiveFirst) gives the text's bytes there: that reading is now held to exactly the goldens where a
#      node's visit reaches a variant not visited before (tools/trees1b.py, a second reading of the search from the text, which also holds
#      its order to each golden's Types.lean), and the inductive before the first structure of its variants wherever the search wrote them
#      (-Dalt=treeInductiveBefore, the sentence "writes its inductive after their structures" read the other way round) differs on
#      documents/m6t and on every golden with a typed tree.
#  12. (M6-F1b reviewer step) the fourteen rows of docs/naming.md's M6 table ("Unsigned boundaries and external rows (M6)": Integer's and
#      Long's divideUnsigned, remainderUnsigned, compareUnsigned and toUnsignedLong, K's four constructor-impl identities, Intrinsics.compare
#      and UnsignedKt's two comparisons) in review/M1-S1's Reemit (Reemit.JDK_M6: the module, `Jdk.<Class>.<model>` as the table writes
#      it), so in both readers: (a) every golden whose document calls a row (15 at M6-F1b), by check 1's reader and check 7's in every gate;
#      (b) power: a planted golden per row, each call of the row in one golden written in a wrong form (another row's model of the same type,
#      the signed row for an unsigned one, i2l for toUnsignedLong, an identity left out), seen by check 7's reader for all fourteen and by
#      check 1's for the twelve of I and J (a caller of UByte's or UShort's row is a record of M4's descriptors, which check 1's reader does
#      not write); (c) the sentences and the table's rows, pinned.
# CPU (M3-T4b reviewer step, decision "M2-plan2" item 5): every JVM this script starts runs one at a time and with
# -XX:ActiveProcessorCount=1. The agent container has four visible cores and a quota of two (cpu.max 200000 100000), and a JVM
# that sizes itself for two processors inflates its CPU about three times when it runs beside other JVMs there (four Flow JVMs:
# 15 CPU s one after another, 49 at once; the gate read the set at 93 CPU s with every check passing). One at a time with the
# flag the gate part is about 30 CPU s alone (cap 60), and the same beside a neighbouring JVM; --deep adds about 150 CPU s.
# No check is behind --deep that the gate part ran before: the work was never the cost.
# The gate's rule (M5-t0cost-f2): checks 1 and 7 read every golden, and the goldens grow with every fixture (532 at this review,
# 1,869 at M5's end, when the gate part read 51 to 55 CPU s). In the gate they read a list that does not grow with the corpus: of
# the IR goldens listed (names only), the GATE_GOLDENS that tools/Flow.java's pick chooses (-Dpick: the smallest SHA-256 of
# "M3-T4a:", the mode and the path under tests/fixtures/expected/ir; check 1 and check 7 each their own). The listing still holds
# the whole tree to the count of packages, with no IR golden without its package. --deep reads every golden in both checks. The gate
# part is then about 44 CPU s alone, 21 of them check 2's fixed 720 random documents (README.md, "What the gate reads").
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:ActiveProcessorCount=1); jc=()   # one processor's worth of threads per JVM (the header): also the CLI's JVMs, through JAVA_OPTS
if [ "$deep" = 0 ]; then jvm+=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData); fi
GATE_GOLDENS=500   # the goldens checks 1 and 7 each read in the gate (the header, "The gate's rule")
pick=(); [ "$deep" = 1 ] || pick=("-Dpick=$GATE_GOLDENS")
for o in "${jvm[@]}"; do jc+=("-J$o"); done
JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M3-T4a review: FAIL $t is not on PATH" >&2; exit 1; }
done
for s in M2-T1a M1-S1 M2-T6a; do
  [ -d "$here/../$s/tools" ] || { echo "M3-T4a review: FAIL no $here/../$s/tools" >&2; exit 1; }
done
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M3-T4a review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }
gen="$root/frontend/emit/src/test/java/achates/emit"
for f in RandomFlow Rng Samples; do [ -f "$gen/$f.java" ] || { echo "M3-T4a review: FAIL the generator's source is missing ($gen/$f.java)" >&2; exit 1; }; done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M3-T4a review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M3-T4a review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M3-T4a review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
cp=""
for j in "$lib"/*.jar; do cp="$cp${cp:+:}$j"; done
export ACHATES_NO_REBUILD=1   # bin/achates --version above built it when stale; the runs below must not start Gradle beside the gate

# M4-T4b reviewer step: review/M4-T4a's Reemit4 (the object forms of the text) and review/M1-S1's ObjectsBlocks (the block-by-block driver)
javac "${jc[@]}" -proc:none -cp "$cp" -d "$tmp/tools" "$here"/../M2-T1a/tools/Spec2.java "$here"/../M1-S1/tools/Reemit.java \
  "$here"/../M2-T6a/tools/Reemit2.java "$here"/../M4-T4a/tools/Reemit4.java "$here"/../M1-S1/tools/m4/ObjectsBlocks.java \
  "$here"/tools/Reemit3.java "$here"/tools/Flow.java "$here"/tools/CheckerFacts.java "$gen/RandomFlow.java" "$gen/Rng.java" "$gen/Samples.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M3-T4a review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
flow() {   # flow <log> [-D...] <mode> <args...>
  local log="$1"; shift
  local props=()
  while [ $# -gt 0 ] && [[ "$1" == -D* ]]; do props+=("$1"); shift; done
  java "${jvm[@]}" -Xss256m "${props[@]}" -cp "$cp:$tmp/tools" Flow "$@" > "$log" 2>&1
  echo "exit $?" >> "$log"
}
# want <what> <log> <summary line wanted>
want() {
  if grep -qxF -- "$3" "$2" && grep -qx 'exit 0' "$2"; then echo "ok   $1 ($3)"
  else grep -v '^exit ' "$2" | tail -12; fail "$1: wanted '$3' and exit 0; got '$(grep -E '^(goldens same|same|packages same) ' "$2" | tail -1)', $(tail -1 "$2")"; fi
}
# differs <what> <log>: the summary says differ ≥ 1 and the exit is 1
differs() {
  local n; n="$(grep -E '^same [0-9]+, differ [0-9]+, ' "$2" | tail -1 | sed -E 's/^same [0-9]+, differ ([0-9]+), .*/\1/')"
  if [ -n "$n" ] && [ "$n" -ge 1 ] && grep -qx 'exit 1' "$2"; then echo "ok   $1 ($(grep -E '^same ' "$2" | tail -1))"
  else tail -5 "$2"; fail "$1: wanted at least one difference; got '$(grep -E '^same ' "$2" | tail -1)'"; fi
}
powered() {   # powered <what> <log> <wanted line>: a planted reading is seen (checks 7, 10 and 11)
  if grep -qxF "$3" "$2" && grep -qx 'exit 1' "$2"; then echo "ok   power: $1"; else fail "power: $1: wanted '$3'; got '$(grep -E '^(m6 documents|goldens)' "$2" | tail -1)'"; fi
}

# M12-S3a (P8 of the test review, docs/notes/m12-s3-test-review.md): checks 1, 2, 4 and 5 read seven runs of Flow, a JVM each; they
# are now the groups of one `Flow multi` (the tool's mode of checks 7 to 11, which gained the mode `random` and sets Reemit3's jpWhole
# reading per group), each with its own log that ends in `exit <code>`, as `flow` wrote it, and each check judges its own log as before.
# `queue` adds a group and keeps its words; `flowed`, at the place where the run was, takes the group's log when the JVM finished that
# group with the same words, and otherwise runs it alone through `flow` as before: a JVM that stops early costs time, no check and
# no line. Check 3's `dirs` run stays a JVM of its own: its input is made by check 3's CLI steps, which stay where their lines are.
first=()
queue() { first+=(-- "$@"); printf '%s\n' "$@" > "$1.args"; }
flowed() {
  if [ -f "$1.args" ] && [ "$(printf '%s\n' "$@")" = "$(cat "$1.args")" ] && tail -n 1 "$1" 2> /dev/null | grep -q '^exit [0-9][0-9]*$'; then return 0; fi
  flow "$@"
}
queue "$tmp/goldens.txt" "${pick[@]}" goldens "$root/tests/fixtures/expected" "$reserved"   # -Dpick is the JVM's below; multi passes over a group's other -D words
if [ "$deep" = 1 ]; then
  queue "$tmp/r1.txt" random 0 3000 1 "$reserved" "$tmp/out1"
  queue "$tmp/r9.txt" random 0 1500 9 "$reserved" "$tmp/out9"
  queue "$tmp/r5.txt" random 3000 4500 5 "$reserved" "$tmp/out5"
else
  queue "$tmp/r1.txt" random 0 200 1 "$reserved" "$tmp/out1"
  queue "$tmp/r3.txt" random 200 300 3 "$reserved" "$tmp/out3"
  queue "$tmp/r9.txt" random 0 60 9 "$reserved" "$tmp/out9"
fi
queue "$tmp/old1.txt" -Dsecond=Reemit2 random 0 100 1 "$reserved" "$tmp/old1"
queue "$tmp/old9.txt" -Dsecond=Reemit2 random 0 20 9 "$reserved" "$tmp/old9"
queue "$tmp/alt.txt" -Dalt=jpWhole random 90 100 9 "$reserved" "$tmp/alt"
java "${jvm[@]}" -Xss256m "${pick[@]}" -cp "$cp:$tmp/tools" Flow multi "${first[@]}" > "$tmp/multi1.txt" 2>&1 || true

echo "== 1. every Lean golden: the second emitter from the text against the package$([ "$deep" = 1 ] || echo " ($GATE_GOLDENS by the gate's rule)")"
flowed "$tmp/goldens.txt" "${pick[@]}" goldens "$root/tests/fixtures/expected" "$reserved"
# The count is the tree's: 532 packages at M3-T4a, 992 once the fixtures of M3-T1c and M3-T4b are active (M3-T4b review: the set must pass
# before and after the activation commit). Every IR golden has its package (skipped 0, over the whole listing); a package with a body of M3
# is judged block by block (partial, Flow.goldens), and none differs. The gate judges the GATE_GOLDENS that the rule picks, --deep every one.
packages="$(find "$root/tests/fixtures/expected/lean" -name Funs.lean | wc -l | tr -d ' ')"
if [ "$deep" = 1 ] || [ "$packages" -le "$GATE_GOLDENS" ]; then judged="$packages"; else judged="$GATE_GOLDENS"; fi
# M6-G4 (fixture-format.md section 15): a document fixture's IR golden (under document/) has no Lean package. Flow leaves it out of the
# listing and counts it on a line of its own; a Lean package at its path is stale and counts as a difference (at least 8 documents).
ndocs="$(find "$root/tests/fixtures/expected/ir/document" -name '*.ir.json' 2> /dev/null | wc -l | tr -d ' ')"
docline="document goldens $ndocs, with a Lean package 0"
if grep -qxF "$docline" "$tmp/goldens.txt" && [ "$ndocs" -ge 8 ]; then echo "ok   $docline (section 15: none; not in the listing, not skipped)"
else fail "the document goldens: wanted '$docline' (at least 8); got '$(grep -E '^document goldens ' "$tmp/goldens.txt" | tail -1)'"; fi
summary="$(grep -E '^goldens same ' "$tmp/goldens.txt" | tail -1)"
if [[ "$summary" =~ ^goldens\ same\ ([0-9]+),\ different\ 0,\ skipped\ 0,\ partial\ ([0-9]+)$ ]] && [ "${BASH_REMATCH[1]}" = "$judged" ] && [ "$packages" -ge 532 ] \
   && grep -qxF "goldens listed $packages, picked $judged" "$tmp/goldens.txt" && grep -qx 'exit 0' "$tmp/goldens.txt"; then
  echo "ok   the goldens ($packages Lean packages in the tree, as many IR goldens; 532 at M3-T4a): the second emitter's modules equal $([ "$judged" = "$packages" ] && echo every package || echo "the $judged packages the gate's rule picks"), block by block where a body of M3 stands ($summary)"
else grep -v '^exit ' "$tmp/goldens.txt" | grep -v '^ok' | tail -12; fail "the goldens: wanted 'goldens listed $packages, picked $judged' and 'goldens same $judged, different 0, skipped 0, partial <n>' (at least 532 packages) and exit 0; got '$(grep -E '^goldens listed ' "$tmp/goldens.txt" | tail -1)', '$summary', $(tail -1 "$tmp/goldens.txt")"; fi

echo "== 2. random control-flow documents: the text's reading against the product emitter"
if [ "$deep" = 1 ]; then
  flowed "$tmp/r1.txt" random 0 3000 1 "$reserved" "$tmp/out1"
  flowed "$tmp/r9.txt" random 0 1500 9 "$reserved" "$tmp/out9"
  flowed "$tmp/r5.txt" random 3000 4500 5 "$reserved" "$tmp/out5"
else
  flowed "$tmp/r1.txt" random 0 200 1 "$reserved" "$tmp/out1"
  flowed "$tmp/r3.txt" random 200 300 3 "$reserved" "$tmp/out3"
  flowed "$tmp/r9.txt" random 0 60 9 "$reserved" "$tmp/out9"
fi
if [ "$deep" = 1 ]; then
  want "1-method documents, seeds 0 to 2,999 (6,000 documents)" "$tmp/r1.txt" "same 6000, differ 0, product refused 0"
  want "9-method documents, seeds 0 to 1,499 (3,000 documents, 27,000 methods)" "$tmp/r9.txt" "same 3000, differ 0, product refused 0"
  want "5-method documents, seeds 3,000 to 4,499 (3,000 documents)" "$tmp/r5.txt" "same 3000, differ 0, product refused 0"
else
  want "1-method documents, seeds 0 to 199 (400 documents)" "$tmp/r1.txt" "same 400, differ 0, product refused 0"
  want "3-method documents, seeds 200 to 299 (200 documents)" "$tmp/r3.txt" "same 200, differ 0, product refused 0"
  want "9-method documents, seeds 0 to 59 (120 documents, 1,080 methods)" "$tmp/r9.txt" "same 120, differ 0, product refused 0"
fi

echo "== 3. the structurer's shapes: achates gen programs through javac, extract --closure, check and lean"
g="$tmp/gen"
mkdir -p "$g/classes" "$g/pkg/doc/lean"   # achates gen wants an empty --out: $g/out
if "$achates" gen --count 30 --seed 7 --out "$g/out" > "$g/gen.txt" 2>&1 \
   && javac "${jc[@]}" -nowarn -d "$g/classes" "$g"/out/src/gen/*.java > "$g/javac.txt" 2>&1; then
  entries=()
  while IFS= read -r id; do entries+=("--entry=$id"); done < <(grep -o '"id": *"[^"]*"' "$g/out/gen-manifest.json" | sed 's/"id": *"\([^"]*\)"/\1/' | LC_ALL=C sort -u)
  # M3-T3c: the checker runs between extract and lean (`achates check`), and lean takes the manifest of the document it is given
  if [ "${#entries[@]}" -ge 100 ] && "$achates" extract --compiler javac --closure --classpath "$g/classes" --out "$g/pkg/doc/ir.json" "${entries[@]}" > "$g/extract.txt" 2>&1 \
     && "$achates" check "$g/pkg/doc/ir.json" --out "$g/manifest.json" > "$g/check.txt" 2>&1 \
     && "$achates" lean --manifest "$g/manifest.json" --out "$g/pkg/doc/lean" "$g/pkg/doc/ir.json" > "$g/lean.txt" 2>&1; then
    flow "$tmp/gen.txt" dirs "$g/pkg" "$reserved"
    want "30 generated programs (${#entries[@]} methods, seed 7): the second emitter equals achates lean on the one document" "$tmp/gen.txt" "packages same 1, different 0"
    grep -q ', 0 refused,' "$g/extract.txt" || fail "achates extract refused a generated method: $(tail -1 "$g/extract.txt")"
  else cat "$g/extract.txt" "$g/check.txt" "$g/lean.txt" 2>/dev/null | tail -5; fail "achates extract, check or lean on the generated programs (${#entries[@]} entries)"; fi
else cat "$g/gen.txt" "$g/javac.txt" 2>/dev/null | tail -5; fail "achates gen or javac on its programs"; fi

echo "== 4. power: the old text's reading (the M2-T6a reviewer's Reemit2) differs from the product on the same documents"
flowed "$tmp/old1.txt" -Dsecond=Reemit2 random 0 100 1 "$reserved" "$tmp/old1"
differs "Reemit2 on 1-method documents, seeds 0 to 99" "$tmp/old1.txt"
flowed "$tmp/old9.txt" -Dsecond=Reemit2 random 0 20 9 "$reserved" "$tmp/old9"
differs "Reemit2 on 9-method documents, seeds 0 to 19" "$tmp/old9.txt"

echo "== 5. the other reading of 'in the same block' (a local join point's body walked after the whole function) differs from the product"
flowed "$tmp/alt.txt" -Dalt=jpWhole random 90 100 9 "$reserved" "$tmp/alt"
differs "the whole-function reading on 9-method documents, seeds 90 to 99" "$tmp/alt.txt"

echo "== 6. the text on fuel and sealed definitions (docs/naming.md)"
naming="$root/docs/naming.md"
pin() {   # pin <present|absent> <what> <fixed string>
  local n; n="$(grep -cF -- "$3" "$naming")"
  if { [ "$1" = present ] && [ "$n" -ge 1 ]; } || { [ "$1" = absent ] && [ "$n" = 0 ]; }; then echo "ok   $2"
  else fail "$2: '$3' is $1 $n time(s) in docs/naming.md"; fi
}
pin absent  "the sentence 'It is the form that always builds' is gone" "It is the form that always builds"
pin present "partial_fixpoint is the form and what achates lean writes" "The form of a loop and of a recursive method is \`partial_fixpoint\` (above), and it is what \`achates lean\` writes."
pin present "fuel is the named fallback, an option achates lean does not offer" "Fuel is D2's named fallback, an option of the emitter that \`achates lean\` does not offer"
pin present "taking fuel is an event, a finding and a new decision" "Taking fuel is therefore an event of its own, not a setting"
pin present "'Sealed definitions' keeps its rule" "Every operation above is declared with \`sealed def\`"
pin present "'Sealed definitions' cites decision \"D2 sealed\"" "### Sealed definitions (\`Java.Sealed\`, decision \"D2 sealed\", spike M3-D2spike)"
pin present "'What the emitter does not do' points to the fuel paragraph" "the fuel option writes none (\"Fuel (the fallback of D2)\")"
if grep -i 'fuel' "$naming" | grep -qi 'the default'; then grep -n -i 'fuel' "$naming" | grep -i 'the default'; fail "a sentence of docs/naming.md calls fuel the default"
else echo "ok   no sentence of docs/naming.md calls fuel the default ($(grep -c -i 'fuel' "$naming") lines mention fuel)"; fi

echo "== 7-8. M4-T4b reviewer step: the object forms (one JVM: Flow multi)"
# documents of M4 for check 8: the spec's six M4 examples (tools/objdocs.py) and review/M4-T4a's 17 hand-written documents. The product against
# the full second reading on every corpus of M4 (the builder's documents, the M4-T2b probes, the M4-T3a fixtures, random ones) is review/M4-T4b's.
od="$tmp/objdocs"
PYTHONDONTWRITEBYTECODE=1 python3 "$here/tools/objdocs.py" "$od" spec > "$tmp/objdocs.txt" 2>&1 || { cat "$tmp/objdocs.txt"; fail "tools/objdocs.py"; }
# a planted golden for the power of check 7: review/M3-T4b's Checks (an unreachable store) with the store bound to the operation's temporary
pl="$tmp/plant"; rel=javac/review/M3-T4b/Checks
mkdir -p "$pl/ir/$(dirname "$rel")" "$pl/lean/$rel"
cp "$root/tests/fixtures/expected/ir/$rel.ir.json" "$pl/ir/$rel.ir.json"; cp "$root/tests/fixtures/expected/lean/$rel"/*.lean "$pl/lean/$rel/"
sed -i '0,/let _ ← _root_\.Java\.iastore u 0#32 x/s//let arr2 ← _root_.Java.iastore u 0#32 x/' "$pl/lean/$rel/Funs.lean"
# M6-T1c reviewer step (check 10 (b)): the goldens that hold E2's maybe line and the marker helpers, read by checks 1 and 7 in every gate
fo="$tmp/focus"; m6d="$here/documents/m6"
for rel in kotlinc/kotlin/ownership/OwnNullReturn kotlinc/review/M4/KRejects kotlinc/kotlin/ownership/OwnKtDataCopyArray; do
  mkdir -p "$fo/ir/$(dirname "$rel")" "$fo/manifest/$(dirname "$rel")" "$fo/lean/$rel"
  cp "$root/tests/fixtures/expected/ir/$rel.ir.json" "$fo/ir/$rel.ir.json" && cp "$root/tests/fixtures/expected/manifest/$rel.manifest.json" "$fo/manifest/$rel.manifest.json" \
    && cp "$root/tests/fixtures/expected/lean/$rel"/*.lean "$fo/lean/$rel/" || fail "check 10: the golden $rel is missing"
done
# M6-G4: a Lean package planted at a document fixture's path (section 15: stale) is a difference of check 7's walk
pd="$tmp/plantdoc"; dl=document/java/document/DocStaticRead
mkdir -p "$pd/ir/$(dirname "$dl")" "$pd/lean/$dl"
cp "$root/tests/fixtures/expected/ir/$dl.ir.json" "$pd/ir/$dl.ir.json"; cp "$root/tests/fixtures/expected/lean/javac/java/spec/Arith/Funs.lean" "$pd/lean/$dl/Funs.lean"
# M6-T4c reviewer step after the dry run (check 11): the set's documents of closed trees, and the goldens with a marked record (each
# with its manifest and Lean package); those whose Types holds an inductive have a typed tree
m6t="$here/documents/m6t"; ft="$tmp/trees"; nft=0; tft=0
while IFS= read -r ir; do
  rel="${ir#"$root/tests/fixtures/expected/ir/"}"; rel="${rel%.ir.json}"
  mkdir -p "$ft/ir/$(dirname "$rel")" "$ft/manifest/$(dirname "$rel")" "$ft/lean/$rel"
  cp "$ir" "$ft/ir/$rel.ir.json" && cp "$root/tests/fixtures/expected/manifest/$rel.manifest.json" "$ft/manifest/$rel.manifest.json" \
    && cp "$root/tests/fixtures/expected/lean/$rel"/*.lean "$ft/lean/$rel/" || fail "check 11: the golden $rel is incomplete"
  nft=$((nft + 1)); if grep -q '^achates_node ' "$ft/lean/$rel/Types.lean" 2> /dev/null; then tft=$((tft + 1)); fi
done < <(grep -rlE '"sealed": ?true' "$root/tests/fixtures/expected/ir" | LC_ALL=C sort)
TREE_ALTS=(treeNameOrder treeInductiveFirst treeNested treeOpen treeNodeField treeBelow treeOpenNoVisit treeNodeFieldOpen treeInductiveBefore)
trees=(-- "$tmp/t11.txt" -Dsecond=Reemit3 blocks "$reserved" "$m6t" -- "$tmp/t11-count.txt" trees "$m6t")
for a in "${TREE_ALTS[@]}"; do trees+=(-- "$tmp/t11-$a.txt" "-Dalt=$a" -Dsecond=Reemit3 blocks "$reserved" "$m6t"); done
if [ "$nft" -gt 0 ]; then
  trees+=(-- "$tmp/ft1.txt" goldens "$ft" "$reserved")
  for a in treeNodeField treeOpen treeInductiveFirst treeInductiveBefore; do trees+=(-- "$tmp/ft1-$a.txt" "-Dalt=$a" goldens "$ft" "$reserved"); done
fi
# M6-F1b reviewer step (check 12): the goldens whose document calls a row of docs/naming.md's M6 table ("Unsigned boundaries and external
# rows (M6)": the J rows of Integer and Long, K's of kotlin.UInt, ULong, UByte, UShort, Intrinsics and UnsignedKt), each with its manifest
# and Lean package, read by checks 1 and 7 in every gate; and a planted golden per row, each call of the row in one golden written in a
# wrong form (M6_PLANTS: the model, the golden, the substitution, the reading it plants)
M6_ROWS='"target": ?"(java\.lang\.Integer#(divideUnsigned\(II\)I|remainderUnsigned\(II\)I|compareUnsigned\(II\)I|toUnsignedLong\(I\)J)|java\.lang\.Long#(divideUnsigned\(JJ\)J|remainderUnsigned\(JJ\)J|compareUnsigned\(JJ\)I)|kotlin\.(UInt#constructor-impl\(I\)I|ULong#constructor-impl\(J\)J|UByte#constructor-impl\(B\)B|UShort#constructor-impl\(S\)S|jvm\.internal\.Intrinsics#compare\(II\)I|UnsignedKt#(uintCompare\(II\)I|ulongCompare\(JJ\)I)))"'
um="$tmp/m6rows"; num=0
while IFS= read -r ir; do
  rel="${ir#"$root/tests/fixtures/expected/ir/"}"; rel="${rel%.ir.json}"
  case "$rel" in document/*) continue ;; esac   # section 15: a document fixture has no Lean package
  mkdir -p "$um/ir/$(dirname "$rel")" "$um/manifest/$(dirname "$rel")" "$um/lean/$rel"
  cp "$ir" "$um/ir/$rel.ir.json" && cp "$root/tests/fixtures/expected/manifest/$rel.manifest.json" "$um/manifest/$rel.manifest.json" \
    && cp "$root/tests/fixtures/expected/lean/$rel"/*.lean "$um/lean/$rel/" || fail "check 12: the golden $rel is incomplete"
  num=$((num + 1))
done < <(grep -rlE "$M6_ROWS" "$root/tests/fixtures/expected/ir" | LC_ALL=C sort)
M6_PLANTS=(
  "Integer.divideUnsigned|javac/java/spec/JdkUnsignedInt|s/_root_\.Jdk\.Integer\.divideUnsigned /_root_.Jdk.Integer.remainderUnsigned /g|the remainder's row for the quotient's"
  "Integer.remainderUnsigned|ecj/java/spec/JdkUnsignedInt|s/_root_\.Jdk\.Integer\.remainderUnsigned /_root_.Jdk.Integer.divideUnsigned /g|the quotient's row for the remainder's"
  "Integer.compareUnsigned|kotlinc/kotlin/tricky/KtUnsignedCompare|s/_root_\.Jdk\.Integer\.compareUnsigned /_root_.Jdk.Kotlin.compare_i /g|the signed Intrinsics row for the unsigned one"
  "Integer.toUnsignedLong|kotlinc/kotlin/spec/JdkUnsignedInt|s/let \([^ ]*\) ← _root_\.Jdk\.Integer\.toUnsignedLong /let \1 := _root_.Java.i2l /g|the signed widening i2l inline for the row"
  "Long.divideUnsigned|javac/java/spec/JdkUnsignedLong|s/_root_\.Jdk\.Long\.divideUnsigned /_root_.Jdk.Long.remainderUnsigned /g|the remainder's row for the quotient's"
  "Long.remainderUnsigned|ecj/java/spec/JdkUnsignedLong|s/_root_\.Jdk\.Long\.remainderUnsigned /_root_.Jdk.Long.divideUnsigned /g|the quotient's row for the remainder's"
  "Long.compareUnsigned|kotlinc/kotlin/tricky/KtUnsignedCompare|s/_root_\.Jdk\.Long\.compareUnsigned /_root_.Jdk.Kotlin.ulongCompare /g|UnsignedKt's row of the same result for the JDK's (the names identify exact rows)"
  "Kotlin.uintConstructor|kotlinc/kotlin/tricky/KtUnsignedInRange|s/let \([^ ]*\) ← _root_\.Jdk\.Kotlin\.uintConstructor /let \1 := /g|the identity left out (a fourth no-op intrinsic)"
  "Kotlin.ulongConstructor|kotlinc/kotlin/spec/KtUnsignedTypes|s/let \([^ ]*\) ← _root_\.Jdk\.Kotlin\.ulongConstructor /let \1 := /g|the identity left out (a fourth no-op intrinsic)"
  "Kotlin.ubyteConstructor|kotlinc/kotlin/tricky/KtUnsignedAdd|s/let \([^ ]*\) ← _root_\.Jdk\.Kotlin\.ubyteConstructor /let \1 := /g|the identity left out (a fourth no-op intrinsic)"
  "Kotlin.ushortConstructor|kotlinc/kotlin/tricky/KtUnsignedMul|s/let \([^ ]*\) ← _root_\.Jdk\.Kotlin\.ushortConstructor /let \1 := /g|the identity left out (a fourth no-op intrinsic)"
  "Kotlin.compare_i|kotlinc/kotlin/tricky/KtUnsignedCompare|s/_root_\.Jdk\.Kotlin\.compare_i /_root_.Jdk.Kotlin.uintCompare /g|the unsigned row for the signed Intrinsics row"
  "Kotlin.uintCompare|kotlinc/kotlin/tricky/KtUnsignedInRange|s/_root_\.Jdk\.Kotlin\.uintCompare /_root_.Jdk.Kotlin.compare_i /g|the signed Intrinsics row for the unsigned one"
  "Kotlin.ulongCompare|kotlinc/kotlin/tricky/KtUnsignedInRange|s/_root_\.Jdk\.Kotlin\.ulongCompare /_root_.Jdk.Long.compareUnsigned /g|the JDK's row of the same result for UnsignedKt's (the names identify exact rows)"
)
upl="$tmp/m6plants"; np=0; plants_ij=""; plants_all=""
for p in "${M6_PLANTS[@]}"; do
  IFS='|' read -r model site expr _ <<< "$p"; np=$((np + 1)); rel="p$np/$site"
  mkdir -p "$upl/ir/$(dirname "$rel")" "$upl/manifest/$(dirname "$rel")" "$upl/lean/$rel"
  cp "$root/tests/fixtures/expected/ir/$site.ir.json" "$upl/ir/$rel.ir.json" && cp "$root/tests/fixtures/expected/manifest/$site.manifest.json" "$upl/manifest/$rel.manifest.json" \
    && cp "$root/tests/fixtures/expected/lean/$site"/*.lean "$upl/lean/$rel/" || fail "check 12: the plant's golden $site is incomplete"
  sed -i "$expr" "$upl/lean/$rel/Funs.lean"
  cmp -s "$upl/lean/$rel/Funs.lean" "$root/tests/fixtures/expected/lean/$site/Funs.lean" && fail "check 12: the plant of $model changes nothing in $site (no call of the row there)"
  plants_all="${plants_all}p$np "; case "$model" in Kotlin.ubyteConstructor|Kotlin.ushortConstructor) ;; *) plants_ij="${plants_ij}p$np " ;; esac
done
trees+=(-- "$tmp/u1.txt" goldens "$um" "$reserved" -- "$tmp/u7.txt" goldens4 "$um" "$reserved" -- "$tmp/up1.txt" goldens "$upl" "$reserved" -- "$tmp/up7.txt" goldens4 "$upl" "$reserved")
# M6-T4c reviewer step on F3's text (check 7 (c) to (g)): docs/naming.md "Closed class trees", the injection, the test and the projection
# ("Inline spelling") by check 7's reader: documents/m6f/Forms.ir.json (lifted from documents/m6f/src/Forms.java with the entries beside it)
# and Example.ir.json (by hand, the text's example tree), nine readings the text rules out (Reemit4's -Dalt=f3<Form><Way>), and check 11's
# goldens with a marked record in full in every gate; the readings of the injection and the test there, once a golden holds the form
m6f="$here/documents/m6f"
F3_ALTS=(f3InjLayout f3InjParens f3InjType f3TestLayout f3TestParens f3TestType f3ProjLayout f3ProjParens f3ProjType)
forms=(-- "$tmp/f7.txt" m6 "$reserved" "$tmp/f7out" "$m6f/Forms.ir.json" "$m6f/Example.ir.json" -- "$tmp/f7-examples.txt" examples "$reserved" "$m6f/Example.ir.json" "$naming")
for a in "${F3_ALTS[@]}"; do forms+=(-- "$tmp/f7-$a.txt" "-Dalt=$a" m6 "$reserved" "$tmp/f7-$a" "$m6f/Forms.ir.json"); done
if [ "$nft" -gt 0 ]; then
  forms+=(-- "$tmp/ft7.txt" goldens4 "$ft" "$reserved")
  for a in "${F3_ALTS[@]}"; do forms+=(-- "$tmp/ft7-$a.txt" "-Dalt=$a" goldens4 "$ft" "$reserved"); done
  forms+=(-- "$tmp/ft7-treeNoNodeFormat.txt" -Dalt=treeNoNodeFormat goldens4 "$ft" "$reserved")   # M6-T4e's reviewer step before round 1
fi
# M6-T4e reviewer step on F1's text (check 7 (h) to (k)): docs/naming.md "Paths through boundary nodes" by check 7's reader: documents/m6n
# in full, the paragraph's example lines (Flow paths), the readings the text rules out (Reemit4's -Dalt=f1<Way>) on Paths and on check
# 11's goldens with a marked record; since the reviewer step after F2's repair, Example3 and four readings of "After a call" (-Dalt=f2<Way>)
m6n="$here/documents/m6n"
F1_ALTS=(f1Binder f1Order f1Numbering f1ArmsInline f1ArmsNpe f1EmptyParens f1EmptyMatch f1InjParens f2Reread f2RereadNumbers f2LeafReread f2ProjParens f2IndexReuse)
forms+=(-- "$tmp/n7.txt" m6 "$reserved" "$tmp/n7out" "$m6n"/Example1v.ir.json "$m6n"/Example1o.ir.json "$m6n"/Example2.ir.json "$m6n"/Nulls.ir.json "$m6n"/Paths.ir.json "$m6n"/PathsK.ir.json "$m6n"/Example3.ir.json \
  -- "$tmp/n7-paths.txt" paths "$reserved" "$naming" "$m6n"/Example1v.ir.json "$m6n"/Example1o.ir.json "$m6n"/Example2.ir.json "$m6n"/Example3.ir.json)
for a in "${F1_ALTS[@]}"; do forms+=(-- "$tmp/n7-$a.txt" "-Dalt=$a" m6 "$reserved" "$tmp/n7-$a" "$m6n/Paths.ir.json"); done
if [ "$nft" -gt 0 ]; then for a in "${F1_ALTS[@]}"; do forms+=(-- "$tmp/ft7-$a.txt" "-Dalt=$a" goldens4 "$ft" "$reserved"); done; fi
java "${jvm[@]}" -Xss256m "${pick[@]}" -cp "$cp:$tmp/tools" Flow multi \
  -- "$tmp/g4.txt" goldens4 "$root/tests/fixtures/expected" "$reserved" \
  -- "$tmp/plant.txt" goldens4 "$pl" "$reserved" \
  -- "$tmp/plantdoc.txt" goldens4 "$pd" "$reserved" \
  -- "$tmp/blocks.txt" -Dsecond=Reemit3 blocks "$reserved" "$od/spec" "$here/../M4-T4a/documents" \
  -- "$tmp/mixed.txt" mixed "$reserved" "$here/documents" \
  -- "$tmp/mixed2.txt" -Dsecond=Reemit2 mixed "$reserved" "$here/documents" \
  -- "$tmp/m6.txt" m6 "$reserved" "$tmp/m6out" "$m6d/M6Read.ir.json" "$m6d/M6Marker.ir.json" "$m6d/M6WriteBack.ir.json" \
  -- "$tmp/m6-root.txt" -Dalt=maybeRootTest m6 "$reserved" "$tmp/m6root" "$m6d/M6Read.ir.json" \
  -- "$tmp/m6-outside.txt" -Dalt=maybeOutside m6 "$reserved" "$tmp/m6outside" "$m6d/M6Read.ir.json" \
  -- "$tmp/m6-markers.txt" -Dalt=markerRejected m6 "$reserved" "$tmp/m6markers" "$m6d/M6Marker.ir.json" \
  -- "$tmp/m6-wbroot.txt" -Dalt=wbRootTest m6 "$reserved" "$tmp/m6wbroot" "$m6d/M6WriteBack.ir.json" \
  -- "$tmp/m6-wboutside.txt" -Dalt=wbOutside m6 "$reserved" "$tmp/m6wboutside" "$m6d/M6WriteBack.ir.json" \
  -- "$tmp/m6-wbunc.txt" -Dalt=wbUnconditional m6 "$reserved" "$tmp/m6wbunc" "$m6d/M6WriteBack.ir.json" \
  -- "$tmp/m6-e3live.txt" -Dalt=e3Live m6 "$reserved" "$tmp/m6e3live" "$m6d/M6Read.ir.json" "$m6d/M6WriteBack.ir.json" \
  -- "$tmp/m6-e3always.txt" -Dalt=e3Always m6 "$reserved" "$tmp/m6e3always" "$m6d/M6Marker.ir.json" \
  -- "$tmp/m6-e3body.txt" -Dalt=e3BodyOnly m6 "$reserved" "$tmp/m6e3body" "$m6d/M6Read.ir.json" "$m6d/M6Marker.ir.json" "$m6d/M6WriteBack.ir.json" \
  -- "$tmp/fo7-e3always.txt" -Dalt=e3Always goldens4 "$fo" "$reserved" \
  -- "$tmp/fo1.txt" goldens "$fo" "$reserved" \
  -- "$tmp/fo7.txt" goldens4 "$fo" "$reserved" \
  -- "$tmp/fo7-root.txt" -Dalt=maybeRootTest goldens4 "$fo" "$reserved" \
  -- "$tmp/fo1-markers.txt" -Dalt=markerRejected goldens "$fo" "$reserved" \
  -- "$tmp/fo7-markers.txt" -Dalt=markerRejected goldens4 "$fo" "$reserved" "${trees[@]}" "${forms[@]}" > "$tmp/multi.txt" 2>&1 || { tail -20 "$tmp/multi.txt"; fail "Flow multi"; }

echo "== 7. M4-T4b: every golden in full by the object forms' reading (review/M4-T4a's Reemit4 over the checker's facts: the bodies of M3 too)"
grep -qxF "goldens in full listed $packages, picked $judged" "$tmp/g4.txt" || fail "check 7's listing: wanted 'goldens in full listed $packages, picked $judged'; got '$(grep '^goldens in full listed ' "$tmp/g4.txt")'"
grep -qxF "$docline" "$tmp/g4.txt" || fail "check 7's document goldens: wanted '$docline'; got '$(grep -E '^document goldens ' "$tmp/g4.txt" | tail -1)'"
want "$([ "$judged" = "$packages" ] && echo "every Lean golden in full ($packages packages)" || echo "the $judged Lean goldens the gate's rule picks, in full (of $packages packages)")" "$tmp/g4.txt" "goldens in full same $judged, different 0"
if grep -qx 'goldens in full same 0, different 1' "$tmp/plant.txt"; then echo "ok   power: a planted golden (Checks: the unreachable store bound to arr2) is seen"; else fail "the planted golden: $(grep '^goldens in full' "$tmp/plant.txt")"; fi
if grep -qx 'document goldens 1, with a Lean package 1' "$tmp/plantdoc.txt" && grep -qx 'goldens in full same 0, different 1' "$tmp/plantdoc.txt"; then echo "ok   power: a Lean package planted at a document fixture's path ($dl) is seen"
else fail "the Lean package at $dl: $(grep -E '^(document goldens|goldens in full same)' "$tmp/plantdoc.txt" | tr '\n' ' ')"; fi
# (c) to (g), M6-T4c reviewer step on F3's text: docs/naming.md "Closed class trees", the injection, the test and the projection
grep -E ': reemit4 |^(INVALID|PRODUCT) ' "$tmp/f7.txt" | sed 's/^/     /'
want "(c) documents/m6f: Forms (lifted: each form at a local's value, a condition's operand, toBool's argument and a result's component; a rewrap that changes the constructor's number) and Example (by hand, the text's example tree): Reemit4 in full and Reemit3 block by block against the product" \
  "$tmp/f7.txt" "m6 documents 2, reemit4 same 2, differ 0, reemit3 same 2, differ 0, invalid 0"
want "(d) the text's ten example lines of \"Inline spelling\" to \"Projection\" (two injections; two tests as a value, as a condition's operand and as .ok's argument; two projections) are the product's and Reemit4's lines for Example" \
  "$tmp/f7-examples.txt" "examples 10, product writes 10, reemit4 writes 10"
for a in "${F3_ALTS[@]}"; do
  powered "(e) the form written another way (-Dalt=$a: the layout, the parentheses or the type's place) differs on documents/m6f/Forms" "$tmp/f7-$a.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0"
done
if [ "$nft" -gt 0 ]; then
  want "(f) check 11's goldens with a marked record ($nft, $tft with a typed tree), in full by check 7's reader in every gate" "$tmp/ft7.txt" "goldens in full same $nft, different 0"
  # the goldens that hold each form, by the product's Lean: a conversion line (an injection or a projection) is a projection when a case
  # gives none or its bare payload; a test's none arm gives 0#32; a test as an argument has its further pair
  holds() {   # holds <Inj|Proj|Test|TestArg> <Funs.lean>
    local conv='with \| _root_\.Option\.none => _root_\.Option\.none \| _root_\.Option\.some ' proj=' _ => _root_\.Option\.none|payload => _root_\.Option\.some payload'
    case "$1" in
      Inj) grep -E "$conv" "$2" | grep -qvE "$proj" ;;
      Proj) grep -E "$conv" "$2" | grep -qE "$proj" ;;
      Test) grep -qE '=> 0#32 \| _root_\.Option\.some ' "$2" ;;
      TestArg) grep -qE '\(\(\(match [^ ]+ with \| _root_\.Option\.none => 0#32 \| ' "$2" ;;
    esac
  }
  for a in "${F3_ALTS[@]}"; do
    f="${a#f3}"; f="${f%Layout}"; f="${f%Parens}"; f="${f%Type}"; [ "$a" = f3TestParens ] && f=TestArg
    n=0; while IFS= read -r g; do if holds "$f" "$g"; then n=$((n + 1)); fi; done < <(find "$ft/lean" -name Funs.lean)
    if [ "$n" -gt 0 ]; then powered "(f) the reading -Dalt=$a differs on each of the $n goldens that hold the form ($f)" "$tmp/ft7-$a.txt" "goldens in full same $((nft - n)), different $n"
    else want "(f) the reading -Dalt=$a changes none of these goldens: none holds the form ($f; documents/m6f does)" "$tmp/ft7-$a.txt" "goldens in full same $nft, different 0"; fi
  done
  # M6-T4e's reviewer step before round 1: no node format (M6-T4c's text) differs on each golden with a typed tree
  if [ "$tft" -gt 0 ]; then powered "(f) the reading -Dalt=treeNoNodeFormat (no node format, M6-T4c's text) differs on each of the $tft goldens with a typed tree" "$tmp/ft7-treeNoNodeFormat.txt" "goldens in full same $((nft - tft)), different $tft"
  else fail "check 7 (f): no golden with a typed tree for -Dalt=treeNoNodeFormat (review/M6-T4c's seven have one)"; fi
else fail "check 7 (f): no golden with a marked record (review/M4's KRejects has one)"; fi
# (g) the sentences of docs/naming.md that Reemit4's inject, test and project are written from (the example lines: (d))
pin present "Inline spelling: one physical line" "The injections, tests and projections below are expressions on one physical line, including every arm of a nested match."
pin present "Inline spelling: the form and its parentheses" "Their form is \`((match e with | …) : T)\`: one pair around the outer match, then the type ascription and its enclosing pair. A nested match is \`(match value with | …)\`."
pin present "Inline spelling: the type in the expression" "The type is part of the expression, not an annotation on the \`let\` binder."
pin present "Inline spelling: the arms and the rewrap's number" "Arms follow the source node's constructor order above; a rewrapped payload uses the destination node's constructor number for that same variant."
pin present "Inline spelling: the binders" "The match binders are literally \`value\` and \`payload\` where shown, or \`_\` for an unused value."
pin present "The test: a further pair as an argument" "As an argument, a test expression takes one **further** pair of parentheses around the complete typed expression."
pin present "The source line after the whole line" "When the IR statement has source line N, append exactly two spaces and \`-- line N\` to the end of its line"
# (h) to (k), M6-T4e reviewer step on F1's text: docs/naming.md "Paths through boundary nodes"
grep -E ': reemit4 |^(INVALID|PRODUCT) ' "$tmp/n7.txt" | sed 's/^/     /'
want "(h) documents/m6n: Example1v, Example1o, Example2, Nulls and Example3 (by hand over the text's trees) and Paths and PathsK (lifted): Reemit4 in full and Reemit3 block by block against the product" \
  "$tmp/n7.txt" "m6 documents 7, reemit4 same 7, differ 0, reemit3 same 7, differ 0, invalid 0"
want "(i) the paragraph's twenty-six example lines (the equal-type and S-to-A read and reconstruction, the .w read and reconstruction, the two .w[i] array helpers, the three boundary injections, the two lines after a call, a nonempty path's call and reconstruction, viaField's three, viaVariantField's three and viaDeep's five) are the product's and Reemit4's lines for the Example documents, numbered from the start the text gives" \
  "$tmp/n7-paths.txt" "path examples 26, product writes 26, reemit4 writes 26"
for a in "${F1_ALTS[@]}"; do
  powered "(j) a node boundary's block or a call's write-back written another way (-Dalt=$a) differs on documents/m6n/Paths" "$tmp/n7-$a.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0"
done
if [ "$nft" -gt 0 ]; then
  # the goldens that hold each part of a node boundary's block, by the product's Lean (a sum-path line holds `← (let view`): an incompatible
  # read helper; two helpers in one expression; a read; a node's NPE arm; an empty suffix's `.ok` with the further pair; a reconstruction;
  # a boundary injection or a crossing null with the further pair (outside the sum-path lines); since the reviewer step after F2's repair:
  # a reconstruction from a call's written result `wbK` (Reread, RereadNumbers); a putfield of a projected written result (ProjParens);
  # a putfield of a written result into a field of a closed tree's class (LeafReread, tools/holds4e.py); since round 2, a division's or a
  # remainder's step right before a reconstruction from `wbK` (IndexReuse, tools/holds4e.py --index)
  holds_f1() {   # holds_f1 <Binder|Order|Numbering|ArmsInline|ArmsNpe|EmptyParens|EmptyMatch|InjParens|Reread|RereadNumbers|LeafReread|ProjParens|IndexReuse> <Funs.lean>
    case "$1" in
      Binder|ArmsInline) grep -qF ':= fun _ => .ok _root_.Option.none' "$2" ;;
      Order) grep -qE '← \(let view[0-9]+ : .*; let view[0-9]+ : ' "$2" ;;
      Numbering) grep -qE 'let view[0-9]+ ← \(let view' "$2" ;;
      ArmsNpe) grep -qF '=> .throw _root_.JExn.nullPointerException | ' "$2" ;;
      EmptyParens) grep -qE ':= fun view[0-9]+ => \.ok \(' "$2" ;;
      EmptyMatch) grep -qE 'let «#[PA][0-9]+» ← \(let view' "$2" ;;
      InjParens) grep -vE '← \(let view' "$2" | grep -qE '\(\(\(match [^ ]+ with \| _root_\.Option\.none => _root_\.Option\.none \| .* : _root_\.Option _root_\.[^ ]+\)\)|\(\(_root_\.Option\.none : _root_\.Option [^ ]+\)\)' ;;
      Reread|RereadNumbers) grep -qE 'let «#[PA][0-9]+» ← \(let view.*\bwb[0-9]+\b' "$2" ;;
      ProjParens) grep -qE '\{ c with «#[^»]*» := v \}\) \(\(match wb[0-9]+ with' "$2" ;;
      LeafReread) python3 "$here/tools/holds4e.py" "$2" ;;
      IndexReuse) python3 "$here/tools/holds4e.py" --index "$2" ;;
    esac
  }
  for a in "${F1_ALTS[@]}"; do
    f="${a#f[12]}"; held=""; n=0
    while IFS= read -r g; do if holds_f1 "$f" "$g"; then n=$((n + 1)); r="${g#"$ft/lean/"}"; held="$held${r%/Funs.lean} "; fi; done < <(find "$ft/lean" -name Funs.lean | LC_ALL=C sort)
    seen="$(grep '^DIFF ' "$tmp/ft7-$a.txt" | awk '{print $2}' | LC_ALL=C sort | tr '\n' ' ')"
    if [ "$n" -gt 0 ]; then
      if [ "$seen" = "$held" ]; then powered "(f) the reading -Dalt=$a differs on exactly the $n goldens that hold its part ($f)" "$tmp/ft7-$a.txt" "goldens in full same $((nft - n)), different $n"
      else fail "(f) the reading -Dalt=$a: the goldens it changes ($seen) are not those that hold its part ($held)"; fi
    else want "(f) the reading -Dalt=$a changes none of these goldens: none holds its part ($f; documents/m6n does)" "$tmp/ft7-$a.txt" "goldens in full same $nft, different 0"; fi
  done
fi
# (k) the sentences of docs/naming.md "Paths through boundary nodes" that Reemit4's SumPath and boundary are written from (the examples: (i))
pin present "Paths: a node at the root or the empty suffix" "A node at the root or at the empty suffix still selects this spelling."
pin present "Paths: the read and the reconstruction lines" "A read reserves its result temporary first and writes \`let viewK ← (helpers; h root)\`; a reconstruction writes \`let root ← (helpers; h root)\`, with no further temporary for that result."
pin present "Paths: the helper declaration" "Each helper declaration has the form \`let h : (T) → _root_.JResult (U) := fun x => e; \`"
pin present "Paths: one line, the separators" "All helpers and the final application occupy **one physical line**, with exactly \`; \` after each helper body, including the last."
pin present "Paths: the order and the numbers" "Helper declarations are printed after their dependencies, once each, in the order the following traversal finishes them; numbering follows the traversal's entry order instead."
pin present "Paths: the binders of a node" "For a compatible nonempty node suffix, reserve the optional reference's payload binder, then, in constructor order, each variant's payload binder, visit its helper at the **same** suffix, and, on reconstruction only, reserve that arm's result binder after the visit."
pin present "Paths: the binders of a step" "A field or array step reserves its loaded-child binder, visits the child's helper with the first step removed, and, on reconstruction only, reserves the updated-child binder and then the store-result binder."
pin present "Paths: the incompatible read's _" "A read's incompatible helper prints its argument as \`_\`, but still reserves its number."
pin present "Paths: compatibility" "An empty suffix is compatible when the current type equals the final view type, or both are classes in the same closed tree with at least one common final variant."
pin present "Paths: the incompatible bodies" "An incompatible read is \`.ok _root_.Option.none\`; an incompatible reconstruction is \`.ok x\`, retaining its current argument."
pin present "Paths: no match at the empty suffix" "There is no match of the old argument at an empty suffix, even when its type is a node; a final absent reference stays absent."
pin present "Paths: the node body" "A compatible node helper's body is \`(match x with | _root_.Option.none => .throw _root_.JExn.nullPointerException | _root_.Option.some o => (match o with | …))\`, with both matches parenthesized as shown."
pin present "Paths: the boundary injection's further pair" "The injection's complete typed expression takes **one further pair** when used as \`.ok\`'s sole result argument, a call argument, or a field store's value."
pin present "Paths: a tuple component" "In a multi-component method result, the existing result tuple supplies the component separators: the injection is the tuple component's typed expression, with no further pair around that component."
# since the reviewer step after F2's repair: "After a call" as it now stands (the sentence of the read again is gone: (k2))
pin present "After a call: the reconstruction from the projected written result" "For each written argument in callee parameter order, reconstruct from that projected written result using the root after all earlier write-backs."
pin present "After a call: no read again" "There is no separate full read of the argument's path after the call."
pin present "After a call: through a node, the indexes, then the reconstruction" "For a path containing a node, evaluate its index-expression steps in path order, then emit the reconstruction with a fresh helper table, starting at the scope's next free \`view\` number."
pin present "After a call: a node-free path from the last parent" "For a node-free path, M4's write-back reads only down to the last parent, even when the caller local is a class of a closed tree."
pin present "After a call: the projected value without a further pair" "The projected written result used as the last \`putfield\` or \`aastore\` value is its complete typed expression above, **without a further pair** of argument parentheses."
pin present "After a call: the conversion back with the further pair" "If the local's view differs from the path's declared final type, convert the replacement back to that type; this conversion takes the further argument pair, as in the earlier concrete reconstruction."
pin present "After a call: no read of the old child" "There is no read of the old final child for either conversion."
pin present "After a call: an empty path" "An empty path simply rebinds its root to the converted replacement."
pin present "Source lines: the call and each reconstruction" "The call and each reconstruction line get the call statement's line comment."
pin absent "After a call: (k2) the read again" "first emit a **full read of that argument's path again**"
if [ "$deep" = 1 ]; then
  mkdir -p "$tmp/m6f-cls"
  ents=(); while IFS= read -r id; do ents+=(--entry "$id"); done < "$m6f/Forms.entries"
  if javac "${jc[@]}" -nowarn -d "$tmp/m6f-cls" "$m6f/src/Forms.java" > "$tmp/m6f-lift.txt" 2>&1 \
     && ACHATES_CACHE="$tmp/cache7" "$achates" extract --compiler javac --closure --classpath "$tmp/m6f-cls" --out "$tmp/m6f-Forms.ir.json" "${ents[@]}" >> "$tmp/m6f-lift.txt" 2>&1 \
     && cmp -s "$tmp/m6f-Forms.ir.json" "$m6f/Forms.ir.json"; then echo "ok   documents/m6f/Forms.ir.json is the lifter's document of src/Forms.java ($(( ${#ents[@]} / 2 )) entries)"
  else tail -3 "$tmp/m6f-lift.txt"; fail "documents/m6f/Forms.ir.json: javac and achates extract on src/Forms.java do not give its bytes"; fi
fi

echo "== 8. M4-T4b: Reemit3 on documents of M4, block by block: Types, the formats of Bridge, the heads, the names, the records of M2"
grep '^DIFF ' "$tmp/blocks.txt" | head -8
summary="$(grep '^objects judged ' "$tmp/blocks.txt")"
if [[ "$summary" =~ ^objects\ judged\ 23,\ same\ 23,\ differ\ 0,\ product\ refused\ 0,\ until\ M4-T16d\ ([0-9]+),\ records\ written\ ([0-9]+),\ formats\ ([0-9]+)$ ]] \
   && [ "${BASH_REMATCH[2]}" -ge 9 ] && [ "${BASH_REMATCH[3]}" -ge 31 ] && grep -qx 'exit 0' "$tmp/blocks.txt"; then echo "ok   $summary"
else fail "Reemit3 block by block: wanted 23 judged, 23 same, at least 9 records of M1 and M2 and 31 formats (more once M4-T16d types the leaf classes); got '$summary'"; fi

echo "== 9. M4-T16e: a block through a method this reader does not write, as a whole group: the product's text, nine kinds of plants, the old reading"
want "three documents with cycles through a body of M3 (documents/), four such blocks" "$tmp/mixed.txt" "mixed controls same 3, differ 0, mixed blocks 4, plants seen 25 of 25, old reading differs on 3 of 3"
want "the same with the M2-T6a reader (Reemit2, which review/M2-T6a judges the goldens with)" "$tmp/mixed2.txt" "mixed controls same 3, differ 0, mixed blocks 4, plants seen 25 of 25, old reading differs on 3 of 3"

echo "== 10. M6-T1c: E2's boundary line and write-back to an M(p) argument (F5), E3's placeholders and the marker helpers, on lifted documents and on the goldens"
grep -E ': reemit4 |^(INVALID|PRODUCT) ' "$tmp/m6.txt" | sed 's/^/     /'
m6doc() {   # m6doc <what> <document> <wanted line of Flow m6>
  if grep -qxF "$3" "$tmp/m6.txt"; then echo "ok   $1"; else fail "$1: wanted '$3'; got '$(grep -F "$2: " "$tmp/m6.txt")'"; fi
}
m6doc "E2's maybe line (arguments, returns, a copy, a move; field steps; two in a call; a local maybe1; a loop's E3): Reemit4 in full, Reemit3 block by block" M6Read \
  "M6Read: reemit4 same; reemit3 same (block by block)"
m6doc "M6-T3b's marker helpers (in S* and outside it, overloads, a constructor marker): both readers equal the product" M6Marker \
  "M6Marker: reemit4 same; reemit3 same (block by block)"
m6doc "F5: E2's conditional write-back to an M(p) argument (a bare root, one and two field steps, two in a call, a result, A(0), a constructor, a loop, an outline) and E3's placeholders" M6WriteBack \
  "M6WriteBack: reemit4 same; reemit3 same (block by block)"
# the verdicts are the lines above; here only that the three documents were read and are valid IR (the validator's)
grep -qE '^m6 documents 3, .*, invalid 0$' "$tmp/m6.txt" || fail "check 10 (a): wanted three valid documents; got '$(grep '^m6 documents' "$tmp/m6.txt")'"
want "the goldens with a maybe line or a marker helper, by check 1's reader (Reemit3, block by block)" "$tmp/fo1.txt" "goldens same 3, different 0, skipped 0, partial 3"
want "the same goldens in full, by check 7's reader (Reemit4 over the checker's facts)" "$tmp/fo7.txt" "goldens in full same 3, different 0"
powered "the test on the root instead of the local's snapshot differs on M6Read" "$tmp/m6-root.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0"
powered "the path lines outside the do differ on M6Read" "$tmp/m6-outside.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0"
powered "the reading before M6-T3b (a helper without a function) differs on M6Marker in both readers" "$tmp/m6-markers.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 0, differ 1, invalid 0"
powered "the test on the root differs on both goldens with a maybe line" "$tmp/fo7-root.txt" "goldens in full same 1, different 2"
powered "the reading before M6-T3b differs on KRejects, check 1's reader" "$tmp/fo1-markers.txt" "goldens same 2, different 1, skipped 0, partial 2"
powered "the reading before M6-T3b differs on KRejects, check 7's reader" "$tmp/fo7-markers.txt" "goldens in full same 2, different 1"
powered "the write-back's test on the root instead of the argument's snapshot differs on M6WriteBack" "$tmp/m6-wbroot.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0"
powered "the write-back's reads down the path outside the do differ on M6WriteBack (fillDeep)" "$tmp/m6-wboutside.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0"
powered "the write-back with no conditional (the reading before E2) differs on M6WriteBack" "$tmp/m6-wbunc.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0"
powered "placeholders only for a root live at the entry differ on M6Read and M6WriteBack" "$tmp/m6-e3live.txt" "m6 documents 2, reemit4 same 0, differ 2, reemit3 same 2, differ 0, invalid 0"
powered "placeholders in every method differ on M6Marker" "$tmp/m6-e3always.txt" "m6 documents 1, reemit4 same 0, differ 1, reemit3 same 1, differ 0, invalid 0"
powered "placeholders in every method differ on KRejects, check 7's reader" "$tmp/fo7-e3always.txt" "goldens in full same 2, different 1"
powered "no placeholder for an M(p) only in an outline differs on M6WriteBack (passOutlined) alone" "$tmp/m6-e3body.txt" "m6 documents 3, reemit4 same 2, differ 1, reemit3 same 3, differ 0, invalid 0"
# (d) the sentences of docs/naming.md that Reemit4's maybeWriteBack and its entry placeholders are written from (F5's text)
pin present "E2's write-back: the conditional's form" "Write \`let R ← if _root_.Java.isnull x then .ok R else (do S₁; …; Sₘ; .ok R)\`."
pin present "E2's write-back: the bare root's line" "For a bare root the line is \`let «#P0» ← if _root_.Java.isnull a then .ok «#P0» else (do let «#P0» := wb1; .ok «#P0»)\`."
pin present "E2's write-back: the source-line comment on the whole conditional only" "The whole conditional has the call's source-line comment, when present; the lines inside its \`do\` have none."
pin present "E3's placeholders: every kept allocation root, when an M(p) is at a use" "When the checker's resolution has an \`M(p)\` at any use in the method or its outlines, the method starts every kept allocation root with \`let «#A<n>» := (_root_.Option.none : T)\`"
pin present "E3's placeholders: after the parameter roots, by number, no comment" "These lines follow the parameter-root bindings, in allocation-number order, before the body, with no source-line comment."
echo "== 11. M6-T4c: the closed class trees (2.6.1's rule, ownership 3.1, naming \"Closed class trees\") in Types and the formats of Bridge"
grep '^DIFF ' "$tmp/t11.txt" | head -8
want "documents/m6t/Trees: Reemit3 block by block against the product (Types whole: the inductives, their cases and their places; since M6-T4e a format for each typed node)" \
  "$tmp/t11.txt" "objects judged 1, same 1, differ 0, product refused 0, until M4-T16d 0, records written 0, formats 25"
want "what the product writes for documents/m6t/Trees (AaNode, Fv, Gv, NestM and NestR typed; OaNode, FaR, FdM, SbR, SbM, CyR, CzR and RcR open)" "$tmp/t11-count.txt" "trees: documents 1, inductives 5, cases 11"
for a in "${TREE_ALTS[@]}"; do
  if grep -qx 'objects judged 1, same 0, differ 1, product refused 0, until M4-T16d 0, records written 0, formats 0' "$tmp/t11-$a.txt" && grep -qx 'exit 1' "$tmp/t11-$a.txt"; then
    echo "ok   power: the reading -Dalt=$a differs on documents/m6t/Trees ($(grep -m1 '^DIFF ' "$tmp/t11-$a.txt" | cut -c1-90))"
  else fail "power: the reading -Dalt=$a: wanted a difference on documents/m6t/Trees; got '$(grep '^objects judged' "$tmp/t11-$a.txt")'"; fi
done
if [ "$nft" -gt 0 ]; then
  want "the goldens with a marked record ($nft, $tft with a typed tree), by check 1's reader in every gate" "$tmp/ft1.txt" "goldens same $nft, different 0, skipped 0, partial $nft"
  powered "a node's fields not read differs on KRejects (its node KRSeal declares n), check 1's reader" "$tmp/ft1-treeNodeField.txt" "goldens same $((nft - 1)), different 1, skipped 0, partial $((nft - 1))"
  # M6-F1b reviewer step: the marks not read, and the inductive before its variants' structures wherever the search wrote them
  # (treeInductiveBefore), each differ on every golden with a typed tree
  for a in treeOpen treeInductiveBefore; do
    if [ "$tft" -gt 0 ]; then powered "the reading -Dalt=$a differs on each of the $tft goldens with a typed tree" "$tmp/ft1-$a.txt" "goldens same $((nft - tft)), different $tft, skipped 0, partial $((nft - tft))"
    else echo "     note: the reading -Dalt=$a waits for a golden with a typed tree (M6-T4c's activation writes review/M6-T4c's)"; fi
  done
  # M6-F1b reviewer step: the inductive at the start of the node's visit (treeInductiveFirst) writes the text's order where every variant
  # was written before the visit (M6-F1b's group 5: Circle, Rect < Shape, the search starting at the records in the order of the document),
  # so it differs on exactly the goldens where a node's visit reaches a variant not visited before: tools/trees1b.py, a second reading of
  # the search from the text alone, says which, and holds its order to every golden's Types.lean
  held=""; nh=0
  while IFS= read -r g; do
    r="${g#"$ft/lean/"}"; r="${r%/Types.lean}"
    python3 "$here/tools/trees1b.py" "$ft/ir/$r.ir.json" "$g" > "$tmp/trees1b.txt" 2>&1; rc=$?
    if [ "$rc" = 0 ]; then nh=$((nh + 1)); held="$held$r "; elif [ "$rc" != 1 ]; then fail "check 11 (c): tools/trees1b.py on $r: $(head -1 "$tmp/trees1b.txt")"; fi
  done < <(find "$ft/lean" -name Types.lean | LC_ALL=C sort)
  seen="$(grep '^DIFF ' "$tmp/ft1-treeInductiveFirst.txt" | awk '{print $2}' | LC_ALL=C sort -u | tr '\n' ' ')"
  if [ "$nh" -gt 0 ] && [ "$seen" = "$held" ]; then powered "the reading -Dalt=treeInductiveFirst differs on exactly the $nh goldens where a node's visit writes one of its variants (tools/trees1b.py; its order is each golden's)" "$tmp/ft1-treeInductiveFirst.txt" "goldens same $((nft - nh)), different $nh, skipped 0, partial $((nft - nh))"
  else fail "power: the reading -Dalt=treeInductiveFirst: the goldens it changes ($seen) are not the $nh where a node's visit writes one of its variants ($held)"; fi
else fail "check 11 (b): no golden with a marked record (review/M4's KRejects has one)"; fi
# (d) the sentences of docs/naming.md that Reemit.types is written from
pin present "Closed class trees: the traversal numbers the variants" "This traversal order, not alphabetical record order, numbers the variants."
pin present "Closed class trees: the search visits a node's variants, then writes its inductive" "when it visits a node, after its field-type visits it visits each of its variants in that order, and writes its inductive after their structures."
pin present "Closed class trees: an open node has no inductive, its closed variants their structures" "A node that the checker makes open has no inductive, and its other closed variants still have their structures."
pin present "Closed class trees: an intermediate node's own inductive" "An intermediate node gets its own inductive over the variants below it, rather than a case holding the parent's representation."
# M6-T4e's reviewer step before round 1: docs/naming.md as M6-T4e changes it, the sentences Reemit.typeClasses and Reemit.nodeFormat read
pin absent "Closed class trees: the first form's 'no object format' is gone" "No node has a zero object or an object format"
pin present "Closed class trees: no zero object for a node" "No node has a zero object: a node is abstract and cannot be allocated."
pin present "Closed class trees: a node's format from promise v4" "From the approved promise v4 boundary extension it has the node format below."
pin present "Node boundaries: the node format's form" "Its form is \`Bridge.Fmt.node N [cases]\`, with \`N\` the binary-name string."
pin present "Node boundaries: a case per variant, in the constructor order" "Each case is \`⟨V, V.«#fmt», pack, unpack⟩\`, in the inductive constructor order."
pin present "Node boundaries: pack and unpack" "\`pack\` maps a present variant structure to its node constructor and refuses an absent payload; \`unpack\` takes that constructor to the present payload and gives none for every other constructor."
pin present "Node boundaries: comment, blank line, one case per line" "Node format definitions have the same binary-name comment and blank-line convention as object formats, and one case per line, with the closing bracket on its own line."
pin present "Node boundaries: the format in Bridge in the Types dependency order" "A node's format is written in \`Bridge\` in the existing Types dependency order."

echo "== 12. M6-F1b: the rows of the M6 JDK table (docs/naming.md \"Unsigned boundaries and external rows (M6)\") in both readers, on the goldens"
# (a) every golden whose document calls a row, by check 1's reader (block by block where a record is outside it) and check 7's in full
if [ "$num" -ge 15 ]; then
  s1="$(grep -E '^goldens same ' "$tmp/u1.txt" | tail -1)"
  if [[ "$s1" =~ ^goldens\ same\ $num,\ different\ 0,\ skipped\ 0,\ partial\ [0-9]+$ ]] && grep -qx 'exit 0' "$tmp/u1.txt"; then
    echo "ok   (a) the $num goldens whose document calls a row of the M6 table (M6-F1b's: J and K, unsigned), by check 1's reader in every gate ($s1)"
  else grep -E '^(DIFF|EXC) ' "$tmp/u1.txt" | head -8; fail "(a) check 1's reader on the $num goldens calling a row of the M6 table: wanted 'goldens same $num, different 0, skipped 0, partial <n>'; got '$s1'"; fi
  want "(a) the same $num goldens in full, by check 7's reader (Reemit4 over the checker's facts)" "$tmp/u7.txt" "goldens in full same $num, different 0"
else fail "check 12 (a): wanted at least 15 goldens calling a row of the M6 table (M6-F1b's); got $num"; fi
# (b) power: each row's calls in one golden written in a wrong form (M6_PLANTS) is seen by check 7's reader, and by check 1's for the
# twelve rows of I and J; a caller of UByte's or UShort's row is a record of M4's descriptors (Reemit.m4Record), which check 1's reader
# does not write, so those two plants are check 7's alone (check 1's part of them is the module, AchatesExec.Jdk.Kotlin, in its head)
for p in "${M6_PLANTS[@]}"; do IFS='|' read -r model site _ why <<< "$p"; echo "     plant: $model in $site: $why"; done
seen1="$(grep -E '^(DIFF|EXC) ' "$tmp/up1.txt" | awk '{print $2}' | sed 's|/.*||; s|:$||' | LC_ALL=C sort -u | tr '\n' ' ')"
seen7="$(grep -E '^(DIFF|EXC) ' "$tmp/up7.txt" | awk '{print $2}' | sed 's|/.*||; s|:$||' | LC_ALL=C sort -u | tr '\n' ' ')"
srt() { tr ' ' '\n' <<< "$1" | grep . | LC_ALL=C sort | tr '\n' ' '; }
if ! grep -q '^EXC ' "$tmp/up1.txt" && [ "$seen1" = "$(srt "$plants_ij")" ] && grep -qE "^goldens same $((np - $(wc -w <<< "$plants_ij"))), different $(wc -w <<< "$plants_ij"), " "$tmp/up1.txt"; then
  echo "ok   power: (b) the plants of the $(wc -w <<< "$plants_ij") rows of I and J are each seen by check 1's reader, and only they ($(grep -E '^goldens same ' "$tmp/up1.txt"))"
else fail "power: (b) check 1's reader on the $np plants: wanted exactly $(srt "$plants_ij")seen; got '$seen1' ($(grep -E '^goldens same ' "$tmp/up1.txt"))"; fi
if ! grep -q '^EXC ' "$tmp/up7.txt" && [ "$seen7" = "$(srt "$plants_all")" ]; then
  powered "(b) the plants of all $np rows are each seen by check 7's reader" "$tmp/up7.txt" "goldens in full same 0, different $np"
else fail "power: (b) check 7's reader on the $np plants: wanted each of $(srt "$plants_all")seen; got '$seen7' ($(grep -E '^goldens in full same ' "$tmp/up7.txt"))"; fi
# (c) the sentences of docs/naming.md that Reemit.JDK_M6 and the call forms are written from
pin present "M6 rows: separate from the M5 table" "The M6 extension below is separate from the M5 table, which remains the 29 models and 34 operations that its reviewer reads."
pin present "M6 rows: the modules" "The J modules are \`AchatesExec/Jdk/Integer.lean\` and \`Long.lean\`. K's module is \`AchatesExec/Jdk/Kotlin.lean\`, namespace \`Jdk.Kotlin\`; its names identify exact rows, not the compiler's name hashes."
pin present "M6 rows: JResult, JVM order, no write-back" "Each returns \`JResult\`, including identities and comparisons, and takes parameters in JVM order; none has a heap write-back or returns \`div\` inside A."
pin present "M6 rows: one bind, no divisor guard" "callers bind the fallible call once with \`←\`, without an extra divisor guard."
pin present "M6 rows: the imports in class-name order" "\`AchatesExec.Jdk.<Class>\` modules its emitted calls need, in class-name"
pin present "M6 rows: a narrow result's bN (naming 'Calls (M4)', case 2, reused by 'Calls and imports')" "for a result of type \`Z\`, \`B\`, \`S\` or \`C\`, \`let bN ← callee args\` and \`let x := Java.ofBool bN\` (\`Java.ofByte\`, \`Java.ofShort\`, \`Java.ofChar\`)"
for row in "java.lang.Integer.divideUnsigned(II)I\` | \`Jdk.Integer.divideUnsigned" "java.lang.Integer.remainderUnsigned(II)I\` | \`Jdk.Integer.remainderUnsigned" \
    "java.lang.Integer.compareUnsigned(II)I\` | \`Jdk.Integer.compareUnsigned" "java.lang.Integer.toUnsignedLong(I)J\` | \`Jdk.Integer.toUnsignedLong" \
    "java.lang.Long.divideUnsigned(JJ)J\` | \`Jdk.Long.divideUnsigned" "java.lang.Long.remainderUnsigned(JJ)J\` | \`Jdk.Long.remainderUnsigned" \
    "java.lang.Long.compareUnsigned(JJ)I\` | \`Jdk.Long.compareUnsigned" "kotlin.UInt.constructor-impl(I)I\` | \`Jdk.Kotlin.uintConstructor" \
    "kotlin.ULong.constructor-impl(J)J\` | \`Jdk.Kotlin.ulongConstructor" "kotlin.UByte.constructor-impl(B)B\` | \`Jdk.Kotlin.ubyteConstructor" \
    "kotlin.UShort.constructor-impl(S)S\` | \`Jdk.Kotlin.ushortConstructor" "kotlin.jvm.internal.Intrinsics.compare(II)I\` | \`Jdk.Kotlin.compare_i" \
    "kotlin.UnsignedKt.uintCompare(II)I\` | \`Jdk.Kotlin.uintCompare" "kotlin.UnsignedKt.ulongCompare(JJ)I\` | \`Jdk.Kotlin.ulongCompare"; do
  pin present "M6 rows: the table's row ${row%%\`*}" "| \`$row\` |"
done
if [ "$deep" = 1 ]; then
  mkdir -p "$tmp/m6t-cls"
  ents=(); while IFS= read -r id; do ents+=(--entry "$id"); done < "$m6t/Trees.entries"
  if javac "${jc[@]}" -nowarn -d "$tmp/m6t-cls" "$m6t/src/Trees.java" > "$tmp/m6t-lift.txt" 2>&1 \
     && ACHATES_CACHE="$tmp/cache6" "$achates" extract --compiler javac --closure --classpath "$tmp/m6t-cls" --out "$tmp/m6t-Trees.ir.json" "${ents[@]}" >> "$tmp/m6t-lift.txt" 2>&1 \
     && cmp -s "$tmp/m6t-Trees.ir.json" "$m6t/Trees.ir.json"; then echo "ok   documents/m6t/Trees.ir.json is the lifter's document of src/Trees.java ($(( ${#ents[@]} / 2 )) entries)"
  else tail -3 "$tmp/m6t-lift.txt"; fail "documents/m6t/Trees.ir.json: javac and achates extract on src/Trees.java do not give its bytes"; fi
fi

if [ "$deep" = 1 ]; then
  # M6-T4e reviewer step on F1's text: documents/m6n are src/examples.py's (by hand) and the lifter's (Paths: javac; PathsK: the install's kotlinc, below)
  mkdir -p "$tmp/m6n-out" "$tmp/m6n-cls"
  same=1; python3 "$m6n/src/examples.py" "$tmp/m6n-out" > "$tmp/m6n-ex.txt" 2>&1 || same=0
  for d in Example1v Example1o Example2 Nulls Example3; do cmp -s "$tmp/m6n-out/$d.ir.json" "$m6n/$d.ir.json" || same=0; done
  if [ "$same" = 1 ]; then echo "ok   documents/m6n's Example1v, Example1o, Example2, Nulls and Example3 are src/examples.py's"
  else cat "$tmp/m6n-ex.txt"; fail "documents/m6n: src/examples.py does not give the five documents' bytes"; fi
  ents=(); while IFS= read -r id; do ents+=(--entry "$id"); done < "$m6n/Paths.entries"
  if javac "${jc[@]}" -nowarn -d "$tmp/m6n-cls" "$m6n/src/Paths.java" > "$tmp/m6n-lift.txt" 2>&1 \
     && ACHATES_CACHE="$tmp/cache7n" "$achates" extract --compiler javac --closure --classpath "$tmp/m6n-cls" --out "$tmp/m6n-Paths.ir.json" "${ents[@]}" >> "$tmp/m6n-lift.txt" 2>&1 \
     && cmp -s "$tmp/m6n-Paths.ir.json" "$m6n/Paths.ir.json"; then echo "ok   documents/m6n/Paths.ir.json is the lifter's document of src/Paths.java ($(( ${#ents[@]} / 2 )) entries)"
  else tail -3 "$tmp/m6n-lift.txt"; fail "documents/m6n/Paths.ir.json: javac and achates extract on src/Paths.java do not give its bytes"; fi
fi

if [ "$deep" = 1 ]; then
  # the documents are the lifter's: the install's kotlinc on documents/m6/src, `achates extract --compiler kotlinc --closure` with the entries beside each
  one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
  STDLIB="$(one kotlin-stdlib)"
  KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
  for d in M6Read M6WriteBack M6Marker PathsK; do
    src="$m6d"; [ "$d" = PathsK ] && src="$m6n"   # M6-T4e reviewer step on F1's text: documents/m6n/PathsK the same way
    ents=(); while IFS= read -r id; do ents+=(--entry "$id"); done < "$src/$d.entries"
    if java "${jvm[@]}" -Xmx1g -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" \
         -d "$tmp/k6/$d" "$src/src/$d.kt" > "$tmp/k6-$d.txt" 2>&1 \
       && ACHATES_CACHE="$tmp/cache6" "$achates" extract --compiler kotlinc --closure --classpath "$tmp/k6/$d" --out "$tmp/k6-$d.ir.json" "${ents[@]}" >> "$tmp/k6-$d.txt" 2>&1 \
       && cmp -s "$tmp/k6-$d.ir.json" "$src/$d.ir.json"; then echo "ok   documents/${src##*/}/$d.ir.json is the lifter's document of src/$d.kt ($(( ${#ents[@]} / 2 )) entries)"
    else tail -3 "$tmp/k6-$d.txt"; fail "documents/${src##*/}/$d.ir.json: kotlinc and achates extract on src/$d.kt do not give its bytes"; fi
  done
fi

if [ "$fails" = 0 ]; then echo "M3-T4a review: all checks pass"; exit 0; fi
echo "M3-T4a review: $fails check(s) FAILED"
exit 1
