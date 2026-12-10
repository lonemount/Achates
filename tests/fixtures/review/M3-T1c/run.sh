#!/usr/bin/env bash
# Reviewer fixtures for M3-T1c (the lifter of M3: frontend/lift L22 to L29 and section 7's rows, the two sites of frontend/structure,
# the emitter's interim of decision "M3-T1c" item 3). Usage:
#   tests/fixtures/review/M3-T1c/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet, so this script is the evidence runner. The judge is tools/Judge.java,
# compiled into the package of the author's scratch kit of M3-T1a (docs/notes/ir-spec-check-m3/src), so that the product's lifter,
# structurer, writer and emitter can be run against the two readings of the text that the kit holds (the author's BlockLifter +
# Structurer and Lift2, written by a session that read only the text) and against the kit's interpreter of section 4 on the JVM.
#
#   1. fixtures and programs: every .java here (javac, then ECJ), every .asm here and under programs/ (the product's assembler)
#      and, under --deep or when KOTLIN_LIB is set, the .kt (kotlinc): the product writes expected/<compiler>/<Name>.ir.json byte
#      for byte (a document, or the FAILURE line of L12 for a class the tool fails on), the two lifters of the kit write the same
#      bytes (or fail where the product's analysis fails), the kit's interpreter and the JVM agree on every lifted method on edge,
#      null and aliased inputs, and the product's emitter runs on the document: every lifted method is emitted or listed as the
#      checker's rejection with a reason, every refused one as the lifter's, and no function calls one that is not written
#      (since M3-T4b; expected/lean/<compiler>/Deferred.Funs.lean pins the modules of the methods decision "M3-T1c" item 3 once
#      deferred). A file under programs/ carries no fixture marker (its class does not verify: the order of the
#      checks, L12) and is judged the same way.
#   2. random programs: the kit's generator of verifiable random bytecode (Lift2Fuzz: arrays, null, narrow types, calls, control
#      flow) and its generator of random Java over arrays (GenArr, javac and ECJ): the same judgement on each class.
#   3. planted errors: a copy of an expected document with a check.nonnull dropped, with the counts of a multianewarray swapped and
#      with a null test inverted is not what the product writes (the comparison is not vacuous).
#
# The gate runs this with -Dinputs=25 (inputs per method in the JVM comparison; 200 under --deep) on a C1-only JVM, 40 random
# classes and 12 random Java programs per compiler (--deep: 400 and 120), and skips the Kotlin fixture unless KOTLIN_LIB is set
# (the CLI's lib dir holds kotlinc and its stdlib; --deep sets it). Needs java and javac (the pinned JDK 21), the pinned ASM jars (a
# Gradle dependency cache or the CLI's install), and bin/achates, whose install (frontend/cli/build/install/achates/lib) gives the
# lift, ir, structure, emit and fixture jars the kit compiles against, ECJ and the Kotlin stdlib: the gate orders a set that names
# gradlew after its own Gradle build (bin/achates runs ./gradlew :frontend:cli:installDist when the CLI is stale).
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
  command -v "$t" > /dev/null || { echo "M3-T1c review: FAIL $t is not on PATH" >&2; exit 1; }
done
short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
if [ "$deep" = 1 ]; then jvm=(java -Xss64m -Dinputs=200); fuzzN=400; arrN=120; else jvm=(java "${short[@]}" -Xss64m -Dinputs=25); fuzzN=40; arrN=12; export JAVA_OPTS="${JAVA_OPTS:-${short[*]}}"; fi
kit="$root/docs/notes/ir-spec-check-m3/src/achates/lift"
[ -d "$kit" ] || { echo "M3-T1c review: FAIL no $kit (the kit of docs/notes/ir-spec-check-m3.md)" >&2; exit 1; }

# The CLI's install: the product jars the kit compiles against, ECJ and the Kotlin stdlib. bin/achates --version builds it when stale.
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M3-T1c review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M3-T1c review: FAIL no CLI install at $lib" >&2; exit 1; }
if [ "$deep" = 1 ] && [ -z "${KOTLIN_LIB:-}" ]; then export KOTLIN_LIB="$lib"; fi

# The pinned ASM jars: a Gradle dependency cache, else the CLI's install (as the M3-T1a set finds them).
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
[ -n "$asm" ] || { echo "M3-T1c review: FAIL no asm version in gradle/libs.versions.toml" >&2; exit 1; }
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {
  for c in $caches; do f="$(find "$c/org.ow2.asm/$1" -name "$1-$asm.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done
  f="$lib/$1-$asm.jar"; [ -f "$f" ] && echo "$f"
}
cp=""
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar "$m")"; [ -n "$j" ] || { echo "M3-T1c review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp${cp:+:}$j"
done
for j in lift ir fixture structure emit own; do   # own since M3-T4b: the emitter runs the checker
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] || { echo "M3-T1c review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp:$f"
done
f="$(ls "$lib"/kotlin-[0-9]*.jar 2>/dev/null | head -1)"; [ -n "$f" ] || { echo "M3-T1c review: FAIL no kotlin jar (frontend/kotlin, the metadata reader) in $lib" >&2; exit 1; }
cp="$cp:$f"   # M6-T1c: the lifter reads each analysed kotlinc class's metadata through frontend/kotlin (docs/ir-spec.md 6a, KN1), and so does the judge
for j in jackson-core ecj kotlin-stdlib kotlin-metadata-jvm; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] && cp="$cp:$f"
done

# C2-T1zs: the kit's sources with one line of Harness.java changed, so that the inputs it draws for a method pass through
# review/M3-T1a's tools/Bounds.java (each argument inside the range the method's header states). bounded-kit.sh sets kitsrc.
t1a="$here/../M3-T1a"
[ -f "$t1a/tools/Bounds.java" ] && [ -f "$t1a/tools/bounded-kit.sh" ] || { echo "M3-T1c review: FAIL no $t1a/tools (Bounds.java, bounded-kit.sh)" >&2; exit 1; }
. "$t1a/tools/bounded-kit.sh"
bounded_kit "$kit" "$tmp/kitsrc" || { echo "M3-T1c review: FAIL the line of the kit's Harness.java that review/M3-T1a's tools/bounded-kit.sh changes is gone" >&2; exit 1; }
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$cp" -d "$tmp/kit" "${kitsrc[@]}" "$t1a"/tools/Bounds.java "$here"/tools/Judge.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M3-T1c review: FAIL the kit and the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
judge() { "${jvm[@]}" -cp "$tmp/kit:$cp" achates.lift.Judge "$@"; }

echo "== 1. the fixtures and the programs against expected/ (the product, the two lifters of the kit, the JVM, the emitter)"
batch() {   # <compiler> <files...>: Judge writes <Name>.ir.json and <Name>.Funs.lean under out-<compiler>
  local compiler="$1"; shift
  local out="$tmp/out-$compiler"
  mkdir -p "$out"
  if [ "$compiler" = ecj ]; then COMPILER=ecj judge "$out" "$@" > "$tmp/judge-$compiler.txt" 2>&1
  else judge "$out" "$@" > "$tmp/judge-$compiler.txt" 2>&1; fi
}
report() {   # <compiler> <files...>: the judge's lines, then each document against expected/<compiler>/<Name>.ir.json
  local compiler="$1"; shift
  local out="$tmp/out-$compiler" f n
  grep -E '^(ok|FAIL|skip|note) ' "$tmp/judge-$compiler.txt" | sed "s/^/   $compiler: /"
  grep -E '^     ' "$tmp/judge-$compiler.txt"
  grep -q '^FAIL' "$tmp/judge-$compiler.txt" && fail "$compiler: $(grep -c '^FAIL' "$tmp/judge-$compiler.txt") file(s) (see above)"
  for f in "$@"; do
    n="$(basename "$f")"; n="${n%.*}"
    if [ ! -f "$out/$n.ir.json" ]; then fail "$compiler: no document for $n"; continue; fi
    if [ ! -f "$here/expected/$compiler/$n.ir.json" ]; then fail "$compiler: no expected/$compiler/$n.ir.json"; continue; fi
    if cmp -s "$out/$n.ir.json" "$here/expected/$compiler/$n.ir.json"; then echo "   $compiler: $n.ir.json is expected/$compiler/$n.ir.json byte for byte"
    else fail "$compiler: $n differs from expected/$compiler/$n.ir.json:"; diff "$here/expected/$compiler/$n.ir.json" "$out/$n.ir.json" | head -8; fi
    if [ -f "$here/expected/lean/$compiler/$n.Funs.lean" ]; then
      if cmp -s "$out/$n.Funs.lean" "$here/expected/lean/$compiler/$n.Funs.lean"; then echo "   $compiler: $n.Funs.lean is expected/lean/$compiler/$n.Funs.lean byte for byte"
      else fail "$compiler: the emitter's Funs.lean of $n differs from expected/lean/$compiler/$n.Funs.lean:"; diff "$here/expected/lean/$compiler/$n.Funs.lean" "$out/$n.Funs.lean" | head -8; fi
    fi
  done
}
javas=("$here"/*.java)
asms=("$here"/*.asm "$here"/programs/*.asm)
kts=("$here"/*.kt)
batch javac "${javas[@]}" &
batch ecj "${javas[@]}" &
batch assembler "${asms[@]}" &
if [ -n "${KOTLIN_LIB:-}" ]; then batch kotlinc "${kts[@]}" & fi
wait
report javac "${javas[@]}"
report ecj "${javas[@]}"
report assembler "${asms[@]}"
if [ -n "${KOTLIN_LIB:-}" ]; then report kotlinc "${kts[@]}"; else echo "   kotlinc: skipped (set KOTLIN_LIB=$lib, or --deep)"; fi

echo "== 2. random programs: $fuzzN classes of random bytecode (Lift2Fuzz), $arrN random Java programs over arrays under javac and under ECJ (GenArr)"
mkdir -p "$tmp/fuzz" "$tmp/arr-javac" "$tmp/arr-ecj"
judge fuzz "$tmp/fuzz" 1000 "$fuzzN" 3 > "$tmp/fuzz.txt" 2>&1 &
judge arrays "$tmp/arr-javac" 2000 "$arrN" 4 > "$tmp/arr-javac.txt" 2>&1 &
COMPILER=ecj judge arrays "$tmp/arr-ecj" 3000 "$arrN" 4 > "$tmp/arr-ecj.txt" 2>&1 &
wait
for k in fuzz arr-javac arr-ecj; do
  if grep -q '^FAIL' "$tmp/$k.txt" || ! grep -q ' 0 failed$' "$tmp/$k.txt"; then grep -v '^ok   ' "$tmp/$k.txt" | head -30; fail "$k (see above)"
  else echo "   $(tail -1 "$tmp/$k.txt")"; fi
done

echo "== 3. planted errors in copies of the expected documents are not what the product writes"
plant() {   # <compiler/Name> <sed script> <what>
  src="$here/expected/$1.ir.json"; dst="$tmp/planted-$RANDOM.ir.json"
  sed "$2" "$src" > "$dst"
  if cmp -s "$src" "$dst"; then fail "could not plant $3 in $1: the pattern is gone"; return; fi
  if cmp -s "$dst" "$tmp/out-${1%%/*}/${1#*/}.ir.json"; then fail "$1 with $3 is what the product writes"; else echo "ok   $1 with $3 is not what the product writes"; fi
}
plant assembler/NullTable '0,/"k":"check.nonnull"/{/"k":"check.nonnull"/d}' "a dropped check.nonnull"
plant javac/Depth 's/"lengths":\[{"k":"load","place":{"k":"local","name":"t1"}},{"k":"load","place":{"k":"local","name":"t2"}}\]/"lengths":[{"k":"load","place":{"k":"local","name":"t2"}},{"k":"load","place":{"k":"local","name":"t1"}}]/' "the counts of a multianewarray swapped"
plant javac/NullIf '0,/"op":"notnull"/s/"op":"notnull"/"op":"isnull"/' "a null test inverted"

echo "M3-T1c review: $fails failed"
if [ "$fails" = 0 ]; then echo "M3-T1c review fixtures: all ok"; else echo "M3-T1c review fixtures: FAILED" >&2; exit 1; fi
