#!/usr/bin/env bash
# Reviewer fixtures for M3-R2: all of frontend/ir (the records, the reader on Jackson's streaming parser, the validator, the
# canonical writer), reviewed as trusted code (plan/M3-tasks.md, M3-R2; docs/reviews/M3-R2.md). Usage:
#   tests/fixtures/review/M3-R2/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The judge is docs/ir-spec.md read a second time: tools/Json2.java (the text, RFC 8259 and RFC 3629
# under V-SYN-1 and the nesting limit of section 9), tools/Canon2.java (the canonical bytes of section 9), tools/Probes.java
# (460 hand-written texts with the verdict the rules of sections 10 to 10c give them) and tools/Fuzz.java (rewrites,
# byte edits and tree edits of every valid document of the repository, judged by both readers, the validator on bytes and on
# the tree, the reader, the writer and Canon2). tools/Review.java drives them (see its header for the five checks); the
# three findings of round 1 are the lines that start with "FAIL FINDING".
#
# The gate reads a list that does not grow with the corpus (M5-t0cost-f2): of the IR goldens, the 400 that tools/Review.java's
# rule picks (gatePick: the smallest SHA-256 of "M3-R2:" and the path under tests/fixtures/expected/ir), and every document of
# the other directories (frontend/ir's valid and invalid examples, three review sets' expected/: they grow with the spec, not
# with the fixtures); the fuzz runs over the valid documents the gate read. --deep reads every golden, runs the fuzz with 40
# rewrites per seed instead of 4 and the chain of outlines at its full length (65,536 outlines). Every check runs in both.
# Sizes (C2-T1zc, decision "C2-T1zb"; the person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated
# test cases are closer to real life code and don't go too extreme which wastes resources"): check 5's two chains that are read
# as text came to about 800 statements (25 outlines of 31 switches, 400 outlines of one; they were 300 and 3,000). Its two long
# chains (32,768 and, under --deep, 65,536 outlines of 31 switches) are above the size envelope and stay: the purpose, that the
# validator walks the longest chain of outlines the rules allow, needs that size (README.md, "Sizes").
# About 21 CPU s in the gate alone (the tools compile in 5, on C1 with the serial collector; 56 before the bound, with 1,869
# goldens), --deep about 3 min.
# Needs java and javac (the pinned JDK 21) and the CLI's install (frontend/cli/build/install/achates/lib: the ir jar and the
# pinned jackson-core), which bin/achates --version builds when stale through ./gradlew, so the gate runs this set after its
# own Gradle build. What this set reads of the tree is listed in README.md ("What the set reads").
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M3-R2 review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M3-R2 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
cp=""
for j in ir jackson-core; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] || { echo "M3-R2 review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp${cp:+:}$f"
done

short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M3-R2 review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
if [ "$deep" = 1 ]; then jvm=(java -Xmx3500m); else jvm=(java "${short[@]}" -Xmx3000m); fi
"${jvm[@]}" -cp "$tmp/cls:$cp" review.Review "$root" $([ "$deep" = 1 ] && echo --deep) 2>&1 | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
# the summary counts the checks, so a run cut short is a failure, not "all ok"
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"
want=9; [ "$deep" = 1 ] && want=10
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M3-R2 review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M3-R2 review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
