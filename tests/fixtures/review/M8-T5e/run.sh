#!/usr/bin/env bash
# Reviewer fixtures for M8-T5e (lean/AchatesProof/Templates.lean: achates_theorem's $model provenance by the statement's
# module root, one term validator, the model in the statement's tag; M8-T5:docs/notes/m8-t5b-binding.md as amended at
# round 2; M8-T5:docs/promise/proof-templates.md, sections 1, 2 and 4).
# Usage, from anywhere:
#   tests/fixtures/review/M8-T5e/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake on PATH.
#
# The property: the type of a theorem achates_theorem declares and tags is its schema's elaboration with each
# binder's type exactly the model's parameter type and every other hole the closed term the command checked; no
# hole term reaches the model or the model's definition under another name.
#
# Each attack module lean/ReviewM8T5e/<F>.lean holds one achates_theorem between the lines `-- ATTACK BEGIN` and
# `-- ATTACK END`; it passes when Lean refuses the module with its first error inside those lines (the command
# refuses the statement). On the branch each compiles and #check prints the type the command gave it.
#   F1Exn, F1Inv   a binder type that is a tactic: JInt when the binder rule elaborates it alone, a subtype when the
#                  schema elaborates it after the earlier binder (exnFree; loopInv's `∀ $binders*`)
#   F2Fn, F2Spec   $fn / $spec that is the model A.odd as A.even.mutual.2, the packed definition of its block
#   F3Exn, F3Inv   a binder named «_root_»: the schema's `_root_.JResult.ok` becomes field notation on it
# Controls.lean (honest statements over the same models; the claimed instances shown false) must build with no error.
# Round 2: F4Objects.lean (honest exnFree and funCorrect statements about two object methods, over the stand-in
# Models/Types and Models/Objects, copied from the emitter's golden for spec.FieldSameNameTypes) must build with no
# error too: a class's structure, constructor and fields are constants of Types, which section 2 allows.
# Round 3: F5Shared.lean (an honest equivModel whose consumer function calls another model, over the stand-in
# Models/Sealed/{Types,Consts,Funs}, copied from the emitter's golden for spec.ObjSealedResult) must build with no error
# too: the model borrows a matcher Lean made for another method, which holds no method's code.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
src="$here/lean"
mkdir -p "$tmp/olean/ReviewM8T5e/Models/Sealed"

# A review module (its path under lean/ReviewM8T5e, without .lean) compiled to an olean under $tmp/olean; lake env
# appends $LEAN_PATH after its own. REVIEW_M8T5E_PLANT=<dir> (a reviewer's plant: <dir>/AchatesProof/Templates.olean
# built from a changed copy) puts <dir> before the package's oleans, with plain lean.
lean_mod() {
  if [ -n "${REVIEW_M8T5E_PLANT:-}" ]; then
    ( cd "$root/lean" && LEAN_PATH="$tmp/olean:$REVIEW_M8T5E_PLANT:$(lake env printenv LEAN_PATH)" \
        lean -R "$src" -o "$tmp/olean/ReviewM8T5e/$1.olean" "$src/ReviewM8T5e/$1.lean" )
  else
    ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean -R "$src" -o "$tmp/olean/ReviewM8T5e/$1.olean" "$src/ReviewM8T5e/$1.lean" )
  fi
}

if grep -nwE 'sorry|sorryAx|axiom' "$src"/ReviewM8T5e/*.lean "$src"/ReviewM8T5e/Models/*.lean "$src"/ReviewM8T5e/Models/Sealed/*.lean; then
  echo "M8-T5e review: FAIL a forbidden word in a fixture" >&2; fail=1
fi

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T5e review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi

for m in Models/Funs Models/Types Models/Objects Models/Sealed/Types Models/Sealed/Consts Models/Sealed/Funs; do
  if ! lean_mod "$m" > "$tmp/models.txt" 2>&1; then
    echo "M8-T5e review: FAIL the stand-in models do not build ($m):" >&2; sed -n '1,20p' "$tmp/models.txt" >&2; exit 1
  fi
done

for c in Controls F4Objects F5Shared; do
  if ! lean_mod "$c" > "$tmp/$c.txt" 2>&1 || grep -q ': error' "$tmp/$c.txt"; then
    echo "M8-T5e review: FAIL $c.lean (honest statements the command must accept) does not build:" >&2
    sed -n '1,30p' "$tmp/$c.txt" >&2; fail=1
  fi
done

for f in F1Exn F1Inv F2Fn F2Spec F3Exn F3Inv; do
  file="$src/ReviewM8T5e/$f.lean"
  begin="$(grep -n -m1 -- '^-- ATTACK BEGIN$' "$file" | cut -d: -f1)"
  end="$(grep -n -m1 -- '^-- ATTACK END$' "$file" | cut -d: -f1)"
  if [ -z "$begin" ] || [ -z "$end" ]; then
    echo "M8-T5e review: FAIL $f: no ATTACK markers" >&2; fail=1; continue
  fi
  if lean_mod "$f" > "$tmp/$f.txt" 2>&1; then
    echo "M8-T5e review: FAIL $f: achates_theorem declared and tagged the statement (on the branch: the type below):" >&2
    sed -n '1,12p' "$tmp/$f.txt" >&2; fail=1; continue
  fi
  line="$(grep -m1 -E "$f\.lean:[0-9]+:[0-9]+: error" "$tmp/$f.txt" | sed -E "s/.*$f\.lean:([0-9]+):[0-9]+: error.*/\1/")"
  if [ -z "$line" ] || [ "$line" -le "$begin" ] || [ "$line" -ge "$end" ]; then
    echo "M8-T5e review: FAIL $f: refused, but not by the command at lines $begin-$end:" >&2
    sed -n '1,12p' "$tmp/$f.txt" >&2; fail=1
  fi
done

if [ "$fail" = 0 ]; then echo "M8-T5e review: ok"; exit 0; fi
echo "M8-T5e review: FAILED" >&2; exit 1
