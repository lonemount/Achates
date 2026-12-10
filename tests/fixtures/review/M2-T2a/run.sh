#!/usr/bin/env bash
# Reviewer fixtures for M2-T2a (the structurer, frontend/structure: docs/ir-spec.md section 13, 3.3 to 3.5, L14 to L20, 7). Usage:
#   tests/fixtures/review/M2-T2a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3, so this script is the evidence runner. The gate runs every
# check below on fewer inputs (M2-R1: a set has 60 CPU-seconds in the gate): 60 inputs for each method against the JVM
# (-Dinputs=60; 300 otherwise), 100,000 interpreter steps before an input counts as diverging and is skipped (-Dsteps; 500,000
# otherwise), 100 random programs and 150 and 40 random graphs (400, 600 and 150 otherwise), and the tools on
# a C1-only JVM with the serial collector (a third to a half less CPU on these short runs). `--deep` (make deep) runs
# everything at its full size with the JVM's defaults.
# It builds frontend/structure, frontend/lift and frontend/ir with Gradle (./gradlew: the gate
# orders a set that names gradlew after its own Gradle build), puts them and their pinned dependencies (gradle/libs.versions.toml,
# from a Gradle cache) on a class path with the M2-T1a review's tools (Relift2, Shapes, Spec2, Judge) and the M2-T1d review's
# generator (Gen), and runs tools/Structure.java, the reviewer's driver, which reaches the trusted code only through
# Lifter.liftDocument (with Structurer::structure as its callback, as the product's Lifting.document calls it: M4-R1), Lifter.liftBlocks
# and IrWriter.text:
#   1. the fixtures here: each .asm (assembled) and .java (javac -g) is lifted as achates extract lifts it (the run of 7.1: every
#      static method of the class, the closure on, the structurer asked about each method that steps 1 to 3 accept, M* over the
#      verdicts of both); the document must equal expected/<Name>.ir.json byte for byte (what the reviewer read against section 13
#      and 7.1 by hand, and what Relift2, the M2-T1a review's structurer written from the text alone, gives with its own 7.1),
#      equal Relift2's bytes, be valid and canonical under Spec2's rules, hold every statement of every block once, in order and
#      together, with at most one if or switch per terminator, one loop or block per block and one jump per arm (13.8), and agree
#      with the JVM under Spec2's interpreter of section 4 on edge and random inputs (the header's bounds apply; a callee runs in
#      the model). The structurer must have been asked once for each method the lifter translates, in id order, with the block
#      form Lifter.liftBlocks gives, and for no method refused at steps 1 to 3; a refused record of a method it was asked about
#      lists its answer exactly (one IRREDUCIBLE_CFG at the start of a block other than block 0, or none) and UNKNOWN_EXTERNAL
#      only of callees that are absent, refused or that no call node may name (7.1, V-CALL-1). Until M4-R1 the driver left out
#      every method refused at an invokestatic and gave Structurer.structure(List) the rest, which fails V-CALL-2 on a caller of an
#      irreducible callee (IrreducibleCallee.asm stops it; STATUS "Findings", M2-T1e's entry).
#   2. random programs (the M2-T1d review's Gen: structured, values held on the stack across joins and loop headers) and
#      random control-flow graphs of blocks (tools/Structure.java `graphs`: arbitrary gotos, branches, switches, trivial blocks,
#      cycles entered anywhere): the same checks; a graph is refused by the trusted code exactly when Relift2 refuses it, at
#      the same offset. 2,000 of each and 2,000 larger graphs were run for the review; the gate runs fewer.
#   3. nests of 400 ifs and of 66 loops from bytecode: outlined, valid, the same bytes as Relift2's, and the JVM.
#      Sizes (C2-T1zc, decision "C2-T1zb"; the person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the
#      generated test cases are closer to real life code and don't go too extreme which wastes resources"): the loop nest
#      was 400 loops, 2,000 statements; 66 loops (334 statements, two outlines, one cut inside the other) is the
#      cheapest nest in which an outline's own body passes the IR's nesting of 32 again. The if nest (414 statements)
#      is within the size envelope and stays. The purpose is kept: the structurer's outlining of deep nests.
#   4. planted errors: copies of expected documents with a label, a key, a line and a cut changed must be refused, so that
#      the comparison is not vacuous.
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
  command -v "$t" > /dev/null || { echo "M2-T2a review: FAIL $t is not on PATH" >&2; exit 1; }
done
if [ "$deep" = 1 ]; then jvm=(java -Xss256m); nrandom=400; ngraphs=600; ngraphs40=150
else jvm=(java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -Dinputs=60 -Dsteps=100000 -Xss256m); nrandom=100; ngraphs=150; ngraphs40=40; fi
t1a="$here/../M2-T1a"
t1d="$here/../M2-T1d"
[ -d "$t1a/tools" ] || { echo "M2-T2a review: FAIL no $t1a/tools (Relift2, Shapes, Spec2, Judge)" >&2; exit 1; }
[ -f "$t1d/tools/Gen.java" ] || { echo "M2-T2a review: FAIL no $t1d/tools/Gen.java" >&2; exit 1; }

echo "== building frontend/structure, frontend/lift and frontend/ir"
( cd "$root" && ./gradlew -q :frontend:structure:jar :frontend:lift:jar :frontend:ir:jar ) || { echo "M2-T2a review: FAIL gradle build failed" >&2; exit 1; }

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; jackson="$(version jackson)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() { for c in $caches; do f="$(find "$c/$1" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done; }
cp="$root/frontend/structure/build/libs/structure-0.1.0.jar:$root/frontend/lift/build/libs/lift-0.1.0.jar:$root/frontend/ir/build/libs/ir-0.1.0.jar"
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar org.ow2.asm "$m" "$asm")"; [ -n "$j" ] || { echo "M2-T2a review: FAIL $m-$asm.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
done
j="$(jar com.fasterxml.jackson.core jackson-core "$jackson")"; [ -n "$j" ] || { echo "M2-T2a review: FAIL jackson-core-$jackson.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"

javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$cp" -d "$tmp/tools" "$t1a"/tools/*.java "$t1d/tools/Gen.java" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M2-T2a review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
drive() { "${jvm[@]}" -cp "$cp:$tmp/tools" Structure "$@"; }
report() {   # <name> <log>: FAIL lines and the summary
  if grep -q '^FAIL' "$2" || ! grep -q ' 0 failed' "$2"; then grep -v '^ok   ' "$2" | head -40; fail "$1"; else echo "ok   $1 ($(grep -c '^ok   ' "$2") checks$(grep -q '^note' "$2" && echo ", $(grep -c '^note' "$2") note(s)"))"; grep '^note' "$2"; fi
}

echo "== 1. the fixtures here: trusted = expected/ = Relift2, valid, 13.8, the JVM"
for f in "$here"/*.asm; do
  n="$(basename "$f" .asm)"
  drive asm "$f" "$tmp/fx-$n" "$here/expected/$n.ir.json" > "$tmp/fx-$n.txt" 2>&1 &
done
for f in "$here"/*.java; do
  n="$(basename "$f" .java)"
  drive java "$f" "$tmp/fx-$n" "$here/expected/$n.ir.json" > "$tmp/fx-$n.txt" 2>&1 &
done
wait
for f in "$here"/*.asm "$here"/*.java; do
  n="$(basename "$f" | sed 's/\.[a-z]*$//')"
  report "$(basename "$f")" "$tmp/fx-$n.txt"
done

echo "== 2. random programs (M2-T1d's Gen) and random control-flow graphs, both structurers and the JVM"
drive random "$nrandom" 11 "$tmp/random" > "$tmp/random.txt" 2>&1 &
drive graphs "$ngraphs" 12 "$tmp/graphs" > "$tmp/graphs.txt" 2>&1 &
drive graphs "$ngraphs40" 13 "$tmp/graphs40" 40 > "$tmp/graphs40.txt" 2>&1 &
wait
report "$(grep '^random:' "$tmp/random.txt")" "$tmp/random.txt"
report "$(grep '^ok   graphs:' "$tmp/graphs.txt" | sed 's/^ok   //; s/: the trusted.*//')" "$tmp/graphs.txt"
report "$(grep '^ok   graphs:' "$tmp/graphs40.txt" | sed 's/^ok   //; s/: the trusted.*//') (up to 40 blocks)" "$tmp/graphs40.txt"

echo "== 3. nests of 400 ifs and 66 loops"
drive deep 400 66 "$tmp/deep" > "$tmp/deep.txt" 2>&1; report "deep nests" "$tmp/deep.txt"

echo "== 4. planted errors in copies of the expected documents"
plant() {   # <name> <ext> <sed script> <what>: the changed copy must not be accepted
  src="$here/expected/$1.ir.json"; dst="$tmp/planted-$1-$RANDOM.ir.json"
  sed "$3" "$src" > "$dst"
  cmp -s "$src" "$dst" && { fail "could not plant $4 in $1: the pattern is gone"; return; }
  if [ "$2" = asm ]; then drive asm "$here/$1.asm" "$tmp/plant-$1" "$dst" > "$tmp/plant.txt" 2>&1; else drive java "$here/$1.java" "$tmp/plant-$1" "$dst" > "$tmp/plant.txt" 2>&1; fi
  if grep -q '^FAIL' "$tmp/plant.txt"; then echo "ok   $1 with $4 is refused"; else fail "$1 with $4 is accepted"; fi
}
plant SwitchThreads asm '0,/"keys": \["0","2"\]/s/"keys": \["0","2"\]/"keys": ["0"]/' "a key dropped from a merged group"
plant LoopShapes asm '0,/{"k":"continue","target":1}/s/{"k":"continue","target":1}/{"k":"continue","target":2}/' "a continue of the wrong loop"
plant IfRule asm '0,/"op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"p0"}}/s/"op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"p0"}}/"op":"icmpne","left":{"k":"load","place":{"k":"local","name":"p0"}}/' "a negated condition"
plant Irreducible asm '0,/"at":13/s/"at":13/"at":16/' "a wrong offset of IRREDUCIBLE_CFG"
plant SwitchBreaks java '0,/"line":40/s/"line":40/"line":41/' "a wrong line"
plant Nest java '0,/{"k":"outlined","outline":1}/s/{"k":"outlined","outline":1}/{"k":"outlined","outline":2}/' "a cut numbered in another order"
plant IrreducibleCallee asm '0,/"detail":"review.IrreducibleCallee#callsCycle(II)I","at":2}/s/"detail":"review.IrreducibleCallee#callsCycle(II)I","at":2}/"detail":"review.IrreducibleCallee#cycle(I)I","at":2}/' "UNKNOWN_EXTERNAL naming its callee's callee (7.1)"

echo "M2-T2a review: $fails failed"
if [ "$fails" = 0 ]; then echo "M2-T2a review fixtures: all ok"; else echo "M2-T2a review fixtures: FAILED" >&2; exit 1; fi
