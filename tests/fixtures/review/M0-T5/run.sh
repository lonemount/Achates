#!/bin/bash
# Reviewer fixtures for M0-T5 (D2 spike).  Usage: run.sh [<repo root>]
# Compiles lean/Spikes/D2.lean from the checkout into a temporary olean, runs every
# *.lean fixture in this directory against it, and re-runs the JDK oracle program from
# docs/notes/partial-fixpoint.md against the output pasted into the D2 entry of
# docs/decisions.md.  Exits non-zero on any failure.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "${1:-$here/../../../..}" && pwd)
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
fail=0

if grep -n 'sorry' "$here"/*.lean; then
  echo "FAIL sorry in a fixture"; fail=1
fi

cd "$root/lean" || exit 1
if ! lake env lean --root=Spikes -o "$build/D2.olean" Spikes/D2.lean > "$build/d2.txt" 2>&1; then
  echo "FAIL lean/Spikes/D2.lean does not compile"; cat "$build/d2.txt"; exit 1
fi
export LEAN_PATH="$(lake env printenv LEAN_PATH):$build"

for f in "$here"/*.lean; do
  if lake env lean "$f" > "$build/out.txt" 2>&1; then
    echo "ok   $(basename "$f")"
  else
    echo "FAIL $(basename "$f")"; cat "$build/out.txt"; fail=1
  fi
done

# The JDK oracle: the program in the notes must print what the D2 entry says it printed.
mkdir -p "$build/oracle"
awk '/^```java/{f=1;next}/^```/{f=0}f' "$root/docs/notes/partial-fixpoint.md" > "$build/oracle/Scratch.java"
sed -n '/Its output (`F` stands/,/^  A wrong expected value/p' "$root/docs/decisions.md" \
  | awk '/^```$/{if(f){exit}} f{print} /^```$/{f=1}' | sed 's/ *$//' > "$build/oracle/expected.txt"
if ! command -v java > /dev/null; then
  echo "FAIL java is not on PATH (needed for the oracle check)"; fail=1
elif ! (cd "$build/oracle" && java Scratch.java 2>&1 | sed 's/ *$//' > out.txt && [ -s expected.txt ] && diff expected.txt out.txt); then
  echo "FAIL the JDK oracle output differs from the D2 entry (or could not be extracted)"; fail=1
else
  echo "ok   oracle ($(wc -l < "$build/oracle/expected.txt") lines)"
fi

exit $fail
