#!/usr/bin/env bash
# The reviewer's plants for the M8-T5j set (not run by run.sh; about 60 s). Each copies lean/AchatesProof/Templates.lean,
# removes or weakens one rule of `verify` or of the commands, compiles the copy alone with plain lean into
# <scratch>/<plant>/olean (with the package's AchatesProof/Models oleans linked beside it, since the first AchatesProof/
# directory on LEAN_PATH is the package), and runs run.sh with REVIEW_M8T5J_PLANT. The null plant must pass; every other
# must fail, at the fixtures named in its row (the lines run.sh prints are kept in <scratch>/<plant>/run.txt).
#   tests/fixtures/review/M8-T5j/tools/plants.sh <repo root> <fresh scratch dir>
# Exit 0 when every plant behaves as its row says.
set -uo pipefail
root="$(cd "$1" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -e "$2" ] && { echo "plants: $2 exists; give a fresh directory" >&2; exit 2; }
mkdir -p "$2" && scratch="$(cd "$2" && pwd)"
lp="$(cd "$root/lean" && lake env printenv LEAN_PATH)"
bad=0
plant() {  # plant <name> <want: pass|fail> <fixtures> <old> <new>
  local p="$scratch/$1"
  mkdir -p "$p/src/AchatesProof" "$p/olean/AchatesProof"
  python3 -I - "$root/lean/AchatesProof/Templates.lean" "$p/src/AchatesProof/Templates.lean" "$4" "$5" <<'PY' || { echo "plants: $1: the edit does not apply" >&2; bad=1; return; }
import sys
s = open(sys.argv[1]).read()
assert s.count(sys.argv[3]) == 1
open(sys.argv[2], 'w').write(s.replace(sys.argv[3], sys.argv[4]))
PY
  ln -s "$root/lean/.lake/build/lib/lean/AchatesProof/Models" "$p/olean/AchatesProof/Models"
  if ! ( cd "$root/lean" && LEAN_PATH="$p/olean:$lp" lean -R "$p/src" -o "$p/olean/AchatesProof/Templates.olean" "$p/src/AchatesProof/Templates.lean" ) > "$p/compile.txt" 2>&1; then
    echo "plants: $1: the copy does not compile" >&2; bad=1; return
  fi
  REVIEW_M8T5J_PLANT="$p/olean" bash "$here/run.sh" "$root" > "$p/run.txt" 2>&1
  local rc=$?
  if { [ "$2" = pass ] && [ $rc = 0 ]; } || { [ "$2" = fail ] && [ $rc != 0 ]; }; then
    echo "plants: $1: run.sh exit $rc, as it should ($2; $3)"
  else
    echo "plants: $1: WRONG, run.sh exit $rc, wanted $2 ($3)" >&2; bad=1
  fi
}
plant null pass "-" '/-- Recompute a tagged declaration' '/-- (null plant) Recompute a tagged declaration'
plant mainModule fail "Import: honest refused, p10 accepted" \
  'let stmtModule := (moduleOf? (← getEnv) decl).getD (← getMainModule)' 'let stmtModule ← getMainModule'
plant binderDefeq fail "Import p4" \
  '  unless actual.equal domain do' '  unless ← isDefEq actual domain do'
plant noReach fail "Import p5, w1" \
  '  for d in e.getUsedConstants do checkReach env roots ref d

private def elabHole' '  discard <| pure (env, roots)

private def elabHole'
plant noFnModule fail "Import p6, p7" \
  '      checkHole (← getRef) e modelType inst.model
      checkFn modelPrefix e' '      checkHole (← getRef) e modelType inst.model'
plant noHoles fail "Import p8" \
  '  unless exactHoles inst.kind inst.spec.isSome inst.post.isSome inst.fn.isSome (inst.kind == "loopInv") do
    throwError "template holes rule: unexpected or missing hole for {inst.kind}"
' ''
plant noFingerprint fail "Import p9" \
  '  unless fingerprints.lookup inst.kind == some inst.fingerprint do
    throwError "unknown Achates template or schema fingerprint"
  unless exactHoles' '  unless exactHoles'
plant noWitnessInputs fail "Import w1, w2, w6 (w5 by another rule)" \
  '      verifyStatement w.theoremName inst
      checkWitnessInputs inst w.inputs' '      verifyStatement w.theoremName inst'
plant noWitnessType fail "Import w3; Command included variable" \
  '      unless (Kernel.isDefEq (← getEnv) {} actual expected) matches .ok true do' \
  '      unless (Kernel.isDefEq (← getEnv) {} actual expected) matches .ok true || true do'
plant noModelPrefix fail "Import p2" \
  '  if let some parent := generatedParent? env modelPrefix c then' '  if let some parent := (none : Option Name) then'
plant noModelModule fail "Import p3" \
  '  unless (moduleOf? env c).any (isModelModule modelPrefix) do' \
  '  unless (moduleOf? env c).any (isModelModule modelPrefix) || c.getRoot == `ReviewM8T5j do'
plant noTypeRule fail "Import p1" \
  '  unless actual.equal expected do' '  unless actual.equal expected || true do'
plant witnessCommandNoVerify fail "Command included variable" \
  '    setEnv (← ofExcept (witnessAttr.setParam (← getEnv) declName { theoremName := thm, inputs }))
    verify declName' '    setEnv (← ofExcept (witnessAttr.setParam (← getEnv) declName { theoremName := thm, inputs }))'
plant bothTags fail "Import b1" \
  '    | some _, some _ => throwError "declaration has both Achates tags: {decl}"' '    | some inst, some _ => verifyStatement decl inst'
plant macroScopes fail "Command hygienic r (captured)" \
  '  let text := n.toStringWithToken true (fun _ => true)' '  let text := n.eraseMacroScopes.toStringWithToken true (fun _ => true)
  let n := n.eraseMacroScopes'
[ "$bad" = 0 ] && { echo "plants: ok"; exit 0; }
echo "plants: FAILED" >&2; exit 1
