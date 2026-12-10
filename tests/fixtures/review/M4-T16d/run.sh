#!/usr/bin/env bash
# Reviewer fixtures for M4-T16d: the checker for leaf classes (frontend/own against docs/ownership.md sections 3 and 8 and
# docs/promise/assumptions.md sections 1 and 4; docs/reviews/M4-T16d.md). Usage:
#   tests/fixtures/review/M4-T16d/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The product runs under the M4-T2b set's driver (tools/Judge2b.java there). The judge is the text read a second
# time: tools/probes16d.py (hand-written IR documents, each method with the line the reviewer reads off the text), the M4-T16c set's
# cases (its tools/cases16.py: the routes of the leaf rule) and second reading (its tools/leaf16.py, the walker extended here to switch,
# block and outlines), the author's prototype (docs/notes/ownership-m4) on every document it reads, random documents of the prototype's
# leaf profile, and the JVM's heap against the value model with objects of classes outside the analysed classes (the adversarial
# question of M4-T16c's review: an activation that meets one with no `closed_world` in its manifest).
#
#   1. tools/judge16d.py: the expectations of the probes and the cases, their pins (expected/probes.txt, expected/cases.txt), the
#      second reading and the prototype on them, the heap with outside objects, and 60 random documents (1000 under --deep).
#   2. power of the reading: each misreading that the text rules out (leaf16.VARIANTS) makes step 1 fail on the probes and the cases;
#      the two that the IR makes equivalent (no-own-class: V-SIG-1; no-new: V-ASG-1) do not.
#   3. power against the product: tools/plants16d.py, the product's sources with one part of the leaf rule changed in a scratch copy;
#      each must change an expectation or a pinned line, and the two equivalent plants must change nothing (four in the gate, all
#      fourteen under --deep).
#   4. power of the heap check: with the plant noLeafTrigger first on the class path, the heap step finds runs that meet an outside
#      object without the word, and forced places in methods without it.
#
# About 30 CPU s in the gate. Needs python3, java and javac (the pinned JDK 21), the CLI's install (frontend/cli/build/install/achates/lib:
# ir, own, emit and what they load; bin/achates --version builds it when stale), the prototype of docs/notes/ownership-m4, and the tools
# of the review sets M4-T2b and M4-T16c. What this set reads is in `reads`.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
export PYTHONDONTWRITEBYTECODE=1 ACHATES_ROOT="$root"

for t in python3 java javac; do
  command -v "$t" > /dev/null || { echo "M4-T16d review: FAIL $t is not on PATH" >&2; exit 1; }
done
[ -d "$root/docs/notes/ownership-m4" ] || { echo "M4-T16d review: FAIL no $root/docs/notes/ownership-m4 (the prototype)" >&2; exit 1; }
for f in M4-T2b/tools/Judge2b.java M4-T2b/tools/docs2b.py M4-T2b/tools/compare2b.py M4-T16c/tools/leaf16.py M4-T16c/tools/cases16.py; do
  [ -f "$root/tests/fixtures/review/$f" ] || { echo "M4-T16d review: FAIL no tests/fixtures/review/$f" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T16d review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir own emit jackson-core; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M4-T16d review: FAIL no $j jar in $lib" >&2; exit 1; }
done

echo "== 0. the driver compiles (the M4-T2b set's tools/Judge2b.java, in the package achates.own, against the install's jars)"
mkdir -p "$tmp/cls"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$lib/*" -d "$tmp/cls" "$root/tests/fixtures/review/M4-T2b/tools/Judge2b.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M4-T16d review: FAIL the driver does not compile" >&2; exit 1; }

echo "== 1. the probes, the cases, the second reading, the prototype, the heap with outside objects, random documents (tools/judge16d.py)"
d=""; [ "$deep" = 1 ] && d=--deep
if python3 "$here/tools/judge16d.py" --quiet $d "$here" "$tmp" "$tmp/cls:$lib/*" > "$tmp/judge.txt" 2>&1; then sed 's/^/   /' "$tmp/judge.txt"
else sed 's/^/   /' "$tmp/judge.txt"; fail "the judge (see above)"; fi
grep -q '^M4-T16d judge: .* 0 failures$' "$tmp/judge.txt" || fail "the judge did not end with 0 failures"

echo "== 2. power of the reading: the misreadings fail on the probes and the cases, the equivalent readings do not"
for v in ext-ignored super-ignored kind-final-only no-ctor-receiver no-locals no-fields no-callees direct-callees static-own-class; do
  if python3 "$here/tools/judge16d.py" --quiet --reuse --no-random --no-heap --variant "$v" "$here" "$tmp" "$tmp/cls:$lib/*" > "$tmp/var-$v.txt" 2>&1; then fail "the reading $v is seen by no probe or case"
  else echo "   variant $v: seen ($(grep -c '^FAIL' "$tmp/var-$v.txt") lines)"; fi
done
for v in no-own-class no-new; do
  if python3 "$here/tools/judge16d.py" --quiet --reuse --no-random --no-heap --variant "$v" "$here" "$tmp" "$tmp/cls:$lib/*" > "$tmp/var-$v.txt" 2>&1; then echo "   variant $v: equivalent on every probe and case"
  else fail "the reading $v, which the IR makes equivalent, differs:"; grep '^FAIL' "$tmp/var-$v.txt" | head -3; fi
done

echo "== 3. power against the product: the plants (tools/plants16d.py)"
all=""; [ "$deep" = 1 ] && all=--all
if python3 "$here/tools/plants16d.py" $all "$here" "$tmp" "$lib" > "$tmp/plants.txt" 2>&1; then sed 's/^/   /' "$tmp/plants.txt"
else sed 's/^/   /' "$tmp/plants.txt"; fail "the plants (see above)"; fi

echo "== 4. power of the heap check: the plant noLeafTrigger is met by outside objects without the word"
if pcls="$(python3 "$here/tools/plants16d.py" --build noLeafTrigger "$here" "$tmp" "$lib" 2>&1)"; then
  if python3 "$here/tools/judge16d.py" --power-heap "$here" "$tmp" "$pcls:$tmp/cls:$lib/*" > "$tmp/power.txt" 2>&1; then echo "   $(tail -1 "$tmp/power.txt")"
  else tail -3 "$tmp/power.txt" | sed 's/^/   /'; fail "the heap check does not see the plant noLeafTrigger"; fi
else echo "$pcls" | sed 's/^/   /'; fail "the plant noLeafTrigger does not build"; fi

if [ "$fails" = 0 ]; then echo "M4-T16d review fixtures: all ok"; exit 0; fi
echo "M4-T16d review fixtures: FAILED ($fails)" >&2
exit 1
