#!/usr/bin/env bash
# Reviewer fixtures for M8-T5j (lean/AchatesProof/Templates.lean: the tag is data; `AchatesProof.Templates.verify`
# recomputes a tagged statement or witness from its record; both commands run it on their own output;
# M8-T5:docs/promise/proof-templates.md at 32ad3a4be, sections 1, 2 and 5; decision "M8-T5b", round 5, item 42;
# m8-t5b-binding.md, steps 7 and 8, "The check" and test 11, as amended at round 5).
# Usage, from anywhere:
#   tests/fixtures/review/M8-T5j/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake on PATH.
#
# The property: a declaration carrying a tag, whatever route the tag came by, passes `verify` only when every rule of
# section 2 that is a property of its recorded terms or of the environment holds (model by provenance, read from the
# statement's module; binders' count, names and exact types; each hole closed, typed and reaching no root; fn's module;
# the template's holes and fingerprint) and its type is, as the same expression, the schema at the recorded holes; a
# witness, when its target is such a statement, its inputs pass the same rules, and its type is pre at its inputs. Each
# command runs it on what it declared, so nothing a command writes passes the command and fails the check.
#
#   lean/ReviewM8T5j/Honest.lean    statements and witnesses by the commands, four templates, 0-2 parameters, binder
#                                   names the schemas' notation uses; #check pins; builds with no message
#   lean/ReviewM8T5j/Planted.lean   tags set by the public setters on real theorems, each record breaking one rule; nothing
#                                   there calls verify; builds with no message
#   lean/AchatesProof/ReviewM8T5jImport.lean   verify on the imported records, from a module rooted at AchatesProof:
#                                   the honest pass, each plant refused by its rule (#guard_msgs); builds with no message
#   lean/ReviewM8T5j/Command.lean   the commands on their own output (an included section variable at the witness; a
#                                   hygienic binder r); builds with no message
# REVIEW_M8T5J_PLANT=<dir> (a reviewer's plant: <dir>/AchatesProof/Templates.olean built from a changed copy) puts <dir>
# before the package's oleans, with plain lean.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
src="$here/lean"
mkdir -p "$tmp/olean/ReviewM8T5j/Models" "$tmp/out"

if grep -rnwE 'sorry|sorryAx|admit|axiom' "$src"; then
  echo "M8-T5j review: FAIL a forbidden word in a fixture" >&2; fail=1
fi

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T5j review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi
lp="$( cd "$root/lean" && lake env printenv LEAN_PATH )" || { echo "M8-T5j review: FAIL lake env" >&2; exit 1; }
[ -n "${REVIEW_M8T5J_PLANT:-}" ] && lp="$REVIEW_M8T5J_PLANT:$lp"

# Plain lean, $tmp/olean first; any message fails. The importer's olean goes to $tmp/out, on no search path: its module
# name is under AchatesProof, and an AchatesProof/ directory first on LEAN_PATH would hide the package.
build() {  # build <module path under lean/> <olean>
  ( cd "$root/lean" && LEAN_PATH="$tmp/olean:$lp" lean -R "$src" -o "$2" "$src/$1.lean" )
}
for m in Models/Funs Cmd; do
  if ! build "ReviewM8T5j/$m" "$tmp/olean/ReviewM8T5j/$m.olean" > "$tmp/mod.txt" 2>&1 || [ -s "$tmp/mod.txt" ]; then
    echo "M8-T5j review: FAIL the helper module $m does not build:" >&2; sed -n '1,20p' "$tmp/mod.txt" >&2; exit 1
  fi
done
for m in Honest Planted; do
  if ! build "ReviewM8T5j/$m" "$tmp/olean/ReviewM8T5j/$m.olean" > "$tmp/$m.txt" 2>&1 || [ -s "$tmp/$m.txt" ]; then
    echo "M8-T5j review: FAIL $m.lean:" >&2; sed -n '1,40p' "$tmp/$m.txt" >&2; fail=1
  fi
done
if [ "$fail" = 0 ]; then
  if ! build "AchatesProof/ReviewM8T5jImport" "$tmp/out/Import.olean" > "$tmp/Import.txt" 2>&1 || [ -s "$tmp/Import.txt" ]; then
    echo "M8-T5j review: FAIL AchatesProof/ReviewM8T5jImport.lean:" >&2; sed -n '1,60p' "$tmp/Import.txt" >&2; fail=1
  fi
fi
if ! build "ReviewM8T5j/Command" "$tmp/out/Command.olean" > "$tmp/Command.txt" 2>&1 || [ -s "$tmp/Command.txt" ]; then
  echo "M8-T5j review: FAIL Command.lean:" >&2; sed -n '1,40p' "$tmp/Command.txt" >&2; fail=1
fi

if [ "$fail" = 0 ]; then echo "M8-T5j review: ok"; exit 0; fi
echo "M8-T5j review: FAILED" >&2; exit 1
