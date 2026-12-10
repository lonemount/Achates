#!/usr/bin/env bash
# Reviewer fixtures for M4-T3a (docs/ownership.md: the rules of checker v2 for objects and calls, a text with no code). Usage:
#   tests/fixtures/review/M4-T3a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. No checker of M4 exists yet (M4-T1d, M4-T2b), so the judge is the author's own literal reading of
# the text: the scratch prototype of docs/notes/ownership-m4 (own.py the checker, model.py the value model of section 2,
# heap.py the JVM's heap), driven by tools/judge.py over the IR of this reviewer's fixtures (tools/review_cases.py, one
# document per fixture file, written with the author's builder). The fixtures themselves wait for the M4 pipeline
# (STATUS.md, "Waiting fixtures") and are then judged by the product like any fixture.
#
#   1. the pins: for each fixture the prototype's verdict, reasons (codes and details, no lines), reads, writes, the kind of
#      the result, callees and assumes must be expected/<Stem>.own.txt byte for byte; the header of each fixture file must
#      agree with its pin (verdict and reason codes, docs/fixture-format.md 3.2); and every method the prototype ACCEPTS
#      must agree with the JVM's heap in the value model on inputs that satisfy A (12 per method, 60 under --deep; one
#      input in two shares an object of a value class between a field of one argument and another argument, which A allows).
#      The pins carry the reviewer's reading of the text (docs/reviews/M4-T3a.md): where the text accepts a method whose
#      model differs from the JVM, the pin says what the text should say, and the line fails against the prototype. M6-T1e
#      reviewer step: the prototype reads M6-T1a's text too (KN4, installed by review/M4-T2b's tools/own6.py: copy groups, the
#      two null refinements, event 3, the write rule), so Paths#may is accepted, pinned and run against the JVM; the document
#      NullUses of tools/review_cases.py (no fixture file, so no golden) keeps a maybe-null local where KN4 still refuses it, for
#      the planted fault nomaybenull of check 4, which Paths#may saw before.
#   2. the fact: tools/Fact.java assembles with ASM the two constructors of ValueCtorOther.asm (a final field of another
#      instance written in a constructor of its class; a final field written twice around a leak of `this`) and runs
#      them on the pinned JDK: it must print `g = 7` and `h = 2`, which the text's model does not give.
#   3. the sources: every .java here compiles under javac and, when the CLI's install has it, ECJ; the .asm assembles with
#      the product's assembler and the .kt compiles with the pinned kotlinc under --deep (both from the CLI's install);
#      3b. tools/Facts2.java loads the assembled classes of round 2 (ValueFinalWrites.asm, CtorChainBefore.asm) under
#      -Xverify:all and runs their static methods: the listings verify, and the JVM's values are the ones the pins rest on
#      (`chainLeak = 5`, `freshShared = 4`, `otherSeg = 7`, `boxBefore = 9`, `ptBefore = 18`, ...).
#   4. planted faults: with each of the prototype's planted faults (OWN_MUT=<fault>) some pinned line or JVM comparison
#      of a fixture that passes in check 1 must fail, so that the set is not vacuous: eight faults in the gate, all 22
#      under --deep (`noleft` and `nobase`, rules 5 and 4 of round 2, in both).
# Needs python3, java and javac (the pinned JDK 21) and the pinned ASM jar (a Gradle dependency cache, or the CLI's
# install); ECJ, the assembler and kotlinc are taken from frontend/cli/build/install/achates/lib when it exists. The JVMs run
# one at a time with -XX:ActiveProcessorCount=1 (decision "M2-plan2" item 5); the set is about 20 CPU s.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
export PYTHONDONTWRITEBYTECODE=1 ACHATES_ROOT="$root"

for t in python3 java javac; do
  command -v "$t" > /dev/null || { echo "M4-T3a review: FAIL $t is not on PATH" >&2; exit 1; }
done
[ -d "$root/docs/notes/ownership-m4" ] || { echo "M4-T3a review: FAIL no $root/docs/notes/ownership-m4 (the prototype of docs/notes/ownership-m4.md)" >&2; exit 1; }
one=-XX:ActiveProcessorCount=1
jvm=(java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData "$one")
jc=(javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC "-J$one" -nowarn)
lib="$root/frontend/cli/build/install/achates/lib"
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
asmjar=""
for c in $caches; do f="$(find "$c/org.ow2.asm/asm" -name "asm-$asm.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { asmjar="$f"; break; }; done
[ -n "$asmjar" ] || { f="$lib/asm-$asm.jar"; [ -f "$f" ] && asmjar="$f"; }
[ -n "$asmjar" ] || { echo "M4-T3a review: FAIL asm-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
inputs=12; faults=(noleak nofieldnull nocallwrite nocallkill noaliasargs noaliasstore noleft nobase)
if [ "$deep" = 1 ]; then inputs=60; faults=(noaliasstore noaliasreturn norewrite nomovewrite nojoin nomaybenull nokillmove noindexok coverexact nokillassign noctorexit noctorread noleak noaliasargs nowrittenclause nocallkill nocallwrite nofieldnull daunion nosccfix noleft nobase); fi

echo "== 1. the pins, the headers and the JVM against the value model (the prototype of docs/notes/ownership-m4)"
if python3 "$here/tools/judge.py" --inputs "$inputs" "$here" > "$tmp/judge.txt" 2>&1; then sed 's/^/   /' "$tmp/judge.txt"
else sed 's/^/   /' "$tmp/judge.txt"; fail "the judge (see above)"; fi

echo "== 2. the fact: the pinned JVM runs the constructors of ValueCtorOther.asm (tools/Fact.java, ASM)"
mkdir -p "$tmp/fact" && (cd "$tmp/fact" && "${jc[@]}" -cp "$asmjar" -d . "$here/tools/Fact.java" && "${jvm[@]}" -Xverify:all -cp "$asmjar:." Fact) > "$tmp/fact.txt" 2>&1
sed 's/^/   /' "$tmp/fact.txt"
grep -q '^g = 7 ' "$tmp/fact.txt" && grep -q '^h = 2 ' "$tmp/fact.txt" || fail "the JVM does not give g = 7 and h = 2 (a final field of another instance written in a constructor; a final field written twice)"

echo "== 3. the sources compile: javac, ECJ, the assembler, kotlinc (--deep)"
for f in "$here"/*.java; do
  n="$(basename "$f" .java)"; mkdir -p "$tmp/javac/$n"
  if "${jc[@]}" -d "$tmp/javac/$n" "$f" > "$tmp/javac-$n.txt" 2>&1; then echo "   javac: $n.java"; else fail "javac: $n.java:"; cat "$tmp/javac-$n.txt"; fi
done
ecj="$(ls "$lib"/ecj-*.jar 2>/dev/null | head -1)"
if [ -n "$ecj" ]; then
  for f in "$here"/*.java; do
    n="$(basename "$f" .java)"; mkdir -p "$tmp/ecj/$n"
    if "${jvm[@]}" -jar "$ecj" -21 -nowarn -proceedOnError -d "$tmp/ecj/$n" "$f" > "$tmp/ecj-$n.txt" 2>&1 && ! grep -q ERROR "$tmp/ecj-$n.txt"; then echo "   ecj: $n.java"; else fail "ecj: $n.java:"; cat "$tmp/ecj-$n.txt"; fi
  done
else echo "   ecj: skipped (no ecj jar in $lib)"; fi
fixture="$(ls "$lib"/fixture-*.jar 2>/dev/null | head -1)"
if [ -n "$fixture" ]; then
  cp="$fixture"; for j in asm asm-tree asm-analysis asm-util ir; do cp="$cp:$(ls "$lib"/$j-*.jar | head -1)"; done
  mkdir -p "$tmp/asmtool" && cat > "$tmp/asmtool/Asm.java" <<'JAVA'
public class Asm { public static void main(String[] a) throws Exception {
  var out = java.nio.file.Path.of(a[1]); java.nio.file.Files.createDirectories(out);
  var problems = achates.fixture.Assembler.assemble(java.nio.file.Path.of(a[0]), out);
  for (var p : problems) System.out.println(p); System.exit(problems.isEmpty() ? 0 : 1); } }
JAVA
  if "${jc[@]}" -cp "$cp" -d "$tmp/asmtool" "$tmp/asmtool/Asm.java" > "$tmp/asm-tool.txt" 2>&1; then
    for f in "$here"/*.asm; do
      n="$(basename "$f" .asm)"
      if "${jvm[@]}" -cp "$cp:$tmp/asmtool" Asm "$f" "$tmp/asm/$n" > "$tmp/asm-$n.txt" 2>&1; then echo "   assembler: $n.asm ($(find "$tmp/asm/$n" -name "*.class" | wc -l) classes)"; else fail "assembler: $n.asm:"; cat "$tmp/asm-$n.txt"; fi
    done
    echo "== 3b. the facts of round 2: the assembled ValueFinalWrites.asm and CtorChainBefore.asm verify and run (tools/Facts2.java)"
    mkdir -p "$tmp/facts2" && (cd "$tmp/facts2" && "${jc[@]}" -d . "$here/tools/Facts2.java" && "${jvm[@]}" -Xverify:all -cp . Facts2 "$tmp/asm/ValueFinalWrites" "$tmp/asm/CtorChainBefore") > "$tmp/facts2.txt" 2>&1
    sed 's/^/   /' "$tmp/facts2.txt"
    for want in "chainLeak = 5" "freshShared = 4" "loopWrite = 1" "chainOk = 3" "otherSeg = 7" "boxBefore = 9" "ptBefore = 18"; do
      grep -qx "$want" "$tmp/facts2.txt" || fail "the JVM does not give '$want' on the assembled listings of round 2 (see above)"
    done
  else fail "the assembler driver does not compile against $fixture:"; cat "$tmp/asm-tool.txt"; fi
else echo "   assembler: skipped (no fixture jar in $lib)"; fi
kc="$(ls "$lib"/kotlin-compiler-embeddable-*.jar 2>/dev/null | head -1)"
if [ "$deep" = 1 ] && [ -n "$kc" ]; then
  kcp="$kc"; for j in kotlin-stdlib kotlin-reflect kotlin-script-runtime kotlin-daemon-embeddable kotlinx-coroutines-core-jvm annotations kotlin-build-tools-api asm; do x="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$x" ] && kcp="$kcp:$x"; done
  for f in "$here"/*.kt; do
    n="$(basename "$f" .kt)"
    if "${jvm[@]}" -cp "$kcp" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -cp "$(ls "$lib"/kotlin-stdlib-*.jar | head -1)" -d "$tmp/kt/$n" "$f" > "$tmp/kt-$n.txt" 2>&1; then echo "   kotlinc: $n.kt"; else fail "kotlinc: $n.kt:"; cat "$tmp/kt-$n.txt"; fi
  done
elif [ "$deep" = 1 ]; then echo "   kotlinc: skipped (no kotlin-compiler-embeddable jar in $lib)"
else echo "   kotlinc: --deep"; fi

echo "== 4. planted faults: each must be seen by a fixture that passes in check 1"
passing=""
for f in "$here"/expected/*.own.txt; do
  n="$(basename "$f" .own.txt)"
  python3 "$here/tools/judge.py" --inputs 8 --quiet "$here" "$n" > /dev/null 2>&1 && passing="$passing $n"
done
echo "   fixtures that pass: $passing"
for m in "${faults[@]}"; do
  seen=""
  for n in $passing; do OWN_MUT="$m" python3 "$here/tools/judge.py" --inputs 8 --quiet "$here" "$n" > "$tmp/mut-$m-$n.txt" 2>&1 || seen="$seen $n"; done
  if [ -n "$seen" ]; then echo "   $m: seen by$seen"; else fail "the planted fault $m is seen by no fixture that passes"; fi
done

echo "M4-T3a review: $fails failed"
if [ "$fails" = 0 ]; then echo "M4-T3a review fixtures: all ok"; else echo "M4-T3a review fixtures: FAILED" >&2; exit 1; fi
