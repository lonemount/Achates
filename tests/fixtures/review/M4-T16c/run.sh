#!/usr/bin/env bash
# Reviewer fixtures for M4-T16c (docs/ownership.md: the leaf rule, a text with no code; docs/reviews/M4-T16c.md). Usage:
#   tests/fixtures/review/M4-T16c/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. No checker of leaf classes exists yet (M4-T16d), so the judge is the text read a second time
# (tools/leaf16.py: the leaf condition, the type classes, the set N of classes that an activation names, and the word,
# from docs/promise/assumptions.md sections 1 and 4 and docs/ownership.md sections 3 and 8) against the author's prototype
# (docs/notes/ownership-m4, which the text's examples are computed with), on this reviewer's IR cases and on random
# documents of the prototype's leaf profile; and the JVM, for the class shapes the rule reads. The fixtures waited for the
# leaf tasks (STATUS.md, "Waiting fixtures") until M4-T16e's activation and are now judged by the product like any fixture;
# their manifest goldens pin `closed_world`, which no header field can (review/M4-T2a's goldens4.py reads them).
#
#   1. tools/judge16.py: the cases of tools/cases16.py through the prototype, byte for byte against expected/cases.txt
#      (verdict, reads, writes, result kind, and the second reading's N, cha and leaf); each reviewer expectation (the
#      verdict and codes, `cw` or `!cw`); the second reading against the prototype on every method and record; the header
#      parts of the fixture files against the prototype's verdicts of their mirrors; the author's heap-against-model run
#      with objects of outside subclasses (an outside object met by a method without the word is a finding), and the forced
#      run: every place of a leaf class's type reachable from the arguments at entry, and the receiver of a leaf class's
#      constructor, holds an object of a class outside the analysed classes in turn, and the method must list the word.
#   2. the same second reading against the prototype on random documents of the leaf profile (500 in the gate, 4,000 under
#      --deep); the summary of the gate's run is expected/random.txt.
#   3. the sources compile: javac and ECJ, the assembler (the CLI's install); kotlinc under --deep.
#   4. the kinds of the class shapes (tools/shapes/Shapes.java, KShapes.kt under --deep) as tools/Kinds.java reads them from
#      the class files (the header's access_flags, as the lifter does): expected/kinds-<compiler>.txt byte for byte, so that
#      the leaf set of each compiler's output is pinned (an anonymous subclass has kind class, an enum with bodies is
#      abstract, a sealed class is kind class, a private nested class is a leaf class, ...).
#   5. tools/Facts16.java on the pinned JVM: a class of kind class with super java/lang/Record loads and is extended
#      (LeafRecordSuper.asm's shape), and an anonymous or local subclass's object goes where the leaf class is declared.
#   6. power: each of the prototype's seven planted leaf faults (OWN_MUT) makes check 1 fail; each reading that the text rules
#      out (tools/leaf16.py VARIANTS) makes it fail; and the two readings the text calls equivalent (no-own-class, no-new:
#      "the method's own class adds nothing to the parameters in the IR") do not. Under --deep the same on 100 random documents.
# Needs python3, java and javac (the pinned JDK 21) and the pinned ASM jar (a Gradle dependency cache, or the CLI's install);
# ECJ, the assembler and kotlinc are taken from frontend/cli/build/install/achates/lib when it exists. JVMs run one at a time
# with -XX:ActiveProcessorCount=1. About 40 CPU s in the gate.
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
pin="${PIN:-0}"      # PIN=1: the reviewer rewrites the pins (never in the gate)

for t in python3 java javac; do
  command -v "$t" > /dev/null || { echo "M4-T16c review: FAIL $t is not on PATH" >&2; exit 1; }
done
[ -d "$root/docs/notes/ownership-m4" ] || { echo "M4-T16c review: FAIL no $root/docs/notes/ownership-m4 (the prototype of docs/notes/ownership-leaf.md)" >&2; exit 1; }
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
[ -n "$asmjar" ] || { echo "M4-T16c review: FAIL asm-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
judge="$here/tools/judge16.py"
inputs=8; rnd=500
if [ "$deep" = 1 ]; then inputs=30; rnd=4000; fi

echo "== 1. the cases, the headers and the heap (tools/judge16.py over the prototype of docs/notes/ownership-m4)"
if python3 "$judge" --inputs "$inputs" $([ "$pin" = 1 ] && echo --update) "$here" > "$tmp/judge.txt" 2>&1; then grep -v '^review\.' "$tmp/judge.txt" | sed 's/^/   /'
else sed 's/^/   /' "$tmp/judge.txt"; fail "the judge (see above)"; fi

echo "== 2. the second reading against the prototype on $rnd random documents of the leaf profile"
if python3 "$judge" --random 1 "$rnd" $([ "$pin" = 1 ] && echo --update) "$here" > "$tmp/random.txt" 2>&1; then sed 's/^/   /' "$tmp/random.txt"
else sed 's/^/   /' "$tmp/random.txt"; fail "the random differential (see above)"; fi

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
  else fail "the assembler driver does not compile against $fixture:"; cat "$tmp/asm-tool.txt"; fi
else echo "   assembler: skipped (no fixture jar in $lib)"; fi
kc="$(ls "$lib"/kotlin-compiler-embeddable-*.jar 2>/dev/null | head -1)"
kcp=""
if [ -n "$kc" ]; then
  kcp="$kc"; for j in kotlin-stdlib kotlin-reflect kotlin-script-runtime kotlin-daemon-embeddable kotlinx-coroutines-core-jvm annotations kotlin-build-tools-api asm; do x="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$x" ] && kcp="$kcp:$x"; done
fi
kotlinc() { "${jvm[@]}" -cp "$kcp" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -cp "$(ls "$lib"/kotlin-stdlib-*.jar | head -1)" -d "$1" "$2"; }
if [ "$deep" = 1 ] && [ -n "$kc" ]; then
  for f in "$here"/*.kt; do
    n="$(basename "$f" .kt)"
    if kotlinc "$tmp/kt/$n" "$f" > "$tmp/kt-$n.txt" 2>&1; then echo "   kotlinc: $n.kt"; else fail "kotlinc: $n.kt:"; cat "$tmp/kt-$n.txt"; fi
  done
elif [ "$deep" = 1 ]; then echo "   kotlinc: skipped (no kotlin-compiler-embeddable jar in $lib)"
else echo "   kotlinc: --deep"; fi

echo "== 4. the kinds of the class shapes, as the lifter reads them (tools/Kinds.java, ASM)"
mkdir -p "$tmp/kinds" && "${jc[@]}" -cp "$asmjar" -d "$tmp/kinds" "$here/tools/Kinds.java" "$here/tools/Facts16.java" > "$tmp/kinds-tool.txt" 2>&1 || { fail "tools/Kinds.java or Facts16.java does not compile:"; cat "$tmp/kinds-tool.txt"; }
kinds() {   # <compiler> <classes dir>
  "${jvm[@]}" -cp "$asmjar:$tmp/kinds" Kinds "$2" > "$tmp/kinds-$1.txt" 2>&1 || { fail "Kinds on $1's class files:"; cat "$tmp/kinds-$1.txt"; return; }
  if [ "$pin" = 1 ]; then cp "$tmp/kinds-$1.txt" "$here/expected/kinds-$1.txt"; fi
  if cmp -s "$tmp/kinds-$1.txt" "$here/expected/kinds-$1.txt"; then echo "   $1: $(grep -c ' kind=' "$tmp/kinds-$1.txt") classes, $(sed -n 's/^leaf classes by[^:]*: //p' "$tmp/kinds-$1.txt")"
  else fail "the kinds of $1's class files differ from expected/kinds-$1.txt:"; diff "$here/expected/kinds-$1.txt" "$tmp/kinds-$1.txt" | sed 's/^/   /'; fi
}
mkdir -p "$tmp/shapes-javac" && "${jc[@]}" -d "$tmp/shapes-javac" "$here/tools/shapes/Shapes.java" > "$tmp/shapes-javac.txt" 2>&1 && kinds javac "$tmp/shapes-javac" || { fail "tools/shapes/Shapes.java does not compile with javac:"; cat "$tmp/shapes-javac.txt"; }
if [ -n "$ecj" ]; then
  mkdir -p "$tmp/shapes-ecj" && "${jvm[@]}" -jar "$ecj" -21 -nowarn -proceedOnError -d "$tmp/shapes-ecj" "$here/tools/shapes/Shapes.java" > "$tmp/shapes-ecj.txt" 2>&1 && ! grep -q ERROR "$tmp/shapes-ecj.txt" && kinds ecj "$tmp/shapes-ecj" || { fail "tools/shapes/Shapes.java does not compile with ECJ:"; cat "$tmp/shapes-ecj.txt"; }
else echo "   ecj: skipped"; fi
if [ "$deep" = 1 ] && [ -n "$kc" ]; then
  mkdir -p "$tmp/shapes-kt" && kotlinc "$tmp/shapes-kt" "$here/tools/shapes/KShapes.kt" > "$tmp/shapes-kt.txt" 2>&1 && kinds kotlinc "$tmp/shapes-kt" || { fail "tools/shapes/KShapes.kt does not compile with kotlinc:"; cat "$tmp/shapes-kt.txt"; }
else echo "   kotlinc: --deep"; fi

echo "== 5. the facts of the pinned JVM (tools/Facts16.java)"
"${jvm[@]}" -Xverify:all -cp "$asmjar:$tmp/kinds" Facts16 > "$tmp/facts.txt" 2>&1; sed 's/^/   /' "$tmp/facts.txt"
grep -q '^1\. R (kind class, super java/lang/Record) loads: isRecord=false final=false super=java.lang.Record v=0' "$tmp/facts.txt" || fail "the JVM does not load a non-final class with super java/lang/Record (fact 1)"
grep -q '^2\. R2 extends R loads: instanceof R=true' "$tmp/facts.txt" || fail "fact 2"
grep -q '^3\. useLeaf(new Leaf() {}) = 0 class=Facts16\$[0-9] ' "$tmp/facts.txt" || fail "fact 3"
grep -q '^4\. useLeaf(new L2()) = 0 class=Facts16\$1L2' "$tmp/facts.txt" || fail "fact 4"

echo "== 6. power: the prototype's planted faults and the readings the text rules out must fail the judge; the equivalent readings must not"
for m in leafext leafsuper nocwfield nocwctor nocwlocal nocwcallee nocwdeep; do
  if OWN_MUT="$m" python3 "$judge" --inputs 2 "$here" > "$tmp/mut-$m.txt" 2>&1; then fail "the planted fault $m is seen by no case"; else echo "   OWN_MUT=$m: seen ($(grep -c '^FAIL' "$tmp/mut-$m.txt") lines)"; fi
done
for v in ext-ignored super-ignored no-ctor-receiver no-locals no-fields no-callees direct-callees static-own-class kind-final-only; do
  if python3 "$judge" --variant "$v" --inputs 2 "$here" > "$tmp/var-$v.txt" 2>&1; then fail "the reading $v differs from the prototype on no case"; else echo "   variant $v: differs ($(grep -c '^FAIL' "$tmp/var-$v.txt") lines)"; fi
done
for v in no-own-class no-new; do
  if python3 "$judge" --variant "$v" --inputs 2 "$here" > "$tmp/var-$v.txt" 2>&1; then echo "   variant $v: equivalent on every case (the text: the own class adds nothing to the parameters; a new is assigned to a local of its class)"; else fail "the reading $v differs from the prototype, which the text says it cannot:"; grep '^FAIL' "$tmp/var-$v.txt" | head -3; fi
done
if [ "$deep" = 1 ]; then
  for m in leafext leafsuper nocwfield nocwctor nocwcallee nocwdeep; do
    if OWN_MUT="$m" python3 "$judge" --random 1 100 "$here" > "$tmp/rmut-$m.txt" 2>&1; then fail "the planted fault $m is seen on no random document"; else echo "   OWN_MUT=$m on 100 random documents: seen"; fi
  done
  for v in ext-ignored super-ignored no-ctor-receiver no-fields no-callees direct-callees kind-final-only; do
    if python3 "$judge" --variant "$v" --random 1 100 "$here" > "$tmp/rvar-$v.txt" 2>&1; then fail "the reading $v differs on no random document"; else echo "   variant $v on 100 random documents: differs"; fi
  done
  for v in no-own-class no-new; do
    if python3 "$judge" --variant "$v" --random 1 100 "$here" > "$tmp/rvar-$v.txt" 2>&1; then echo "   variant $v on 100 random documents: equivalent"; else fail "the reading $v differs on a random document"; fi
  done
fi

echo "M4-T16c review: $fails failed"
if [ "$fails" = 0 ]; then echo "M4-T16c review fixtures: all ok"; else echo "M4-T16c review fixtures: FAILED" >&2; exit 1; fi
