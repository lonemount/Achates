#!/usr/bin/env bash
# Reviewer fixtures for M3-T1a (docs/ir-spec.md for arrays, narrow types, null tests and void; frontend/ir of M3-T1b). Usage:
#   tests/fixtures/review/M3-T1a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet and the lifter of M3 (M3-T1c) does not either, so this script
# is the evidence runner. The judge is the text read four times: the author's scratch lifter and structurer
# (docs/notes/ir-spec-check-m3/src, BlockLifter + Structurer), the second lifter of that kit (Lift2, written by a session
# that read only the text), the kit's validator and its interpreter of section 4 against the JVM, and the product's
# validator (achates validate-ir, M3-T1b). tools/Probe.java drives them (it is compiled into the kit's package).
#
#   1. fixtures and programs: every .java here (javac, then ECJ), every .asm (the product's assembler) and, under --deep or
#      when KOTLIN_LIB is set, the .kt (kotlinc) lifts under the author's lifter to expected/<compiler>/<Name>.ir.json byte
#      for byte, lifts to the same bytes under the second lifter, is valid under the kit's rules, and agrees with the JVM
#      under the interpreter of section 4 on edge, null and aliased inputs. A file under programs/ carries no fixture
#      marker (its ownership verdict is M3-T3a's) and is judged the same way.
#   2. expected/: every document is accepted by `achates validate-ir` (the product's reading of 10, 10a and 10b).
#   3. planted errors: copies of expected documents with a dropped check.nonnull, a dropped check.index, a dropped
#      check.newsize, a store of the wrong type and a null of type I must be refused by `achates validate-ir`, so that
#      check 2 is not vacuous; a copy with a swapped branch condition must be caught by the JVM comparison.
#
# MergeFrame.java was the finding of round 1: the text's L12 made a verifiable javac class a failure of the tool, where
# section 7 says the type rows never fail. Round 2 of the text merges arrays of arrays as JVMS 4.10.1.2 does and the kit
# gives the filed refusals; MergeLift, MergeLocals, MergeRefuse, MergeStack and programs/DeadJoin are round 2's fixtures
# around that change (docs/reviews/M3-T1a.md).
#
# The gate runs this with -Dinputs=25 (inputs per method in the JVM comparison; 200 under --deep) on a C1-only JVM with the
# serial collector, and skips the Kotlin fixture unless KOTLIN_LIB is set (the CLI's lib dir holds kotlinc and its stdlib;
# --deep sets it). Needs java and javac (the pinned JDK 21), the pinned ASM jars (a Gradle dependency cache or the CLI's
# install), and bin/achates, whose install (frontend/cli/build/install/achates/lib) gives the lift, ir and fixture jars the
# kit compiles against, ECJ and the Kotlin stdlib: the gate orders a set that names gradlew after its own Gradle build
# (bin/achates runs ./gradlew :frontend:cli:installDist when the CLI is stale).
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M3-T1a review: FAIL $t is not on PATH" >&2; exit 1; }
done
short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
if [ "$deep" = 1 ]; then jvm=(java -Xss64m -Dinputs=200); else jvm=(java "${short[@]}" -Xss64m -Dinputs=25); export JAVA_OPTS="${JAVA_OPTS:-${short[*]}}"; fi
kit="$root/docs/notes/ir-spec-check-m3/src/achates/lift"
[ -d "$kit" ] || { echo "M3-T1a review: FAIL no $kit (the kit of docs/notes/ir-spec-check-m3.md)" >&2; exit 1; }

# The CLI's install: the product jars the kit compiles against, ECJ and the Kotlin stdlib. bin/achates --version builds it when stale.
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M3-T1a review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M3-T1a review: FAIL no CLI install at $lib" >&2; exit 1; }
if [ "$deep" = 1 ] && [ -z "${KOTLIN_LIB:-}" ]; then export KOTLIN_LIB="$lib"; fi

# The pinned ASM jars: a Gradle dependency cache, else the CLI's install (as the M2-T1a set finds them).
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
[ -n "$asm" ] || { echo "M3-T1a review: FAIL no asm version in gradle/libs.versions.toml" >&2; exit 1; }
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
  j="$(jar "$m")"; [ -n "$j" ] || { echo "M3-T1a review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp${cp:+:}$j"
done
for j in lift ir fixture; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] || { echo "M3-T1a review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp:$f"
done
for j in jackson-core ecj kotlin-stdlib; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] && cp="$cp:$f"
done

# C2-T1zs: the kit's sources with one line of Harness.java changed, so that the inputs it draws for a method pass through
# tools/Bounds.java (each argument inside the range the method's header states). tools/bounded-kit.sh sets kitsrc.
. "$here/tools/bounded-kit.sh"
bounded_kit "$kit" "$tmp/kitsrc" || { echo "M3-T1a review: FAIL the line of the kit's Harness.java that tools/bounded-kit.sh changes is gone" >&2; exit 1; }
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/kit" "${kitsrc[@]}" "$here"/tools/Probe.java "$here"/tools/Bounds.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M3-T1a review: FAIL the kit and the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
probe() { "${jvm[@]}" -cp "$tmp/kit:$cp" achates.lift.Probe "$@"; }
validate() { ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" validate-ir "$@"; }

echo "== 1. the fixtures and the programs against expected/ (two lifters, the kit's validator, the JVM)"
# batch <compiler> <files...>: Probe writes <Name>.ir.json; report compares each with expected/<compiler>/<Name>.ir.json.
# The batches run in parallel JVMs (the gate counts CPU, not wall); the reports come in order.
batch() {
  local compiler="$1"; shift
  local out="$tmp/out-$compiler"
  mkdir -p "$out"
  if [ "$compiler" = ecj ]; then COMPILER=ecj probe "$out" "$@" > "$tmp/probe-$compiler.txt" 2>&1
  else probe "$out" "$@" > "$tmp/probe-$compiler.txt" 2>&1; fi
}
report() {
  local compiler="$1"; shift
  local out="$tmp/out-$compiler" f n
  grep -E '^(ok|FAIL|skip) ' "$tmp/probe-$compiler.txt" | sed "s/^/   $compiler: /"
  grep -E '^     ' "$tmp/probe-$compiler.txt"
  grep -q '^FAIL' "$tmp/probe-$compiler.txt" && fail "$compiler: $(grep -c '^FAIL' "$tmp/probe-$compiler.txt") file(s) (see above)"
  for f in "$@"; do
    n="$(basename "$f")"; n="${n%.*}"
    if [ ! -f "$out/$n.ir.json" ]; then fail "$compiler: no document for $n"; continue; fi
    if [ ! -f "$here/expected/$compiler/$n.ir.json" ]; then fail "$compiler: no expected/$compiler/$n.ir.json"; continue; fi
    if cmp -s "$out/$n.ir.json" "$here/expected/$compiler/$n.ir.json"; then echo "   $compiler: $n.ir.json is expected/$compiler/$n.ir.json byte for byte"
    else fail "$compiler: $n differs from expected/$compiler/$n.ir.json:"; diff "$here/expected/$compiler/$n.ir.json" "$out/$n.ir.json" | head -8; fi
  done
}
javas=("$here"/*.java "$here"/programs/*.java)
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
if [ -n "${KOTLIN_LIB:-}" ]; then report kotlinc "${kts[@]}"; else echo "   kotlinc: skipped (set KOTLIN_LIB to the install's lib, or --deep)"; fi

echo "== 2. expected/: every document accepted by the product's validator (achates validate-ir; IrValidator in one JVM)"
pvalidate() { "${jvm[@]}" -cp "$tmp/kit:$cp" achates.lift.Probe validate "$@"; }
expected=("$here"/expected/*/*.ir.json)
pvalidate "${expected[@]}" > "$tmp/validate.txt" 2>&1 || { fail "the product's validator refuses an expected document:"; grep '^invalid' "$tmp/validate.txt"; }
echo "   $(grep -c '^valid' "$tmp/validate.txt") of ${#expected[@]} expected documents accepted"
validate "$here/expected/javac/Nulls.ir.json" > "$tmp/validate1.txt" 2>&1 || { fail "achates validate-ir (the CLI) refuses expected/javac/Nulls.ir.json:"; head -3 "$tmp/validate1.txt"; }

echo "== 3. planted errors in copies of the expected documents"
plant() {   # <compiler/Name> <sed script> <what>: the changed copy must be refused by the product's validator
  src="$here/expected/$1.ir.json"; dst="$tmp/planted-${1#*/}-$RANDOM.ir.json"
  sed "$2" "$src" > "$dst"
  cmp -s "$src" "$dst" && { fail "could not plant $3 in $1: the pattern is gone"; return; }
  plants+=("$dst"); plantwhat+=("$1 with $3")
}
plants=(); plantwhat=()
plant javac/Order   '0,/"k":"check.nonnull"/{/"k":"check.nonnull"/d}' "a dropped check.nonnull (V-NN-1)"
plant javac/Fresh   '0,/"k":"check.index"/{/"k":"check.index"/d}' "a dropped check.index (V-IDX-1)"
plant javac/Order   '0,/"k":"check.newsize"/{/"k":"check.newsize"/d}' "a dropped check.newsize (V-NEW-1; neg's two counts differ, so no other check stands in)"
plant javac/Nulls   '0,/"type":"\[I","value":"null"/s/"type":"\[I","value":"null"/"type":"I","value":"null"/' "a null of type I (V-CONST-1)"
plant assembler/Stores '0,/"k":"store"/s/"value":{"k":"load","place":{"k":"local","name":"p2"}}/"value":{"k":"const","type":"J","value":"0"}/' "a long stored into an int[] (V-STORE-1)"
pvalidate "${plants[@]}" > "$tmp/plants.txt" 2>&1
i=0
for d in "${plants[@]}"; do
  if grep -q "^valid $d" "$tmp/plants.txt"; then fail "the product's validator accepts ${plantwhat[$i]}"
  else echo "ok   ${plantwhat[$i]} is refused ($(grep "^invalid $d" "$tmp/plants.txt" | sed 's/^[^:]*: //'))"; fi
  i=$((i + 1))
done
# a planted change of meaning that stays valid must be caught by the JVM comparison: Nulls with one null test inverted
mkdir -p "$tmp/meaning/expected/javac" "$tmp/meaning/out"
sed '0,/"op":"notnull"/s/"op":"notnull"/"op":"isnull"/' "$here/expected/javac/Nulls.ir.json" > "$tmp/meaning/expected/javac/Nulls.ir.json"
cmp -s "$here/expected/javac/Nulls.ir.json" "$tmp/meaning/expected/javac/Nulls.ir.json" && fail "could not plant the inverted null test in Nulls"
if pvalidate "$tmp/meaning/expected/javac/Nulls.ir.json" > /dev/null 2>&1; then
  # the probe lifts the fixture again; the planted document is compared with what it writes, so the comparison must differ
  probe "$tmp/meaning/out" "$here/Nulls.java" > "$tmp/meaning.txt" 2>&1
  if cmp -s "$tmp/meaning/out/Nulls.ir.json" "$tmp/meaning/expected/javac/Nulls.ir.json"; then fail "the lifters write Nulls with an inverted null test"
  else echo "ok   Nulls with an inverted null test is not what the lifters write (and the JVM would see it: the test inverts an outcome)"; fi
else fail "the planted inverted null test is not even valid"; fi
# C2-T1zs: the JVM comparison runs at real sizes. A copy of Multi without the bound of `cube` (three counts, each an int of the
# whole range: gigabytes on the JVM before it meets a negative count) must fail its file, and must fail it before any method of
# it runs on the JVM; and the kit compiled as it is, without tools/bounded-kit.sh's line, must fail every file with a lifted method.
mkdir -p "$tmp/sized/review" "$tmp/sized/out" "$tmp/plainkit"
sed '/^\/\/ bound: a in -2\.\.4, b in -2\.\.4, c in -2\.\.4$/d' "$here/Multi.java" > "$tmp/sized/review/Multi.java"
if [ "$(diff "$here/Multi.java" "$tmp/sized/review/Multi.java" | grep -c '^[<>]')" != 1 ]; then fail "could not drop the bound of cube from a copy of Multi: the line is gone"
else
  probe "$tmp/sized/out" "$tmp/sized/review/Multi.java" > "$tmp/sized.txt" 2>&1
  if grep -q "^FAIL Multi lifted=5 refused=1 bounded=0\$" "$tmp/sized.txt" && grep -q "review.Multi#cube(III)\[\[\[I: parameter 'a' sizes an array allocation and its header states no bound" "$tmp/sized.txt" \
    && [ "$(grep -c "sizes an array allocation" "$tmp/sized.txt")" = 3 ]; then echo "ok   Multi without the bound of cube fails for its three counts, and no method of it runs on the JVM"
  else fail "Multi without the bound of cube: expected the three counts without a bound and no JVM run:"; head -6 "$tmp/sized.txt"; fi
fi
if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/plainkit" "$kit"/*.java "$here"/tools/Probe.java "$here"/tools/Bounds.java > "$tmp/javac-plain.txt" 2>&1; then
  "${jvm[@]}" -cp "$tmp/plainkit:$cp" achates.lift.Probe "$tmp/sized/plain" "$here/Guards.java" "$here/MergeFrame.java" > "$tmp/plain.txt" 2>&1
  if grep -q "^FAIL Guards " "$tmp/plain.txt" && grep -q "the harness asked for the bounds of 0 of 9 lifted methods" "$tmp/plain.txt" && grep -q "^ok   MergeFrame lifted=0 " "$tmp/plain.txt"; then
    echo "ok   the kit compiled without the changed line fails a file with lifted methods (Guards; MergeFrame has none and passes)"
  else fail "the kit compiled without the changed line: expected Guards to fail for the bounds never asked for:"; head -6 "$tmp/plain.txt"; fi
else fail "the kit as it is does not compile with the tools:"; head -5 "$tmp/javac-plain.txt"; fi

echo "M3-T1a review: $fails failed"
if [ "$fails" = 0 ]; then echo "M3-T1a review fixtures: all ok"; else echo "M3-T1a review fixtures: FAILED" >&2; exit 1; fi
