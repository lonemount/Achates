#!/usr/bin/env bash
# Reviewer fixtures for M2-T1e (static calls, the closure and UNKNOWN_EXTERNAL in frontend/lift: docs/ir-spec.md L19, 7.1, section 5
# rule 5, section 7 step 4). Usage:
#   tests/fixtures/review/M2-T1e/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3, so this script is the evidence runner (about 30 s, less
# when the jars are built). The gate runs every check below on fewer inputs (M2-T13, as M2-R1 did for four sets: a set has 60
# CPU-seconds in the gate, decision "M2-S2" item 6): 60 inputs for each method in the comparison of section 4 with the JVM
# (-Dinputs=60 to Linked and to Blocks; 300 and 400 otherwise), 100,000 interpreter steps before an input counts as diverging and
# is skipped (-Dsteps; 500,000 otherwise), and the tools on a C1-only JVM with the serial collector (a third to a half less CPU
# on these short runs; the CLI the same way, through JAVA_OPTS, as the gate does). Every fixture, every block form, every linking
# case, every expected document and both plants run in the gate. `--deep` (make deep) runs everything at its full size with the
# JVM's defaults. It takes the jars of frontend/lift, frontend/structure and frontend/ir from the CLI's install (since M5-T10b:
# no Gradle output of a module is read; `cli loaded`, so it runs in its world in the gate), puts them and their pinned dependencies (gradle/libs.versions.toml, from a
# Gradle cache) on a class path with the M2-T1a review's tools (Relift2, Shapes, Spec2, Judge) and the M2-T1d review's Blocks,
# and runs tools/Linked.java, the reviewer's driver, which reaches the trusted code only through Lifter.liftDocument,
# Lifter.liftBlocks, BlockForm, Structurer::structure and IrWriter.text:
#   1. the documents: each .asm (assembled) and .java (javac -g) here is lifted with the closure (the run is every static method
#      with code of every class of the file: the fixture pipeline extracts a fixture with its closure, plan/M2-tasks.md M2-T2c)
#      through Lifter.liftDocument with the structurer; the bytes must equal expected/<Name>.ir.json and the bytes of this
#      review's second reading (Relift2's steps 1 to 3, then 7.1 with L19's linking as read from the text), be the same for the
#      entries in another order with one repeated, hold one record per method of the run set of 7.1 in the order of 2.1, be valid
#      and canonical under Spec2, and agree with the JVM under Spec2's interpreter of section 4 (the header's bounds apply); every
#      entry is then run on the JVM: a modeled method must link, and the notes say what the JVM does with the UNKNOWN_EXTERNAL ones.
#      Closure.asm is also lifted without the closure, the primary's methods as the run (expected/Closure.primary.ir.json).
#   2. the block form: each file through the M2-T1d review's Blocks (the trusted Lifter.liftBlocks printed as text, compared with
#      Relift2's block form method by method under 7.1 and L19's linking, bounded, and run against the JVM by an interpreter
#      that runs the callees); CallOrder's text must equal expected/CallOrder.blocks.txt byte for byte.
#   3. what no listing can say (tools/Linked.java `itf`): classes built with ASM for an InterfaceMethodref to an interface and
#      to a class, a Methodref to an interface, a private interface method, a class that is not public, a native callee, an
#      instance method named by invokestatic, a static method inherited by the class named, and a class on no class path: the
#      trusted verdict (with the closure) against L19 case by case, and against what this JVM does when the method runs.
#   4. the expected documents are accepted by `achates validate-ir` and by Spec2.
#   5. planted errors: a copy of an expected document with two arguments swapped, and one with a call moved before the check
#      that precedes it, must be refused, so that the comparison is not vacuous. Since M5-T2c step 4d also five copies of
#      expected/E2Rows.ir.json (E2Rows.asm: the admitted array rows of 7.2 E2 in callers that the scan refuses; no fixture marker),
#      each with one error in a record of M3, which the second reading must refuse (tools/Linked.java `scoped`).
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
  command -v "$t" > /dev/null || { echo "M2-T1e review: FAIL $t is not on PATH" >&2; exit 1; }
done
short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
if [ "$deep" = 1 ]; then jvm=(java -Xss64m); else jvm=(java "${short[@]}" -Dinputs=60 -Dsteps=100000 -Xss64m); export JAVA_OPTS="${JAVA_OPTS:-${short[*]}}"; fi
t1a="$here/../M2-T1a"
t1d="$here/../M2-T1d"
[ -d "$t1a/tools" ] || { echo "M2-T1e review: FAIL no $t1a/tools (Relift2, Shapes, Spec2, Judge)" >&2; exit 1; }
[ -f "$t1d/tools/Blocks.java" ] || { echo "M2-T1e review: FAIL no $t1d/tools/Blocks.java" >&2; exit 1; }

lib="$root/frontend/cli/build/install/achates/lib"
mods=""
for m in structure lift ir; do
  j="$(ls "$lib"/$m-*.jar 2> /dev/null | head -1)"; [ -n "$j" ] || { echo "M2-T1e review: FAIL no $m jar in the CLI's install ($lib)" >&2; exit 1; }
  mods="$mods${mods:+:}$j"
done

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; jackson="$(version jackson)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() { for c in $caches; do f="$(find "$c/$1" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done; }
cp="$mods"
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar org.ow2.asm "$m" "$asm")"; [ -n "$j" ] || { echo "M2-T1e review: FAIL $m-$asm.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
done
j="$(jar com.fasterxml.jackson.core jackson-core "$jackson")"; [ -n "$j" ] || { echo "M2-T1e review: FAIL jackson-core-$jackson.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"

javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$cp" -d "$tmp/tools" "$t1a"/tools/*.java "$t1d"/tools/*.java "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M2-T1e review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
linked() { "${jvm[@]}" -cp "$cp:$tmp/tools" Linked "$@"; }
blocks() { "${jvm[@]}" -cp "$cp:$tmp/tools" Blocks "$@"; }
judge() { "${jvm[@]}" -cp "$cp:$tmp/tools" Judge "$@"; }
validate() { ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" validate-ir "$@"; }
report() {   # <name> <log>: FAIL lines and the summary
  if grep -q '^FAIL' "$2" || ! grep -q ' 0 failed' "$2"; then grep -v '^ok   ' "$2" | head -40; fail "$1"; else echo "ok   $1 ($(grep -c '^ok   ' "$2") checks$(grep -q '^note' "$2" && echo ", $(grep -c '^note' "$2") note(s)"))"; grep '^note' "$2"; fi
}

if [ "$deep" = 1 ]; then echo "== --deep: 300 inputs a method (400 for the block form), 500,000 steps, the JVM's defaults"; else echo "== the gate's sizes: 60 inputs a method, 100,000 steps, a C1-only JVM (--deep for the full sizes)"; fi
echo "== 1. the documents: trusted (liftDocument, the closure) = expected/ = the second reading, valid, the JVM, every entry linked"
for f in "$here"/*.asm; do
  n="$(basename "$f" .asm)"
  linked doc asm "$f" "$tmp/doc-$n" "$here/expected/$n.ir.json" > "$tmp/doc-$n.txt" 2>&1 &
done
for f in "$here"/*.java; do
  n="$(basename "$f" .java)"
  linked doc java "$f" "$tmp/doc-$n" "$here/expected/$n.ir.json" > "$tmp/doc-$n.txt" 2>&1 &
done
linked doc asm "$here/Closure.asm" "$tmp/doc-Closure-primary" "$here/expected/Closure.primary.ir.json" primary > "$tmp/doc-Closure-primary.txt" 2>&1 &
wait
for f in "$here"/*.asm "$here"/*.java; do
  n="$(basename "$f" | sed 's/\.[a-z]*$//')"
  report "$(basename "$f")" "$tmp/doc-$n.txt"
done
report "Closure.asm without the closure (the primary's methods)" "$tmp/doc-Closure-primary.txt"

echo "== 2. the block form (M2-T1d's Blocks): trusted = Relift2 under 7.1 and L19, bounded, the JVM with callees"
for f in "$here"/*.asm; do
  n="$(basename "$f" .asm)"
  if [ -f "$here/expected/$n.blocks.txt" ]; then blocks asm "$f" "$here/expected/$n.blocks.txt" > "$tmp/bl-$n.txt" 2>&1 & else blocks asm "$f" > "$tmp/bl-$n.txt" 2>&1 & fi
done
for f in "$here"/*.java; do
  n="$(basename "$f" .java)"
  blocks java "$f" "$tmp/bl-$n" > "$tmp/bl-$n.txt" 2>&1 &
done
wait
for f in "$here"/*.asm "$here"/*.java; do
  n="$(basename "$f" | sed 's/\.[a-z]*$//')"
  report "blocks of $(basename "$f")" "$tmp/bl-$n.txt"
done

echo "== 3. InterfaceMethodref, a class that is not public, native, an instance method, an inherited static: L19 against the JVM"
linked itf "$tmp/itf" > "$tmp/itf.txt" 2>&1; report "L19 linking cases built with ASM" "$tmp/itf.txt"

echo "== 4. the expected documents under achates validate-ir and Spec2"
n=0
for f in "$here"/expected/*.ir.json; do
  n=$((n + 1))
  validate "$f" > "$tmp/validate.txt" 2>&1 || { fail "validate-ir refuses $(basename "$f"):"; cat "$tmp/validate.txt"; }
  mine="$(linked validate "$f" 2>&1 | grep -c '^V-')"   # M3-T1c: the records of M3 are the M3 validator's; Spec2 reads the rest
  [ "$mine" = 0 ] || fail "Spec2 reports $mine rule(s) on $(basename "$f")"
done
echo "   $n expected documents accepted by achates validate-ir and by Spec2"

echo "== 5. planted errors in copies of the expected documents"
plant() {   # <name> <python replacement> <what>: the changed copy must not be accepted as the trusted document
  src="$here/expected/$1.ir.json"; dst="$tmp/planted-$1-$RANDOM.ir.json"
  python3 -c "import sys; s=open(sys.argv[1]).read(); t=s.replace(*sys.argv[3].split('=>')); open(sys.argv[2],'w').write(t); sys.exit(0 if t!=s else 1)" "$src" "$dst" "$2" \
    || { fail "could not plant $3 in $1: the pattern is gone"; return; }
  linked doc asm "$here/$1.asm" "$tmp/plant-$1" "$dst" > "$tmp/plant.txt" 2>&1
  if grep -q '^FAIL.*differs from' "$tmp/plant.txt"; then echo "ok   $1 with $3 is refused"; else fail "$1 with $3 is accepted"; fi
}
plant CallOrder '"target":"review.CallOrder#two(II)I","args":[{"k":"load","place":{"k":"local","name":"t1"}},{"k":"load","place":{"k":"local","name":"t2"}}]=>"target":"review.CallOrder#two(II)I","args":[{"k":"load","place":{"k":"local","name":"t2"}},{"k":"load","place":{"k":"local","name":"t1"}}]' "two arguments swapped"
plant CallOrder '{"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"p1"}}},
        {"k":"assign","local":"t1","value":{"k":"call","target":"review.CallOrder#spin(I)I"=>{"k":"assign","local":"t1","value":{"k":"call","target":"review.CallOrder#spin(I)I","args":[{"k":"load","place":{"k":"local","name":"p0"}}]}},
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"p1"}}},
        {"k":"assign","local":"t1","value":{"k":"call","target":"review.CallOrder#spin(I)I"' "the call moved before the check"

# M5-T2c step 4d: E2's array rows as this reading decides them (Blocks.e2, Linked.compareScoped). E2Rows.asm has no fixture marker; its
# expected/ is the trusted document, checked by hand against 7.2 E2, L19 "Linking" and 7.1 (check 1 compares it with the second reading).
# Each copy below has one error in a record of M3, which the second reading must refuse (tools/Linked.java `scoped`, one JVM for all).
splants=(); swhat=()
splant() {   # <what> <id> <from> <to>: the copy with the one <from> of the record <id> replaced
  local dst="$tmp/splant-${#splants[@]}.ir.json"
  python3 -c '
import sys
s = open(sys.argv[1]).read()
i = s.index("\"id\": \"review.E2Rows#" + sys.argv[3] + "\",")
j = s.index("\n    }", i)
r = s[i:j]
open(sys.argv[2], "w").write(s[:i] + r.replace(sys.argv[4], sys.argv[5], 1) + s[j:])
sys.exit(0 if r.count(sys.argv[4]) == 1 else 1)' "$here/expected/E2Rows.ir.json" "$dst" "$2" "$3" "$4" || { fail "could not plant $1 in E2Rows: the pattern is gone"; return; }
  splants+=("$dst"); swhat+=("$1")
}
ue='{"code":"UNKNOWN_EXTERNAL","detail":'
splant "copyOf linked in a FLOAT caller written UNKNOWN_EXTERNAL" 'copyOfIFloat([IIF)[I' '{"code":"FLOAT","detail":"F"}' '{"code":"FLOAT","detail":"F"},
        '"$ue"'"java.util.Arrays#copyOf([II)[I","at":2}'
splant "a narrow fill linked in a MONITOR caller (L19: (a) to (c) alone) written UNKNOWN_EXTERNAL" 'fillBIntSync([BI)V' '{"code":"MONITOR"}' '{"code":"MONITOR"},
        '"$ue"'"java.util.Arrays#fill([BB)V","at":2}'
splant "a narrow fill linked in a FLOAT caller written UNKNOWN_EXTERNAL" 'fillZIntFloat([ZIF)V' '{"code":"FLOAT","detail":"F"}' '{"code":"FLOAT","detail":"F"},
        '"$ue"'"java.util.Arrays#fill([ZZ)V","at":2}'
splant "the arraycopy of a MONITOR caller linked (E2 item 3: no analysis)" 'copySync([I[I)V' '{"code":"MONITOR"},
        '"$ue"'"java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V","at":5}' '{"code":"MONITOR"}'
splant "the fill of a caller refused by 7.1 alone written UNKNOWN_EXTERNAL" 'fillThenUnknown([II)V' "$ue"'"java.lang.Math#floorMod(II)I","at":7}' \
  "$ue"'"java.util.Arrays#fill([II)V","at":2},
        '"$ue"'"java.lang.Math#floorMod(II)I","at":7}'
linked scoped asm "$here/E2Rows.asm" "$tmp/splant" ${splants[@]+"${splants[@]}"} > "$tmp/splant.txt" 2>&1
for i in "${!splants[@]}"; do
  if grep -q "^FAIL E2Rows.asm: the second reading differs from $(basename "${splants[$i]}") at " "$tmp/splant.txt"; then echo "ok   E2Rows with ${swhat[$i]} is refused by the second reading"
  else fail "E2Rows with ${swhat[$i]} is accepted by the second reading"; fi
done

echo "M2-T1e review: $fails failed"
if [ "$fails" = 0 ]; then echo "M2-T1e review fixtures: all ok"; else echo "M2-T1e review fixtures: FAILED" >&2; exit 1; fi
