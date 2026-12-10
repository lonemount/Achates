#!/usr/bin/env bash
# Reviewer fixtures for M6-flake8 (review/M3-T1c's tools/Judge.java, jvmFirst: what the pinned JVM allocates before a later count of a
# multianewarray is charged to the model's run, so that the kit's bound skips that run before the JVM runs it). Usage:
#   tests/fixtures/review/M6-flake8/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. No file here is a fixture of the format (none carries the marker): the checks are the tools'.
#
#   1. tools/Charge8.java model: a class of multianewarray shapes (2 to 6 counts, a count that is an expression, two sites, a site in a
#      loop, a site in a callee) is lifted by the product as review/M3-T1c's judge lifts a file, and charged by Judge.jvmFirst. On every
#      vector of a pool of counts (0, 1, 2, 3, 7, 1000, -1; 0, 1, 3, 1000, -1 from five counts on) the charged document's outcome is the
#      plain one's; when a later count is negative it allocates what HotSpot's multi_allocate does (the outer array, then row 0 while the
#      counts are positive); under the kit's bound (2^22) it is a model skip exactly when that is over the bound; the charge is no problem
#      for the product's documents; it costs one statement per execution when no later count is negative (C1 to C3, C5, C6).
#   2. tools/Charge8.java on three JVMs (C1 only, C2 only, the interpreter): the bytes the JVM's thread allocates before the
#      NegativeArraySizeException (getCurrentThreadAllocatedBytes, less a call that throws at the first count) are those arrays' (C4).
#      The C2 run compiles in the foreground (-Xbatch; no counter decay), so the shapes' code changes at a call count fixed in the
#      warm-up and not when the compiler thread is done: C2's code for six counts makes an int[6] of them that the interpreter does
#      not, and a compile landing between a calibration call and a measured one read 40 bytes too many (M6-flake8-f1, README).
#   3. tools/Power8.java -Dold=false: wrong models of a count (its check and the allocation alike, so rule 8's shape stays and the charge
#      applies) in copies of review/M3-T1c's expected Depth (javac) and Refusals documents, run by the kit's harness through jvmFirst on
#      the gate's draw (seed 7, 25 inputs): each is caught, and the unplanted document is not.
#   4. tools/plantj8.py: five wrong charges, each in a copy of Judge.java compiled over the kit: Charge8's model checks fail on each.
#
# Needs java and javac (the pinned JDK 21), the pinned ASM jars (a Gradle dependency cache or the CLI's install) and bin/achates,
# whose install (frontend/cli/build/install/achates/lib) gives the product's jars: the gate orders a set that names gradlew after its own
# Gradle build (bin/achates runs ./gradlew :frontend:cli:installDist when the CLI is stale). Every JVM runs alone, one core's worth.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "M6-flake8 review: FAIL $t is not on PATH" >&2; exit 1; }
done
kit="$root/docs/notes/ir-spec-check-m3/src/achates/lift"
t1c="$root/tests/fixtures/review/M3-T1c"
[ -d "$kit" ] || { echo "M6-flake8 review: FAIL no $kit (the kit of docs/notes/ir-spec-check-m3.md)" >&2; exit 1; }
[ -f "$t1c/tools/Judge.java" ] || { echo "M6-flake8 review: FAIL no $t1c/tools/Judge.java" >&2; exit 1; }

ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-flake8 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M6-flake8 review: FAIL no CLI install at $lib" >&2; exit 1; }

# The pinned ASM jars: a Gradle dependency cache, else the CLI's install (as review/M3-T1c finds them).
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
[ -n "$asm" ] || { echo "M6-flake8 review: FAIL no asm version in gradle/libs.versions.toml" >&2; exit 1; }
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
  j="$(jar "$m")"; [ -n "$j" ] || { echo "M6-flake8 review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp${cp:+:}$j"
done
for j in lift ir fixture structure emit own; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] || { echo "M6-flake8 review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp:$f"
done
f="$(ls "$lib"/kotlin-[0-9]*.jar 2>/dev/null | head -1)"; [ -n "$f" ] || { echo "M6-flake8 review: FAIL no kotlin jar (frontend/kotlin, the metadata reader) in $lib" >&2; exit 1; }
cp="$cp:$f"   # M6-T1c: review/M3-T1c's Judge.withFacts reads kotlinc metadata through frontend/kotlin (docs/ir-spec.md 6a, KN1)
for j in jackson-core ecj kotlin-stdlib kotlin-metadata-jvm; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] && cp="$cp:$f"
done

one=(-XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
# C2-T1zs: the kit's sources with one line of Harness.java changed, so that the inputs it draws for a method pass through
# review/M3-T1a's tools/Bounds.java (each argument inside the range the method's header states), as review/M3-T1c's run.sh compiles them.
t1a="$here/../M3-T1a"
[ -f "$t1a/tools/Bounds.java" ] && [ -f "$t1a/tools/bounded-kit.sh" ] || { echo "M6-flake8 review: FAIL no $t1a/tools (Bounds.java, bounded-kit.sh)" >&2; exit 1; }
. "$t1a/tools/bounded-kit.sh"
bounded_kit "$kit" "$tmp/kitsrc" || { echo "M6-flake8 review: FAIL the line of the kit's Harness.java that review/M3-T1a's tools/bounded-kit.sh changes is gone" >&2; exit 1; }
javac -J-XX:TieredStopAtLevel=1 "${one[@]/#/-J}" -nowarn -proc:none -cp "$cp" -d "$tmp/kit" "${kitsrc[@]}" "$t1a"/tools/Bounds.java "$t1c"/tools/Judge.java "$here"/tools/Charge8.java "$here"/tools/Power8.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M6-flake8 review: FAIL the kit and the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
c1=(java -XX:TieredStopAtLevel=1 "${one[@]}" -Xss64m)

# <label> <expected exit> <command...>: the command's last line is shown; its exit must be the one expected
expect() {
  local what="$1" want="$2" got; shift 2
  "$@" > "$tmp/out.txt" 2>&1; got=$?
  if [ "$got" = "$want" ]; then echo "ok   $what: $(tail -1 "$tmp/out.txt")"
  else fail "$what (exit $got, not $want):"; grep -v '^plant .* new caught' "$tmp/out.txt" | head -12 | cut -c1-400; fi
}

echo "== 1. the charge against the plain document and HotSpot's reading (the kit's interpreter)"
expect "Charge8 model" 0 "${c1[@]}" -cp "$tmp/kit:$cp" achates.lift.Charge8 model

echo "== 2. the bytes the pinned JVM allocates before it throws, on three JVMs"
expect "Charge8 on C1" 0 "${c1[@]}" -cp "$tmp/kit:$cp" achates.lift.Charge8 c1
expect "Charge8 on C2" 0 java -XX:-TieredCompilation -XX:CompileThreshold=100 -Xbatch -XX:-UseCounterDecay "${one[@]}" -cp "$tmp/kit:$cp" achates.lift.Charge8 c2
expect "Charge8 on the interpreter (up to four counts)" 0 env CHARGE8_MAXK=4 java -Xint "${one[@]}" -cp "$tmp/kit:$cp" achates.lift.Charge8 interp

echo "== 3. wrong models of a count, through jvmFirst and the kit's harness, on the gate's draw"
cube="review.Depth#cubeMiddle(III)[[[J@0"
depth="none"
for p in 0:neg 0:minus1 0:sign 0:swap1 0:swap2 1:neg 1:minus1 1:sign 1:not 1:swap2 2:neg 2:minus1 2:sign 2:not; do depth="$depth,$cube:$p"; done
expect "Power8 Depth (javac)" 0 "${c1[@]}" -Dold=false -cp "$tmp/kit:$cp" achates.lift.Power8 "$t1c/Depth.java" "$t1c/expected/javac/Depth.ir.json" "$depth"
three="review.Refusals#multiThree(III)[[[J@0"
expect "Power8 Refusals (assembler)" 0 "${c1[@]}" -Dold=false -cp "$tmp/kit:$cp" achates.lift.Power8 "$t1c/Refusals.asm" "$t1c/expected/assembler/Refusals.ir.json" "none,$three:1:swap2,$three:2:sign"

echo "== 4. wrong charges in copies of Judge.java: Charge8 fails on each"
for p in rows-at-zero outer-only last-count-only after-checks negative-row; do
  mkdir -p "$tmp/plant-$p/src" "$tmp/plant-$p/classes"
  if ! python3 "$here/tools/plantj8.py" "$t1c/tools/Judge.java" "$p" "$tmp/plant-$p/src/Judge.java"; then fail "could not plant $p in Judge.java"; continue; fi
  if ! javac -J-XX:TieredStopAtLevel=1 "${one[@]/#/-J}" -nowarn -proc:none -cp "$tmp/kit:$cp" -d "$tmp/plant-$p/classes" "$tmp/plant-$p/src/Judge.java" > "$tmp/javac-$p.txt" 2>&1; then
    fail "the plant $p does not compile:"; head -5 "$tmp/javac-$p.txt"; continue
  fi
  CHARGE8_MAXK=3 "${c1[@]}" -cp "$tmp/plant-$p/classes:$tmp/kit:$cp" achates.lift.Charge8 model > "$tmp/plant-$p.txt" 2>&1
  last="$(tail -1 "$tmp/plant-$p.txt")"
  if [[ "$last" =~ ^charge8\ model:\ [0-9]+\ checks,\ [1-9][0-9]*\ failed$ ]]; then echo "ok   the charge planted ($p) is caught: $last; $(grep -m1 '^FAIL' "$tmp/plant-$p.txt" | cut -c1-160)"
  else fail "the charge planted ($p) is not caught by Charge8's checks:"; tail -5 "$tmp/plant-$p.txt"; fi
done

echo "M6-flake8 review: $fails failed"
if [ "$fails" = 0 ]; then echo "M6-flake8 review fixtures: all ok"; else echo "M6-flake8 review fixtures: FAILED" >&2; exit 1; fi
