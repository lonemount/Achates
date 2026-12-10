import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.PreparedFixedPoint

/-! Handwritten automation tests use the same literal word-list terms as
TvEmitter, while obtaining the complete list from the library rule. The
signature check still independently proves equality with expectedWords. -/
namespace AchatesProof.Tv.TestWords
open Lean Meta

/-- Prepare equations used by a handwritten test model and its local helpers.
Generated packages schedule each block member explicitly. -/
def prepareTestEquations (doc model : Expr) : MetaM Unit := do
  let env ← getEnv
  let mut pending := [model.getAppFn]
  let mut seen : Std.HashSet Name := {}
  repeat
    let anchor :: rest := pending | break
    pending := rest
    let some name := anchor.constName? | continue
    if seen.contains name then continue
    seen := seen.insert name
    let dependencies ← if let some info := Elab.PartialFixpoint.eqnInfoExt.find? env name then do
        discard <| PreparedFixedPoint.prepare doc anchor
        let mut dependencies := []
        for index in [:info.declNames.size] do
          let model ← PreparedComponent.modelAt doc anchor index
          let some member := Elab.PartialFixpoint.eqnInfoExt.find? env model.constName!
            | throwError "test model is missing its fixed-point metadata"
          discard <| PreparedFixedPoint.prepareMember doc model
          discard <| PreparedFixedPoint.prepareEquation doc model
          seen := seen.insert model.constName!
          dependencies := member.value.getUsedConstants.toList ++ dependencies
        pure dependencies
      else if let some (.defnInfo info) := env.find? name then pure info.value.getUsedConstants.toList
      else pure []
    for name in dependencies do
      if (env.getModuleIdxFor? name).isNone then pending := mkConst name :: pending

elab "achates_tv_test_equations " doc:term:max anchor:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← instantiateMVars (← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc)))
    let anchor ← instantiateMVars (← Elab.Term.elabTerm anchor none)
    prepareTestEquations doc anchor

private partial def number (term : Expr) : MetaM Nat := do
  let term ← withTransparency .all <| whnf term
  if let .lit (.natVal n) := term then return n
  if term.isConstOf ``Nat.zero then return 0
  if term.isAppOfArity ``Nat.succ 1 then return (← number term.appArg!) + 1
  throwError "test words require literal parameter indices"

private partial def literalList (term : Expr) : MetaM (Array Expr) := do
  let term ← withTransparency .all <| whnf term
  if term.isAppOf ``List.nil then return #[]
  unless term.isAppOfArity ``List.cons 3 do throwError "test words require a closed word list"
  let word ← withTransparency .all <| whnf term.getAppArgs[1]!
  let head := word.getAppFn
  let mut indices := #[]
  for index in word.getAppArgs do
    indices := indices.push (mkNatLit (← number index))
  return #[mkAppN head indices] ++ (← literalList term.getAppArgs[2]!)

open Elab Term in
elab "tv_test_words% " docSyntax:term:max idSyntax:term:max : term => do
  let doc ← elabTermEnsuringType docSyntax (mkConst ``Sem.Ir.Doc)
  let id ← elabTermEnsuringType idSyntax (mkConst ``String)
  synthesizeSyntheticMVarsNoPostponing
  let words ← mkAppM ``Sem.expectedWords #[← instantiateMVars doc, ← instantiateMVars id]
  mkListLit (mkConst ``Sem.Word) (← literalList words).toList

end AchatesProof.Tv.TestWords
