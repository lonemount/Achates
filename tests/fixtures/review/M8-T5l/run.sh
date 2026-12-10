#!/usr/bin/env bash
# Reviewer fixtures for M8-T5l (lean/AchatesProof/Scan.lean: the source scan as Lean's parser with an allow-list;
# lean/AchatesProof/Templates.lean: `verify`'s first test is the declaration's kind). Spec: branch M8-T5's
# plan/M8-tasks.md, M8-T5l; docs/notes/m8-t5b-binding.md, round 6, "The scan", "The check" and Tests item 12;
# docs/promise/proof-templates.md sections 1, 2 ($thm) and 5.
# Usage, from anywhere:
#   tests/fixtures/review/M8-T5l/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake on PATH.
#
# The property: a tagged declaration that is not a theorem is refused by its kind before any rule reads its record
# (statement, witness, and a witness's target); the scan judges every node of every command and every import of the
# file's suite closure, by Lean's own parse, refuses with the file, line and column, and elaborates nothing but the
# scope commands.
#
#   lean/ReviewM8T5l/Kind.lean      verify on tags set by the public setters (def, both tags, forged record, witness
#                                   target a def, inductive/ctor/recursor); a theorem with a forged record passes the
#                                   kind test and fails a later rule
#   lean/ReviewM8T5l/Closure.lean   importClosure over in-memory headers (diamond, cycles, quoted names, nested
#                                   refusals with positions, every import form, header parse error in a dependency)
#   lean/ReviewM8T5l/Lists.lean     admittedKinds/admittedOptions/admittedImportRoots equal expected/*.txt (the design's
#                                   157 kinds at M8-T5 52d8c0dd1, the 18 reviewed here and contradiction (M8-T5n); two options; four roots)
#   lean/ReviewM8T5l/Loop.lean      scanSource/judge (positions, options by whole name, refused children, open … in,
#                                   namespace scoped syntax, scope errors, structure/inductive with and without
#                                   deriving, the pinned existential kind, choice to the leaves)
# Each module must build with plain lean and print nothing. REVIEW_M8T5L_PLANT=<dir> (tools/plants.sh: a dir holding
# AchatesProof/*.olean with one planted module) is put before the package's oleans.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T5l review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi
lp="$( cd "$root/lean" && lake env printenv LEAN_PATH )" || { echo "M8-T5l review: FAIL lake env" >&2; exit 1; }
[ -n "${REVIEW_M8T5L_PLANT:-}" ] && lp="$REVIEW_M8T5L_PLANT:$lp"

for m in Lists Kind Closure Loop; do
  if ! ( cd "$root/lean" && REVIEW_M8T5L_EXPECTED="$here/expected" LEAN_PATH="$lp" lean "$here/lean/ReviewM8T5l/$m.lean" ) > "$tmp/$m.txt" 2>&1 || [ -s "$tmp/$m.txt" ]; then
    echo "M8-T5l review: FAIL $m.lean:" >&2; sed -n '1,40p' "$tmp/$m.txt" >&2; fail=1
  else
    echo "M8-T5l review: $m.lean ok"
  fi
done

if [ "$fail" = 0 ]; then echo "M8-T5l review: ok"; exit 0; fi
echo "M8-T5l review: FAILED" >&2; exit 1
