import Lean

/-! The review set's check commands. Not judged.
`#review_type thm : T`: the constant's type and the elaborated `T`, each beta-reduced (`achates_theorem` inserts each hole
as an assigned metavariable, and `instantiateMVars` beta-reduces an applied hole), are alpha-equivalent (`Expr.eqv`:
binder names and annotations aside, the same expression; not `isDefEq`).
`#review_binders thm : [n, …]` / `#review_binders thm.1 : [n, …]`: the user names of the leading `∀` binders of the type
(of its first conjunct, with `.1`), in order, are exactly these. -/

namespace ReviewM8T5i
open Lean Elab Command Meta

syntax (name := reviewType) "#review_type " ident " : " term : command
syntax (name := reviewBinders) "#review_binders " ident (".1")? " : " "[" ident,* "]" : command

@[command_elab reviewType] def elabReviewType : CommandElab := fun stx => do
  liftTermElabM do
    let c ← realizeGlobalConstNoOverloadWithInfo stx[1]
    let actual ← Core.betaReduce (← instantiateMVars (← getConstInfo c).type)
    let want ← Term.elabType stx[3]
    Term.synthesizeSyntheticMVarsNoPostponing
    let want ← Core.betaReduce (← instantiateMVars want)
    unless actual.eqv want do
      throwError "review_type: {c} has the type{indentExpr actual}\nnot the instance{indentExpr want}"

@[command_elab reviewBinders] def elabReviewBinders : CommandElab := fun stx => do
  liftTermElabM do
    let c ← realizeGlobalConstNoOverloadWithInfo stx[1]
    let mut ty := (← getConstInfo c).type
    if !stx[2].isNone then
      unless ty.isAppOfArity ``And 2 do throwError "review_binders: {c} is no conjunction"
      ty := ty.getArg! 0
    let want := stx[5].getSepArgs.toList.map (·.getId)
    let mut got : List Name := []
    for _ in want do
      let .forallE n _ b _ := ty | break
      got := got ++ [n]; ty := b
    unless got == want do
      throwError "review_binders: {c}'s leading binders are {got}, not {want}"

end ReviewM8T5i
