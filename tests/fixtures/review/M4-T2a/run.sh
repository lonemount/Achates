#!/usr/bin/env bash
# Reviewer fixtures for M4-T2a (the lifter for calls and the complete class-path index: docs/ir-spec.md 2.6 and its rule 4, L19 as M4
# amends it, L33, L34, 3.2.3, 7.1). Usage:
#   tests/fixtures/review/M4-T2a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes. The judge is tools/Review2a.java (with tools/Index2a.java, a second reading of 2.6 from the text,
# tools/Range2a.java, a second reading of 3.2.3, tools/Scenarios.java, the class paths and what the text gives for each, and
# tools/Build2a.java): it lifts with the product's Lifter.liftDocument over ClassPath.of (what `achates extract --closure` runs) on class
# paths that it builds (javac in process, ASM, jars), and judges
#   1. rule 4 of the class set on 37 class paths (a subclass that nothing references, nested, anonymous, local, in another directory or
#      jar, shadowed or shadowing, behind a chain, abstract, of a member of rule 2 or 3, inaccessible, an enum body, in a package called
#      META-INF.x, a class called module-info in a
#      package (directory, jar) and at the root (round 2), a class file below version 53.0 with the flag ACC_MODULE, which the JVM loads as
#      a class, and one at 53.0, which it does not (round 3), and at 52.1 (round 4: the major version decides); one that cannot be written, by its name (a '#', a space, a backslash in a jar entry), its fields or two levels down; one
#      beyond a class that is not on the path; a multi-release jar) and the exception classes whose names the value format cannot spell:
#      the class set is Index2a's and the text's, no record of kind class is a false leaf, the records' members are the class files', the
#      methods have the text's verdicts and the checker's status, the records are 7.1's run set, and the document is
#      expected/<name>.ir.json byte for byte;
#   2. L34 against the JVM (22 class sets): what the call returns on the JVM for an object of each concrete class is what the IR's target
#      returns, and the verdict (exact, cha, UNRESOLVED_DISPATCH, UNKNOWN_EXTERNAL) is the text's;
#   3. 3.2.3 and L19 (d): 31 methods whose narrow arguments the text decides; 360 random methods (tools/Fuzz2a.java, N seeds of 120 by
#      the environment variable ACHATES_REVIEW_FUZZ_SEEDS) whose linking must be Range2a's reading of the same body with an int callee; Range2a over every IR golden of the repository;
#   4. the index: a class file that cannot be parsed stops the run (in a directory, in a jar); module-info is no class, at the root or at
#      META-INF/versions/9/; a superclass cycle ends; a class of the user's called kotlin.jvm.internal.Intrinsics is no function of L29;
#      since M6-T2g's reviewer step (2.6's CP1 to CP4 and P2k, main's text since M6-T2a; tools/Index2a.java's `stop` is the second
#      reading): a versioned class file in a jar, multi-release or not (S22, S27, S28), or in a directory (I6) stops the run under CP1,
#      and a class file at another place than its name (I4) under CP4, each naming the element and the entry, with no document;
#   5. (round 1, the last check of the JVM) the checker's repair of F1 on a document whose method walks a list (tools/Checker2a.java): a
#      manifest within 10 CPU s of the process (the document before the repair: 0.1 s), with the text's verdicts;
#   6. (activation round 2) every manifest golden read again (tools/goldens4.py, after the JVM): the leaf rule (review/M4-T16c's second
#      reading) on `closed_world` and the open classes, a reason beyond them only as a class flow, the M4-T3a prototype's line on every
#      document it reads, eight planted manifests reported; --deep adds the heap against the value model on every accepted method.
#      M5-T1d's dry run: the prototype reads docs/ownership.md's M5 constants through tools/own5.py (S(F) roots, `statics`, section 8's
#      `extracted_constants`), and four more plants are reported once the activation's goldens read statics (notes before it).
#      M6-F5's second gate: both readings read docs/ownership.md section 3's class-name guard through tools/names6.py (a class whose binary
#      name is not ASCII identifier segments is open, before the fixed point), and six more plants: an acceptance of a method that names
#      such a class, directly and through a field, as the prototype without the guard writes it, in each reading; the guard after the
#      fixed point, in each reading.
#   7. (M6-T4c's reviewer step after the triage dry run) both readings of 6 read the closed class trees through tools/trees6.py:
#      docs/ir-spec.md 2.6.1's rule on the records (KS1), docs/ownership.md 3.1 (a variant a type by the final-class rule with a node as
#      its superclass and no field on its chain of nodes, a node a type when its whole tree is, KS7 at parameters and results, the flow into
#      a node, the narrowing, the test) and section 8's match trigger of `closed_world`; beside the goldens they read documents/Trees6.ir.json
#      (lifted from documents/src/Trees6.java with the entries in documents/Trees6.entries; --deep lifts it again and wants the same bytes)
#      with the manifest the product checker writes for it in this run; 25 plants: manifests the texts rule out (closed_world dropped at a
#      match or added at an injection alone, a typed node or a variant reported open, an injection reported as a class flow, a node
#      parameter or a class of an open tree accepted) and readings they rule out (the marks not read: a closed tree read as open; a node's
#      fields not read, or a node typed by the variants below it: an open tree read as closed; no match trigger; no KS7; in the prototype
#      no flow into a node, a narrowing as an ordinary flow, a test's operand a use), each reported; once M6-T4c's activation writes
#      review/M6-T4c's goldens, the plants take them first where they have the shape.
#      M6-T4e's reviewer step before round 1 brings 7 to M6-T4e's text (promise v4): KS7 is gone (a node a type at every ordinary class
#      boundary; a node's own method judged with its node-typed `this`; a node constructor entry UNSUPPORTED_TYPE of the node), a
#      node-typed field is judged in the fixed point (a cycle through nodes stays open), and section 8's named-node trigger replaces the
#      match trigger (a node local, parameter, result, field or own class lists `closed_world`; a variant alone does not). Trees6 gains a
#      node result, a node field (a holder, and a variant holding another tree's node), a node's own and static methods, its constructor
#      as an entry and a cycle between two trees; 35 plants: closed_world dropped at a named node or an injection alone, or added at a
#      variant alone; a typed node local, a variant or a node parameter or own method reported open (KS7's first form); an injection as a
#      class flow; a node constructor entry or a class of an open tree accepted; and the readings the text rules out (the marks, a node's
#      fields, the variants below, no node trigger, M6-T4c's match trigger, KS7's first form, a node-typed field open, and the prototype's
#      three), each reported.
#      M6-T4e's reviewer step after the triage dry run: a reason UNSUPPORTED_TYPE of a typed variant or node, with a line, is a class flow
#      where tools/trees6.py's `unequal_flows` finds one into that class at that line (3.1's "every other ordinary unequal-class flow";
#      a node receiver into a variant method's `this`, Round4eJ#callOne); Trees6 gains that shape (`nodeCallsVariant`), and six more
#      checks: the reason off its line, naming the node, the method accepted, and the readings `flowany` and `noflowtree`.
# LeafRule4.java is a marked fixture of this set, judged by the evidence since M4-T2a's activation (bddadedf) removed the set's waiting line.
# A finding of the review is a `FAIL FINDING` line (docs/reviews/M4-T2a.md: F2 to F13 are fixed, F13 in round 4; none is open); `want` is
# the number of `ok` lines, 70 since round 4, 80 since activation round 2, 86 since M6-T2g's reviewer step (five stop checks for three
# class sets and two notes), 90 on M6-F5's branch since its second gate (its six plants, and the four M5 plants, `ok` since M5-T1d's
# activation, which the floor had left out), 95 since main was merged into M6-F5 (both, counted on the merged set run alone), 97 since
# main was merged again after M6-G4-r (M6-G4's two document plants on DocStaticJoin; counted the same way), 98 since main was merged
# into M6-T1c after M6-F5 (M6-T1c's plant on a nullable return read without its flag, OwnNullReturnKt#maybe; counted the same way), 99
# since UnsupNelDetail's goldens (triage's 42052ceb3, after M6-T1c's activation): the prototype's lines are read with V-RSN-1's
# replacement, and one more plant, the checker's detail with N8's raw U+0085 (counted the same way), 125 since M6-T4c's reviewer step
# after the dry run (7: the line of the set's documents and 25 plants, the same count before and after M6-T4c's activation), 135 since
# M6-T4e's reviewer step before round 1 (7's 35 plants).
# About 12 CPU s, one JVM with one processor, then python3 (4 s).
# --deep runs 40 fuzz seeds and the heap check of 6 (about 5 min).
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

export PYTHONDONTWRITEBYTECODE=1
for t in java javac python3; do
  command -v "$t" > /dev/null || { echo "M4-T2a review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T2a review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in lift ir structure own asm asm-tree jackson-databind kotlin-stdlib; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M4-T2a review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$cp" -d "$tmp/cls" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M4-T2a review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
mkdir -p "$tmp/work"
fuzz=3; if [ "$deep" = 1 ]; then fuzz=40; fi
# The seeds go by an ACHATES_ variable, never by a JVM argument: since M5-T1-f1 every link reads L38.4's closed list over the JVM's
# input arguments, which a -Dfuzz=N fails (every link the tool's); L38.4 names the harness channels (decision "M5-T1-f1, the tool
# JVM's arguments", item 2).
ACHATES_REVIEW_FUZZ_SEEDS="$fuzz" java "${jvm[@]}" -Xmx1500m -Xss16m -cp "$tmp/cls:$cp" review.Review2a "$root" "$tmp/work" 2>&1 | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
goldens=(); if [ "$deep" = 1 ]; then goldens=(--deep); fi
# 7: the product checker's manifests of the set's documents, for this run (M6-T4c's reviewer step after the dry run)
mkdir -p "$tmp/docs"
for d in "$here"/documents/*.ir.json; do
  n="$(basename "$d" .ir.json)"
  ACHATES_NO_REBUILD=1 JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}" "$root/bin/achates" check "$d" --out "$tmp/docs/$n.manifest.json" > "$tmp/docs/$n.txt" 2>&1 \
    || { tail -3 "$tmp/docs/$n.txt"; echo "FAIL achates check on documents/$n.ir.json"; } | tee -a "$tmp/review.txt"
done
if [ "$deep" = 1 ]; then   # the documents are the lifter's: javac on documents/src, `achates extract --compiler javac --closure` with the entries beside each
  for src in "$here"/documents/src/*.java; do
    n="$(basename "$src" .java)"; ents=()
    while IFS= read -r id; do ents+=(--entry "$id"); done < "$here/documents/$n.entries"
    mkdir -p "$tmp/docs/$n-cls"
    if javac -J-XX:ActiveProcessorCount=1 -nowarn -d "$tmp/docs/$n-cls" "$src" > "$tmp/docs/$n-lift.txt" 2>&1 \
       && ACHATES_NO_REBUILD=1 ACHATES_CACHE="$tmp/docs/cache" "$root/bin/achates" extract --compiler javac --closure --classpath "$tmp/docs/$n-cls" --out "$tmp/docs/$n.ir.json" "${ents[@]}" >> "$tmp/docs/$n-lift.txt" 2>&1 \
       && cmp -s "$tmp/docs/$n.ir.json" "$here/documents/$n.ir.json"; then echo "ok   documents/$n.ir.json is the lifter's document of documents/src/$n.java ($(( ${#ents[@]} / 2 )) entries)"
    else tail -3 "$tmp/docs/$n-lift.txt"; echo "FAIL documents/$n.ir.json: javac and achates extract on documents/src/$n.java do not give its bytes"; fi | tee -a "$tmp/review.txt"
  done
fi
goldens+=(--docs "$here/documents" "$tmp/docs")
# --deep: the interpreters' runs of PitBoundsNegSize's sizeOverflow and sizeOverflowByte (each compiler) allocate without bound; under
# 3 GB of address space each is a MemoryError, a method the interpreters cannot run (counted), where an unbounded run met the lane's
# memory limit and was killed (M6-F5's second gate)
( if [ "$deep" = 1 ]; then ulimit -v 3000000; fi; python3 "$here/tools/goldens4.py" "${goldens[@]}" "$root" ) 2>&1 | tee -a "$tmp/review.txt"
[ "${PIPESTATUS[0]}" = 0 ] || status=1
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"; findings="$(grep -c '^FAIL FINDING ' "$tmp/review.txt")"
want=150   # M6-F1b reviewer step: four plants of object-methods (tools/objects6.py); C2-T1x reviewer step: the mutual-block bound's line and its four plants
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M4-T2a review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M4-T2a review fixtures: FAILED ($fails FAIL line(s), $findings of them FAIL FINDING, $oks ok of at least $want, exit $status)" >&2
exit 1
