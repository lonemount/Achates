#!/usr/bin/env bash
# Reviewer fixtures for M2-T3b (the emitter's control flow, frontend/emit: docs/ir-spec.md 3.3, 3.5, 4, 5; docs/naming.md
# "Control flow (M2)"; PLAN §6.3, D2, D7). Usage:
#   tests/fixtures/review/M2-T3b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3, so this script is the evidence runner. It takes the jars of
# frontend/emit, frontend/ir, frontend/value and frontend/own from the CLI's install (since M5-T10b: no Gradle output of a module is
# read), puts them and their pinned dependencies on a class path with the M2-T1a review's tools (Relift2, the
# spec-only lifter and structurer; Spec2, its validator and the interpreter of section 4) and the M2-T1d review's Gen
# (random verified bytecode), and runs tools/Emit.java, the reviewer's driver, which reaches the trusted code only through
# LeanEmitter.emit (and IrReader.read). Every package it writes is built by lake against lean/ and run in both modes of
# D2 (partial_fixpoint and fuel) unless said otherwise; every lifted method is run on edge and random inputs (the headers'
# bounds apply) and each output line must equal the interpreter of section 4 and, where there is one, the JVM. In fixpoint
# mode the package also passes M2-T3a's fixpoint check with F equal to the number of partial_fixpoint lines; the emission
# is deterministic; --split-files is refused; the text holds no word D7 forbids.
#   1. the Java fixtures here (javac -g, Relift2): loops with several exits, breaks and continues across loops, switches,
#      joins inside joins, deep nests (outlines), calls and recursion through loops and joins, zero-parameter methods,
#      names the emitter makes (jp1, tag1, ret1, sel1, fuel, ...), packages named fuel and jp1, a parameter p of p.P, 18
#      exits through nested blocks (Tags), 160 guarded returns in a row (Long, --deep only), overloads with loops;
#   2. the hand-written documents in ir/ (shapes javac does not produce: loops nothing leaves, outlines in loops in
#      outlines with continue and break of outer loops, tuples of longs and booleans, zero-parameter methods that loop);
#   3. random programs: tools/RandJava.java (structured Java source: labels, break/continue of any enclosing label,
#      switches with fall-through, calls, deep nests), fuel mode in the gate, and Gen (random bytecode with loops and
#      switches), --deep only since M4-T2a's A15; --deep runs 160 and 48 of them in both modes;
#   4. planted errors in the emitted text of Exits.java (an exit tag swapped, a live component replaced by a dummy, a
#      write lost in a join) and ir/ContOuter.json: each must build and some row must differ, so that the judge is not vacuous.
#   5. (M4-T4b reviewer step) review/M4-T4a's documents of M4 with a Java source as one package (tools/objpack.py), the product's
#      library built, its functions and its entries (tools/m4/BridgeJvm.java's bridge lines) against the JVM (Emit objects).
# The gate runs every kind of check on fewer inputs (M2-R1: a set has 60 CPU-seconds in the gate, and one Lean build of the
# fixtures is 10 of them in each mode): the Java fixtures in fixpoint mode (D2's first mode, with the fixpoint check), the five
# documents of ir/ merged into one package (Emit irpack) in fuel mode, 3 RandJava programs in fuel mode, 16 inputs
# for each method (-Dinputs=16; 60, 300, 60 and 40 otherwise), 100,000 interpreter steps before an input counts as diverging and
# is skipped (-Dsteps; 500,000 otherwise), and the planted error of ir/ContOuter.json in fixpoint mode, in one JVM (Emit
# multi), started after the fixtures' JVM ends: two JVMs at once account about half as much CPU again in the container (M4-T2a's
# A15: 75.2 CPU s alone with both at once, 51 for the same pieces one after the other). `--deep` (make deep) runs everything at
# its full size: the fixtures and the documents of ir/ in both modes, the documents one package each, Long.java, 160 RandJava
# and 48 Gen programs in both modes (Gen in the deep tier only since A15), every planted error (the fuel-mode plant of
# ir/ContOuter.json in the deep tier only since A15).
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac lake python3; do
  command -v "$t" > /dev/null || { echo "M2-T3b review: FAIL $t is not on PATH" >&2; exit 1; }
done
t1a="$here/../M2-T1a"; t1d="$here/../M2-T1d"
[ -d "$t1a/tools" ] || { echo "M2-T3b review: FAIL no $t1a/tools (Relift2, Spec2)" >&2; exit 1; }
[ -f "$t1d/tools/Gen.java" ] || { echo "M2-T3b review: FAIL no $t1d/tools/Gen.java" >&2; exit 1; }

echo "== building lean/ (the emit, ir, value and own jars are the CLI's install)"
lib="$root/frontend/cli/build/install/achates/lib"
mods=""
for m in emit ir value own; do
  j="$(ls "$lib"/$m-*.jar 2> /dev/null | head -1)"; [ -n "$j" ] || { echo "M2-T3b review: FAIL no $m jar in the CLI's install ($lib)" >&2; exit 1; }
  mods="$mods${mods:+:}$j"
done
( cd "$root/lean" && lake build AchatesExec AchatesProof ) > "$tmp/lake.txt" 2>&1 || { echo "M2-T3b review: FAIL lake build of lean/ failed" >&2; cat "$tmp/lake.txt" >&2; exit 1; }

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; jackson="$(version jackson)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() { for c in $caches; do f="$(find "$c/$1" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done; }
# since M3-T4b the emitter runs the checker: frontend/own is on its class path (docs/naming.md, "Arrays, narrow types and the checker (M3)")
cp="$mods"
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar org.ow2.asm "$m" "$asm")"; [ -n "$j" ] || { echo "M2-T3b review: FAIL $m-$asm.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
done
j="$(jar com.fasterxml.jackson.core jackson-core "$jackson")"; [ -n "$j" ] || { echo "M2-T3b review: FAIL jackson-core-$jackson.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"

javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$cp" -d "$tmp/tools" "$t1a"/tools/*.java "$t1d"/tools/Gen.java "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M2-T3b review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
# The driver's JVM keeps the JIT's defaults in both tiers: its time goes to the interpreter of section 4, which a C1-only JVM runs slower.
if [ "$deep" = 1 ]; then jvm=(java -Xss64m); else jvm=(java -Dinputs=16 -Dsteps=100000 -Xss64m); fi
emit() { ( cd "$root" && "${jvm[@]}" -cp "$cp:$tmp/tools" Emit "$@" ); }
report() {   # <name> <log>: FAIL lines and the summary
  if grep -q '^FAIL' "$2" || ! grep -q ' 0 failed' "$2"; then grep -v '^ok   ' "$2" | head -60; fail "$1"; else echo "ok   $1 ($(grep -c '^ok   ' "$2") packages, $(sed -n 's/.*(\([0-9]*\) rows run.*/\1/p' "$2") rows)"; fi
}

echo "== 0. the headers of the fixtures here"
if ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" fixtures lint "$here" > "$tmp/lint.txt" 2>&1; then
  echo "ok   $(grep -c 'valid' "$tmp/lint.txt" > /dev/null; tail -1 "$tmp/lint.txt")"
else
  fail "achates fixtures lint:"; cat "$tmp/lint.txt"
fi

echo "== 1-3. the Java fixtures, the documents in ir/, random programs (both lifters' readings, the JVM, Spec2's interpreter)"
# Long.java (160 nested elses, a 46 s Lean build in each mode) is a scale check whose failure is loud: the deep tier runs it.
javas=(); for f in "$here"/*.java; do [ "$(basename "$f")" = Long.java ] || javas+=("$f"); done
if [ "$deep" = 1 ]; then
  emit java fixpoint "$tmp/java-fp" "${javas[@]}" > "$tmp/java-fp.txt" 2>&1 &
  emit java fuel "$tmp/java-fuel" "${javas[@]}" > "$tmp/java-fuel.txt" 2>&1 &
  emit ir both "$tmp/ir" "$here"/ir/*.json > "$tmp/ir.txt" 2>&1 &
  emit java both "$tmp/long" "$here/Long.java" > "$tmp/long.txt" 2>&1 &
  emit randjava both "$tmp/rj" 160 10 8 > "$tmp/rj.txt" 2>&1 &
  emit random both "$tmp/gen" 48 7 12 > "$tmp/gen.txt" 2>&1 &
else
  # one JVM at a time (A15): the fixtures, then one JVM for the rest (Emit multi): the documents of ir/ as one package, the
  # RandJava programs, and the planted error of section 4 in ir/ContOuter.json (one method, two loops and an outline; a 2 s
  # build): a write lost before the back edge of loop 0 (fixpoint); it must build and some row must differ. The Gen programs
  # and the fuel-mode plant (a live component of loop 1's exit replaced by a dummy) run in the deep tier
  emit java fixpoint "$tmp/java-fp" "${javas[@]}" > "$tmp/java-fp.txt" 2>&1
  emit multi "$tmp/rest" -- irpack fuel "$here"/ir/*.json -- randjava fuel 3 10 3 \
    -- plants both "$here/ir/ContOuter.json" \
       fixpoint '(def q\.C\.f\.loop0[\s\S]*?)let s := _root_\.Java\.iadd s 100#32' '$1let s2 := _root_.Java.iadd s 100#32' > "$tmp/rest.txt" 2>&1
fi
wait
report "the Java fixtures here, fixpoint mode" "$tmp/java-fp.txt"
if [ "$deep" = 1 ]; then
  report "the Java fixtures here, fuel mode" "$tmp/java-fuel.txt"
  report "Long.java, both modes" "$tmp/long.txt"
  report "ir/*.json, both modes" "$tmp/ir.txt"
  report "$(grep '^randjava:' "$tmp/rj.txt" || echo randjava)" "$tmp/rj.txt"
  report "$(grep '^random:' "$tmp/gen.txt" || echo random)" "$tmp/gen.txt"
else
  report "ir/*.json as one document (fuel), $(grep '^randjava:' "$tmp/rest.txt" | sed 's/^randjava: //') (fuel), the planted error in ContOuter.json" "$tmp/rest.txt"
fi

echo "== 4. planted errors in the emitted text"
if [ "$deep" = 1 ]; then
  # ir/ContOuter.json, as in the gate
  emit plants both "$tmp/plants" "$here/ir/ContOuter.json" \
    fixpoint '(def q\.C\.f\.loop0[\s\S]*?)let s := _root_\.Java\.iadd s 100#32' '$1let s2 := _root_.Java.iadd s 100#32' \
    fuel '(def q\.C\.f\.loop1[\s\S]*?)\.ok \(s, k, 0\)' '$1.ok (0#32, k, 0)' > "$tmp/plants.txt" 2>&1
else
  grep '^ok   .*caught\|^plant \|^FAIL' "$tmp/rest.txt" > "$tmp/plants.txt"
fi
if [ "$deep" = 1 ]; then planted=2; what="a write lost in loop 0 (fixpoint) and a dummy component in loop 1's exit (fuel)"; else planted=1; what="a write lost in loop 0 (fixpoint; the fuel-mode plant is the deep tier's)"; fi
if [ "$(grep -c '^ok   .*caught' "$tmp/plants.txt")" = "$planted" ] && [ "$(grep -c '^plant ' "$tmp/plants.txt")" = "$planted" ] && ! grep -q '^FAIL' "$tmp/plants.txt"; then
  echo "ok   ContOuter.json with $what is caught"
else fail "the planted errors in ContOuter.json are not all caught ($planted planted):"; grep -v '^note' "$tmp/plants.txt" | head -10; fi
if [ "$deep" = 1 ]; then
  # Exits.java (12 methods, a 3 s build): the plants of the review, each in its own package
  plant() {   # <mode> <what> <regex> <replacement>: runs in the background; its log is $tmp/plant-<n>.txt
    n=$((n + 1)); echo "$2 ($1)" > "$tmp/plant-$n.what"
    emit plant "$1" "$tmp/plant-$n" "$here/Exits.java" "$3" "$4" > "$tmp/plant-$n.txt" 2>&1 &
  }
  n=0
  plant fixpoint "a swapped exit tag in contOuter.loop0" '(def rv\.Exits\.contOuter\.loop0[\s\S]*?)tag1 = 0 then' '$1tag1 = 1 then'
  plant fuel "a live component replaced by a dummy in breakTwo.loop1" '(def rv\.Exits\.breakTwo\.loop1[\s\S]*?)\.ok \(x, y, 1\)' '$1.ok (x, 0#32, 1)'
  plant fuel "a swapped exit tag in contOuter.loop0" '(def rv\.Exits\.contOuter\.loop0[\s\S]*?)tag1 = 0 then' '$1tag1 = 1 then'
  plant fixpoint "a live component replaced by a dummy in breakTwo.loop1" '(def rv\.Exits\.breakTwo\.loop1[\s\S]*?)\.ok \(x, y, 1\)' '$1.ok (x, 0#32, 1)'
  plant fixpoint "a write lost before a join in contOuter.loop0" '(def rv\.Exits\.contOuter\.loop0[\s\S]*?)let s := _root_\.Java\.iadd s 100#32' '$1let s2 := _root_.Java.iadd s 100#32'
  plant fuel "a write lost before a join in contOuter.loop0" '(def rv\.Exits\.contOuter\.loop0[\s\S]*?)let s := _root_\.Java\.iadd s 100#32' '$1let s2 := _root_.Java.iadd s 100#32'
  wait
  for k in $(seq 1 "$n"); do
    what="$(cat "$tmp/plant-$k.what")"
    if grep -q '^ok   .*caught' "$tmp/plant-$k.txt"; then echo "ok   Exits.java with $what is caught"; else fail "Exits.java with $what is not caught:"; grep -v '^note' "$tmp/plant-$k.txt" | head -10; fi
  done
fi

echo "== 5. M4-T4b reviewer step: documents of M4 end to end (the product's package built and run, against the JVM)"
# Emit learns the object forms: review/M4-T4a's hand-written documents that have a Java source (each in a package of its own) as one document
# (tools/objpack.py; the gate five, --deep the ten but LeafKind), emitted by the product in fixpoint mode (what `achates lean` writes; fuel's signatures take `fuel`, which the check
# module does not pass), its library built with no warning against lean/ (the library's bridge for objects: Bridge.Fmt, respondF), and run
# two ways in one check module: review/M4-T4a's lean/<stem>.lean `#eval`s call the generated functions and must print what
# java/<stem>/*/Check.java prints on the JVM, and tools/m4/BridgeJvm.java's bridge lines (constructors, object arguments and results,
# written receivers, narrow fields, a long field, a throw) go through each method's entry (`«#call»`, what `main` hands a line to) and must
# be the JVM's outcome line. LeafKind waits for M4-T16d (the checker on this branch's
# base takes its leaf class as open and rejects its methods); its values are review/M4-T4a's to judge until then.
t4a="$here/../M4-T4a"
op="$tmp/objpack"
# the gate builds the five documents the bridge lines call (one package; the library only, no executable); --deep the ten
stems=(WriteBack LoopRoot ThrowShapes CtorShapes Narrow)
[ "$deep" = 1 ] && stems=(WriteBack CopyOrder LoopRoot ThrowShapes CallShapes CtorShapes Narrow Overloads DropCall RegionRoot)
if python3 "$here/tools/objpack.py" "$t4a" "$op" "${stems[@]}" > "$tmp/objpack.txt" 2>&1; then
  srcs=(); while read -r dir cls; do srcs+=("$dir"/*.java); done < "$op/java.list"
  if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -g --release 21 -d "$op/jcls" "${srcs[@]}" "$here/tools/m4/BridgeJvm.java" > "$tmp/objjavac.txt" 2>&1; then
    classes=(); while read -r dir cls; do classes+=("$cls"); done < "$op/java.list"
    java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$op/jcls" BridgeJvm "$op/jvm.txt" "$op/bridge.tsv" "${classes[@]}"
    emit objects fixpoint "$tmp/objects" "$op/doc.ir.json" "$op/Check.lean" "$op/jvm.txt" "$op/bridge.tsv" > "$tmp/objects.txt" 2>&1
    report "review/M4-T4a's documents ${stems[*]} as one package: $(wc -l < "$op/jvm.txt") lines of values and $(wc -l < "$op/bridge.tsv") bridge lines" "$tmp/objects.txt"
  else cat "$tmp/objjavac.txt" | tail -5; fail "javac of review/M4-T4a's Java sources and tools/m4/BridgeJvm.java"; fi
else cat "$tmp/objpack.txt"; fail "tools/objpack.py"; fi

echo "M2-T3b review: $fails failed"
if [ "$fails" = 0 ]; then echo "M2-T3b review fixtures: all ok"; else echo "M2-T3b review fixtures: FAILED" >&2; exit 1; fi
