#!/usr/bin/env bash
# Reviewer fixtures for M4-T1a: the IR text for objects, calls and exceptions (docs/ir-spec.md as M4-T1a wrote it) and
# frontend/ir as M4-T1b brought it to the text, with the guards of the consumers (docs/reviews/M4-T1a.md). Usage:
#   tests/fixtures/review/M4-T1a/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The judge is the text read a second time: tools/Probes4.java (hand-written documents with the verdict
# of sections 1, 2, 3, 7, 9 and 10 to 10c), run through the M3-R2 set's Review.probe (the validator; then the reader, the
# writer against that set's Canon2, which this review extended to classes, field, new, throw and dispatch, and the round trip);
# tools/Review4.java (the driver: the probes, the examples m4-* against Canon2, the consumers' stop on a construct of M4 through
# OwnChecker and LeanEmitter, the structurer's stop on a block form). The findings of round 1 (fixed in round 2) stay as pins: a line
# "FAIL FINDING" would be their regression; the round 2 parts are the probes and checks named "round 2".
#
# About 15 CPU s (the two sets' tools compile in 6, the JVM runs in 8). Needs java and javac (the pinned JDK 21) and the CLI's
# install (frontend/cli/build/install/achates/lib: ir, own, emit, structure, lift, jackson-core and what they load), which
# bin/achates --version builds when stale. What this set reads of the tree is in `reads` and README.md.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M4-T1a review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T1a review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir own emit structure lift jackson-core; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M4-T1a review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"

jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls" "$here"/../M3-R2/tools/*.java "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M4-T1a review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
java "${jvm[@]}" -Xmx1500m -cp "$tmp/cls:$cp" review.Review4 "$root" 2>&1 | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"
want=30
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M4-T1a review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M4-T1a review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
