import AchatesProof.SpecAttr
import AchatesProof.SealedEquations

/-!
Specifications are generated from the sealed equations, not a second operation
list. Fallible operations have exact normal and exceptional postconditions,
with termination proved by splitting their finite tests. Total operations
have the value specification of `ok (f args)`. No operation is unfolded: the
only rewrites for public operations are their proved `_def` equations.
-/

namespace AchatesProof.Spec
universe u
theorem of_equation {α : Type u} (x y : JResult α) (h : x = y) (hy : y ≠ .div) :
    Spec x (fun a => y = .ok a) (fun e => y = .throw e) := by
  subst x
  exact Spec.exact y hy

theorem of_value_equation {α : Type u} (x y : α) (h : x = y) :
    Spec (JResult.ok x) (fun a => a = y) := h
end AchatesProof.Spec

namespace AchatesProof.OperationSpecs
open Lean Meta Elab Command Term

def operations (env : Environment) : Array Name :=
  (env.constants.fold (init := #[]) fun acc n _ =>
    match n with
    | .str f "holder" =>
      if (`Java).isPrefixOf f || (`Jdk).isPrefixOf f then acc.push f else acc
    | _ => acc).qsort Name.lt

elab "operation_specs" : command => do
  let ops := operations (← getEnv)
  let eqns : Array (TSyntax `Lean.Parser.Tactic.simpLemma) ← ops.mapM fun f => do
    let id := mkIdent (f.appendAfter "_def")
    `(Lean.Parser.Tactic.simpLemma| $id:ident)
  for f in ops do
    liftTermElabM do
      let eqn ← getConstInfo (f.appendAfter "_def")
      let (type, value) ← forallTelescope eqn.type fun xs eq => do
        let lhs := eq.getArg! 1
        let rhs := eq.getArg! 2
        let eqpf := mkAppN (mkConst eqn.name) xs
        let pf ← if (← whnfR (← inferType lhs)).isAppOfArity ``JResult 1 then do
          let nd ← mkAppM ``Ne #[rhs, (← mkAppOptM ``JResult.div #[some (← whnfR (← inferType lhs)).appArg!])]
          let p ← withoutErrToSorry <| elabTermEnsuringType (← `(by
            try simp only [$eqns,*, JArray.loadElem, JArray.storeElem,
              JArray.jdkFill, JArray.jdkCopyOf, JField.loadField, JField.storeField,
              Bind.bind, JResult.instMonad]
            repeat' first | contradiction | (intro h; contradiction) | split at *)) nd
          synthesizeSyntheticMVarsNoPostponing
          mkAppM ``Spec.of_equation #[lhs, rhs, eqpf, ← instantiateMVars p]
        else mkAppM ``Spec.of_value_equation #[lhs, rhs, eqpf]
        pure (← mkForallFVars xs (← inferType pf), ← mkLambdaFVars xs pf)
      addDecl (.thmDecl { name := f.appendAfter "_spec", levelParams := [], type, value })
    elabCommand (← `(attribute [jspec 500] $(mkIdent (f.appendAfter "_spec"))))
    elabCommand (← `(attribute [java_bv] $(mkIdent (f.appendAfter "_def"))))

operation_specs

/-- Fail the build on a missing spec, an unregistered spec, or an extra
assumption beyond the sealed equation. This enumerates the environment again. -/
elab "check_operation_specs" : command => liftTermElabM do
  let ops := operations (← getEnv)
  for f in ops do
    let name := f.appendAfter "_spec"
    let info ← getConstInfo name
    unless info.isTheorem do throwError "missing operation spec: {name}"
    let (_, _, conclusion) ← forallMetaTelescopeReducing info.type
    let some parts := JStep.parseSpec? conclusion
      | throwError "not a specification: {name}"
    unless (← JStep.declaredSpecs parts.x).contains name do
      throwError "unregistered operation spec: {name}"
    let allowed ← collectAxioms (f.appendAfter "_def")
    for ax in ← collectAxioms name do
      unless allowed.contains ax || [``propext, ``Classical.choice, ``Quot.sound].contains ax do
        throwError "operation spec {name}: unexpected assumption {ax}"
  logInfo m!"sealed operation specifications checked: {ops.size}"

check_operation_specs
end AchatesProof.OperationSpecs
