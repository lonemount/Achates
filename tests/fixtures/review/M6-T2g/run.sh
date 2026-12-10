#!/usr/bin/env bash
# Reviewer fixtures for M6-T2g, rounds 1 to 3 (docs/reviews/M6-T2g.md, "Round 1" to "Round 3"): the class-path index of docs/ir-spec.md 2.6
# (CP1 to CP4, "One reading", P2k, "Stops and their order") against the pinned JVM, through bin/achates extract and check.
# Usage, from anywhere:
#   tests/fixtures/review/M6-T2g/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when every check of tools/review2g.py is ok:
#   F2: a module descriptor at a path that no binary name has (p/q.A.class, p.q/A.class, p.q.A.class, and the same beneath
#       META-INF/versions/9/) changes neither the JVM's answer nor the run's outcome (class records, stops, manifest);
#   F3: a first element's CP4 stop is the diagnostic before a later element that cannot be read, whatever that file's size;
#   F4: in one directory, a class file's CP4 stop is the diagnostic before a link that loops, a subdirectory that cannot be
#       listed or one whose entries cannot be stat'ed at a later path in UTF-8 order (and, the controls, that failure when its
#       path sorts first); round 3: zz.class before a subdirectory zz that cannot be listed (a failure precedes the paths
#       beneath it, not its own path's siblings).
# No file carries the fixture marker: the checks are of the index, judged by the JVM and by the run without the planted file.
# About 31 CPU s (javac three times, twenty-three bin/achates runs, eight small JVMs).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'chmod -R u+rwX "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-T2g review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T2g review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
export ACHATES_CACHE="${ACHATES_CACHE:-$tmp/cache}"

mkdir -p "$tmp/cls" "$tmp/wit" "$tmp/md"
echo "== compile java/p/q/*.java and java/Witness2g.java (javac), a module descriptor"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 --release 21 -nowarn -d "$tmp/cls" "$here"/java/p/q/*.java || { echo "M6-T2g review: FAIL java/p/q does not compile" >&2; exit 1; }
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 --release 21 -nowarn -cp "$tmp/cls" -d "$tmp/wit" "$here/java/Witness2g.java" || { echo "M6-T2g review: FAIL java/Witness2g.java does not compile" >&2; exit 1; }
printf 'module review.m6t2g {\n}\n' > "$tmp/md/module-info.java"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 --release 21 -nowarn -d "$tmp/md" "$tmp/md/module-info.java" || { echo "M6-T2g review: FAIL the module descriptor does not compile" >&2; exit 1; }
echo "== the forms: the JVM, bin/achates extract and check"
python3 "$here/tools/review2g.py" "$root" "$tmp" "$tmp/cls" "$tmp/md/module-info.class" "$tmp/wit"
rc=$?
if [ "$rc" -ne 0 ]; then
  echo "M6-T2g review: FAIL (exit $rc)"
  exit 1
fi
echo "M6-T2g review: ok"
