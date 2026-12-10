#!/usr/bin/env bash
# Step 0, round 2 of C1-S4-f1: the probes of probes/ judged by this branch's installed `achates` on a scratch root (round 1's
# recipe): `fixtures build`, `fixtures dump` (the checker's manifests: where an ALIAS_ARGS reason points), `evidence --all
# --verbose` (the branch opens check (5) at every JDK call), and javap's line table of the probe's methods.
#   probe2.sh <repo root> <scratch dir>
# No run.sh: this is not a gate set. The cache is the scratch root's own; nothing is written to the shared store.
set -euo pipefail
root="$(cd "$1" && pwd -P)"; r="$2"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
achates="$root/bin/achates"
export ACHATES_NO_REBUILD=1 JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1${JAVA_OPTS:+ $JAVA_OPTS}"
mkdir -p "$r/tests/fixtures/review/probe" "$r/lean"
cp "$root/versions.toml" "$r/"; cp "$root/lean/lean-toolchain" "$r/lean/"
printf '# STATUS\n\n**Milestone:** M5\n\n## Waiting fixtures\n\n## Needs a human\n' > "$r/STATUS.md"
for p in "$here"/probes/*.java; do { echo "// achates-fixture"; tail -n +2 "$p"; } > "$r/tests/fixtures/review/probe/$(basename "$p")"; done
echo "== fixtures build"
"$achates" fixtures build --root "$r" --out "$r/build/fixtures" --cache "$r/.achates-cache" 2>&1 | tail -3
echo "== fixtures dump: the ALIAS_ARGS reasons of the checker's manifests"
set +e
"$achates" fixtures dump --root "$r" --built "$r/build/fixtures" --cache "$r/.achates-cache" --out "$r/dump" --generated 0 > "$r/dump.txt" 2>&1
set -e
find "$r/dump" -name '*.manifest.json' | sort | while read -r f; do
  python3 - "$f" <<'EOF'
import json, sys
d = json.load(open(sys.argv[1]))
for m in d.get("methods", []):
    print("  ", sys.argv[1].split("/dump/")[1], m.get("id"), m.get("status"), json.dumps(m.get("reasons", []), separators=(",", ":")))
EOF
done
echo "== evidence --all --verbose (exit code follows)"
set +e
"$achates" evidence --root "$r" --built "$r/build/fixtures" --cache "$r/.achates-cache" --all --verbose --show 200 > "$r/evidence.txt" 2>&1; rc=$?
set -e
echo "exit $rc"
grep -E 'review/probe/|^evidence' "$r/evidence.txt" | sed 's/^/   /'
echo "== javap: the line of each call site"
for c in javac ecj; do
  cls="$(find "$r/build/fixtures/$c" -name 'SameLine.class' | head -1)"
  echo "-- $c"
  javap -J-XX:ActiveProcessorCount=1 -c -l -p "$cls" | grep -E '^  static|invoke|line [0-9]+: [0-9]+$' | sed 's/^/   /'
done
