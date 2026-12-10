#!/usr/bin/env bash
# Reviewer fixtures for M2-T1a (docs/ir-spec.md for control flow and static calls, with frontend/ir of M2-T1b). Usage:
#   tests/fixtures/review/M2-T1a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3, and the lifter and the structurer of M2 (M2-T1d, M2-T2a)
# do not exist yet, so this script is the evidence runner. Needs java and javac (the pinned JDK 21), the pinned ASM jars
# (gradle/libs.versions.toml) in a Gradle dependency cache or in the CLI's install, and bin/achates, which runs
# `./gradlew :frontend:cli:installDist` when the CLI is stale: the gate orders a set that names gradlew after its own Gradle
# build (scripts/gate.sh, review_kind).
# The gate runs every check below on fewer inputs (M2-R1: a set has 60 CPU-seconds in the gate): 60 inputs for each method in
# the comparison with the JVM (-Dinputs=60; 300 otherwise), 100,000 interpreter steps before an input counts as diverging and
# is skipped (-Dsteps; 500,000 otherwise), three of the six deep documents, two of the five planted errors, and
# the tools on a C1-only JVM with the serial collector (a third to a half less CPU on these short runs; the CLI the same way,
# through JAVA_OPTS, as the gate does). `--deep` (make deep) runs everything at its full size with the JVM's defaults.
#
# tools/: the reviewer's independent reading of the spec, written from the text (not from frontend/ir or the author's scratch
# kit): Spec2 (strict JSON, the canonical writer of section 9, the rules of sections 10 and 10a, the interpreter of section 4
# against the JVM), Relift2 (a second lifter and structurer: sections 6, 7, 13), Shapes (an assembler for the listings of
# docs/fixture-format.md section 7), Deep (the documents that press the reader's bounds), Judge (the driver).
#   1. examples: every m2-… example of section 11 is strict JSON, canonical under Spec2's writer, valid under Spec2's rules,
#      is what Relift2 gives for the printed source byte for byte, and Spec2's interpreter agrees with the JVM on it; the ten
#      M1 examples are canonical and valid under the M2 reader (section 0, versioning).
#   2. patches: every patch of sections 10 and 10a (82) makes Spec2 report the rule it names.
#   3. fixtures: each *.java here, compiled alone with javac -g, lifts under Relift2 to expected/<Name>.ir.json byte for byte;
#      each *.asm, assembled, likewise; the expected documents are canonical, valid under Spec2 and under `achates validate-ir`,
#      and Spec2's interpreter agrees with the JVM on every lifted method (the header's bounds restrict the inputs).
#   4. deep: the deepest valid documents of 3.5 (195 and 197 levels of JSON), a nest of exactly 32 levels, and chains of
#      3,000 and 65,536 outlines are accepted by `achates validate-ir` (section 9: J = 256 refuses no valid document).
#   5. invalid/: documents that break one rule each where docs/notes/ir-module.md says the spec has two readings (a call whose
#      argument is 64 deep, an empty outline body, a Z copy not at the start, a call target that is not an id) and a few more
#      (a break to a label of an outline it is not in, a statement after an endless loop, a stack variable assigned in one
#      arm, a check in the enclosing array): `achates validate-ir` must refuse each with the rule in the file's name, as Spec2 does.
#   6. planted errors: a copy of an expected document with one change (a dropped check.divisor, a break to the wrong label,
#      a swapped case key) must be refused by `achates validate-ir` or caught by the JVM comparison, so that the judge is not vacuous.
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
  command -v "$t" > /dev/null || { echo "M2-T1a review: FAIL $t is not on PATH" >&2; exit 1; }
done
short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
if [ "$deep" = 1 ]; then jvm=(java -Xss64m); else jvm=(java "${short[@]}" -Dinputs=60 -Dsteps=100000 -Xss64m); export JAVA_OPTS="${JAVA_OPTS:-${short[*]}}"; fi
spec="$root/docs/ir-spec.md"
[ -f "$spec" ] || { echo "M2-T1a review: FAIL no $spec" >&2; exit 1; }

# The pinned ASM jars: a Gradle dependency cache (modules-2/files-2.1; the gate's private home reads GRADLE_RO_DEP_CACHE,
# scripts/gradle-env.sh), else the CLI's install.
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
[ -n "$asm" ] || { echo "M2-T1a review: FAIL no asm version in gradle/libs.versions.toml" >&2; exit 1; }
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {
  for c in $caches; do f="$(find "$c/org.ow2.asm/$1" -name "$1-$asm.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done
  f="$root/frontend/cli/build/install/achates/lib/$1-$asm.jar"; [ -f "$f" ] && echo "$f"
}
cp=""
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar "$m")"; [ -n "$j" ] || { echo "M2-T1a review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp${cp:+:}$j"
done

javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M2-T1a review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
judge() { "${jvm[@]}" -cp "$cp:$tmp/tools" Judge "$@"; }
validate() { ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" validate-ir "$@"; }

echo "== 1. the examples of section 11 (Spec2, Relift2, the JVM)"
judge examples "$spec" "$tmp/examples" > "$tmp/examples.txt" 2>&1 || fail "examples: $(grep -c '^FAIL' "$tmp/examples.txt") failure(s)"
grep '^FAIL' "$tmp/examples.txt"
echo "   $(grep -c '^ok   ' "$tmp/examples.txt") checks ok"

echo "== 2. the 82 patches of sections 10 and 10a (Spec2)"
judge patches "$spec" > "$tmp/patches.txt" 2>&1 || fail "patches: $(grep -c '^FAIL' "$tmp/patches.txt") failure(s)"
grep '^FAIL' "$tmp/patches.txt"
echo "   $(grep -c '^ok   ' "$tmp/patches.txt") patches reported"

echo "== 3. the fixtures against expected/ (Relift2, Spec2, validate-ir, the JVM)"
for f in "$here"/*.java; do
  n="$(basename "$f" .java)"
  judge fixture "$f" "$here/expected/$n.ir.json" "$tmp/fx-$n" > "$tmp/fx-$n.txt" 2>&1 &
done
wait
for f in "$here"/*.java; do
  n="$(basename "$f" .java)"
  if grep -q '^FAIL' "$tmp/fx-$n.txt" || ! grep -q ' 0 failed' "$tmp/fx-$n.txt"; then grep -v '^ok   ' "$tmp/fx-$n.txt"; fail "$n.java"; else echo "ok   $n.java ($(grep -c '^ok   ' "$tmp/fx-$n.txt") checks)"; fi
done
judge asm "$here" "$tmp/asm" > "$tmp/asm.txt" 2>&1 || fail "asm fixtures: $(grep -c '^FAIL' "$tmp/asm.txt") failure(s)"
grep '^FAIL' "$tmp/asm.txt"
echo "   $(grep -c '^ok   ' "$tmp/asm.txt") checks ok on the .asm fixtures"
n=0
for f in "$here"/expected/*.ir.json; do
  n=$((n + 1))
  validate "$f" > "$tmp/validate.txt" 2>&1 || { fail "validate-ir refuses $(basename "$f"):"; cat "$tmp/validate.txt"; }
done
echo "   $n expected documents accepted by achates validate-ir"

echo "== 4. the deepest valid documents and the outline chains (validate-ir)"
judge deep "$tmp/deep" > "$tmp/deep.txt" 2>&1 || fail "deep: $(grep -c '^FAIL' "$tmp/deep.txt") failure(s)"
grep '^FAIL' "$tmp/deep.txt"
for f in "$tmp"/deep/*.ir.json; do
  # the gate: one chain, one deepest document and one nest of 32; --deep: all six
  case "$deep:$(basename "$f")" in 0:chain-65536.ir.json|0:deepest-outline.ir.json|0:nest-32-body.ir.json) continue ;; esac
  # no time in the output: M5-T10b's R6 compares a cut run's output with a whole run's byte for byte
  if validate "$f" > "$tmp/validate.txt" 2>&1; then echo "ok   $(basename "$f") accepted"
  else fail "validate-ir refuses $(basename "$f"): $(head -3 "$tmp/validate.txt")"; fi
done

echo "== 5. invalid/: one rule each, as named by the file"
for f in "$here"/invalid/*.ir.json; do
  rule="$(basename "$f" | sed 's/--.*//')"
  if validate "$f" > "$tmp/validate.txt" 2>&1; then fail "validate-ir accepts $(basename "$f")"
  elif ! grep -q ": $rule " "$tmp/validate.txt"; then fail "validate-ir refuses $(basename "$f") but not for $rule: $(grep -o 'V-[A-Z]*-[0-9]' "$tmp/validate.txt" | sort -u | tr '\n' ' ')"
  else echo "ok   $(basename "$f"): $rule"; fi
  mine="$(judge validate "$f" 2>&1 | grep -o '^V-[A-Z]*-[0-9]' | sort -u | tr '\n' ' ')"
  case " $mine" in *" $rule "*) ;; *) fail "Spec2 does not report $rule on $(basename "$f") (it says: $mine)";; esac
done

echo "== 6. planted errors in copies of the expected documents"
plant() {   # <name> <sed script> <what>: the changed copy must be refused by validate-ir
  src="$here/expected/$1.ir.json"; dst="$tmp/planted-$1-$RANDOM.ir.json"
  sed "$2" "$src" > "$dst"
  cmp -s "$src" "$dst" && { fail "could not plant $3 in $1: the pattern is gone"; return; }
  if validate "$dst" > "$tmp/validate.txt" 2>&1; then fail "validate-ir accepts $1 with $3"; else echo "ok   $1 with $3 is refused ($(grep -o 'V-[A-Z]*-[0-9]' "$tmp/validate.txt" | sort -u | tr '\n' ' '))"; fi
}
plant Divs     '0,/"k":"check.divisor"/{/"k":"check.divisor"/d}' "a dropped check.divisor (V-DIV-1)"
plant Loops2   '0,/"k":"break","target":1/s/"k":"break","target":1/"k":"break","target":7/' "a break to a label that does not enclose it (V-LBL-2)"
if [ "$deep" = 1 ]; then
  plant Switches '0,/"keys": \["1"\]/s/"keys": \["1"\]/"keys": ["5"]/' "a case key out of order (V-SWITCH-1)"
  plant Outlines '0,/"outline":0/s/"outline":0/"outline":1/' "an outlined statement of an outline that does not exist (V-OUT-1)"
  plant Joins    '0,/"k":"assign","local":"s0"/{/"k":"assign","local":"s0"/d}' "a stack variable read where a path did not assign it (V-USE-2)"
fi
# a planted change of meaning that stays valid must be caught by the JVM comparison: Guards with one condition inverted
mkdir -p "$tmp/meaning"
sed '0,/"op":"icmple"/s/"op":"icmple"/"op":"icmpgt"/' "$here/expected/Guards.ir.json" > "$tmp/meaning/Guards.ir.json"
cmp -s "$here/expected/Guards.ir.json" "$tmp/meaning/Guards.ir.json" && fail "could not plant the inverted condition in Guards"
if judge fixture "$here/Guards.java" "$tmp/meaning/Guards.ir.json" "$tmp/meaning/work" > "$tmp/meaning.txt" 2>&1; then fail "the judge accepts Guards with an inverted condition"
else echo "ok   Guards with an inverted condition is caught ($(grep -c '^FAIL' "$tmp/meaning.txt") FAIL line(s): Relift2's bytes and the JVM)"; fi

echo "M2-T1a review: $fails failed"
if [ "$fails" = 0 ]; then echo "M2-T1a review fixtures: all ok"; else echo "M2-T1a review fixtures: FAILED" >&2; exit 1; fi
