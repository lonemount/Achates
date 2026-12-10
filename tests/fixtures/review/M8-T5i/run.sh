#!/usr/bin/env bash
# Reviewer fixtures for M8-T5i (lean/AchatesProof/Templates.lean: every schema well-formed at zero parameters, loopInv's
# first conjunct binding hpre; the reserved binder names derived from the command's own placeholder table;
# M8-T5:docs/promise/proof-templates.md at b4d51dc37, sections 1, 2, 3.2, 5 and 6; decision "M8-T5b", round 4,
# items 33 and 34; the M8-T5 binding design, m8-t5b-binding.md, steps 3 and 6 as amended in round 4).
# Usage, from anywhere:
#   tests/fixtures/review/M8-T5i/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake on PATH.
#
# The property: each of the four schemas the command holds is the doc's block byte for byte, with the doc's
# fingerprint, and is well-formed at every arity, zero included: its instance is exactly the schema with the holes
# filled, the inputs and hpre bound as binders in that order. The binder names the command refuses are exactly the
# placeholders it writes into the schema's text at that arity (with r, hpre, a _root_ head and duplicates), each
# refusal naming the placeholder; any other name, achates-prefixed or not, is an ordinary binder.
#
#   expected/<name>, expected/fingerprints.tsv   the four blocks of the doc at b4d51dc37 (section 6's recipe) and their
#                                                SHA-256; tools/Schemas.lean writes the library's values to compare
#   lean/ReviewM8T5i/Controls.lean   honest statements at zero and two parameters and with ordinary names, each
#                                    against the reviewer's instance (Cmd.lean); builds with no message
#   lean/ReviewM8T5i/Refusals.lean   refused statements and witnesses, each message held by #guard_msgs, none declared;
#                                    builds with no message
# REVIEW_M8T5I_PLANT=<dir> (a reviewer's plant: <dir>/AchatesProof/Templates.olean built from a changed copy) puts <dir>
# before the package's oleans, with plain lean.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
src="$here/lean"
mkdir -p "$tmp/olean/ReviewM8T5i/Models" "$tmp/schemas"

if grep -nwE 'sorry|sorryAx|admit|axiom' "$src"/ReviewM8T5i/*.lean "$src"/ReviewM8T5i/Models/*.lean "$here"/tools/*.lean; then
  echo "M8-T5i review: FAIL a forbidden word in a fixture" >&2; fail=1
fi

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T5i review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi
lp="$( cd "$root/lean" && lake env printenv LEAN_PATH )" || { echo "M8-T5i review: FAIL lake env" >&2; exit 1; }
[ -n "${REVIEW_M8T5I_PLANT:-}" ] && lp="$REVIEW_M8T5I_PLANT:$lp"

# The library's values against the doc's blocks: the same names in the same order, each schema's bytes, the table.
if ! ( cd "$root/lean" && LEAN_PATH="$lp" lean --run "$here/tools/Schemas.lean" "$tmp/schemas" ) > "$tmp/schemas.txt" 2>&1; then
  echo "M8-T5i review: FAIL tools/Schemas.lean:" >&2; sed -n '1,20p' "$tmp/schemas.txt" >&2; exit 1
fi
cut -f1 "$here/expected/fingerprints.tsv" > "$tmp/names.want"
if ! cmp -s "$tmp/names.want" "$tmp/schemas/schemas.names"; then
  echo "M8-T5i review: FAIL the library's schemas are not the doc's four, in order:" >&2; cat "$tmp/schemas/schemas.names" >&2; fail=1
fi
while IFS=$'\t' read -r name fp; do
  if [ "$(sha256sum < "$here/expected/$name" | cut -d' ' -f1)" != "$fp" ]; then
    echo "M8-T5i review: FAIL expected/$name is not the fingerprint expected/fingerprints.tsv gives" >&2; fail=1
  fi
  if ! cmp -s "$here/expected/$name" "$tmp/schemas/$name"; then
    echo "M8-T5i review: FAIL the library's schema $name is not the doc's block:" >&2
    diff "$here/expected/$name" "$tmp/schemas/$name" >&2; fail=1
  fi
done < "$here/expected/fingerprints.tsv"
if ! cmp -s "$here/expected/fingerprints.tsv" "$tmp/schemas/fingerprints.tsv"; then
  echo "M8-T5i review: FAIL the library's fingerprints are not the doc's:" >&2
  diff "$here/expected/fingerprints.tsv" "$tmp/schemas/fingerprints.tsv" >&2; fail=1
fi

# The review modules, to oleans under $tmp/olean (plain lean, $tmp/olean first). Any message fails.
lean_mod() {
  ( cd "$root/lean" && LEAN_PATH="$tmp/olean:$lp" lean -R "$src" -o "$tmp/olean/ReviewM8T5i/$1.olean" "$src/ReviewM8T5i/$1.lean" )
}
for m in Models/Funs Cmd; do
  if ! lean_mod "$m" > "$tmp/mod.txt" 2>&1 || [ -s "$tmp/mod.txt" ]; then
    echo "M8-T5i review: FAIL the helper module $m does not build:" >&2; sed -n '1,20p' "$tmp/mod.txt" >&2; exit 1
  fi
done
for m in Controls Refusals; do
  if ! lean_mod "$m" > "$tmp/$m.txt" 2>&1 || [ -s "$tmp/$m.txt" ]; then
    echo "M8-T5i review: FAIL $m.lean:" >&2; sed -n '1,40p' "$tmp/$m.txt" >&2; fail=1
  fi
done

if [ "$fail" = 0 ]; then echo "M8-T5i review: ok"; exit 0; fi
echo "M8-T5i review: FAILED" >&2; exit 1
