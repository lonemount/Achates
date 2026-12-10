#!/usr/bin/env bash
# Reviewer fixtures for M4-R2 (the whole checker, docs/ownership.md; docs/reviews/M4-R2.md). Usage:
#   tests/fixtures/review/M4/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The fixtures of this directory are the reviewer's attacks on the checker, as fixtures of the standard
# format: the sharing rejects with a witness each (ShareStores, ShareReturns, ShareArgs, KShare), the cautious rejects (Rejects,
# KRejects) and the accepts beside them (Accepts, KAccepts). They wait under the M4-R2 line of STATUS.md and are judged by the
# product like any fixture once the line is Done (the builder-trusted step writes their goldens and evidence results). Until
# then, and in every gate after, this script judges them in a scratch root of milestone M4 with no waiting line:
#   1. tools/Judge.java (one JVM): every method of every fixture's class files, under each compiler the fixture names, through
#      the CLI's own `extract --closure` and `check`; the manifest, one line per method (verdict, reason codes with details and
#      lines, reads, writes, the result's kind, `closed_world`, the number of callees), byte for byte against
#      expected/<Stem>.<compiler>.txt, the reviewer's reading of the text; and each judged part of the header (verdict, codes)
#      against the manifest's entry.
#   2. `achates evidence` on the fixtures with a REJECT part (an ACCEPT part of one is of milestone M6, deferred in the scratch
#      root: KRejects' KRHold#<init>, accepted since M6-T1c's flags): the verdict and reasons against the manifest, and each
#      witness under the heap-shape monitor, which must show the sharing (checks 1, 3 and 5 of PLAN section 9.2) in an
#      activation of each method with a sharing code. A method the checker accepts that shares would fail here twice: the
#      header's REJECT against the manifest's ACCEPTED, and the monitor's finding against the accept.
#   3. --deep: `achates evidence` on the fixtures with an ACCEPT part too (the differential: Lean build, the JVM, the monitor on
#      every input; the real root, so KRejects' ACCEPT part of M6 is judged with its REJECT parts).
# Needs java and javac (the pinned JDK 21), bin/achates and the CLI's install (frontend/cli/build/install/achates/lib: the
# jars, ASM, ECJ and kotlinc). JVMs run with -XX:ActiveProcessorCount=1, one at a time. About 40 CPU s in the gate (the three
# compilers' builds of eight files, memoized by the fixture store; the judge; the witnesses).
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
pin="${PIN:-0}"      # PIN=1: the reviewer rewrites the pins (never in the gate)

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M4-R2 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M4-R2 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M4-R2 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
lib="$root/frontend/cli/build/install/achates/lib"
[ -f "$lib/own-0.1.0.jar" ] || { echo "M4-R2 review: FAIL the CLI's install has no own jar under $lib" >&2; exit 1; }
one=-XX:ActiveProcessorCount=1
jvm=(java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData "$one")

# The scratch root: versions.toml, the Lean toolchain, a STATUS.md of milestone M4 with no waiting line, and the fixtures.
r="$tmp/root"
mkdir -p "$r/tests/fixtures/review/M4" "$r/lean"
cp "$root/versions.toml" "$r/"; cp "$root/lean/lean-toolchain" "$r/lean/"
printf '# STATUS\n\n**Milestone:** M4\n\n## Waiting fixtures\n\n## Needs a human\n' > "$r/STATUS.md"
cp "$here"/*.java "$here"/*.kt "$r/tests/fixtures/review/M4/"
cache="${ACHATES_CACHE:-$root/.achates-cache}"

echo "== 0. the fixtures build under javac, ECJ and kotlinc (achates fixtures build, a scratch root of milestone M4)"
if "$achates" fixtures build --root "$r" --out "$r/build/fixtures" --cache "$cache" > "$tmp/build.txt" 2>&1 && grep -q ' 0 error(s)' "$tmp/build.txt"; then
  tail -1 "$tmp/build.txt" | sed 's/^/   /'
else tail -8 "$tmp/build.txt" | sed 's/^/   /'; fail "fixtures build"; echo "M4-R2 review fixtures: FAILED" >&2; exit 1; fi

echo "== 1. every method of every fixture through extract and check, against the pins and the headers (tools/Judge.java)"
mkdir -p "$tmp/cls"
if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC "-J$one" -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Judge.java" > "$tmp/javac.txt" 2>&1; then
  if "${jvm[@]}" -Xmx1200m -Xss16m -cp "$tmp/cls:$lib/*" review.Judge "$r/build/fixtures" "$here" "$tmp/judge" "$here/expected" $([ "$pin" = 1 ] && echo --update) > "$tmp/judge.txt" 2>&1; then sed 's/^/   /' "$tmp/judge.txt"
  else sed 's/^/   /' "$tmp/judge.txt"; fail "the judge (see above)"; fi
else cat "$tmp/javac.txt"; fail "tools/Judge.java does not compile"; fi

echo "== 2. the REJECT fixtures through achates evidence: verdicts, reasons and the witnesses under the monitor"
rej=()
for f in "$here"/*.java "$here"/*.kt; do grep -q '^// verdict: REJECT' "$f" && rej+=("tests/fixtures/review/M4/$(basename "$f")"); done
if ( cd "$r" && "$achates" evidence --root "$r" --built "$r/build/fixtures" --cache "$cache" --show 0 --verbose "${rej[@]}" > "$tmp/evidence.txt" 2>&1 ); then
  grep -c 'pass' "$tmp/evidence.txt" | sed 's/^/   parts that pass: /'; tail -1 "$tmp/evidence.txt" | sed 's/^/   /'
else grep -v ': monitor pass\|: none pass' "$tmp/evidence.txt" | sed 's/^/   /'; fail "achates evidence on the REJECT fixtures"; fi
n="$(grep -c ' pass: witness ' "$tmp/evidence.txt")"
[ "$n" -ge 50 ] || fail "only $n monitor witness runs passed (the set has at least 50: each sharing part under each of its compilers)"

if [ "$deep" = 1 ]; then
  echo "== 3. --deep: the ACCEPT fixtures through achates evidence (the differential and the monitor; the real root, --with-waiting, for its lean/ tree)"
  acc=()
  for f in "$here"/*.java "$here"/*.kt; do grep -q '^// verdict: ACCEPT' "$f" && acc+=("tests/fixtures/review/M4/$(basename "$f")"); done
  if ( cd "$root" && "$achates" evidence --with-waiting --root "$root" --built "$r/build/fixtures" --cache "$cache" --show 0 --verbose "${acc[@]}" > "$tmp/evidence-acc.txt" 2>&1 ); then
    tail -1 "$tmp/evidence-acc.txt" | sed 's/^/   /'
  else grep -v ' pass' "$tmp/evidence-acc.txt" | tail -30 | sed 's/^/   /'; fail "achates evidence on the ACCEPT fixtures"; fi
fi

echo "M4-R2 review: $fails failed"
if [ "$fails" = 0 ]; then echo "M4-R2 review fixtures: all ok"; else echo "M4-R2 review fixtures: FAILED" >&2; exit 1; fi
