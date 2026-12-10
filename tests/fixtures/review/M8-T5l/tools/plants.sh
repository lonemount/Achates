#!/usr/bin/env bash
# The reviewer's plants for the M8-T5l set (not run by run.sh). Each copies lean/AchatesProof/Scan.lean or
# Templates.lean, removes or weakens one rule, compiles the copy alone with plain lean into <scratch>/<plant>/olean
# (every other AchatesProof olean of the package linked beside it, since the first AchatesProof/ directory on LEAN_PATH
# is the package), and runs run.sh with REVIEW_M8T5L_PLANT. The null plant must pass; every other must fail at the
# module its row names (run.sh's lines are kept in <scratch>/<plant>/run.txt).
#   tests/fixtures/review/M8-T5l/tools/plants.sh <repo root> <fresh scratch dir>
# Exit 0 when every plant behaves as its row says.
set -uo pipefail
root="$(cd "$1" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -e "$2" ] && { echo "plants: $2 exists; give a fresh directory" >&2; exit 2; }
mkdir -p "$2" && scratch="$(cd "$2" && pwd)"
( cd "$root/lean" && lake build AchatesProof ) > "$scratch/build.txt" 2>&1 || { echo "plants: lake build failed" >&2; exit 2; }
lp="$(cd "$root/lean" && lake env printenv LEAN_PATH)"
pkg="$root/lean/.lake/build/lib/lean/AchatesProof"
bad=0
plant() {  # plant <name> <Scan|Templates> <want: pass|fail> <failing module> <old> <new>
  local p="$scratch/$1"
  mkdir -p "$p/src/AchatesProof" "$p/olean/AchatesProof"
  python3 -I - "$root/lean/AchatesProof/$2.lean" "$p/src/AchatesProof/$2.lean" "$5" "$6" <<'PY' || { echo "plants: $1: the edit does not apply" >&2; bad=1; return; }
import sys
s = open(sys.argv[1], encoding='utf-8').read()
assert s.count(sys.argv[3]) == 1
open(sys.argv[2], 'w', encoding='utf-8').write(s.replace(sys.argv[3], sys.argv[4]))
PY
  for f in "$pkg"/*; do
    case "$(basename "$f")" in "$2".*) ;; *) ln -s "$f" "$p/olean/AchatesProof/$(basename "$f")" ;; esac
  done
  if ! ( cd "$root/lean" && LEAN_PATH="$p/olean:$lp" lean -R "$p/src" -o "$p/olean/AchatesProof/$2.olean" "$p/src/AchatesProof/$2.lean" ) > "$p/compile.txt" 2>&1; then
    echo "plants: $1: the copy does not compile" >&2; sed -n '1,10p' "$p/compile.txt" >&2; bad=1; return
  fi
  REVIEW_M8T5L_PLANT="$p/olean" bash "$here/run.sh" "$root" > "$p/run.txt" 2>&1
  local rc=$?
  if [ "$3" = pass ] && [ $rc = 0 ]; then
    echo "plants: $1: run.sh exit 0, as it should"
  elif [ "$3" = fail ] && [ $rc != 0 ] && grep -q "FAIL $4.lean" "$p/run.txt"; then
    echo "plants: $1: run.sh exit $rc, $4.lean failed, as it should"
  else
    echo "plants: $1: WRONG, run.sh exit $rc, wanted $3 ($4)" >&2; sed -n '1,12p' "$p/run.txt" >&2; bad=1
  fi
}
plant nullScan Scan pass - '/-- Judge every node and identifier leaf' '/-- (null plant) Judge every node and identifier leaf'
plant nullTemplates Templates pass - '/-- Recompute a tagged declaration' '/-- (null plant) Recompute a tagged declaration'
plant stopBelowRefused Scan fail Loop \
  '  for arg in args do
    result := result ++ judge arg
  return result' '  if result.isEmpty then
    for arg in args do
      result := result ++ judge arg
  return result'
plant choiceFirst Scan fail Loop \
  '  for arg in args do
    result := result ++ judge arg
  return result' '  for arg in (if kind == choiceKind then args.extract 0 1 else args) do
    result := result ++ judge arg
  return result'
plant optionPrefix Scan fail Loop \
  'unless option.isIdent && admittedOptions.contains option.getId do' \
  'unless option.isIdent && (admittedOptions.contains option.getId || admittedOptions.contains option.getId.getPrefix) do'
plant scopeErrorsDropped Scan fail Loop \
  '        result := { result with refusals := result.refusals ++ (← errors state.messages) }' '        pure ()'
plant entryImportsOnly Scan fail Closure \
  '(← errors messages) ++ importRefusals ctx header }
  if messages.hasErrors then return (done.insert name, result)' \
  '(← errors messages) ++ (if active.isEmpty then importRefusals ctx header else #[]) }
  if messages.hasErrors then return (done.insert name, result)'
plant missingAsLibrary Scan fail Closure \
  '    else if (`ProofRegression).isPrefixOf mod then' '    else if false then'
plant importIndex3 Scan fail Closure \
  '    let mod := imp[4]
    unless admittedImportRoots' '    let mod := imp[3]
    unless admittedImportRoots'
plant noVerifyKind Templates fail Kind \
  '  withLCtx {} {} <| withoutAutoBoundImplicit <| withoutErrToSorry do
    requireTheorem decl
    let env ← getEnv' '  withLCtx {} {} <| withoutAutoBoundImplicit <| withoutErrToSorry do
    let env ← getEnv'
plant noTargetKind Templates fail Kind \
  'private def verifyStatement (decl : Name) (inst : Instance) : TermElabM Unit := do
  requireTheorem decl' 'private def verifyStatement (decl : Name) (inst : Instance) : TermElabM Unit := do'
plant kindAdded Scan fail Lists \
  '  `Lean.Parser.Command.ctor
]' '  `Lean.Parser.Command.ctor,
  `Lean.Parser.Command.universe
]'
plant kindDropped Scan fail Lists \
  '  `Lean.Parser.Tactic.subst,
' ''
plant optionAdded Scan fail Lists \
  '[`linter.unusedVariables, `maxRecDepth]' '[`linter.unusedVariables, `maxRecDepth, `maxHeartbeats]'
plant rootAdded Scan fail Lists \
  '`Init, `AchatesExec, `AchatesProof, `ProofRegression' '`Init, `AchatesExec, `AchatesProof, `ProofRegression, `Std'
[ "$bad" = 0 ] && { echo "plants: ok"; exit 0; }
echo "plants: FAILED" >&2; exit 1
