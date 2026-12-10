#!/usr/bin/env bash
# Reviewer fixtures for M2-T1d (the lifter's block form, frontend/lift: docs/ir-spec.md L14 to L18, 13.1, 2.5). Usage:
#   tests/fixtures/review/M2-T1d/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3, so this script is the evidence runner. The gate runs every
# check below on fewer inputs (M2-R1: a set has 60 CPU-seconds in the gate): 100 inputs for each method against the JVM
# (-Dinputs=100; 400 for the blocks and 300 for Judge otherwise), 100,000 steps of Spec2's interpreter before an input counts as
# diverging and is skipped (-Dsteps; 500,000 otherwise), 300 and 100 random programs (1,500 and 500 otherwise), and the
# tools on a C1-only JVM with the serial collector (a third to a half less CPU on these short runs; the CLI the same way, through
# JAVA_OPTS, as the gate does). `--deep` (make deep) runs everything at its full size with the JVM's defaults.
# It takes the jars of frontend/lift and frontend/ir from the CLI's install (since M5-T10b: no Gradle output of a module is
# read; `cli loaded`, so it runs in its world in the gate), puts them and their pinned dependencies (gradle/libs.versions.toml, from a
# Gradle cache) on a class path with the M2-T1a review's tools (Relift2, Shapes, Spec2, Judge), and runs tools/Blocks.java,
# the reviewer's driver, which reaches the trusted code only through Lifter.liftBlocks and BlockForm:
#   1. the fixtures here: each .asm (assembled) and Names.java (javac -g) is lifted into blocks and printed as text; the
#      text must equal expected/<Name>.blocks.txt byte for byte; the block form of Relift2 (the M2-T1a review's second
#      lifter, taken before its structurer threads the jumps) must equal it; the blocks are run by the reviewer's
#      interpreter against the JVM on edge inputs (the header's bounds apply); numbering, arms, returns, names and depth
#      are checked on their own. The expected IR documents (expected/<Name>.ir.json, what `achates extract` must write
#      once the structurer exists) are what Relift2 gives, canonical, valid under Spec2 and under `achates validate-ir`,
#      and agree with the JVM under Spec2's interpreter (M2-T1a's Judge); IincBeforeStore's was written by hand first and
#      Relift2 gives the same bytes since this review taught it an iinc before the store of its slot.
#   2. the M2-T1a review's fixtures (its .asm and .java files) and the eight m2- examples of docs/ir-spec.md section 11,
#      through the same comparison (since M2-T1e the methods with calls too: L19's statements are printed, compared with
#      Relift2's under 7.1 and L19's linking as read from the text, and run by the interpreter, callees included).
#   3. random programs (tools/Gen.java): verified by the JVM, lifted by both lifters, compared, and run against the JVM;
#      class versions 52 (frames) and 49 (no frames). 30,000 and 10,000 were run for the review; the gate runs fewer.
#   4. goto_w and a far conditional branch (ASM rewrites `ifeq FAR` as `ifne; goto_w`): block offsets by arithmetic.
#   5. planted errors: a copy of an expected text with one arm changed, and a copy with a store dropped, must be refused, so
#      that the judge is not vacuous.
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
  command -v "$t" > /dev/null || { echo "M2-T1d review: FAIL $t is not on PATH" >&2; exit 1; }
done
short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
if [ "$deep" = 1 ]; then jvm=(java -Xss64m); n52=1500; n49=500; else jvm=(java "${short[@]}" -Dinputs=100 -Dsteps=100000 -Xss64m); n52=300; n49=100; export JAVA_OPTS="${JAVA_OPTS:-${short[*]}}"; fi
spec="$root/docs/ir-spec.md"
[ -f "$spec" ] || { echo "M2-T1d review: FAIL no $spec" >&2; exit 1; }
t1a="$here/../M2-T1a"
[ -d "$t1a/tools" ] || { echo "M2-T1d review: FAIL no $t1a/tools (Relift2, Shapes, Spec2, Judge)" >&2; exit 1; }

lib="$root/frontend/cli/build/install/achates/lib"
lift="$(ls "$lib"/lift-*.jar 2> /dev/null | head -1)"; ir="$(ls "$lib"/ir-*.jar 2> /dev/null | head -1)"
[ -n "$lift" ] && [ -n "$ir" ] || { echo "M2-T1d review: FAIL no lift or ir jar in the CLI's install ($lib)" >&2; exit 1; }

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; jackson="$(version jackson)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() { for c in $caches; do f="$(find "$c/$1" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done; }
cp="$lift:$ir"
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar org.ow2.asm "$m" "$asm")"; [ -n "$j" ] || { echo "M2-T1d review: FAIL $m-$asm.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
done
j="$(jar com.fasterxml.jackson.core jackson-core "$jackson")"; [ -n "$j" ] || { echo "M2-T1d review: FAIL jackson-core-$jackson.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"

javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$cp" -d "$tmp/tools" "$t1a"/tools/*.java "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M2-T1d review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
blocks() { "${jvm[@]}" -cp "$cp:$tmp/tools" Blocks "$@"; }
judge() { "${jvm[@]}" -cp "$cp:$tmp/tools" Judge "$@"; }
validate() { ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" validate-ir "$@"; }
report() {   # <name> <log>: FAIL lines and the summary
  if grep -q '^FAIL' "$2" || ! grep -q ' 0 failed' "$2"; then grep -v '^ok   ' "$2" | head -40; fail "$1"; else echo "ok   $1 ($(grep -c '^ok   ' "$2") checks$(grep -q '^note' "$2" && echo ", $(grep -c '^note' "$2") note(s)"))"; grep '^note' "$2"; fi
}

echo "== 1. the fixtures here: trusted blocks = expected/, = Relift2's blocks, = the JVM"
for f in "$here"/*.asm; do
  n="$(basename "$f" .asm)"
  blocks asm "$f" "$here/expected/$n.blocks.txt" > "$tmp/fx-$n.txt" 2>&1 &
done
for f in "$here"/*.java; do
  n="$(basename "$f" .java)"
  blocks java "$f" "$tmp/fx-$n" "$here/expected/$n.blocks.txt" > "$tmp/fx-$n.txt" 2>&1 &
done
wait
for f in "$here"/*.asm "$here"/*.java; do
  n="$(basename "$f" | sed 's/\.[a-z]*$//')"
  report "$(basename "$f")" "$tmp/fx-$n.txt"
done
# the expected documents: Relift2 reproduces them (Judge asm judges every .asm of a directory against expected/)
judge asm "$here" "$tmp/judgeasm" > "$tmp/judgeasm.txt" 2>&1; report "expected/*.ir.json of the .asm fixtures (Relift2, Spec2, the JVM)" "$tmp/judgeasm.txt"
judge fixture "$here/Names.java" "$here/expected/Names.ir.json" "$tmp/judgenames" > "$tmp/judgenames.txt" 2>&1; report "expected/Names.ir.json (Relift2, Spec2, the JVM)" "$tmp/judgenames.txt"
n=0
for f in "$here"/expected/*.ir.json; do
  n=$((n + 1))
  validate "$f" > "$tmp/validate.txt" 2>&1 || { fail "validate-ir refuses $(basename "$f"):"; cat "$tmp/validate.txt"; }
  mine="$(judge validate "$f" 2>&1 | grep -c '^V-')"
  [ "$mine" = 0 ] || fail "Spec2 reports $mine rule(s) on $(basename "$f")"
done
echo "   $n expected documents accepted by achates validate-ir and by Spec2"

echo "== 2. the M2-T1a review's fixtures and the m2- examples through both lifters and the JVM"
for f in "$t1a"/*.asm; do
  n="$(basename "$f" .asm)"
  blocks asm "$f" > "$tmp/t1a-$n.txt" 2>&1 &
done
for f in "$t1a"/*.java; do
  n="$(basename "$f" .java)"
  blocks java "$f" "$tmp/t1a-$n" > "$tmp/t1a-$n.txt" 2>&1 &
done
blocks examples "$spec" "$tmp/examples" > "$tmp/examples.txt" 2>&1 &
wait
for f in "$t1a"/*.asm "$t1a"/*.java; do
  n="$(basename "$f" | sed 's/\.[a-z]*$//')"
  report "M2-T1a/$(basename "$f")" "$tmp/t1a-$n.txt"
done
report "the m2- examples of section 11" "$tmp/examples.txt"

echo "== 3. random programs (tools/Gen.java), both lifters and the JVM"
blocks random "$n52" 101 "$tmp/rnd52" 52 > "$tmp/rnd52.txt" 2>&1 &
blocks random "$n49" 102 "$tmp/rnd49" 49 > "$tmp/rnd49.txt" 2>&1 &
wait
report "$(grep '^random:' "$tmp/rnd52.txt")" "$tmp/rnd52.txt"
report "$(grep '^random:' "$tmp/rnd49.txt")" "$tmp/rnd49.txt"

echo "== 4. goto_w and a far conditional branch"
blocks wide > "$tmp/wide.txt" 2>&1; report "goto_w" "$tmp/wide.txt"

echo "== 5. planted errors in copies of the expected texts"
plant() {   # <name> <ext> <sed script> <what>: the changed copy must not be accepted
  src="$here/expected/$1.blocks.txt"; dst="$tmp/planted-$1-$RANDOM.blocks.txt"
  sed "$3" "$src" > "$dst"
  cmp -s "$src" "$dst" && { fail "could not plant $4 in $1: the pattern is gone"; return; }
  if [ "$2" = asm ]; then blocks asm "$here/$1.asm" "$dst" > "$tmp/plant.txt" 2>&1; else blocks java "$here/$1.java" "$tmp/plant-$1" "$dst" > "$tmp/plant.txt" 2>&1; fi
  if grep -q '^FAIL' "$tmp/plant.txt"; then echo "ok   $1 with $4 is refused"; else fail "$1 with $4 is accepted"; fi
}
plant FlushReaders asm '0,/assign t4 := (load s1)/{/assign t4 := (load s1)/d}' "a dropped store of the flush"
plant NameOrder asm '0,/taken 2 fall 1/s/taken 2 fall 1/taken 1 fall 2/' "swapped arms"
plant Switches2 asm '0,/keys 1:1 2:2 3:1/s/keys 1:1 2:2 3:1/keys 1:1 2:1 3:1/' "a key to the wrong arm"
plant Names java '0,/line 54/s/line 54/line 55/' "a wrong line"
# a planted change of meaning in the class itself must be caught by the JVM comparison: FlushReaders with isub for iadd in the JVM's copy is
# not possible without a second listing, so the planted errors above are of the expected text; the JVM comparison's own power is shown by
# section 3 (random programs) and by the mutants of the builder's tests.

echo "== 6. the forms of M6 that Blocks prints, measures and keeps out of its interpreter (M6-T4b reviewer step; tools/M6Forms.java)"
"${jvm[@]}" -cp "$cp:$tmp/tools" M6Forms > "$tmp/m6forms.txt" 2>&1; report "the forms of M6 (3.2.4's test, 3.3's narrow) on hand-built nodes" "$tmp/m6forms.txt"

echo "M2-T1d review: $fails failed"
if [ "$fails" = 0 ]; then echo "M2-T1d review fixtures: all ok"; else echo "M2-T1d review fixtures: FAILED" >&2; exit 1; fi
