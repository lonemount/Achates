#!/usr/bin/env bash
# Reviewer fixtures for M4-T2b: the checker for calls (frontend/own against docs/ownership.md sections 1, 4, 5.1 and 8; docs/reviews/M4-T2b.md).
# Usage:
#   tests/fixtures/review/M4-T2b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The judge is the text read a second time: tools/probes2b.py (hand-written IR documents with calls, each method with
# the verdict, the lists, the words and the summary of section 5.1 that the reviewer reads off the text), tools/Judge2b.java (the product
# checker in one JVM over them, with the summaries and the resolution's facts that no manifest shows), tools/judge2b.py (the expectations,
# the pin expected/probes.txt, the M4-T3a prototype as a second opinion with its differences pinned in expected/notes.txt, the JVM's heap
# against the value model with the product's write-backs on every accepted method, the M4-T3a set's fixtures against its pins, and random
# documents of the prototype's generator: the product and the prototype agree on every method, the heap and the model on every accepted
# one), tools/plants2b.py (the product with one rule of calls removed at a time, in a scratch copy: four plants in the gate, all 24 under
# --deep; each must change some expectation or the pin).
#
# About 30 CPU s in the gate (the driver's compile 2, the judge 9 with 60 random documents, four plants about 5 each); --deep takes 1500
# random documents and every plant (about 5 min). Needs python3, java and javac (the pinned JDK 21), the CLI's install
# (frontend/cli/build/install/achates/lib: ir, own, emit and what they load; bin/achates --version builds it when stale) and the prototype
# of docs/notes/ownership-m4. What this set reads is in `reads`.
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
  command -v "$t" > /dev/null || { echo "M4-T2b review: FAIL $t is not on PATH" >&2; exit 1; }
done
[ -d "$root/docs/notes/ownership-m4" ] || { echo "M4-T2b review: FAIL no $root/docs/notes/ownership-m4 (the prototype of M4-T3a)" >&2; exit 1; }
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T2b review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir own emit jackson-core; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M4-T2b review: FAIL no $j jar in $lib" >&2; exit 1; }
done

echo "== 0. the driver compiles (tools/Judge2b.java, in the package achates.own, against the install's jars)"
mkdir -p "$tmp/cls"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Judge2b.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M4-T2b review: FAIL the driver does not compile" >&2; exit 1; }

echo "== 1. the expectations, the pins, the prototype, the JVM against the model, the M4-T3a fixtures, random documents (tools/judge2b.py)"
d=""; [ "$deep" = 1 ] && d=--deep
if python3 "$here/tools/judge2b.py" --quiet $d "$here" "$tmp" "$tmp/cls:$lib/*" > "$tmp/judge.txt" 2>&1; then sed 's/^/   /' "$tmp/judge.txt"
else sed 's/^/   /' "$tmp/judge.txt"; fail "the judge (see above)"; fi
grep -q '^M4-T2b judge: .* 0 failures$' "$tmp/judge.txt" || fail "the judge did not end with 0 failures"

echo "== 2. the plants: the product with one rule of calls removed must be seen (tools/plants2b.py)"
all=""; [ "$deep" = 1 ] && all=--all
if python3 "$here/tools/plants2b.py" $all "$here" "$tmp" "$lib" > "$tmp/plants.txt" 2>&1; then sed 's/^/   /' "$tmp/plants.txt"
else sed 's/^/   /' "$tmp/plants.txt"; fail "the plants (see above)"; fi

if [ "$fails" = 0 ]; then echo "M4-T2b review fixtures: all ok"; exit 0; fi
echo "M4-T2b review fixtures: FAILED ($fails)" >&2
exit 1
