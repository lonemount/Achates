#!/usr/bin/env bash
# Reviewer fixtures for M7-T1b: `achates licenses jar` (docs/licenses.md 4.1) against docs/promise/licenses.md section 2, rules 1 to 4, on
# stand-in jars (tools/jars.py writes them; no committed binary), the seven pinned jars' layouts and texts among them.
# Usage:
#   tests/fixtures/review/M7-T1b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass.
#
# tools/jars.py writes each case's jar under a scratch directory; `bin/achates licenses jar` runs once over all of them (one JVM); the
# judge prints a line per case: `ok`, `FAIL` (the command's answer is looser than the words, or refuses for another reason than the case
# names), or `narrower` (the words take the jar and the command refuses it: allowed). The reviewer's reading of the fifteen texts is
# tests/fixtures/review/M4-T8e/tools/readings8e.py (the pin of the product's table), from this set's texts/jars/.
#
# About 3 CPU s alone. Needs java, python3 and the CLI's install, which bin/achates --version builds when stale. What it reads: `reads`.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
for t in java python3; do
  command -v "$t" > /dev/null || { echo "M7-T1b review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M7-T1b review: FAIL bin/achates does not run" >&2; exit 1; }
export PYTHONDONTWRITEBYTECODE=1
python3 -I "$here/tools/jars.py" write "$tmp/j" || { echo "M7-T1b review: FAIL the jars could not be written" >&2; exit 1; }
mapfile -t jars < "$tmp/j/list.txt"
"$root/bin/achates" licenses jar "${jars[@]}" > "$tmp/out.txt" 2>&1
code=$?
# the scratch's name as <tmp>, so that two runs print the same bytes
python3 -I "$here/tools/jars.py" judge "$tmp/j" "$tmp/out.txt" | sed "s|$tmp/|<tmp>/|g" | tee "$tmp/judge.txt"
oks="$(grep -c '^ok ' "$tmp/judge.txt")"; fails="$(grep -c '^FAIL ' "$tmp/judge.txt")"; narrower="$(grep -c '^narrower ' "$tmp/judge.txt")"
want=87
if [ "$code" = 1 ] && [ "$fails" = 0 ] && [ "$((oks + narrower))" -ge "$want" ]; then
  echo "M7-T1b review fixtures: all ok ($oks ok, $narrower narrower)"; exit 0
fi
echo "M7-T1b review fixtures: FAILED ($fails FAIL line(s), $oks ok and $narrower narrower of at least $want; the command's exit $code, want 1)" >&2
exit 1
