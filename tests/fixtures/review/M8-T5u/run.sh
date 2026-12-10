#!/usr/bin/env bash
# Reviewer fixtures for M8-T5u (lean/AchatesProof/Templates.lean: AchatesProof.Templates.checkBindings and moduleOf, the
# witness binding decided in Lean over the verified declarations).
# Usage, from anywhere:
#   tests/fixtures/review/M8-T5u/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake on PATH.
#
# The property: over declarations `verify` accepted, checkBindings gives one pair per failing entry, in the order of the
# list: a statement fails unless an entry of the list carries achates_witness_of with exactly its Name and is declared in
# its module; a witness fails unless its theorem is an entry of the list carrying the template tag and declared in its
# module. The module is the module index's (moduleOf), never a namespace, a printed name or a prefix of a module name.
#
# lean/ReviewM8T5u/A.lean       the statements: a pair; twins that print alike unescaped («x.y» and x.y) or blanked
#                               («p q», «p<TAB>q», «p<LF>q»), one of each witnessed; a statement witnessed only elsewhere
# lean/ReviewM8T5u/B.lean       a second module: witnesses of A's statements in A's namespace, its own pair, and the
#                               local path (moduleOf gives the main module while the module is elaborated)
# lean/ReviewM8T5u/A/Sub.lean   a module named under A: witnesses of A's statements
# lean/ReviewM8T5u/Check.lean   moduleOf by index; the named cases; 1400 generated lists against a reference reading
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
src="$here/lean"
mkdir -p "$tmp/olean/ReviewM8T5u/Models" "$tmp/olean/ReviewM8T5u/A"

# A review module (its path under lean/ReviewM8T5u, without .lean) compiled to an olean under $tmp/olean, or only checked;
# lake env appends $LEAN_PATH after its own. Any message is a failure: the modules' #guard_msgs print nothing when they pass.
lean_mod() { ( cd "$root/lean" && LEAN_PATH="$tmp/olean" bash "$root/scripts/lake.sh" --root "$root" env lean -R "$src" -o "$tmp/olean/ReviewM8T5u/$1.olean" "$src/ReviewM8T5u/$1.lean" ); }
lean_chk() { ( cd "$root/lean" && LEAN_PATH="$tmp/olean" bash "$root/scripts/lake.sh" --root "$root" env lean -R "$src" "$src/ReviewM8T5u/$1.lean" ); }

if grep -nwE 'sorry|sorryAx|axiom' "$src"/ReviewM8T5u/*.lean "$src"/ReviewM8T5u/*/*.lean; then
  echo "M8-T5u review: FAIL a forbidden word in a fixture" >&2; fail=1
fi

if ! bash "$root/scripts/lake.sh" --root "$root" build AchatesProof > "$tmp/build.txt" 2>&1; then
  echo "M8-T5u review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi

for m in Models/M A B A/Sub; do
  if ! lean_mod "$m" > "$tmp/mod.txt" 2>&1 || [ -s "$tmp/mod.txt" ]; then
    echo "M8-T5u review: FAIL lean/ReviewM8T5u/$m.lean:" >&2; sed -n '1,30p' "$tmp/mod.txt" >&2; fail=1
  fi
done
if [ "$fail" = 0 ]; then
  if ! lean_chk Check > "$tmp/check.txt" 2>&1 || [ -s "$tmp/check.txt" ]; then
    echo "M8-T5u review: FAIL lean/ReviewM8T5u/Check.lean:" >&2; sed -n '1,30p' "$tmp/check.txt" >&2; fail=1
  fi
fi

if [ "$fail" = 0 ]; then echo "M8-T5u review: ok"; exit 0; fi
echo "M8-T5u review: FAILED" >&2; exit 1
