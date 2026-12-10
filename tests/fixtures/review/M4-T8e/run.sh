#!/usr/bin/env bash
# Reviewer fixtures for M4-T8e: rule 3 of docs/promise/licenses.md (v3) as `achates adapt` applies it to SV-Benchmarks-like trees, and
# the gate's check of SOURCE.md's record of what rule 3 read (`achates licenses check`). The set of M4-T8d, brought from its branch at
# M4-T8e's reviewer step 0 (decision "M4-T8e", item 11): rounds 1 to 3 in docs/reviews/M4-T8d.md, round 4 on in docs/reviews/M4-T8e.md.
# Usage:
#   tests/fixtures/review/M4-T8e/run.sh [<repo root>] [--deep]     (default: the current directory)
# Exit 0 when all pass.
#
# The trees are cases.py: one stand-in checkout each (no network; the one that needs the commit's tree is a git checkout of its own,
# made here), with the outcome the words give, taken or skipped. tools/review8d.py writes them, and the crafted records of the check,
# under a scratch directory; tools/Adapt8d.java runs the CLI's own command line (achates.cli.Main.commandLine(), what bin/achates runs)
# in one JVM: per tree `adapt --root <scratch root> --upstream <tree> --no-pin-check --all-reasons --out <root>/tests/fixtures/public
# --set jpf-regression`, then `licenses check --root <root>`; then review8d.py judges:
#   - a tree the words keep out that the adapter takes: FAIL;
#   - a tree the words take that the adapter skips: "narrower", not a failure, unless the case says `must` (the pin's texts verbatim:
#     4a, 4b and 13d; decision "M4-T8e", item 11);
#   - a taken tree: its SOURCE.md holds the record lines and read lines the case names, and `licenses check` passes it;
#   - a crafted record: `licenses check` fails it for the reason the case names (passes the control);
#   - the product's table of reviewed readings (achates.license.ReviewedReadings, dumped by the same JVM): each reading is the
#     reviewer's reading of its text (tools/readings8e.py), so that a changed reading is red until a reviewer reads it.
# --deep also runs `bin/achates` once per job (a JVM each, as the plan words the step) and checks that it writes what the one JVM wrote.
#
# About 28 CPU s alone (round 8: 25.9 user + 2.2 sys; round 7: 26.5 user + 2.2 sys; round 6: 25.1 user + 2.1 sys; round 5: 25.4 user + 2.3 sys; round 4: 24.6 user + 2.2 sys; the trees, the record checks and the readings in one JVM, the driver's compile). Needs java, javac, python3, git and
# the CLI's install (frontend/cli/build/install/achates/lib), which bin/achates --version builds when stale. What it reads: `reads`.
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

for t in java javac python3 git; do
  command -v "$t" > /dev/null || { echo "M4-T8e review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T8e review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
ls "$lib"/cli-*.jar "$lib"/adapter-*.jar "$lib"/license-*.jar "$lib"/picocli-*.jar > /dev/null 2>&1 || { echo "M4-T8e review: FAIL no CLI jars in $lib" >&2; exit 1; }

jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Adapt8d.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M4-T8e review: FAIL the driver does not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
export PYTHONDONTWRITEBYTECODE=1
python3 "$here/tools/review8d.py" trees "$tmp/s" inproc || { echo "M4-T8e review: FAIL the trees could not be written" >&2; exit 1; }
java "${jvm[@]}" -Xmx1000m -cp "$tmp/cls:$lib/*" review.Adapt8d "$tmp/s/jobs.tsv" || { echo "M4-T8e review: FAIL the driver did not end" >&2; exit 1; }
# the scratch's name as <tmp>: M5-T10b's R6 compares the output of two runs byte for byte
python3 "$here/tools/review8d.py" judge "$tmp/s" | sed "s|$tmp/|<tmp>/|g" | tee "$tmp/judge.txt"
status="${PIPESTATUS[0]}"
if [ -n "$deep" ]; then
  python3 "$here/tools/review8d.py" trees "$tmp/d" "$root/bin/achates" && python3 "$here/tools/review8d.py" compare "$tmp/s" "$tmp/d" || status=1
fi
oks="$(grep -c '^ok ' "$tmp/judge.txt")"; fails="$(grep -c '^FAIL ' "$tmp/judge.txt")"
want=396
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M4-T8e review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M4-T8e review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
