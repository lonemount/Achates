#!/usr/bin/env bash
# Reviewer set for M6-T2h (docs/reviews/M6-T2h.md): `achates scan`'s units take the class-path index's classes (plan/M6-tasks.md,
# M6-T2h and KU3's "One reading"; docs/ir-spec.md 2.6; docs/promise/assumptions.md section 1, "Analysed classes"; docs/scan.md
# section 2). Usage, from anywhere:
#   tests/fixtures/review/M6-T2h/run.sh [--against <Scanner.java>] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property. Each unit of a scan is cut from the class path as docs/scan.md section 2 says (a module descriptor declares no class,
# at whatever path, so it roots no unit), its classes are the index's over its search path (ClassPath.of(...).classes()), and its
# entry has the outcome that `achates extract --closure` and `achates check` give over that search path: the same verdict, reasons
# and closed_world leaf constraints, or no verdict where extract stops. A class path that the index stops on stops that unit only:
# the others are scanned, and the command exits 2 with its report.
#
# tools/Units2h.java builds 24 class paths with ASM (README, "Scenarios"), asks the JVM which subclass of p.Base it loads from each,
# and runs extract, check and scan (--entry and --all) in one JVM on the install's classes. One `ok`/`FAIL` line per scenario and mode.
# --against compiles that Scanner.java ahead of the install (main's: `git show main:frontend/cli/src/main/java/achates/cli/Scanner.java`)
# and reports its lines; the exit status is the judge's.
# About 3 CPU s alone (one javac, one JVM).
set -u
against=""
if [ "${1:-}" = "--against" ]; then against="$(cd "$(dirname "$2")" && pwd -P)/$(basename "$2")"; shift 2; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "${1:-.}" && pwd -P)"
tmp="$(mktemp -d)"
tmp="$(cd "$tmp" && pwd -P)"
trap 'chmod -R u+rwx "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT

for t in java javac; do command -v "$t" > /dev/null || { echo "M6-T2h review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T2h review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in cli lift own scan fixture asm picocli; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-T2h review: FAIL no $j jar in $lib" >&2; exit 1; }
done
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)

cp="$tmp/cls"
if [ -n "$against" ]; then
  javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -proc:none -cp "$lib/*" -d "$tmp/against" "$against" > "$tmp/javac0.txt" 2>&1 \
    || { echo "M6-T2h review: FAIL $against does not compile:" >&2; cat "$tmp/javac0.txt" >&2; exit 1; }
  cp="$tmp/against:$cp"
fi
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -proc:none -cp "$lib/*" -d "$tmp/cls" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M6-T2h review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

mkdir -p "$tmp/work"
java "${jvm[@]}" -Xmx512m -cp "$cp:$lib/*" achates.cli.Units2h "$tmp/work" > "$tmp/units.txt" 2>&1
status=$?
cut -c1-400 "$tmp/units.txt" | sed 's/^/   /'
oks="$(grep -c '^ok ' "$tmp/units.txt")"
want=48
if [ -n "$against" ]; then
  echo "M6-T2h review: --against $(basename "$against"): $oks ok lines of $want, $(grep -c '^FAIL ' "$tmp/units.txt") FAIL lines (exit $status)"
  exit "$status"
fi
if [ "$status" = 0 ] && [ "$oks" = "$want" ] && grep -q '^sum  all 24 scenarios ok$' "$tmp/units.txt"; then
  echo "M6-T2h review fixtures: all ok ($oks checks)"
  exit 0
fi
echo "M6-T2h review fixtures: FAILED ($oks ok lines of $want, judge exit $status)" >&2
exit 1
