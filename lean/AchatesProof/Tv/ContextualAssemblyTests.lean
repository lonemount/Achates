import AchatesProof.Tv.MethodAssociations
import AchatesProof.Tv.ProofConjunction

namespace AchatesProof.Tv.ContextualAssemblyTests
open Lean Meta Elab Command

private def audit (proof : Expr) : MetaM Unit := do
  if proof.hasExprMVar || proof.hasLevelMVar || proof.hasFVar then
    throwError "contextual assembly proof is not closed"
  let name ← withOptions (Elab.async.set · false) <| mkAuxLemma [] (← inferType proof) proof
  unless (← collectAxioms name).all
      (fun name => [``propext, ``Classical.choice, ``Quot.sound].contains name) do
    throwError "contextual assembly has unexpected axioms"

-- Distinct leaf propositions ensure a dropped, repeated or reordered leaf
-- cannot pass merely because every member happened to have target True.
run_cmd liftTermElabM do
  for count in [1, 2, 3, 5, 9] do
    let values := (Array.range count).map toExpr
    let types ← values.mapM fun value => mkEq value value
    let proofs ← values.mapM fun value => mkEqRefl value
    let tree ← ProofConjunction.build types
    let proof ← tree.proof proofs
    unless ← isDefEq (← inferType proof) tree.type do throwError "assembled target differs"
    audit proof
    let leaves := tree.projections proof
    unless leaves.size == count do throwError "leaf count differs"
    for i in [:count] do
      let single ← tree.project proof i
      unless ← isDefEq (← inferType single) types[i]! do throwError "single leaf target differs"
      unless ← isDefEq (← inferType leaves[i]!) types[i]! do throwError "ordered leaf target differs"
      audit single
      audit leaves[i]!
    audit (← tree.proof leaves)
    -- A semantic induction step uses the same shape at a new approximant.
    let stepValues := (Array.range count).map fun i => toExpr (i + count)
    let stepTypes ← stepValues.mapM fun value => mkEq value value
    let stepProofs ← stepValues.mapM fun value => mkEqRefl value
    let stepTree ← ProofConjunction.build stepTypes
    let step ← tree.proof stepProofs
    unless ← isDefEq (← inferType step) stepTree.type do throwError "step retained IH leaf types"
    audit step
    let goal ← mkFreshExprMVar tree.type
    let goals ← tree.split goal.mvarId!
    unless goals.size == count do throwError "split leaf count differs"
    for i in [:count] do
      unless ← isDefEq (← goals[i]!.getType) types[i]! do throwError "split leaf target differs"
      goals[i]!.assign proofs[i]!
    audit (← instantiateMVars goal)

/-- error: empty semantic method induction -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ProofConjunction.build #[]

/-- error: semantic method induction target is not a proposition -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ProofConjunction.build #[mkConst ``Nat]

/-- error: semantic method induction proof count differs -/
#guard_msgs in
run_cmd liftTermElabM do
  let tree ← ProofConjunction.build #[mkConst ``True]
  discard <| tree.proof #[]

/-- error: semantic method induction projection index -/
#guard_msgs in
run_cmd liftTermElabM do
  let tree ← ProofConjunction.build #[mkConst ``True]
  discard <| tree.project (mkConst ``True.intro) 1

-- The combined admissibility certificate is checked against the original
-- target, independently of the constructor's child-by-child assembly.
run_cmd liftTermElabM do
  let type ← mkAppM ``JResult #[mkConst ``Nat]
  for count in [1, 3, 6] do
    let proof ← withLocalDeclD `approx type fun approx => do
      let targets ← (Array.range count).mapM fun i => do
        let result ← mkAppM ``JResult.ok #[toExpr i]
        mkAppM ``Sem.Tv.Converges #[mkApp (mkConst ``Eq [Level.one]) (mkConst ``Nat),approx,result]
      let tree ← ProofConjunction.build targets
      let motive ← mkLambdaFVars #[approx] tree.type
      let proof ← tree.admissible approx
      unless ← isDefEq (← inferType proof) (← Induction.admissibleType motive) do
        throwError "combined admissibility target differs"
      return proof
    audit proof

run_cmd liftTermElabM do
  let a := ("same-id", mkConst `a)
  let b := ("same-id", mkConst `b)
  let c := ("c", mkConst `c)
  let d := ("d", mkConst `d)
  let unrelated := ("unrelated", mkConst `unrelated)
  let mut index : MethodAssociations.Index := {}
  -- Discovery order deliberately differs from dependency order and root.
  for key in [unrelated, c, a, d, b] do
    index := index.record key (mkStrLit key.1) key.2
  index := index.record a (mkStrLit "replacement") (mkConst `replacement)
  index := index.addDependency a b |>.addDependency a d |>.addDependency a b
  index := index.addDependency b c |>.addDependency b d
  index := index.addDependency c a |>.addDependency d d
  let .ok rows := index.reached a | throwError "cyclic association closure refused"
  unless rows.map (·.model) == #[c.2, a.2, d.2, b.2] && index.count == 5 do
    throwError "association identity, uniqueness or discovery order differs"
  unless rows[1]!.method == mkStrLit "same-id" do throwError "first representative was replaced"
  let .ok singleton := index.reached d | throwError "singleton closure refused"
  unless singleton.map (·.model) == #[d.2] do throwError "callee retained its caller's associations"
  let missing := ("missing", mkConst `missing)
  if (index.reached missing).isOk then throwError "missing root accepted"
  if ((index.addDependency d missing).reached d).isOk then throwError "missing reached row accepted"
  -- A model or universe difference is part of the exact Expr key.
  let poly0 := ("poly", mkConst ``List [Level.zero])
  let poly1 := ("poly", mkConst ``List [Level.one])
  index := index.record poly0 (mkStrLit "level0") poly0.2
  index := index.record poly1 (mkStrLit "level1") poly1.2
  let .ok rows := index.reached poly1 | throwError "universe key refused"
  unless rows.size == 1 && rows[0]!.method == mkStrLit "level1" do
    throwError "association universes were conflated"

end AchatesProof.Tv.ContextualAssemblyTests
