#!/usr/bin/env bash
# Reviewer fixtures for M8-T1b (lean/AchatesProof/Templates.lean: named witness theorems, the resolved
# target of `achates_witness_of`, AchatesProof.templateOf?/witnessOf? for the statement checker).
# Usage, from anywhere:
#   tests/fixtures/review/M8-T1b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake on PATH.
#
# The property: the witness an `achates_witness <name> <theorem> <input>` writes is tagged with the theorem the command
# named, the one whose precondition `decide` checked at <input>; AchatesProof.witnessOf? (and so
# scripts/check_statements.lean) reports exactly that theorem.
#
# F1 (a) lean/ReviewM8T1b/Shadow.lean: inside `namespace ReviewM8T1b`, `achates_witness funCorrect _root_.rv1b_t 7#32`
#        checks rv1b_t's precondition; the tag must name rv1b_t and not ReviewM8T1b.rv1b_t (precondition False, a
#        vacuous funCorrect claim). CheckShadow.lean reads the witnesses by witnessOf?; the real lister
#        (scripts/check_statements.lean) must give ReviewM8T1b.rv1b_t no witness line, so that
#        scripts/check-proof-statements.sh refuses it ("has no witness").
# F1 (b) lean/ReviewM8T1b/ShadowDef.lean: the same, where the namespace's name is an ordinary def; the witness of
#        `_root_.rv1b_d` (precondition true at 3#32) must be accepted and tagged rv1b_d (CheckShadowDef.lean).
# The stand-in models are in imported model modules, lean/ReviewM8T1b/Models/{Shadow,ShadowDef}.lean: achates_theorem
# takes a $model only from a generated module of the statement's, a module under <root>.Models, <root> the first
# component of the statement's module name (here ReviewM8T1b); no option is read.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0
src="$here/lean"
mkdir -p "$tmp/olean/ReviewM8T1b/Models"

# A review module (its path under lean/ReviewM8T1b, without .lean) compiled to an olean under $tmp/olean; lake env
# appends $LEAN_PATH after its own.
lean_mod() { ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean -R "$src" -o "$tmp/olean/ReviewM8T1b/$1.olean" "$src/ReviewM8T1b/$1.lean" ); }
lean_chk() { ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean "$src/ReviewM8T1b/$1.lean" ); }

if grep -nwE 'sorry|sorryAx|axiom' "$src"/ReviewM8T1b/*.lean "$src"/ReviewM8T1b/Models/*.lean; then
  echo "M8-T1b review: FAIL a forbidden word in a fixture" >&2; fail=1
fi

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T1b review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi

# F1 (a)
if ! { lean_mod Models/Shadow && lean_mod Shadow; } > "$tmp/shadow.txt" 2>&1; then
  echo "M8-T1b review: FAIL F1 (a): Shadow.lean does not build:" >&2; sed -n '1,20p' "$tmp/shadow.txt" >&2; fail=1
else
  if ! lean_chk CheckShadow > "$tmp/check-shadow.txt" 2>&1; then
    echo "M8-T1b review: FAIL F1 (a):" >&2; sed -n '1,20p' "$tmp/check-shadow.txt" >&2; fail=1
  fi
  if ! ( cd "$root/lean" && LEAN_PATH="$tmp/olean" lake env lean --run "$root/scripts/check_statements.lean" ReviewM8T1b.Shadow ) \
      > "$tmp/listing.txt" 2> "$tmp/listing.err"; then
    echo "M8-T1b review: FAIL F1 (a): scripts/check_statements.lean failed:" >&2; sed -n '1,20p' "$tmp/listing.err" >&2; fail=1
  else
    T=$'\t'
    if ! grep -qx "statement${T}ReviewM8T1b.rv1b_t${T}funCorrect${T}[0-9a-f]*" "$tmp/listing.txt"; then
      echo "M8-T1b review: FAIL F1 (a): the listing has no funCorrect statement ReviewM8T1b.rv1b_t:" >&2; cat "$tmp/listing.txt" >&2; fail=1
    fi
    if grep -E "^witness${T}[^${T}]*${T}ReviewM8T1b\.rv1b_t\$" "$tmp/listing.txt" >&2; then
      echo "M8-T1b review: FAIL F1 (a): the statement checker sees the line above, a witness of ReviewM8T1b.rv1b_t (precondition False) that decide checked against rv1b_t's precondition, so check-proof-statements.sh accepts the vacuous statement" >&2
      fail=1
    fi
    n="$(grep -cE "^witness${T}[^${T}]*${T}rv1b_t\$" "$tmp/listing.txt")"
    if [ "$n" != 2 ]; then
      echo "M8-T1b review: FAIL F1 (a): the listing gives rv1b_t $n witnesses, want 2:" >&2; cat "$tmp/listing.txt" >&2; fail=1
    fi
  fi
fi

# F1 (b)
if ! { lean_mod Models/ShadowDef && lean_mod ShadowDef; } > "$tmp/shadowdef.txt" 2>&1; then
  echo "M8-T1b review: FAIL F1 (b): ShadowDef.lean does not build (a witness of _root_.rv1b_d refused):" >&2
  sed -n '1,20p' "$tmp/shadowdef.txt" >&2; fail=1
elif ! lean_chk CheckShadowDef > "$tmp/check-shadowdef.txt" 2>&1; then
  echo "M8-T1b review: FAIL F1 (b):" >&2; sed -n '1,20p' "$tmp/check-shadowdef.txt" >&2; fail=1
fi

if [ "$fail" = 0 ]; then echo "M8-T1b review: ok"; exit 0; fi
echo "M8-T1b review: FAILED" >&2; exit 1
