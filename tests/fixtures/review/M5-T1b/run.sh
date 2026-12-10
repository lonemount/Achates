#!/usr/bin/env bash
# Reviewer fixtures for M5-T1b: frontend/ir's constant records, static place and validator rules (docs/ir-spec.md 2.7, 3.1, 9, 9a)
# and frontend/own's `statics` rule and extracted_constants (docs/ownership.md 2, 4, 5, 5.1, 6, 8), with the emitter's stop until
# M5-T1c (docs/reviews/M5-T1b.md). Usage:
#   tests/fixtures/review/M5-T1b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The judge is the text read a second time: tools/Probes5.java (hand-written documents with the verdict of the
# text, run through the M3-R2 set's Review.probe: the validator; then the reader, the writer against that set's Canon2, which the
# M5-T1b reviewer step taught the constants member and the static place, and the round trip); tools/Own5.java (documents through
# OwnChecker.check, each pinned entry the text's); tools/Review5.java (the driver; also the records and the consumers, the CLI's
# check and lean among them). A line "FAIL FINDING" is a finding of the review: F1 (round 1) is the validator's V-USE-2 on a static
# place named like a local that is not yet assigned; F2 (round 1) is the JSON Schema resource's store, which takes a static place.
#
# No file here carries the fixture marker: the set waits with the constants tasks (STATUS.md, "Waiting fixtures") and is judged by
# this script alone. About 6 CPU s alone (the two sets' tools compile, one JVM, three CLI runs). Needs java and javac (the
# pinned JDK 21) and the CLI's install (frontend/cli/build/install/achates/lib), which bin/achates --version builds when stale.
# --deep adds the plants (tools/Plants5.java: 21 faults, one at a time, in copies of frontend/ir and frontend/own sources, each of which
# a child run of the checks must catch), about 30 CPU s. What this set reads of the tree is in `reads` and README.md.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M5-T1b review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T1b review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir own emit jackson-core; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M5-T1b review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"

jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls" "$here"/../M3-R2/tools/*.java "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T1b review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
java "${jvm[@]}" -Xmx1000m -cp "$tmp/cls:$cp" review.Review5 "$root" "$tmp/cli" 2>&1 | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
# the summary counts the checks, so a run cut short is a failure, not "all ok"
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"
want=11
if [ "$deep" = 1 ]; then
  # the power of the set: one fault at a time in a copy of a product source, which a child run must catch (tools/Plants5.java)
  echo "== 5. plants (--deep)" | tee -a "$tmp/review.txt"
  java "${jvm[@]}" -Xmx1000m -cp "$tmp/cls:$cp" review.Plants5 "$root" "$tmp/cls" "$tmp/plants" 2>&1 | tee -a "$tmp/review.txt"
  [ "${PIPESTATUS[0]}" = 0 ] || status=1
  oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"
  want=12
fi
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M5-T1b review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M5-T1b review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
