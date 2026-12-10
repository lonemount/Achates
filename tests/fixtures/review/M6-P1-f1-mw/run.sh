#!/usr/bin/env bash
# Reviewer fixtures for M6-P1-f1's merge-window round (docs/reviews/M6-P1-f1.md, "The reviewer's limited merge-window round";
# plan/M6-tasks.md, "Tasks: C1's gaps", M6-G9). Usage, from anywhere:
#   tests/fixtures/review/M6-P1-f1-mw/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac and the CLI's install.
#
# The property (M6-G9: the heap monitor's finding reaches the mutation records whole; the merge commit's MutationRows repair):
# a differential row that the oracle caught is labelled oracle in its mutation-result row, whether its verdict is HEAP_VIOLATION
# (equal values and a finding) or a value verdict with the finding appended to the JVM's outcome; only a timeout, a crash or an
# unreadable line is the harness's (error); no raw carriage return reaches a row.
#   tools/Rows.java (package achates.cli, against the install's jars): MutationRows.differential on four kept rows.
# No achates run, no store: in-process calls of the installed CLI's classes; about 2 CPU s.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none)
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$root/bin/achates" --version > /dev/null 2>&1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0
echo "== the mutation-result rows of kept differential mismatches (tools/Rows.java)"
if javac "${jc[@]}" --release 21 -cp "$lib/*" -d "$tmp/cls" "$here/tools/Rows.java" > "$tmp/javac.txt" 2>&1; then
  java "${jvm[@]}" -cp "$tmp/cls:$lib/*" achates.cli.Rows | sed 's/^/   /'
  [ "${PIPESTATUS[0]}" = 0 ] || rc=1
else
  head -10 "$tmp/javac.txt"; echo "FAIL the tool does not build"; rc=1
fi
if [ "$rc" = 0 ]; then echo "M6-P1-f1-mw review set: all ok"; else echo "M6-P1-f1-mw review set: FAIL"; fi
[ "$rc" = 0 ]
