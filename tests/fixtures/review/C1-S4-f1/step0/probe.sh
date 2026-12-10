#!/usr/bin/env bash
# Step 0 probe of C1-S4-f1 (check (5) at a JDK call): the probes of probes/ judged by today's `achates evidence` on a scratch root
# (the recipe of review/M3-T6), so that each shape's manifest verdict and `monitor` outcome before the change are on record.
#   probe.sh <repo root> <scratch dir>
# No run.sh: this is not a gate set. Needs the installed CLI, javac and javap.
set -euo pipefail
root="$(cd "$1" && pwd)"; r="$2"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
achates="$root/bin/achates"
export ACHATES_NO_REBUILD=1 JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1${JAVA_OPTS:+ $JAVA_OPTS}"
mkdir -p "$r/tests/fixtures/review/probe" "$r/lean"
cp "$root/versions.toml" "$r/"; cp "$root/lean/lean-toolchain" "$r/lean/"
printf '# STATUS\n\n**Milestone:** M5\n\n## Waiting fixtures\n\n## Needs a human\n' > "$r/STATUS.md"
for p in "$here"/probes/*.java; do { echo "// achates-fixture"; tail -n +2 "$p"; } > "$r/tests/fixtures/review/probe/$(basename "$p")"; done
echo "== fixtures build"
"$achates" fixtures build --root "$r" --out "$r/build/fixtures" --cache "$r/.achates-cache" 2>&1 | tail -4
echo "== evidence --all --verbose (exit code follows)"
set +e
"$achates" evidence --root "$r" --built "$r/build/fixtures" --cache "$r/.achates-cache" --all --verbose --show 200 > "$r/evidence.txt" 2>&1; rc=$?
set -e
echo "exit $rc"
grep -E 'review/probe/|^evidence' "$r/evidence.txt" | sed 's/^/   /'
echo "== javap: the named owners of the call sites in Inherit (javac)"
cls="$(find "$r/build/fixtures" -path '*javac*' -name 'Inherit.class' | head -1)"
javap -J-XX:ActiveProcessorCount=1 -c -p "$cls" | grep -E 'static void|invoke' | sed 's/^/   /'
