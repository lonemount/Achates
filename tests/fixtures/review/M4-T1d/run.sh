#!/usr/bin/env bash
# Reviewer fixtures for M4-T1d: the checker for objects (frontend/own against docs/ownership.md sections 3 to 6 and 8; docs/reviews/M4-T1d.md).
# Usage:
#   tests/fixtures/review/M4-T1d/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The judge is the text read a second time: tools/probes1d.py (hand-written IR documents, each with the verdict,
# the lists, the words, the hazards and the shapes of section 5.1 that the reviewer reads off the text), tools/Judge1d.java (the
# product checker in one JVM over them, with the shapes and the resolution's facts that no manifest shows), tools/compare1d.py and
# tools/judge1d.py (the expectations, the pin expected/probes.txt, the M4-T3a prototype as a third opinion, the JVM's heap against the
# value model on every accepted method, the prototype's planted faults as a power check; the prototype's differences from the product
# are expected/notes.txt line by line; M4-T16c's leaf rule left a group there that M4-T16d's review emptied), tools/plants1d.py (the product with one rule
# removed at a time, in a scratch copy: six plants in the gate, all 24 under --deep; each must change some expectation or the pin).
#
# About 20 CPU s in the gate (the driver compiles in 1, runs in 1; the judge 2; six plants 3 each). Needs python3, java and javac (the
# pinned JDK 21), the CLI's install (frontend/cli/build/install/achates/lib: ir, own, emit and what they load; bin/achates --version builds
# it when stale) and the prototype of docs/notes/ownership-m4 (its builder writes the documents). What this set reads is in `reads`.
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
export PYTHONDONTWRITEBYTECODE=1 ACHATES_ROOT="$root"

for t in python3 java javac; do
  command -v "$t" > /dev/null || { echo "M4-T1d review: FAIL $t is not on PATH" >&2; exit 1; }
done
[ -d "$root/docs/notes/ownership-m4" ] || { echo "M4-T1d review: FAIL no $root/docs/notes/ownership-m4 (the prototype of M4-T3a, whose builder writes the documents)" >&2; exit 1; }
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T1d review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir own emit jackson-core; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M4-T1d review: FAIL no $j jar in $lib" >&2; exit 1; }
done

echo "== 0. the driver compiles (tools/Judge1d.java, in the package achates.own, against the install's jars)"
mkdir -p "$tmp/cls"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Judge1d.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M4-T1d review: FAIL the driver does not compile" >&2; exit 1; }

echo "== 1. the expectations, the pin, the prototype, the JVM against the model, the prototype's faults (tools/judge1d.py)"
faults=gate; [ "$deep" = 1 ] && faults=all
if python3 "$here/tools/judge1d.py" --quiet --faults "$faults" "$here" "$tmp" "$tmp/cls:$lib/*" > "$tmp/judge.txt" 2>&1; then sed 's/^/   /' "$tmp/judge.txt"
else sed 's/^/   /' "$tmp/judge.txt"; fail "the judge (see above)"; fi
notes="$(grep -c '^note ' "$tmp/judge.txt")"
pinned="$(grep -c -E '^standing ' "$here/expected/notes.txt")"
[ "$notes" = "$pinned" ] || fail "the prototype differs from the product on $notes lines, not the $pinned of expected/notes.txt (the standing ones of docs/reviews/M4-T1d.md)"
grep -q "^ok   the prototype's $pinned differences are expected/notes.txt line by line" "$tmp/judge.txt" || fail "the prototype's differences are not expected/notes.txt line by line"
grep -q '^M4-T1d judge: .* 0 failures$' "$tmp/judge.txt" || fail "the judge did not end with 0 failures"

echo "== 2. the plants: the product with one rule removed must be seen (tools/plants1d.py)"
all=""; [ "$deep" = 1 ] && all=--all
if python3 "$here/tools/plants1d.py" $all "$here" "$tmp" "$lib" > "$tmp/plants.txt" 2>&1; then sed 's/^/   /' "$tmp/plants.txt"
else sed 's/^/   /' "$tmp/plants.txt"; fail "the plants (see above)"; fi

if [ "$fails" = 0 ]; then echo "M4-T1d review fixtures: all ok"; exit 0; fi
echo "M4-T1d review fixtures: FAILED ($fails)" >&2
exit 1
