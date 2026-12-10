#!/usr/bin/env bash
# Reviewer fixtures for M4-T16b: docs/ir-spec.md 2.6 (rule 4 of the class set, the analysed classes, a class that cannot be
# written), L34's reach, section 7's rows, 10c's V-CLS-2 and the example m4-leaf, and frontend/ir's IrValidator.reached()
# (docs/reviews/M4-T16b.md). Usage:
#   tests/fixtures/review/M4-T16b/run.sh [<repo root>] [--deep]     (default: the current directory)
# Exit 0 when all pass. The judge is the text read a second time: tools/Probes16.java (hand-written documents with the
# verdict of 2.6, 7 and 10c), tools/ClassSet16.java (the class set of 2.6 over a universe of analysed classes, and the reach
# of V-CLS-2 as 10c states it, with the other readings for the power checks), tools/Review16.java (the driver: the probes
# through the M3-R2 set's Review.probe; the example m4-leaf against section 9, section 11 and the class files of its printed
# source; the reach against the validator on random records; the class set on random universes: the documents the lifter must
# write are valid and honest about leaf classes, the records it must not write are refused). --deep runs more random inputs
# (-Dinputs=N and -Dseed=S override).
#
# About 12 CPU s (the tools compile in 7, the JVM runs in 4). Needs java and javac (the pinned JDK 21) and the CLI's install
# (frontend/cli/build/install/achates/lib: ir, jackson-core, asm, asm-tree), which bin/achates --version builds when stale.
# What this set reads of the tree is in `reads` and README.md.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
deep=""
[ "${2:-}" = "--deep" ] && deep="--deep"
[ "${1:-}" = "--deep" ] && { deep="--deep"; root="$(pwd)"; }
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M4-T16b review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T16b review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir jackson-core asm asm-tree; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M4-T16b review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"

jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls" \
  "$here"/../M3-R2/tools/*.java "$here"/../M4-T1a/tools/Probes4.java "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M4-T16b review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
java "${jvm[@]}" -Xmx1000m ${ACHATES_REVIEW_JVM:-} -cp "$tmp/cls:$cp" review.Review16 "$root" $deep 2>&1 | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"
want=14
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M4-T16b review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M4-T16b review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
