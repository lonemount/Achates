#!/usr/bin/env bash
# Reviewer fixtures for M5-F3b-f1 (the CLI's document derivations: DocumentDerivation.withMethods in both sites of IrRewrites, and
# DocumentDerivation.merge for PackagePlan's packs). Usage, from anywhere:
#   tests/fixtures/review/M5-F3b-f1/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac and the CLI's install; one JVM,
# a few CPU seconds.
#
# The property (docs/notes/mutation.md, "IR rewrites"; plan/M5-tasks.md M5-T6a, the stop rule of steps 1 and 2; docs/ir-spec.md 2.1,
# 2.7 and 9a): the document an IR rewrite hands to the run is valid and differs from the lifter's by the places applied and nothing
# else, its classes and constants (and so its Consts.lean) included, so that a mutant's verdict is its rewrite's; a pack holds every
# member's constants in the order of 2.7, and two members that disagree on a constant make no pack.
#   tools/Tables.java (javac, release 21) is the input of the lifter; tools/Derive.java (the CLI's package, compiled against the
#   install's jars, run with `java -cp`: constant extraction refuses a `-D` and the source launcher's `--add-modules`) runs the checks:
#   the six rewrites through GoldenIr.generated (extraction's order: lift, rewrite, write, check, emit), every golden IR document with
#   constants through the six rewrites, and the merge.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none)
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$root/bin/achates" --version > /dev/null 2>&1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/classes" "$tmp/drv"
if javac "${jc[@]}" --release 21 -d "$tmp/classes" "$here/tools/Tables.java" > "$tmp/javac.txt" 2>&1 \
   && javac "${jc[@]}" -cp "$lib/*" -d "$tmp/drv" "$here/tools/Derive.java" >> "$tmp/javac.txt" 2>&1; then
  java "${jvm[@]}" -cp "${DERIVE_FIRST:+$DERIVE_FIRST:}$tmp/drv:$lib/*" achates.cli.Derive "$tmp/classes" "$root/tests/fixtures/expected/ir"
  rc=$?
else
  head -10 "$tmp/javac.txt"; echo "FAIL the tools do not build"; rc=1
fi
if [ "$rc" = 0 ]; then echo "M5-F3b-f1 review set: all ok"; else echo "M5-F3b-f1 review set: FAIL"; fi
[ "$rc" = 0 ]
