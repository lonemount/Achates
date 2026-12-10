#!/usr/bin/env bash
# The reviewer's plants for the M8-T5n set (not run by run.sh). Each copies one library module, changes it, compiles
# the copy alone with plain lean into <scratch>/<plant>/olean (every other AchatesProof olean of the package, and the
# root AchatesProof.olean, linked beside it, since the first AchatesProof/ directory on LEAN_PATH is the package), then
# runs what its row names with that directory first on LEAN_PATH.
#   tests/fixtures/review/M8-T5n/tools/plants.sh <repo root> <fresh scratch dir>
# Rows:
#   scan     <name> <want: pass|fail>  Scan.lean weakened (or a null edit); run.sh's Leaf.lean must pass or fail. Since
#                                      M8-T5q the anchors are its `find?` line, and the oldLine row (the line before
#                                      M8-T5q, `<identifier> outside nativeReductionNames`) must fail Leaf.lean
#   library  <name> <module> <kind>    <kind> plain: `def reviewM8T5nNative (b : Bool) : Bool := Lean.reduceBool b`
#                                      appended to <module>; collide: `def ReviewM8T5n.Hide.reduceBool` with that value
#                                      (its last component is one of the four) and `def reviewM8T5nWrap` whose value
#                                      names it; private: `private def reduceBool` with that value inside `namespace
#                                      AchatesProof` (named `_private.<module>.0.AchatesProof.reduceBool`) and a wrapper;
#                                      decls: six referrers of other declaration kinds (an opaque body, a theorem's
#                                      proof, a theorem's statement naming Lean.reduceNat, a structure field's default,
#                                      an unsafe def, and a constructor, which has a type and no value: the census's
#                                      type test alone catches it). The product's own ScanTest.lean, compiled fresh, must fail and name
#                                      each constant whose type or value names a root, and Census.lean must name each;
#                                      and a suite file that imports <module> and names the definition (the wrapper for
#                                      collide and private) is admitted by the scan (it names none of the four)
# Exit 0 when every plant behaves as its row says. The plain row for AchatesProof.Array is finding F1 of round 1 (the
# module was outside the test's imports; caught since round 2's imports). The collide row is finding F2 of round 2: it
# reports WRONG on 7b239a4c0 (the test module builds green; it compares last components only). Since 454ca8000 (round 3:
# the whole names are pinned too) every row passes; the private and decls rows were added in round 3 and pass there.
set -uo pipefail
root="$(cd "$1" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -e "$2" ] && { echo "plants: $2 exists; give a fresh directory" >&2; exit 2; }
mkdir -p "$2" && scratch="$(cd "$2" && pwd)"
( cd "$root/lean" && lake build AchatesProof ) > "$scratch/build.txt" 2>&1 || { echo "plants: lake build failed" >&2; exit 2; }
lp="$(cd "$root/lean" && lake env printenv LEAN_PATH)"
lib="$root/lean/.lake/build/lib/lean"
bad=0

make_plant() {  # make_plant <dir> <module file stem, e.g. Scan or Array> <python edit: old new | --append text>
  local p="$1" stem="$2"
  mkdir -p "$p/src/AchatesProof" "$p/olean/AchatesProof"
  python3 -I - "$root/lean/AchatesProof/$stem.lean" "$p/src/AchatesProof/$stem.lean" "$3" "$4" <<'PY' || return 1
import sys
s = open(sys.argv[1], encoding='utf-8').read()
if sys.argv[3] == '--append':
    s = s + sys.argv[4]
else:
    assert s.count(sys.argv[3]) == 1
    s = s.replace(sys.argv[3], sys.argv[4])
open(sys.argv[2], 'w', encoding='utf-8').write(s)
PY
  for f in "$lib/AchatesProof"/*; do
    case "$(basename "$f")" in "$stem".*) ;; *) ln -s "$f" "$p/olean/AchatesProof/$(basename "$f")" ;; esac
  done
  ln -s "$lib/AchatesProof.olean" "$p/olean/AchatesProof.olean"
  ( cd "$root/lean" && LEAN_PATH="$p/olean:$lp" lean -R "$p/src" -o "$p/olean/AchatesProof/$stem.olean" "$p/src/AchatesProof/$stem.lean" ) > "$p/compile.txt" 2>&1
}

scan() {  # scan <name> <want> <old> <new>
  local p="$scratch/$1"
  make_plant "$p" Scan "$3" "$4" || { echo "plants: $1: the edit does not apply or the copy does not compile" >&2; sed -n '1,10p' "$p/compile.txt" >&2; bad=1; return; }
  REVIEW_M8T5N_PLANT="$p/olean" REVIEW_M8T5N_MODULES=Leaf bash "$here/run.sh" "$root" > "$p/run.txt" 2>&1
  if [ "$2" = pass ] && grep -q "Leaf.lean ok" "$p/run.txt"; then echo "plants: $1: Leaf.lean ok, as it should"
  elif [ "$2" = fail ] && grep -q "FAIL Leaf.lean" "$p/run.txt"; then echo "plants: $1: Leaf.lean failed, as it should"
  else echo "plants: $1: WRONG, wanted Leaf.lean to $2" >&2; sed -n '1,12p' "$p/run.txt" >&2; bad=1; fi
}

library() {  # library <name> <module stem> <kind: plain|collide|private|decls>
  local p="$scratch/$1" stem="$2" text named use
  # named: the constants ScanTest.lean and Census.lean must name, as extended regular expressions, one per word
  if [ "$3" = private ]; then
    text='

namespace AchatesProof
set_option linter.deprecated false in
/-- M8-T5n review plant (round 3): a private helper; its last component is one of the four. Nothing here reduces it. -/
private def reduceBool (b : Bool) : Bool := Lean.reduceBool b

/-- M8-T5n review plant (round 3): a public wrapper of it whose name has no component of the four. -/
def reviewM8T5nPrivWrap (b : Bool) : Bool := reduceBool b
end AchatesProof
'
    named="_private\.AchatesProof\.$stem\.0\.AchatesProof\.reduceBool" use='AchatesProof.reviewM8T5nPrivWrap'
  elif [ "$3" = decls ]; then
    text='

set_option linter.deprecated false
namespace ReviewM8T5nK
/-- M8-T5n review plants (round 3): referrers by declaration kind. Nothing here reduces them. -/
opaque opq : Bool → Bool := fun b => Lean.reduceBool b
theorem thmProof : True := (fun _ => trivial) (Lean.reduceBool true)
theorem thmType (b : Bool) (_h : Lean.reduceNat 3 = 3) : b = b := rfl
structure S where
  f : Bool := Lean.reduceBool true
unsafe def uns (b : Bool) : Bool := Lean.reduceBool b
structure T where
  h : Lean.reduceBool true = true
end ReviewM8T5nK
'
    named='ReviewM8T5nK\.opq ReviewM8T5nK\.thmProof ReviewM8T5nK\.thmType ReviewM8T5nK\.S\.f\._default ReviewM8T5nK\.uns ReviewM8T5nK\.T\.mk[],]'
    use='ReviewM8T5nK.opq'
  elif [ "$3" = collide ]; then
    text='

set_option linter.deprecated false in
/-- M8-T5n review plant (F2): a library referrer whose last component is one of the four. Nothing here reduces it. -/
def ReviewM8T5n.Hide.reduceBool (b : Bool) : Bool := Lean.reduceBool b

/-- M8-T5n review plant (F2): a wrapper of it whose name has no component of the four. -/
def reviewM8T5nWrap (b : Bool) : Bool := ReviewM8T5n.Hide.reduceBool b
'
    named='ReviewM8T5n.Hide.reduceBool' use='reviewM8T5nWrap'
  else
    text='

set_option linter.deprecated false in
/-- M8-T5n review plant: a library definition whose value names native reduction. Nothing here reduces it. -/
def reviewM8T5nNative (b : Bool) : Bool := Lean.reduceBool b
'
    named='reviewM8T5nNative' use='reviewM8T5nNative'
  fi
  make_plant "$p" "$stem" --append "$text" \
    || { echo "plants: $1: the copy does not compile" >&2; sed -n '1,10p' "$p/compile.txt" >&2; bad=1; return; }
  # the library's own test, as the product writes it, compiled fresh against the planted library
  ( cd "$root/lean" && LEAN_PATH="$p/olean:$lp" lean "$root/lean/AchatesProof/ScanTest.lean" ) > "$p/scantest.txt" 2>&1
  local rc=$?
  # a suite file that imports the planted module and names the definition: what the scan says of it
  cat > "$p/Suite.lean" <<EOF
import AchatesProof
import AchatesProof.$stem
open Lean Elab Command AchatesProof.Scan
#guard_msgs in
run_cmd do
  let r ← liftIO <| scanSource (← getEnv) "Suite.lean" "import AchatesProof\nimport AchatesProof.$stem\ndef probe (b : Bool) := $use b\n"
  unless r.refusals.isEmpty do throwError "refused: {r.refusals.map toString}"
EOF
  ( cd "$root/lean" && LEAN_PATH="$p/olean:$lp" lean "$p/Suite.lean" ) > "$p/suite.txt" 2>&1 && [ ! -s "$p/suite.txt" ] \
    && echo "plants: $1: a suite file importing AchatesProof.$stem and naming the definition is admitted by the scan" \
    || { echo "plants: $1: the scan probe did not run cleanly" >&2; sed -n '1,8p' "$p/suite.txt" >&2; bad=1; }
  REVIEW_M8T5N_PLANT="$p/olean" REVIEW_M8T5N_MODULES=Census bash "$here/run.sh" "$root" > "$p/run.txt" 2>&1
  local n names
  read -ra names <<< "$named"   # split on spaces without pathname expansion (a word may hold a bracket expression)
  for n in "${names[@]}"; do
    grep -qE "$n" "$p/run.txt" && echo "plants: $1: Census.lean names $n, as it should" \
      || { echo "plants: $1: WRONG, Census.lean does not name $n" >&2; sed -n '1,8p' "$p/run.txt" >&2; bad=1; }
    if [ $rc != 0 ] && grep -qE "$n" "$p/scantest.txt"; then
      echo "plants: $1: ScanTest.lean fails and names $n, as it should"
    else
      echo "plants: $1: WRONG, ScanTest.lean exit $rc on a library change that adds $n, a constant referring to a root" >&2
      sed -n '1,6p' "$p/scantest.txt" >&2; bad=1
    fi
  done
}

scan nullScan pass '/-- Judge every node and identifier leaf' '/-- (null plant) Judge every node and identifier leaf'
scan lastComponentOnly fail \
  'if let some component := stx.getId.components.find? nativeReductionNames.contains then' \
  'if let some component := [stx.getId.components.getLast!].find? nativeReductionNames.contains then'
scan notBelowRefused fail \
  '  for arg in args do
    result := result ++ judge arg
  return result' '  if admittedKinds.contains kind then
    for arg in args do
      result := result ++ judge arg
  return result'
scan listDropsOne fail '`reduceBool, `reduceNat, `ofReduceBool, `ofReduceNat' '`reduceBool, `reduceNat, `ofReduceBool'
scan substring fail \
  'if let some component := stx.getId.components.find? nativeReductionNames.contains then' \
  'if let some component := stx.getId.components.find? (fun c => nativeReductionNames.toList.any fun n => (c.toString.splitOn n.toString).length > 1) then'
scan rawText fail \
  'if let some component := stx.getId.components.find? nativeReductionNames.contains then' \
  'if let some component := (match stx with | .ident _ raw _ _ => raw.toString.toName | _ => .anonymous).components.find? nativeReductionNames.contains then'
scan oldLine fail '      | some c => s!"in {r.list} (the component {c})"' '      | some _ => s!"outside {r.list}"'
library inClosure CommonSpecs plain
library outsideClosure Array plain
library collide Array collide
library private Array private
library decls CommonSpecs decls

if [ "$bad" = 0 ]; then echo "plants: ok"; exit 0; fi
echo "plants: FAILED" >&2; exit 1
