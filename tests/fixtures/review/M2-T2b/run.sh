#!/usr/bin/env bash
# Reviewer fixtures for M2-T2b (nop in the block form: docs/ir-spec.md L21, L14 to L19, section 7, 13.1). Usage:
#   tests/fixtures/review/M2-T2b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3, so this script is the evidence runner. The gate runs
# the random graphs on fewer inputs (M2-R1: a set has 60 CPU-seconds in the gate): 150 and 40 graphs (600 and 150 with
# --deep), 60 inputs a method against the JVM (-Dinputs=60; 300 otherwise), 100,000 interpreter steps before an input counts
# as diverging (-Dsteps; 500,000 otherwise), and the tools on a C1-only JVM with the serial collector.
# It builds frontend/structure, frontend/lift, frontend/ir and frontend/fixture with Gradle (./gradlew: the gate orders a set
# that names gradlew after its own Gradle build), asks Gradle for the runtime class path of frontend/fixture (the pinned
# kotlinc and its dependencies, tools/runtime-classpath.gradle), puts them and the pinned ASM and Jackson jars on a class path
# with the M2-T1a review's tools (Relift2 with L21 added, Shapes, Spec2, Judge), the M2-T1d review's (Gen, Blocks), the
# M2-T1e review's (Linked) and the M2-T2a review's driver (Structure), and runs tools/Nop.java and those drivers, which reach
# the trusted code only through Lifter.liftBlocks, Lifter.liftDocument, Structurer.structure and IrWriter.text:
#   1. the fixtures here: NopCuts.asm, NopIrreducible.asm, NopDead.asm and NopCycles.asm through Structure asm (the document must equal
#      expected/<Name>.ir.json byte for byte, equal Relift2's bytes, be valid and canonical under Spec2, hold every statement of
#      every block once and in order (13.8), and agree with the JVM under Spec2's interpreter on edge and random inputs);
#      NopCallee.asm through Linked doc (liftDocument with the closure: the second reading with 7.1 and L19's linking, the
#      run set, the JVM, linking); Nops.kt compiled by the pinned kotlinc in the process and judged by Linked doc on the
#      primary's functions, then the strip check;
#   2. the strip check (L21's claim, C1-S2-f4 round 4) on each .asm: the nops taken out as the text defines it (tools/Nop.java
#      `stripped`: the last frame of those that fall on one instruction kept, nothing recomputed); every class in the domain (the
#      pinned JVM loads and links it with its nops and without them, asked in L12's form by tools/Klass.java, and, round 4, a class
#      that L38.2's class clauses admit links alone, in L38.4's form, the same both ways; a class outside it would not be
#      compared, and the set builds none); each method is read inside or outside the class (i) to (iv) from the
#      class file with its nops by tools/Klass.java (never from the product) and must be what its file declares (`// claim:`
#      lines; a file with none declares every method inside); inside, the document of the class equals the document of the same
#      class with its nops taken out but for the six cases of the text, each excused only as it is stated (case 1 `at`, and the
#      line of IRREDUCIBLE_CFG at a nop; case 2 a flush's line and its temporaries', between the lines of a nop that ends its
#      block and of the block's last other instruction; case 3 `assign(t, call)` for `call`, and the temporaries after t one
#      lower; case 4 the dead nop of step 2; case 5 the ldc of L29 or L35; case 6 the cycle class, read by tools/Cycles.java:
#      refused IRREDUCIBLE_CFG with the nops, one entry without; other methods: an UNKNOWN_EXTERNAL naming another method whose
#      verdict another method's nops change); outside, no equality: NopOutside.asm
#      declares each method outside and both of its forms are judged whole against expected/NopOutside.ir.json and
#      expected/NopOutside.bare.ir.json (derived by hand), as NopCycles.asm's form without nops is against
#      expected/NopCycles.bare.ir.json (bytes, Relift2 where it reads, Spec2, 13.8, the JVM);
#   3. tools/Nop.java built: ASM-built methods with line numbers (a block's offset and line, the flush's line, IRREDUCIBLE_CFG
#      at a nop with its line, a call before a nop and a pop, a nop with a line of its own, a nop that carries the entry);
#   4. random control-flow graphs with nops sprinkled in (leaders, operands, selectors, before gotos and returns, nop-only
#      blocks that fall through, nop;goto blocks): Relift2's bytes or the same refusal, valid, 13.8, the JVM, unchanged without nops;
#   5. planted errors: copies of expected documents with an offset, a detail, a local and a line changed must be refused;
#   6. L21's case excuses nothing else (C1-S2-f4): scratch copies of the product's Graph.java (threading that passes a block of
#      nops alone first, so the case is lifted with its nops; threading that keeps such a block, a change off the case) and the
#      set's own reading widened (every cycle with two entries, or the text's "between" read strictly) must each fail; and the
#      set's reading of the class (i) to (iv) widened to every method (KLASS_PLANT=widen: NopOutside's methods) and narrowed
#      to none (KLASS_PLANT=narrow: NopCycles' methods and the random graphs) must each fail (round 2), and so must the set's
#      reading with round 2's (iii) (KLASS_PLANT=round2: NopOutside's three round-3 methods read inside) (round 3), and so must
#      the set's reading of round 3's class (KLASS_PLANT=round3: NopOutside's two round-4 methods, lvtLocalNamedTemp and
#      selfCallOnce, read inside) (round 4).
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M2-T2b review: FAIL $t is not on PATH" >&2; exit 1; }
done
if [ "$deep" = 1 ]; then jvm=(java -Xss256m); ngraphs=600; ngraphs40=150
else jvm=(java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -Dinputs=60 -Dsteps=100000 -Xss256m); ngraphs=150; ngraphs40=40; fi
for s in M2-T1a M2-T1d M2-T1e M2-T2a; do
  [ -d "$here/../$s/tools" ] || { echo "M2-T2b review: FAIL no $here/../$s/tools" >&2; exit 1; }
done

echo "== building frontend/structure, frontend/lift, frontend/ir, frontend/kotlin, frontend/fixture, frontend/verify and frontend/value"
( cd "$root" && ./gradlew -q :frontend:structure:jar :frontend:lift:jar :frontend:ir:jar :frontend:kotlin:jar :frontend:fixture:jar :frontend:verify:jar :frontend:value:jar ) || { echo "M2-T2b review: FAIL gradle build failed" >&2; exit 1; }
fixturecp="$(cd "$root" && ./gradlew -q -I "$here/tools/runtime-classpath.gradle" :frontend:fixture:reviewRuntimeClasspath 2>/dev/null | tail -1)"
[ -n "$fixturecp" ] || { echo "M2-T2b review: FAIL gradle did not print the runtime class path of frontend/fixture" >&2; exit 1; }

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; jackson="$(version jackson)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() { for c in $caches; do f="$(find "$c/$1" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done; }
cp="$root/frontend/structure/build/libs/structure-0.1.0.jar:$root/frontend/lift/build/libs/lift-0.1.0.jar:$root/frontend/ir/build/libs/ir-0.1.0.jar:$root/frontend/fixture/build/libs/fixture-0.1.0.jar"
# M6-T1c: the lifter reads each analysed kotlinc class's metadata through frontend/kotlin and the pinned kotlin-metadata-jvm (docs/ir-spec.md 6a, KN1)
cp="$cp:$root/frontend/kotlin/build/libs/kotlin-0.1.0.jar"
j="$(jar org.jetbrains.kotlin kotlin-metadata-jvm "$(version kotlin-metadata)")"; [ -n "$j" ] || { echo "M2-T2b review: FAIL kotlin-metadata-jvm not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar org.ow2.asm "$m" "$asm")"; [ -n "$j" ] || { echo "M2-T2b review: FAIL $m-$asm.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
done
j="$(jar com.fasterxml.jackson.core jackson-core "$jackson")"; [ -n "$j" ] || { echo "M2-T2b review: FAIL jackson-core-$jackson.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j:$fixturecp"

javac -proc:none -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$cp" -d "$tmp/tools" "$here"/../M2-T1a/tools/*.java "$here"/../M2-T1d/tools/*.java "$here"/../M2-T1e/tools/*.java "$here/../M2-T2a/tools/Structure.java" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M2-T2b review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
structure() { "${jvm[@]}" -cp "$cp:$tmp/tools" Structure "$@"; }
linked() { "${jvm[@]}" -cp "$cp:$tmp/tools" Linked "$@"; }
nop() { "${jvm[@]}" -cp "$cp:$tmp/tools" Nop "$@"; }
report() {   # <name> <log>: FAIL lines and the summary
  if grep -q '^FAIL' "$2" || ! grep -q ' 0 failed' "$2"; then grep -v '^ok   ' "$2" | head -40; fail "$1"; else echo "ok   $1 ($(grep -c '^ok   ' "$2") checks$(grep -q '^note' "$2" && echo ", $(grep -c '^note' "$2") note(s)"))"; grep '^note' "$2"; fi
}

echo "== 1. the fixtures here: trusted = expected/ = the second reading, valid, 13.8, the JVM"
for n in NopCuts NopIrreducible NopDead NopCycles; do
  structure asm "$here/$n.asm" "$tmp/fx-$n" "$here/expected/$n.ir.json" > "$tmp/fx-$n.txt" 2>&1 &
done
linked doc asm "$here/NopCallee.asm" "$tmp/fx-NopCallee" "$here/expected/NopCallee.ir.json" > "$tmp/fx-NopCallee.txt" 2>&1 &
nop kt "$here/Nops.kt" "$tmp/fx-Nops" "$here/expected/Nops.ir.json" > "$tmp/fx-Nops.txt" 2>&1 &
nop strip asm "$here/NopOutside.asm" "$tmp/fx-NopOutside" "$here/expected/NopOutside.bare.ir.json" "$here/expected/NopOutside.ir.json" > "$tmp/fx-NopOutside.txt" 2>&1 &
nop strip asm "$here/NopDomain.asm" "$tmp/fx-NopDomain" > "$tmp/fx-NopDomain.txt" 2>&1 &
wait
for n in NopCuts NopIrreducible NopDead NopCycles NopCallee; do report "$n.asm" "$tmp/fx-$n.txt"; done
report "Nops.kt (kotlinc in the process, with the strip check)" "$tmp/fx-Nops.txt"
report "NopOutside.asm (outside the class (i) to (iv): both forms judged whole, each method read outside; C1-S2-f4 rounds 2 to 4)" "$tmp/fx-NopOutside.txt"
report "NopDomain.asm (outside the domain by the round-5 condition alone, as declared; C1-S2-f4 round 5)" "$tmp/fx-NopDomain.txt"

echo "== 2. the strip check: the same document without the nops (L21)"
for n in NopCuts NopIrreducible NopDead NopCallee; do
  nop strip asm "$here/$n.asm" "$tmp/strip-$n" > "$tmp/strip-$n.txt" 2>&1 &
done
nop strip asm "$here/NopCycles.asm" "$tmp/strip-NopCycles" "$here/expected/NopCycles.bare.ir.json" > "$tmp/strip-NopCycles.txt" 2>&1 &
wait
for n in NopCuts NopIrreducible NopDead NopCallee; do report "$n.asm without its nops" "$tmp/strip-$n.txt"; done
report "NopCycles.asm without its nops (L21's case, C1-S2-f4)" "$tmp/strip-NopCycles.txt"

echo "== 3. built with line numbers, and 4. random graphs with nops"
nop built "$tmp/built" > "$tmp/built.txt" 2>&1 &
nop graphs "$ngraphs" 21 "$tmp/graphs" > "$tmp/graphs.txt" 2>&1 &
nop graphs "$ngraphs40" 22 "$tmp/graphs40" 40 > "$tmp/graphs40.txt" 2>&1 &
wait
report "built: offsets, lines, the flush, IRREDUCIBLE_CFG at a nop, a call before a nop and a pop" "$tmp/built.txt"
report "$(grep '^graphs:' "$tmp/graphs.txt")" "$tmp/graphs.txt"
report "$(grep '^graphs:' "$tmp/graphs40.txt") (up to 40 blocks)" "$tmp/graphs40.txt"

echo "== 5. planted errors in copies of the expected documents"
plant() {   # <name> <kind> <sed script> <what>: the changed copy must not be accepted
  src="$here/expected/$1.ir.json"; dst="$tmp/planted-$1-$RANDOM.ir.json"
  sed "$3" "$src" > "$dst"
  cmp -s "$src" "$dst" && { fail "could not plant $4 in $1: the pattern is gone"; return; }
  case "$2" in
    asm) structure asm "$here/$1.asm" "$tmp/plant-$1" "$dst" > "$tmp/plant.txt" 2>&1 ;;
    linked) linked doc asm "$here/$1.asm" "$tmp/plant-$1" "$dst" > "$tmp/plant.txt" 2>&1 ;;
    kt) nop kt "$here/$1.kt" "$tmp/plant-$1" "$dst" > "$tmp/plant.txt" 2>&1 ;;
  esac
  if grep -q '^FAIL' "$tmp/plant.txt"; then echo "ok   $1 with $4 is refused"; else fail "$1 with $4 is accepted"; fi
}
plant NopIrreducible asm '0,/"at":4}/s/"at":4}/"at":5}/' "IRREDUCIBLE_CFG at the iinc after the nop"
plant NopDead asm '0,/"detail":"nop","at":2/s/"detail":"nop","at":2/"detail":"iconst_1","at":2/' "the dead nop reported as the iconst_1 after it"
plant NopCuts asm '0,/{"name":"t1","type":"I"}/s/{"name":"t1","type":"I"}/{"name":"t9","type":"I"}/' "the temporary of a call before a nop and a pop renamed in the locals"
plant NopCallee linked '0,/"code":"UNKNOWN_EXTERNAL","detail":"review.NopCallee#deadNopCallee(I)I"/s/"code":"UNKNOWN_EXTERNAL","detail":"review.NopCallee#deadNopCallee(I)I"/"code":"UNSUPPORTED_INSN","detail":"nop"/' "the caller of the dead-nop callee refused for the nop"
w=$(( $(grep -n 'fun whileTrueFirst' "$here/Nops.kt" | cut -d: -f1) + 2 ))   # the line of `while (true) {`, kotlinc's nop
plant Nops kt "0,/\"line\":$((w + 1))/s/\"line\":$((w + 1))/\"line\":$w/" "the if of whileTrueFirst moved to the line of the nop ($w)"

echo "== 6. L21's case excuses nothing else (C1-S2-f4)"
graph="$root/frontend/structure/src/main/java/achates/structure/Graph.java"
plantgraph() {   # <name> <line> <replacement>: a scratch copy of the product's Graph.java with that one line changed, ahead of the jar
  [ "$(grep -cxF -- "$2" "$graph")" = 1 ] || { fail "could not plant $1 in Graph.java: the line is gone"; return 1; }
  local src; src="$(cat "$graph")"
  mkdir -p "$tmp/plant-$1/classes"
  printf '%s\n' "${src/"$2"/"$3"}" > "$tmp/plant-$1/Graph.java"
  cmp -s "$graph" "$tmp/plant-$1/Graph.java" && { fail "could not plant $1 in Graph.java: nothing changed"; return 1; }
  javac -proc:none -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$cp" -d "$tmp/plant-$1/classes" "$tmp/plant-$1/Graph.java" > "$tmp/plant-$1/javac.txt" 2>&1 \
    || { fail "the plant $1 does not compile"; cat "$tmp/plant-$1/javac.txt"; return 1; }
}
caught() {   # <what> <log> <pattern>: the planted run must fail with a FAIL line that matches
  if grep -q "^FAIL.*$3" "$2"; then echo "ok   $1 fails ($(grep -c '^FAIL' "$2") FAIL line(s))"; else fail "$1 is not caught"; grep '^FAIL' "$2" | head -5; fi
}
pass=0; keep=0
plantgraph pass "        return thr;" "        for (int b = 0; b < n; b++) { int y = b; while (y + 1 < n && trivial(blocks, y) && ((BlockForm.Goto) blocks.get(y).terminator()).target() == y + 1) y++; if (y != b) thr[b] = thr[y]; }   // plant
        return thr;" && pass=1
plantgraph keep "        return blocks.get(b).statements().isEmpty() && blocks.get(b).terminator() instanceof BlockForm.Goto;" \
  "        return blocks.get(b).statements().isEmpty() && blocks.get(b).terminator() instanceof BlockForm.Goto g && g.target() != b + 1;   // plant" && keep=1
[ "$pass" = 1 ] && "${jvm[@]}" -cp "$tmp/plant-pass/classes:$cp:$tmp/tools" Nop strip asm "$here/NopCycles.asm" "$tmp/p-pass" > "$tmp/p-pass.txt" 2>&1 &
[ "$keep" = 1 ] && "${jvm[@]}" -cp "$tmp/plant-keep/classes:$cp:$tmp/tools" Nop strip asm "$here/NopCuts.asm" "$tmp/p-keep" > "$tmp/p-keep.txt" 2>&1 &
env CYCLES_PLANT=widen "${jvm[@]}" -cp "$cp:$tmp/tools" Nop strip asm "$here/NopCycles.asm" "$tmp/p-widen" > "$tmp/p-widen.txt" 2>&1 &
env CYCLES_PLANT=between "${jvm[@]}" -cp "$cp:$tmp/tools" Nop strip asm "$here/NopCycles.asm" "$tmp/p-between" > "$tmp/p-between.txt" 2>&1 &
env KLASS_PLANT=widen "${jvm[@]}" -cp "$cp:$tmp/tools" Nop strip asm "$here/NopOutside.asm" "$tmp/p-kwiden" > "$tmp/p-kwiden.txt" 2>&1 &
env KLASS_PLANT=narrow "${jvm[@]}" -cp "$cp:$tmp/tools" Nop strip asm "$here/NopCycles.asm" "$tmp/p-knarrow" > "$tmp/p-knarrow.txt" 2>&1 &
env KLASS_PLANT=narrow "${jvm[@]}" -cp "$cp:$tmp/tools" Nop graphs 8 21 "$tmp/p-knarrowg" > "$tmp/p-knarrowg.txt" 2>&1 &
env KLASS_PLANT=round2 "${jvm[@]}" -cp "$cp:$tmp/tools" Nop strip asm "$here/NopOutside.asm" "$tmp/p-kround2" > "$tmp/p-kround2.txt" 2>&1 &
env KLASS_PLANT=round3 "${jvm[@]}" -cp "$cp:$tmp/tools" Nop strip asm "$here/NopOutside.asm" "$tmp/p-kround3" > "$tmp/p-kround3.txt" 2>&1 &
env KLASS_PLANT=round4 "${jvm[@]}" -cp "$cp:$tmp/tools" Nop strip asm "$here/NopDomain.asm" "$tmp/p-kround4" > "$tmp/p-kround4.txt" 2>&1 &
wait
[ "$pass" = 1 ] && caught "the product's threading passing a block of nops alone first (L21's case lifted with its nops)" "$tmp/p-pass.txt" "is in L21's case .*not refused IRREDUCIBLE_CFG"
[ "$keep" = 1 ] && caught "the product's threading keeping a block of nops alone (off the case: NopCuts#nopBlock0BeforeHeader)" "$tmp/p-keep.txt" "nopBlock0BeforeHeader(I)I is inside the class (i) to (iv), and it differs without its nops"
caught "the set's reading widened to every cycle of trivial blocks with two entries" "$tmp/p-widen.txt" "nopsAndAnInstruction(II)I is declared both, and Cycles reads it member"
caught "the set's reading with \"between\" taken strictly (the C1-S2-f4 review's F3)" "$tmp/p-between.txt" "gotoBeforeNopEntry(II)I is declared both, and Cycles reads it member"
caught "the set's reading of the class (i) to (iv) widened to every method (round 2: NopOutside's methods)" "$tmp/p-kwiden.txt" "is declared outside, and Klass reads it inside"
caught "the set's reading of the class (i) to (iv) narrowed to none (round 2: NopCycles' methods)" "$tmp/p-knarrow.txt" "is declared inside, and Klass reads it outside"
caught "the set's reading of the class (i) to (iv) narrowed to none (round 2: the random graphs)" "$tmp/p-knarrowg.txt" "every graph is inside the class (i) to (iv), and Klass reads it outside"
caught "the set's reading with round 2's (iii) (round 3: a reference away from the nops at a block's edge)" "$tmp/p-kround2.txt" "refAwayFromNops(I)I is declared outside, and Klass reads it inside"
caught "the set's reading with round 2's (iii) (round 3: a float at a nop that starts a block)" "$tmp/p-kround2.txt" "floatAtNopBlock(II)I is declared outside, and Klass reads it inside"
caught "the set's reading with round 2's (iii) (round 3: a float where no nop is)" "$tmp/p-kround2.txt" "g()F is declared outside, and Klass reads it inside"
caught "the set's reading of round 3's class (round 4: a LocalVariableTable name t1, (ii))" "$tmp/p-kround3.txt" "lvtLocalNamedTemp(I)I is declared outside, and Klass reads it inside"
caught "the set's reading of round 3's class (round 4: a call that reaches the method itself, (iv))" "$tmp/p-kround3.txt" "selfCallOnce(I)I is declared outside, and Klass reads it inside"
caught "the set's reading of round 4's domain (round 5: a dropped frame at a nop that names a class, which only the condition leaves out)" "$tmp/p-kround4.txt" "NopDomain.asm: strip: the file is declared outside the domain, and Klass reads it in it"

echo "== the domain and the class (i) to (iv) (C1-S2-f4 round 5): what the strip checks read"
ins=0; outs=0
for f in "$tmp"/fx-Nops.txt "$tmp"/fx-NopOutside.txt "$tmp"/strip-*.txt "$tmp"/built.txt; do
  while read -r a b; do ins=$((ins + a)); outs=$((outs + b)); done < <(sed -n 's/.*strip: \([0-9]*\) method(s) inside the class.*; \([0-9]*\) outside it.*/\1 \2/p' "$f")
done
gi=0; for f in "$tmp"/graphs.txt "$tmp"/graphs40.txt; do v="$(sed -n 's/^graphs: [0-9]* graphs, [0-9]* with nops, \([0-9]*\) inside the class.*/\1/p' "$f")"; gi=$((gi + ${v:-0})); done
dom=0; ddom=0
for f in "$tmp"/fx-Nops.txt "$tmp"/fx-NopOutside.txt "$tmp"/fx-NopDomain.txt "$tmp"/strip-*.txt; do
  dom=$((dom + $(grep -c 'strip: the classes are outside the domain (L21' "$f"))); ddom=$((ddom + $(grep -c 'strip: the classes are outside the domain, as the file declares' "$f")))
done
echo "class: $ins fixture method(s) inside, $outs outside; $gi random graph(s) inside, 0 outside; $ddom file(s) declared outside the domain, $dom undeclared"
[ "$dom" = 0 ] || fail "a fixture's classes are outside the domain without declaring it (the set builds none)"
[ "$ddom" = 1 ] || fail "one file (NopDomain.asm) declares itself outside the domain, and $ddom were read so"
# the verifier condition's counts over everything the set read (frames at nops and their entries, nops in ranges, methods below 50)
python3 - "$tmp"/fx-Nops.txt "$tmp"/fx-NopOutside.txt "$tmp"/fx-NopDomain.txt "$tmp"/strip-*.txt "$tmp"/built.txt "$tmp"/graphs.txt "$tmp"/graphs40.txt <<'PY'
import re, sys, collections
c = collections.Counter()
for f in sys.argv[1:]:
    for line in open(f, errors="replace"):
        if line.startswith("domain counts: "):
            for k, v in re.findall(r"([^{},=]+)=(\d+)", line[len("domain counts: "):]): c[k.strip()] += int(v)
print("domain counts: " + ", ".join(f"{k} {v}" for k, v in sorted(c.items())))
PY

echo "M2-T2b review: $fails failed"
if [ "$fails" = 0 ]; then echo "M2-T2b review fixtures: all ok"; else echo "M2-T2b review fixtures: FAILED" >&2; exit 1; fi
