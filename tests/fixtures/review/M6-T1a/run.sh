#!/usr/bin/env bash
# Reviewer probes for M6-T1a, step 0: "Task 1: the design" of plan/M6-tasks.md (KN1 the metadata reader, KN2 the match to the
# bytecode, KN3 metadata only widens, KN4 what `nullable` changes, KN5 the flags in the IR), before any text or code
# (docs/reviews/M6-T1a.md, "Step 0": round 1 on the first form, round 2 on the redesign of decision M6-T1a-r1). Usage, from anywhere:
#   tests/fixtures/review/M6-T1a/run.sh [--update] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes and every pin under expected/ equals the fresh output; --update rewrites the pins (read their diff).
#
# The property (KN3 to KN5): a fact of a class's kotlin.Metadata sets `nullable` only on the member whose JVM signature it names,
# byte for byte, and only to true; no flag is ever evidence that a value is not null, so every value the metadata calls non-null is
# judged by the bytecode and the assumptions, as for Java. The probes: probes/*.kt compiled with the fixture flags
# (docs/fixture-format.md section 5) by the install's own kotlinc; tools/Shapes.java pins each member's flags and null intrinsics
# (expected/shapes.txt: the value-class parameter with no entry check, the order of a context parameter, the renamed companion field,
# the lateinit getter); tools/Facts.java reads the metadata with the pinned kotlin-metadata-jvm in strict mode and matches each
# fact to the class file's members as KN2 says (expected/facts.txt; expected/facts-forged.txt for tools/Forge.java's variants: two
# facts on one member, a fact naming none, versions strict mode refuses or takes, two annotations, an invisible one); tools/Invoke.java
# runs the forged classes on the JVM (expected/jvm.txt: the annotation decides nothing at run time); today's lifter and checker judge
# the probes (expected/verdicts.txt: every `?.`, `?:` and `!!` tests one local and dereferences a copy; `outer` returns a call's
# result that the stripped class, tools/Strip.java, never checks; since M6-T1c with the lifter's flags, expected/slots.txt). README.md
# has the table of findings, passes and notes.
#
# The files carry no fixture marker: the reason codes are M6-T1a's text's to name, and the set waits under group N's line from the
# switch on (plan/M6-tasks.md, "Waiting lines at the switch"). No golden; the CLI's install gives kotlinc, ASM, kotlin-stdlib and
# `achates extract`. The Facts checks need kotlin-metadata-jvm-2.4.20.jar: the install's lib (from M6-T1b) or
# ACHATES_KOTLIN_METADATA_JAR; without it they are skipped (reported, exit unchanged). About 25 CPU s.
#
# Round 2 (the redesign): probes/Kn12.kt, Mf1.kt and Mf2.kt (KN1's lists and KN2's table: boxed arrays, value classes boxed and
# unboxed, default setters, a multi-file class), probes/Groups.kt and JGroups.java (KN4's shapes under kotlinc, javac and ECJ: a
# store of null into a nullable field after a test, a callee that clears it, the conditional move, loops with the test before or
# after the allocation, a copy of a parameter tested); tools/Facts.java applies KN1's lists and KN2's three guards and table as the
# text writes them (`kn2` lines); tools/Run2.java runs the KN4 probes on the JVM (expected/jvm2.txt). tools/census2.py is the
# census of KN4 (g) over the goldens; it is run by hand (`python3 tools/census2.py <repo root>`, its output is in README.md and the
# record), not here, so that the set is not keyed on every golden.
#
# Round 3 (the second redesign, decision M6-T1a-r2): tools/Facts.java is the architect's Facts3 (the setter's value falls back to
# returnType, the synthetic signatures get no fact, KN2's third guard compares only the descriptors a type can have and places each
# flag by the descriptor); probes/Kn2r3.kt is the forms the compared sets might lack (overrides of Number, Comparable, Serializable,
# Any and a type parameter by a scalar, an unsigned type, Unit, a value class or an array; generic instantiations; constructors with
# a value-class or unsigned parameter; bounds, varargs, receivers, fields, every box); Groups.kt gains three members of the write
# rule (a store of null in one arm, a scalar store through the tested local, the slot's object stored back). About 30 CPU s.
set -u
update=0
while [ $# -gt 0 ]; do
  case "$1" in
    --update) update=1; shift ;;
    --deep) shift ;;
    *) break ;;
  esac
done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0; oks=0; skips=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }
skip() { echo "skip $1"; skips=$((skips + 1)); }
check() { if [ "$1" -eq 0 ]; then ok "$2"; else fail "$2"; fi; }
pin() { # pin <name>: compare $tmp/<name> with expected/<name>, or rewrite it
  if [ "$update" -eq 1 ]; then cp "$tmp/$1" "$here/expected/$1"; ok "pin $1 rewritten"; return; fi
  if diff -u "$here/expected/$1" "$tmp/$1" > "$tmp/$1.diff"; then ok "pin $1 unchanged"; else fail "pin $1 differs"; head -40 "$tmp/$1.diff"; fi
}
for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-T1a review: FAIL $t is not on PATH" >&2; exit 1; }; done
export ACHATES_CACHE="$tmp/cache"   # B4: no probe touches the shared store
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$achates" --version > /dev/null
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
ASM="$(one asm):$(one asm-tree):$(one asm-util):$(one asm-commons)"
META="$(one kotlin-metadata-jvm)"; [ -n "$META" ] || META="${ACHATES_KOTLIN_METADATA_JAR:-}"
[ -n "$STDLIB" ] && [ -n "$(one kotlin-compiler-embeddable)" ] && [ -n "$(one asm)" ] || { echo "M6-T1a review: FAIL the install's lib lacks kotlinc, kotlin-stdlib or ASM" >&2; exit 1; }
kotlinc() { java -XX:ActiveProcessorCount=1 -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" "$@"; }

# 1. The probes, with the fixture flags. Clash2.kt must not compile: two declarations of one JVM signature are a compile error, so
#    no kotlinc class file carries two facts for one member from source.
kotlinc -d "$tmp/out" "$here/probes/Probe1.kt" "$here/probes/Ctx.kt" "$here/probes/Clash.kt" "$here/probes/Probe2.kt" "$here/probes/Kn12.kt" "$here/probes/Mf1.kt" "$here/probes/Mf2.kt" "$here/probes/Groups.kt" "$here/probes/Kn2r3.kt" > "$tmp/kotlinc.log" 2>&1
check $? "kotlinc compiles Probe1.kt, Ctx.kt (context parameters, no -X flag), Clash.kt (a class and its companion share a property name), Probe2.kt, round 2's Kn12.kt, Mf1.kt, Mf2.kt (a multi-file class) and Groups.kt, and round 3's Kn2r3.kt"
ECJ="$(one ecj)"
mkdir -p "$tmp/outj" "$tmp/oute" && javac -d "$tmp/outj" "$here/probes/JGroups.java" > "$tmp/javac-j.log" 2>&1 \
  && java -XX:ActiveProcessorCount=1 -cp "$ECJ" org.eclipse.jdt.internal.compiler.batch.Main --release 21 -g -proc:none -encoding UTF-8 -nowarn -Xemacs -d "$tmp/oute" "$here/probes/JGroups.java" > "$tmp/ecj-j.log" 2>&1
check $? "javac and ECJ (the fixture flags) compile JGroups.java"
kotlinc -d "$tmp/out-clash2" "$here/probes/Clash2.kt" > "$tmp/clash2.log" 2>&1
[ $? -ne 0 ] && [ "$(grep -c 'platform declaration clash' "$tmp/clash2.log")" -eq 4 ]
check $? "Clash2.kt is refused by kotlinc: four 'platform declaration clash' errors (getX()[I twice, g([I)I twice), none a class file"

# 2. The tools.
mkdir -p "$tmp/cls"
javac -d "$tmp/cls" -cp "$ASM:$STDLIB:$tmp/out:$tmp/outj" "$here/tools/Shapes.java" "$here/tools/Forge.java" "$here/tools/Strip.java" "$here/tools/Invoke.java" "$here/tools/Run2.java" > "$tmp/javac.log" 2>&1
check $? "javac compiles Shapes, Forge, Strip, Invoke, Run2"
if [ -n "$META" ]; then
  javac -d "$tmp/cls" -cp "$META:$STDLIB:$ASM" "$here/tools/Facts.java" > "$tmp/javac2.log" 2>&1
  check $? "javac compiles Facts against $(basename "$META")"
fi

# 3. The forged variants and the stripped class.
P="$tmp/out/review/Probe1Kt.class"; F="$tmp/forged"
java -cp "$tmp/cls:$ASM" Forge "$P" "$F/two/review/Probe1Kt.class" d2 bang topNullable -- "$P" "$F/none/review/Probe1Kt.class" rename-method topNullable topNullableX \
  -- "$P" "$F/dup/review/Probe1Kt.class" dup bang topNullable -- "$P" "$F/inv/review/Probe1Kt.class" invisible \
  -- "$P" "$F/mv0_0_0/review/Probe1Kt.class" mv 0 0 0 -- "$P" "$F/mv1_0_0/review/Probe1Kt.class" mv 1 0 0 -- "$P" "$F/mv1_1_0/review/Probe1Kt.class" mv 1 1 0 \
  -- "$P" "$F/mv1_4_0/review/Probe1Kt.class" mv 1 4 0 -- "$P" "$F/mv2_5_0/review/Probe1Kt.class" mv 2 5 0 -- "$P" "$F/mv2_6_0/review/Probe1Kt.class" mv 2 6 0 \
  -- "$P" "$F/mv3_0_0/review/Probe1Kt.class" mv 3 0 0 -- "$P" "$F/mv9_9_9/review/Probe1Kt.class" mv 9 9 9 > "$tmp/forge.log" 2>&1
check $? "Forge writes 12 variants of Probe1Kt (two facts on one member, a fact naming none, two annotations, an invisible one, 8 versions)"
mkdir -p "$tmp/out5s/review" && cp "$tmp/out/review/Probe2Kt.class" "$tmp/out/review/H.class" "$tmp/out5s/review/" \
  && java -cp "$tmp/cls:$ASM" Strip "$tmp/out/review/Probe2Kt.class" "$tmp/out5s/review/Probe2Kt.class" outer > "$tmp/strip.log" 2>&1 && grep -q "stripped 1 " "$tmp/strip.log"
check $? "Strip removes the one checkNotNull of outer (a Java caller or an assembler returns inner's nullable result as a non-null one)"

# 4. The shapes.
java -cp "$tmp/cls:$ASM" Shapes "$tmp/out" "$tmp/out5s" > "$tmp/shapes.txt" 2>&1
check $? "Shapes reads every probe class"
pin shapes.txt
grep -q 'method boxParam-Q7OERjk(\[I)I 0x19 intrinsics={} ' "$tmp/shapes.txt"; check $? "boxParam(b: Box), a non-null value class over IntArray?, is a plain [I parameter with no checkNotNullParameter: the bytecode delivers null where the metadata says non-null"
grep -q 'method nboxParam-G7wFS6Y(\[I)I 0x19 intrinsics={} nulltests=1' "$tmp/shapes.txt"; check $? "nboxParam(b: NBox?), a nullable value class over IntArray, is the plain [I with a null test"
grep -q 'method ctx(Lreview/Ctx;\[II)I 0x19' "$tmp/shapes.txt"; check $? "a context parameter comes first in the descriptor, before the extension receiver (Kotlin 2.4, fixture flags)"
grep -q 'field w\$1:\[I 0x12' "$tmp/shapes.txt" && grep -q 'field w:\[I 0x1a' "$tmp/shapes.txt"; check $? "kotlinc renames the instance property to w\$1 beside the companion's static w: no duplicate field for CF2"
grep -q 'method getL()\[I 0x11 intrinsics={throwUninitializedPropertyAccessException=1} nulltests=1' "$tmp/shapes.txt"; check $? "the lateinit getter tests the field and calls throwUninitializedPropertyAccessException"
grep -q 'method synth(\[I)I 0x1019' "$tmp/shapes.txt"; check $? "@JvmSynthetic makes a real function ACC_SYNTHETIC"
grep -q 'method outerCast(Z)\[I 0x19 intrinsics={checkNotNull=1}' "$tmp/shapes.txt" && grep -q 'review/Probe2Kt' "$tmp/shapes.txt"; check $? "x as IntArray is a checkNotNull call (the two-argument descriptor, not L29's)"
grep -q 'class review/I\$DefaultImpls' "$tmp/shapes.txt" && grep -q 'method f(\[I)I 0x1 ' "$tmp/shapes.txt"; check $? "an interface default method keeps its body in the interface and gets a DefaultImpls class too"
grep -q 'method arrInt(\[Ljava/lang/Integer;\[I)I' "$tmp/shapes.txt" && grep -q 'method arrUInt(\[Lkotlin/UInt;\[I)I' "$tmp/shapes.txt" && grep -q 'method arrBox(\[Lreview2/Box;\[I)I' "$tmp/shapes.txt" && grep -q 'method arrPBox(\[Lreview2/PBox;\[I)I' "$tmp/shapes.txt"; check $? "round 2, KN2's table: Array<Int> is [Ljava/lang/Integer;, Array<UInt> is [Lkotlin/UInt;, Array<Box> and Array<PBox> are arrays of the boxed value class, never [I"
grep -q 'method pboxN-[A-Za-z0-9_-]*(Lreview2/PBox;\[I)I' "$tmp/shapes.txt" && grep -q 'method pbox-[A-Za-z0-9_-]*(I\[I)I' "$tmp/shapes.txt" && grep -q 'method rboxN-[A-Za-z0-9_-]*(Lreview2/RBox;\[I)I' "$tmp/shapes.txt" && grep -q 'method rbox-[A-Za-z0-9_-]*(Lreview2/Rec;\[I)I' "$tmp/shapes.txt"; check $? "a nullable value class over a primitive (PBox?) or over a nullable type (RBox?) is boxed to its own class; the non-null one is its underlying type (I, Lreview2/Rec;)"
grep -q 'class review2/MF ' "$tmp/shapes.txt" && grep -q 'class review2/MF__Mf1Kt' "$tmp/shapes.txt"; check $? "a multi-file class: the facade MF (kind 4) and the parts MF__Mf1Kt, MF__Mf2Kt (kind 5)"
grep -q 'method <init>(I\[ILkotlin/jvm/internal/DefaultConstructorMarker;)V' "$tmp/shapes.txt" && grep -q 'method <init>(Lreview3/PB;\[ILkotlin/jvm/internal/DefaultConstructorMarker;)V' "$tmp/shapes.txt" && grep -q 'method <init>(Ljava/lang/Integer;I\[ILkotlin/jvm/internal/DefaultConstructorMarker;)V' "$tmp/shapes.txt"; check $? "round 3, R3-N1: a constructor with a value-class or unsigned parameter (boxed or not) gets a trailing DefaultConstructorMarker parameter, which a Kotlin caller passes as null"

# 5. The JVM runs the forged classes: the annotation decides nothing at run time.
: > "$tmp/jvm.txt"
for d in two none dup inv mv9_9_9; do echo "-- $d" >> "$tmp/jvm.txt"; java -cp "$tmp/cls:$F/$d:$STDLIB" Invoke review.Probe1Kt topNullable >> "$tmp/jvm.txt" 2>&1; done
pin jvm.txt
[ "$(grep -c '(null args) -> -1' "$tmp/jvm.txt")" -eq 4 ] && grep -q 'AnnotationFormatError: Duplicate annotation' "$tmp/jvm.txt"; check $? "topNullable(null) is -1 under every forged metadata; only reflection on the doubled annotation throws"
java -XX:ActiveProcessorCount=1 -cp "$tmp/cls:$tmp/out:$tmp/outj:$STDLIB" Run2 > "$tmp/jvm2.txt" 2>&1; check $? "Run2 runs the KN4 probes of round 2 on the JVM"
pin jvm2.txt
grep -q 'F.nullStore -> 41, v after: null' "$tmp/jvm2.txt" && grep -q 'F.clearThenUse -> 43, v after: null' "$tmp/jvm2.txt"; check $? "round 2, F1: after v = null (or a callee that stores it) the JVM reads the old array through the tested local t: 41 and 43; a model that reads t through its path (P(0), .v) finds none and throws"
grep -q 'F.nullStoreJoin(true) -> -5, v after: null' "$tmp/jvm2.txt" && grep -q 'F.nullStoreJoin(false) -> 2  scalarStoreKeepsHold -> 9, v\[0\] after: 9' "$tmp/jvm2.txt" && grep -q 'F.storeBack -> 49, v\[0\] after: 49' "$tmp/jvm2.txt"; check $? "round 3, the write rule: after a store of null in one arm the re-read is null (-5) or the array (2); a scalar store through the tested local is seen through the re-read (9); the slot's object stored back is still read (49)"
grep -q 'prevTestFirst(3) -> 3  condAlloc(4) -> 4  twoLocals(3) -> 3  staleAssign(4) -> 4' "$tmp/jvm2.txt" && grep -q 'copyTestParam(\[5\],true) -> 5  (null,true) -> 0  (\[5\],false) -> 0' "$tmp/jvm2.txt"; check $? "the loop and copy shapes on the JVM: the values KN4's taken methods must give"

# 6. Today's lifter and checker on the probes (since M6-T1c the lifter writes the flags: the readings below are the flagged ones).
: > "$tmp/verdicts.txt"
"$achates" extract --compiler kotlinc --classpath "$tmp/out" --out "$tmp/p1.json" --entry 'review.Probe1Kt#topNullable([I)I' --entry 'review.Probe1Kt#bang([I)I' --entry 'review.Probe1Kt#withLet([I)I' \
  --entry 'review.Probe1Kt#aliasK([IZ)I' --entry 'review.Probe1Kt#copyThenTest([I)I' --entry 'review.K#readW()I' --entry 'review.K#getL()[I' --entry 'review.Probe1Kt#boxParam-Q7OERjk([I)I' \
  --entry 'review.Probe1Kt#nullRet(Z)[I' --entry 'review.Probe1Kt#ext([II)I' --entry 'review.CtxKt#ctx(Lreview/Ctx;[II)I' > "$tmp/extract1.log" 2>&1 \
  && "$achates" check "$tmp/p1.json" --out "$tmp/p1.manifest.json" > "$tmp/check1.log" 2>&1 && python3 "$here/tools/verdicts.py" probe1 "$tmp/p1.json" "$tmp/p1.manifest.json" >> "$tmp/verdicts.txt"
check $? "achates extract and check judge 11 methods of Probe1 and Ctx"
for d in out out5s; do
  "$achates" extract --compiler kotlinc --classpath "$tmp/$d" --out "$tmp/$d.json" --entry 'review.Probe2Kt#outer(Z)[I' --entry 'review.Probe2Kt#inner(Z)[I' --entry 'review.Probe2Kt#outerCast(Z)[I' \
    --entry 'review.Probe2Kt#passAlong([I)I' --entry 'review.Probe2Kt#topNullable2([I)I' --entry 'review.H#take()[I' --entry 'review.H#put([I)V' > "$tmp/extract-$d.log" 2>&1 \
    && "$achates" check "$tmp/$d.json" --out "$tmp/$d.manifest.json" > "$tmp/check-$d.log" 2>&1 && python3 "$here/tools/verdicts.py" "probe2-$d" "$tmp/$d.json" "$tmp/$d.manifest.json" >> "$tmp/verdicts.txt"
  check $? "achates extract and check judge 7 methods of Probe2 ($d)"
done
"$achates" extract --compiler kotlinc --classpath "$tmp/out" --out "$tmp/p3.json" --entry 'review2.F#nullStore()I' --entry 'review2.F#nullStoreReread()I' --entry 'review2.F#clearV()V' --entry 'review2.F#clearThenUse()I' \
  --entry 'review2.F#clearThenReread()I' --entry 'review2.F#condMove(I)I' --entry 'review2.F#condMoveThenRead(I)I' --entry 'review2.F#twiceAcrossCall()I' --entry 'review2.GroupsKt#sum([I)I' \
  --entry 'review2.F#nullStoreJoin(Z)I' --entry 'review2.F#scalarStoreKeepsHold()I' --entry 'review2.F#storeBack()I' \
  --entry 'review2.GroupsKt#prevTestFirst(I)I' --entry 'review2.GroupsKt#condAlloc(I)I' --entry 'review2.GroupsKt#staleAssign(I)I' --entry 'review2.GroupsKt#twoLocals(I)I' --entry 'review2.GroupsKt#copyTestParam([IZ)I' \
  --entry 'review2.GroupsKt#reassign([I)I' --entry 'review2.GroupsKt#writer([I)V' --entry 'review2.GroupsKt#passToWriter([I)I' --entry 'review2.GroupsKt#alenIdx([I[[I)I' > "$tmp/extract3.log" 2>&1 \
  && "$achates" check "$tmp/p3.json" --out "$tmp/p3.manifest.json" > "$tmp/check3.log" 2>&1 && python3 "$here/tools/verdicts.py" groups "$tmp/p3.json" "$tmp/p3.manifest.json" >> "$tmp/verdicts.txt"
check $? "achates extract and check judge 21 methods of Groups.kt (rounds 2 and 3)"
for c in javac:outj ecj:oute; do
  "$achates" extract --compiler "${c%%:*}" --classpath "$tmp/${c##*:}" --out "$tmp/jg-${c%%:*}.json" --entry 'review2.JGroups#nullStore()I' --entry 'review2.JGroups#prevTestFirst(I)I' --entry 'review2.JGroups#condAlloc(I)I' \
    --entry 'review2.JGroups#staleAssign(I)I' --entry 'review2.JGroups#twoLocals(I)I' --entry 'review2.JGroups#reassign([IZ)I' --entry 'review2.JGroups#usual(I)I' --entry 'review2.JGroups#caller(I)I' --entry 'review2.JGroups#sum([I)I' > "$tmp/extract-jg-${c%%:*}.log" 2>&1 \
    && "$achates" check "$tmp/jg-${c%%:*}.json" --out "$tmp/jg-${c%%:*}.manifest.json" > "$tmp/check-jg-${c%%:*}.log" 2>&1 && python3 "$here/tools/verdicts.py" "jgroups-${c%%:*}" "$tmp/jg-${c%%:*}.json" "$tmp/jg-${c%%:*}.manifest.json" >> "$tmp/verdicts.txt"
  check $? "achates extract and check judge 9 methods of JGroups.java (${c%%:*})"
done
pin verdicts.txt
# M6-T1c: the flags the lifter writes into the probes' documents (tools/slots.py: every true flag, KN5's slots); javac's and ECJ's none.
: > "$tmp/slots.txt"
for d in probe1:p1 probe2-out:out probe2-out5s:out5s groups:p3 jgroups-javac:jg-javac jgroups-ecj:jg-ecj; do python3 "$here/tools/slots.py" "${d%%:*}" "$tmp/${d##*:}.json" >> "$tmp/slots.txt"; done
pin slots.txt
! grep -q '^jgroups' "$tmp/slots.txt"; check $? "the Java documents carry no flag (KN1 reads only a document whose every method is kotlinc's)"
grep -q 'probe1 review.Probe1Kt#topNullable(\[I)I | lifted | ACCEPTED  nonnull(a)' "$tmp/verdicts.txt" && grep -qx 'probe1 review.Probe1Kt#topNullable(\[I)I a nullable' "$tmp/slots.txt"; check $? "since M6-T1c the lifter flags topNullable's a (IntArray?, KN2's placement) and the parameter is judged as before: ACCEPTED, nonnull(a) listed with its part 1 waived (assumptions.md, nonnull(p)); a flag only widens (KN3)"
grep 'probe1   body' "$tmp/verdicts.txt" | grep -q '"k":"nullcmp","op":"isnull","arg":{"k":"load","place":{"k":"local","name":"a"}}.*"k":"check.nonnull","place":{"k":"local","name":"s0"}'; check $? "the lifted ?: tests the parameter a and dereferences its copy s0 (dup; ifnull): a refinement of the tested local alone reaches no use"
grep -q 'probe1 review.Probe1Kt#aliasK(\[IZ)I | lifted | ACCEPTED  nonnull(a)' "$tmp/verdicts.txt"; check $? "since M6-T1e a null test of a maybe-null local refines its copy group and reports nothing (ownership.md section 4, the two null refinements): aliasK's x and y are two groups, each refined by its own test or check (was NULL_ELEMENTS before M6-T1e)"
grep -q 'probe2-out5s review.Probe2Kt#inner(Z)\[I | lifted | ACCEPTED ' "$tmp/verdicts.txt" && grep -q 'probe2-out5s review.Probe2Kt#outer(Z)\[I | lifted | REJECTED NULL_ELEMENTS$' "$tmp/verdicts.txt" \
  && grep -q 'probe2-out review.Probe2Kt#outer(Z)\[I | lifted | ACCEPTED ' "$tmp/verdicts.txt" && grep -qx 'probe2-out5s review.Probe2Kt#inner(Z)\[I ret nullable' "$tmp/slots.txt" && ! grep -q 'Probe2Kt#outer(Z)\[I ret' "$tmp/slots.txt" \
  && grep -A1 'probe2-out5s review.Probe2Kt#outer(Z)\[I | ' "$tmp/verdicts.txt" | tail -1 | grep '^probe2-out5s   body ' | grep -v '"k":"check.nonnull"' | grep -q '"k":"call","target":"review.Probe2Kt#inner(Z)\[I".*"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}}'; check $? "the stripped outer returns inner's result unchecked: since M6-T1c inner's return is flagged (IntArray?) and inner is accepted (5.0, a null at a nullable return); outer's IntArray return is not flagged, so the call's maybe-null result returned unchecked is NULL_ELEMENTS (5.0, the boundary of a return); with its !! (the class as compiled) outer is accepted (check.nonnull t1 refines the result)"
r=0; for d in out out5s; do
  grep -A1 "probe2-$d review.Probe2Kt#outerCast(Z)\\[I | lifted | ACCEPTED " "$tmp/verdicts.txt" | tail -1 | grep "^probe2-$d   body " \
    | grep -q '"k":"call","target":"review.Probe2Kt#inner(Z)\[I".*"k":"check.nonnull","place":{"k":"local","name":"t1"}.*"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}}' || r=1
done; check $r "x as IntArray is lifted since M6-T1c: checkNotNull(Object,String) is L29's M6 row (N7; M6-T5's KI3), its message a text entry and the call a check.nonnull of the call's result t1, so outerCast is accepted as outer is (in the stripped class too: the strip leaves it)"
grep -q 'probe1 review.K#getL()\[I | refused UNSUPPORTED_INSN:ldc,UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#throwUninitializedPropertyAccessException' "$tmp/verdicts.txt"; check $? "the lateinit getter is refused today (ldc, throwUninitializedPropertyAccessException): no metadata question arises for it"
# Round 2: today's verdicts and the shapes that KN4's rules are read against (docs/reviews/M6-T1a.md, "Step 0, round 2").
grep -q 'groups review2.F#nullStore()I | lifted | REJECTED AMBIGUOUS_PATH$' "$tmp/verdicts.txt" && grep -qx 'groups review2.F.v nullable' "$tmp/slots.txt" && grep 'groups   body' "$tmp/verdicts.txt" | grep -q '"k":"if","cond":{"k":"nullcmp","op":"isnull","arg":{"k":"load","place":{"k":"local","name":"t"}}}.*"k":"store","place":{"k":"field","base":{"k":"local","name":"this"},"class":"review2.F","name":"v"},"value":{"k":"const","type":"\[I","value":"null"}.*"k":"check.index","array":{"k":"local","name":"t"}'; check $? "F1 (round 2): nullStore is t := this.v; if (isnull t) ... else { store this.v := null; check.nonnull t; t[0] }; since M6-T1c v is flagged, so the store of null into it reports nothing (5.0), and the store is write((P(0), .v)) (KN4 (a'), M6-T1e): t is stale and check.nonnull t is AMBIGUOUS_PATH, its one reason; the first redesign's (d) made the store no reason with no effect (t stayed Ref((P(0), .v)) and t[0] read the path: the JVM returns 41)"
grep -q 'groups review2.F#clearV()V | lifted | ACCEPTED  nonnull(this)' "$tmp/verdicts.txt" && grep -q 'groups review2.F#clearThenUse()I | lifted | REJECTED AMBIGUOUS_PATH$' "$tmp/verdicts.txt" && grep -q 'groups review2.F#clearThenReread()I | lifted | ACCEPTED  nonnull(this)' "$tmp/verdicts.txt"; check $? "F1 (round 2): clearV is store this.v := null, a row that had no write(q); under (a') (M6-T1e) it is write((P(0), .v)), and since M6-T1c v is flagged, so clearV is accepted (5.0) with (0, .v) in its W; clearThenUse's call ends t: AMBIGUOUS_PATH (the JVM returns 43), its own reason; clearThenReread, which reads v again after the call and tests it, is accepted (it was UNKNOWN_EXTERNAL through clearV)"
grep -q 'groups review2.F#condMove(I)I | lifted | ACCEPTED  nonnull(this)' "$tmp/verdicts.txt" && grep -q 'groups review2.F#condMoveThenRead(I)I | lifted | ACCEPTED  nonnull(this)' "$tmp/verdicts.txt"; check $? "the conditional move (a store of the join of null and a fresh array) and the re-read of the field after it: since M6-T1c v is flagged, KN4 (d)'s move-or-null row, accepted; since M6-T1e the test of the maybe-null local after the store is a refinement, not NULL_ELEMENTS"
grep -q 'groups review2.GroupsKt#copyTestParam(\[IZ)I | lifted | ACCEPTED  nonnull(a)' "$tmp/verdicts.txt" && grep 'groups   body' "$tmp/verdicts.txt" | grep -q '"k":"if","cond":{"k":"nullcmp","op":"isnull","arg":{"k":"load","place":{"k":"local","name":"b"}}}.*"k":"check.nonnull","place":{"k":"local","name":"a"}'; check $? "copyTestParam: b is a's copy in one arm and null in the other, then b is tested and a used: KN4 (b)'s clause on the group that holds (P(0)) takes it (M6-T1e)"
grep -q 'groups review2.GroupsKt#prevTestFirst(I)I | lifted | ACCEPTED  clinit_ok' "$tmp/verdicts.txt" && grep -q 'groups review2.GroupsKt#condAlloc(I)I | lifted | ACCEPTED  clinit_ok' "$tmp/verdicts.txt" && grep -q 'groups review2.GroupsKt#staleAssign(I)I | lifted | REJECTED AMBIGUOUS_PATH,NULL_ELEMENTS$' "$tmp/verdicts.txt" && grep -q 'groups review2.GroupsKt#twoLocals(I)I | lifted | ACCEPTED  clinit_ok' "$tmp/verdicts.txt"; check $? "the loop shapes since M6-T1e: the test before the allocation, the allocation in one arm, and two locals split at the head are taken; the conditional assignment after the allocation is AMBIGUOUS_PATH (event 3 stales y in the second pass, so its test and check refine nothing) and NULL_ELEMENTS too at the read y[0], whose base stays stale and maybe-null (section 4, 'Uses'; 5.0, 'Order and reasons': both are reported)"
grep -q 'groups review2.F#nullStoreJoin(Z)I | lifted | ACCEPTED  nonnull(this)' "$tmp/verdicts.txt" && grep -q 'groups review2.F#nullStoreReread()I | lifted | ACCEPTED  nonnull(this)' "$tmp/verdicts.txt" && grep -q 'groups review2.F#scalarStoreKeepsHold()I | lifted | ACCEPTED  nonnull(this)' "$tmp/verdicts.txt" && grep -q 'groups review2.F#storeBack()I | lifted | REJECTED ALIAS_STORE,AMBIGUOUS_PATH$' "$tmp/verdicts.txt"; check $? "round 3, the write rule (a'): nullStoreJoin (a store of null in one arm, a re-read after the join) and nullStoreReread are taken since M6-T1c flags v (t is stale at the join and unused, u makes a new group: -5 or 2 on the JVM); scalarStoreKeepsHold is accepted today and stays taken (a scalar write covers no path of the slot, so the group keeps holding it and the re-read joins it: 9); storeBack is ALIAS_STORE (the value's binding is read before the write, and it is the slot's own path, not a bare fresh root) and, since M6-T1e, AMBIGUOUS_PATH at the later use of the binding the write staled (6.2)"
grep -q 'groups review2.F#twiceAcrossCall()I | lifted | ACCEPTED  nonnull(this)' "$tmp/verdicts.txt" && grep -q 'groups review2.GroupsKt#passToWriter(\[I)I | lifted | ACCEPTED  nonnull(a)' "$tmp/verdicts.txt" && grep -q 'groups review2.GroupsKt#alenIdx(\[I\[\[I)I | lifted | ACCEPTED  nonnull(a) nonnull(m)' "$tmp/verdicts.txt" && grep -q 'groups review2.GroupsKt#reassign(\[I)I | lifted | ACCEPTED  nonnull(a)' "$tmp/verdicts.txt"; check $? "accepted today with no flag (the parameters are nonnull): a re-read across a reading callee, a maybe-null argument to a writing callee, an alen of a tested parameter in an index, a copy across a reassignment"
grep -q 'jgroups-javac review2.JGroups#usual(I)I | lifted | ACCEPTED  clinit_ok' "$tmp/verdicts.txt" && grep -q 'jgroups-javac review2.JGroups#caller(I)I | lifted | ACCEPTED  clinit_ok' "$tmp/verdicts.txt" && grep -q 'jgroups-ecj review2.JGroups#usual(I)I | lifted | ACCEPTED  clinit_ok' "$tmp/verdicts.txt" && grep -q 'jgroups-ecj review2.JGroups#caller(I)I | lifted | ACCEPTED  clinit_ok' "$tmp/verdicts.txt" && grep -q 'jgroups-javac review2.JGroups#nullStore()I | lifted | REJECTED AMBIGUOUS_PATH,NULLABLE_FIELD$' "$tmp/verdicts.txt" && grep -q 'jgroups-ecj review2.JGroups#nullStore()I | lifted | REJECTED AMBIGUOUS_PATH,NULLABLE_FIELD$' "$tmp/verdicts.txt"; check $? "KN4 (g), since M6-T1e: the record's usual callee and its caller are accepted under javac and ECJ (the test refines t, M((A(s)))); a Java field is never nullable, so the store of null stays NULLABLE_FIELD under KN5, and the universal write makes the later check of t AMBIGUOUS_PATH"

# 7. The facts, with the pinned library in strict mode.
if [ -z "$META" ]; then
  skip "Facts: kotlin-metadata-jvm-2.4.20.jar is neither in the install's lib (M6-T1b) nor in ACHATES_KOTLIN_METADATA_JAR; expected/facts.txt and expected/facts-forged.txt are not compared"
else
  java -XX:ActiveProcessorCount=1 -cp "$tmp/cls:$META:$STDLIB:$ASM" Facts "$tmp/out" > "$tmp/facts.txt" 2>&1; check $? "Facts reads every probe class in strict mode"
  pin facts.txt
  grep -q 'fact fun ctx -> ctx(Lreview/Ctx;\[II)I \[member\] arity desc=3 fact=3 values=\[ctx c:review/Ctx, recv:kotlin/IntArray?, i:kotlin/Int\]' "$tmp/facts.txt"; check $? "the library lists a context parameter before the extension receiver, as the descriptor has them; KN1 lists no context parameter"
  grep -q 'fact fun ug -> ug-[A-Za-z0-9_-]*(III)I \[member\] arity desc=3 fact=3 values=\[ctx c:kotlin/UInt, recv:kotlin/Int, x:kotlin/Int\]' "$tmp/facts.txt"; check $? "an unsigned context parameter precedes the receiver too: a map that puts the extension receiver first would put KU4's unsigned flag on the receiver's position"
  grep -q 'fact ctor -> <init>(Ljava/lang/String;I\[I)V \[member\] arity desc=3 fact=1 MISMATCH' "$tmp/facts.txt"; check $? "an enum constructor's fact names the descriptor with the hidden name and ordinal and lists one value: KN2's arity rule gives it no fact"
  grep -q 'fact ctor -> <init>(Lreview/K;\[I)V \[member\] arity desc=2 fact=1 MISMATCH' "$tmp/facts.txt"; check $? "an inner class constructor's fact: the outer instance is a hidden parameter, arity mismatch, no fact"
  grep -q 'fact fun susp suspend -> susp(\[ILkotlin/coroutines/Continuation;)Ljava/lang/Object; \[member\] arity desc=2 fact=1 MISMATCH' "$tmp/facts.txt"; check $? "a suspend function's fact: the continuation is hidden, the return is Object; arity mismatch, no fact"
  grep -q 'fact fun equals -> equals-impl(\[ILjava/lang/Object;)Z \[member\] arity desc=2 fact=1 MISMATCH' "$tmp/facts.txt" && grep -q 'fact ctor -> constructor-impl(\[I)\[I \[member\] arity desc=1 fact=1 values=\[a:kotlin/IntArray?\]' "$tmp/facts.txt"; check $? "a value class's members are static-ized with the receiver as a hidden first parameter (arity mismatch); its constructor fact names the static constructor-impl"
  grep -q 'method synth(\[I)I static SYNTHETIC : facts 1 (fun synth)' "$tmp/facts.txt"; check $? "@JvmSynthetic: a synthetic member with a fact of its own (KN2's sentence on synthetic members is an observation about kotlinc's own synthetics, not a rule)"
  grep -q 'fact prop lz val delegated field -> lz\$delegate:Lkotlin/Lazy; \[member\] values=\[\] type:kotlin/IntArray?' "$tmp/facts.txt"; check $? "a delegated property's field signature names the delegate field, whose type is not the property's"
  grep -q 'fact prop cw val field -> cw:\[I \[NO SUCH MEMBER in this class file\]' "$tmp/facts.txt" && grep -q 'field cw:\[I static final private : facts 0' "$tmp/facts.txt"; check $? "a companion property's field lives in the outer class: its fact names no member of the companion's class file, and the outer field gets none"
  grep -q 'method cf(\[I)I static : facts 0 (none)' "$tmp/facts.txt" && grep -q 'fact fun cf -> cf(\[I)I \[member\] arity desc=1 fact=1 values=\[a:kotlin/IntArray?\]' "$tmp/facts.txt"; check $? "@JvmStatic in a companion: the companion's instance method has the fact, the outer class's static copy has none"
  grep -q 'fact prop w val field -> w\$1:\[I \[member\]' "$tmp/facts.txt"; check $? "the metadata names the renamed field w\$1 of Clash, not w"
  grep -q 'fact fun platformRet2 -> platformRet2()\[I \[member\] arity desc=0 fact=0 values=\[\] ret:kotlin/IntArray{flex-upper=kotlin/IntArray?}' "$tmp/facts.txt"; check $? "a platform-typed return is a flexible type whose lower bound is not marked nullable: KN3 gives it no flag"
  grep -q 'fact fun generic -> generic(Ljava/lang/Object;)Ljava/lang/Object; \[member\] arity desc=1 fact=1 values=\[x:T#0\] ret:T#0' "$tmp/facts.txt"; check $? "a type parameter with the bound Any? is not marked nullable: no flag, nonnull(p) as for Java"
  grep -q 'fact fun aliased -> aliased(\[I)I \[member\] arity desc=1 fact=1 values=\[a:kotlin/IntArray?{abbr=alias:review/NIA}\]' "$tmp/facts.txt"; check $? "a typealias of a nullable type is read expanded, marked nullable"
  grep -q 'fact fun unsignedParam -> unsignedParam-qim9Vi0(I\[I)I \[member\]' "$tmp/facts.txt" && grep -q 'fact fun jvmName -> renamed(\[I)I \[member\]' "$tmp/facts.txt" && grep -q 'fact fun boxParam -> boxParam-Q7OERjk(\[I)I \[member\] arity desc=1 fact=1 values=\[b:review/Box\]' "$tmp/facts.txt"; check $? "mangled and @JvmName names are matched by the signature the metadata records; boxParam's one value is the non-null Box"
  grep -q 'method overloads(\[I)I static : facts 0 (none)' "$tmp/facts.txt" && grep -q 'method overloads\$default(\[IIILjava/lang/Object;)I static SYNTHETIC : facts 0 (none)' "$tmp/facts.txt"; check $? "@JvmOverloads overloads and the \$default method have no fact"
  # Round 2: KN1's lists and KN2's three guards and table, as tools/Facts.java applies them (the `kn2` lines).
  grep -q 'kn2 ctx(Lreview/Ctx;\[II)I: ok flags=\[recv:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 ctxN(Lreview/Ctx;\[II)I: ok flags=\[ctx c:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 ug-[A-Za-z0-9_-]*(III)I: ok flags=\[ctx c:unsigned\]' "$tmp/facts.txt"; check $? "KN1's order (context parameters, the receiver, the value parameters) puts each flag at its value's position: ctx's receiver, ctxN's context, ug's unsigned context"
  grep -q 'kn2 arrInt(\[Ljava/lang/Integer;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 arrBool(\[Ljava/lang/Boolean;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 arrUInt(\[Lkotlin/UInt;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 arrIntN(\[Ljava/lang/Integer;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt"; check $? "F2 (round 2), answered by the second redesign: an element of an Array is boxed in the compared set, so arrInt, arrBool, arrUInt and arrIntN get their fact and b its flag"
  grep -q 'kn2 arrArr(\[\[I\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 arrArrN(\[\[I\[I)I: ok flags=\[a:nullable, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 arrBox(\[Lreview2/Box;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 arrPBox(\[Lreview2/PBox;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 arrRec(\[Lreview2/Rec;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 nested(\[\[\[I\[I)I: ok flags=\[a:nullable, b:nullable\]' "$tmp/facts.txt"; check $? "the table is right for Array<IntArray>, Array<Array<IntArray>>, Array<Rec> and, by the class rule and not the value-class sentence, Array<Box> and Array<PBox> (the boxed class)"
  grep -q 'kn2 pboxN-[A-Za-z0-9_-]*(Lreview2/PBox;\[I)I: ok flags=\[p:nullable, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 rboxN-[A-Za-z0-9_-]*(Lreview2/RBox;\[I)I: ok flags=\[p:nullable, b:nullable\]' "$tmp/facts.txt"; check $? "F3 (round 2): a nullable value class over a primitive (PBox?) or a nullable type (RBox?) is its boxed class; the table matches it and the flag lands, against KN2's 'a member with a position of a value-class type gets no fact'"
  grep -q 'kn2 pbox-[A-Za-z0-9_-]*(I\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 rbox-[A-Za-z0-9_-]*(Lreview2/Rec;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 nboxParam-G7wFS6Y(\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 boxParam-Q7OERjk(\[I)I: ok flags=\[\]' "$tmp/facts.txt" && grep -q 'kn2 extOnBox-[A-Za-z0-9_-]*(\[I\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt"; check $? "F3 (round 2), answered: a class outside kotlin is not compared, so the unboxed value classes (PBox as I, RBox as Lreview2/Rec;, NBox? and Box as [I, a receiver Box) get their fact; nboxParam's b (NBox? as [I) is flagged by the descriptor, boxParam's Box (not marked nullable) is not: KN3's direction, R2-N9"
  grep -q 'kn2 setV(\[I)V: ok flags=\[<value>:nullable\]' "$tmp/facts.txt" && grep -q 'values=\[<no setterParameter>:kotlin/IntArray?\]' "$tmp/facts.txt" && grep -q 'kn2 setDs(\[I)V: ok flags=\[v:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 stash(\[I)V: ok flags=\[<value>:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 setL(\[I)V: ok flags=\[\]' "$tmp/facts.txt"; check $? "F4 (round 2), answered: the setter's value is setterParameter when the library gives one (setDs: v) and returnType when it gives none (setV, Acc.stash via @set:JvmName, flagged; the lateinit setL, not flagged)"
  grep -q 'kn2 boxedInt(Ljava/lang/Integer;\[I)I: ok flags=\[n:nullable, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 unitParam(Lkotlin/Unit;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 unitRet(\[I)Lkotlin/Unit;: ok flags=\[b:nullable, ret:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 genBound(\[I)I: ok flags=\[\]' "$tmp/facts.txt" && grep -q 'kn2 uArr-[A-Za-z0-9_-]*(\[I\[I)I: ok flags=\[a:nullable, b:nullable\]' "$tmp/facts.txt"; check $? "the placement reads the descriptor: a nullable Int? (its box), a nullable Unit? return and a nullable UIntArray? are flagged (each can be null; the first two are JDK or kotlin classes the checker refuses as today); a type parameter bounded by IntArray? gets no flag (R2-N2)"
  grep -q 'kn2 mfOne(\[I)I: ok flags=\[a:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 mfTwo(\[I)\[I: ok flags=\[a:nullable, ret:nullable\]' "$tmp/facts.txt" && grep -q 'multifile facade parts \[review2/MF__Mf1Kt, review2/MF__Mf2Kt\]: kind 4, no facts (KN1)' "$tmp/facts.txt"; check $? "a multi-file class: the parts (kind 5) carry the facts of their own members; the facade (kind 4) has none and its delegating members get no flag"
  grep -q 'kn2 sf(\[I)I: ok flags=\[a:nullable\]' "$tmp/facts.txt" && grep -q 'method sf(\[I)I static : facts 1 (fun sf)' "$tmp/facts.txt" && grep -q 'kn2 intMember\$fixture(\[I)I: ok flags=\[a:nullable\]' "$tmp/facts.txt" && grep -q 'method outerF\$loc(\[I\[I)I static.* : facts 0 (none)' "$tmp/facts.txt" && grep -q 'kn2 fetch()\[I: ok flags=\[ret:nullable\]' "$tmp/facts.txt"; check $? "an object's @JvmStatic is the static method itself and gets its fact; an internal member is matched under its mangled name; a local function has no fact; @get:JvmName is matched by the recorded signature"
  grep -q 'kn2 q:Lreview2/Rec;: ok flags=\[nullable\]' "$tmp/facts.txt" && grep -q 'kn2 v:Lreview2/Rec;: ok flags=\[\]' "$tmp/facts.txt" && grep -q 'kn2 <init>(Ljava/lang/String;I\[I)V: NO FACT (arity: desc 3 vs fact 1)' "$tmp/facts.txt" && grep -q 'kn2 sp:\[I: ok flags=\[nullable\]' "$tmp/facts.txt"; check $? "a nullable field of a value-class type is flagged; a field of a type-parameter type bounded by Rec? is not compared and not flagged (null possible: nonnull(p) part 2 and NULLABLE_FIELD, as for Java); an enum constructor is refused by arity; a static field (Ob.sp) gets a fact"
  grep -q 'kn2 getSp\$annotations()V: NO FACT (syntheticMethodForAnnotations: no value slot)' "$tmp/facts.txt"; check $? "R2-N8: the synthetic method for annotations gets no fact (the one line that goes from a fact to no fact under the second redesign)"
  # Round 3 (KN2's compared sets, probes/Kn2r3.kt): every override form kotlinc writes is in its type's set, and each flag lands by the descriptor.
  grep -q 'kn2 f(\[I)Ljava/lang/Integer;: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 g(\[I)Ljava/lang/Integer;: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 h(\[I)Ljava/lang/Integer;: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 cs(\[I)Ljava/lang/Integer;: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 r(\[I)Ljava/lang/Long;: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 r(\[I)Ljava/lang/Boolean;: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 n(\[I)Ljava/lang/Integer;: ok flags=\[b:nullable, ret:nullable\]' "$tmp/facts.txt"; check $? "round 3: a scalar returned by an override of Number, Comparable<Int>, Comparable<*>, Serializable, Any or Number? is its box (the bridge has no fact): in the set"
  grep -q 'kn2 r-[A-Za-z0-9_-]*(\[I)I: ok flags=\[b:nullable, ret:unsigned\]' "$tmp/facts.txt" && grep -q 'kn2 c-[A-Za-z0-9_-]*(\[I)I: ok flags=\[b:nullable, ret:unsigned\]' "$tmp/facts.txt" && grep -q 'kn2 r-[A-Za-z0-9_-]*(\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 rf-[A-Za-z0-9_-]*(\[I)Lkotlin/UInt;: ok flags=\[b:nullable, ret:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 q-[A-Za-z0-9_-]*(\[I)I: ok flags=\[b:nullable, ret:unsigned\]' "$tmp/facts.txt" && grep -q 'kn2 p-[A-Za-z0-9_-]*(I\[I)V: ok flags=\[x:unsigned, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 put-[A-Za-z0-9_-]*(I\[I)V: ok flags=\[x:unsigned, b:nullable\]' "$tmp/facts.txt"; check $? "round 3: an unsigned type or a value class returned by an override of Any, Comparable<UInt> or a type parameter is unboxed under a mangled name (I, flagged unsigned for UInt, not for PB), a nullable UInt? return of T? is its box (flagged nullable), and a UInt parameter for T (invariant or in) is I with unsigned"
  grep -q 'kn2 q(\[I)V: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 r(\[I)V: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 rf(\[I)Lkotlin/Unit;: ok flags=\[b:nullable, ret:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 p(Lkotlin/Unit;\[I)V: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 getV()Lkotlin/Unit;: ok flags=\[\]' "$tmp/facts.txt" && grep -q 'kn2 vUnit(\[Lkotlin/Unit;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt"; check $? "round 3: Unit returned by an override of T or Any is V, Unit? for T? is Lkotlin/Unit; (flagged), a Unit parameter or property is Lkotlin/Unit;, Array<Unit> is not compared: in the set or not compared"
  grep -q 'kn2 r(\[I)\[I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 p(\[Ljava/lang/Integer;\[I)V: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 q(\[I)\[Ljava/lang/Integer;: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 p(Ljava/lang/Boolean;\[I)V: ok flags=\[x:nullable, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 p(I\[I)V: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 getV()Ljava/lang/Integer;: ok flags=\[\]' "$tmp/facts.txt" && grep -q 'kn2 w:I: ok flags=\[\]' "$tmp/facts.txt"; check $? "round 3: IntArray for Any is [I, Array<Int> for T is [Ljava/lang/Integer;, Boolean? for T its box, an Int parameter for T is I while the Int property's getter for T is boxed and its field I: every form in its set"
  grep -q 'kn2 bInt(I\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 bUInt-[A-Za-z0-9_-]*(I\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 bIntN(Ljava/lang/Integer;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 vInt(\[I\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 vIntN(\[Ljava/lang/Integer;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 vUInt-[A-Za-z0-9_-]*(\[I\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 vArr(\[\[I\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 nothingN(Ljava/lang/Void;\[I)I: ok flags=\[x:nullable, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 fd(FD\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt"; check $? "round 3: a type parameter bounded by Int, UInt or Int? is erased to its bound and not compared (no unsigned flag on T : UInt, R3-N3); vararg Int is [I, vararg Int? boxed, vararg UInt a UIntArray (not compared), vararg IntArray [[I; Nothing? is Ljava/lang/Void; flagged; Float and Double are not compared"
  grep -q 'kn2 inP-[A-Za-z0-9_-]*(Ljava/lang/Integer;\[I)I: ok flags=\[b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 inPN-[A-Za-z0-9_-]*(Lreview3/IN;\[I)I: ok flags=\[x:nullable, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 extUN-[A-Za-z0-9_-]*(Lkotlin/UInt;\[I)I: ok flags=\[recv:nullable, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 extU-[A-Za-z0-9_-]*(I\[I)I: ok flags=\[recv:unsigned, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 extIN(Ljava/lang/Integer;\[I)I: ok flags=\[recv:nullable, b:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 gx()Ljava/lang/Integer;: ok flags=\[ret:nullable\]' "$tmp/facts.txt" && grep -q 'kn2 sx(Ljava/lang/Integer;)V: ok flags=\[<value>:nullable\]' "$tmp/facts.txt"; check $? "round 3: a value class over Int? is its underlying box (not compared, no flag) and boxed when nullable (flagged); receivers UInt (I, unsigned), UInt? and Int? (boxes, nullable); @JvmName accessors of an Int? property are matched and flagged"
  grep -q 'kn2 <init>(I\[ILkotlin/jvm/internal/DefaultConstructorMarker;)V: NO FACT (arity: desc 3 vs fact 2)' "$tmp/facts.txt" && grep -q 'kn2 <init>(Lreview3/PB;\[ILkotlin/jvm/internal/DefaultConstructorMarker;)V: NO FACT (arity: desc 3 vs fact 2)' "$tmp/facts.txt" && grep -q 'kn2 <init>(Lkotlin/UInt;\[ILkotlin/jvm/internal/DefaultConstructorMarker;)V: NO FACT (arity: desc 3 vs fact 2)' "$tmp/facts.txt" && grep -q 'kn2 <init>(Ljava/lang/Integer;I\[ILkotlin/jvm/internal/DefaultConstructorMarker;)V: NO FACT (arity: desc 4 vs fact 3)' "$tmp/facts.txt" && grep -q 'kn2 copy-[A-Za-z0-9_-]*(Ljava/lang/Integer;I\[I)Lreview3/D;: ok flags=\[i:nullable, u:unsigned, b:nullable\]' "$tmp/facts.txt"; check $? "round 3, R3-N1: a constructor with a value-class or unsigned parameter (boxed or not; a data class too) names the marker in its signature and is refused by the arity, so its b: IntArray? loses its flag while the data class's copy keeps every flag (coverage; not in N8)"
  grep -q 'fact prop KC val const field -> KC:I \[NO SUCH MEMBER in this class file\]' "$tmp/facts.txt" && [ "$(grep -c 'NO FACT (types' "$tmp/facts.txt")" -eq 0 ] && [ "$(grep -c 'NO FACT (a type-alias' "$tmp/facts.txt")" -eq 0 ]; check $? "round 3: a companion's const val lives in the outer class (its fact names no member there, as cw); no member of the four probe packages is refused by the third guard, and no type-alias classifier was seen at a value"
  java -XX:ActiveProcessorCount=1 -cp "$tmp/cls:$META:$STDLIB:$ASM" Facts "$F" > "$tmp/facts-forged.txt" 2>&1; check $? "Facts reads every forged class"
  pin facts-forged.txt
  grep -q 'method topNullable(\[I)I static : facts 2 TWO-OR-MORE' "$tmp/facts-forged.txt"; check $? "forged d2: two facts name topNullable([I)I and bang([I)I has none (KN2: a member two facts name gets none)"
  grep -q 'fact fun topNullable -> topNullable(\[I)I \[NO SUCH MEMBER in this class file\]' "$tmp/facts-forged.txt" && grep -q 'method topNullableX(\[I)I static : facts 0 (none)' "$tmp/facts-forged.txt"; check $? "renamed method: the fact names no member and the member has no fact"
  [ "$(grep -c 'readStrict: java.lang.IllegalArgumentException: Provided Metadata instance has version' "$tmp/facts-forged.txt")" -eq 5 ] && grep -q 'version 1.1.0 k=2' "$tmp/facts-forged.txt" && grep -q 'version 2.5.0 k=2' "$tmp/facts-forged.txt" && grep -q 'version 1.4.0 k=2' "$tmp/facts-forged.txt"; check $? "strict mode refuses 0.0.0, 1.0.0, 2.6.0, 3.0.0 and 9.9.9 and reads 1.1.0, 1.4.0 and 2.5.0: the range is 1.1 to the library's minor plus one, wider than what the pinned kotlinc writes (2.4.0)"
  grep -q 'readLenient: FileFacade version 2.6.0' "$tmp/facts-forged.txt"; check $? "lenient mode would read 2.6.0 (KN1's strict mode is the right choice; the text says what the reader does when it refuses)"
  grep -q 'Metadata visible=2 invisible=0' "$tmp/facts-forged.txt" && grep -q 'Metadata visible=0 invisible=1' "$tmp/facts-forged.txt"; check $? "two annotations are read as the first; an invisible one is not RuntimeVisibleAnnotations and gives no facts"
fi

# Text round 1 (docs/reviews/M6-T1a.md, "Text, round 1", F1): the inventory of docs/ownership.md 6.2 (rule 3 (c)) names every
# kotlinc part on record with a T? parameter, return or field, and every pin the text's rules move, with its recorded selector
# (expected/nullable-parts.txt; tools/inventory.py prints each part as named or MISSING).
# Text round 2 (F1): two more parts, review/M5-F3a's control table (expected/plant.tsv), a recorded result the repair's search
# never read (no `.tsv` in its suffix list): useMaybeTested(I)I and useMaybe([IZ)I, maybe-null uses that section 4's refinements admit.
python3 "$here/tools/inventory.py" "$root" > "$tmp/inventory.txt" 2>&1; r=$?; cat "$tmp/inventory.txt" | grep -v '^named' | sed 's/^/     /'
check $r "docs/ownership.md 6.2 names every part of expected/nullable-parts.txt with its selector (the test writer's OwnNullFieldSetter.set and OwnNullReturn's two returns, whose headers the rules move; review/M4's KRHold#<init>()V, whose pinned NULLABLE_FIELD the rules remove, and its T? parts; M4-T3a's Wrap, M3-T1a's and M3-T1c's T? parameters, M3-T4b's sizeOrNeg, M3-T6's deep; M5-T2a's raw U+0085 pin; text round 2: review/M5-F3a's useMaybeTested and useMaybe, pinned REJECT NULL_ELEMENTS in a .tsv the repair's search never read)"

echo "M6-T1a review: $oks ok, $fails failed, $skips skipped"
[ "$fails" -eq 0 ]
