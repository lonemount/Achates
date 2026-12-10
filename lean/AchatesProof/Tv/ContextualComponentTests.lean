import AchatesProof.Tv.PreparedComponentTests

namespace AchatesProof.Tv.ContextualComponentTests
open Lean Meta Elab Command PreparedComponentTests

private def audit (proof : Expr) : MetaM Unit := do
  let proof ← instantiateMVars proof
  if proof.hasFVar || proof.hasMVar || proof.hasLevelMVar then
    throwError "contextual component proof is not closed"
  let name ← withOptions (Elab.async.set · false) <| mkAuxLemma [] (← inferType proof) proof
  unless (← collectAxioms name).all
      (fun n => [``propext, ``Classical.choice, ``Quot.sound].contains n) do
    throwError "contextual component has unexpected axioms"

achates_tv_source doc.methods
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  for root in [mkConst ``leftModel, mkConst ``a, mkConst ``self,
      mkConst ``poly [Level.zero], mkConst ``fixedA [Level.zero, Level.succ Level.zero]] do
    let some info := PartialFixpoint.eqnInfoExt.find? (← getEnv) root.constName!
      | throwError "missing test metadata"
    for i in [:info.declNames.size] do discard <| PreparedComponent.prepareMemberAt doc root i
    PreparedComponentLayout.prepareBegin doc root
    for i in [:info.declNames.size] do PreparedComponentLayout.prepareMember doc root i
    PreparedComponentLayout.prepareFinish doc root info.declNames.size
    for i in [:info.declNames.size] do
      discard <| PreparedComponent.prepareDependenciesAt doc root i
      discard <| PreparedComponentStep.prepareAt doc root i

-- Actual fixed permutations and universes must survive the final application.
-- Requesting a step touches just its direct motives. In the three-member
-- block, b and c each leave the third member without a slot, even at assembly.
run_cmd liftTermElabM do
  for root in [mkConst ``leftModel, mkConst ``rightModel, mkConst ``a,
      mkConst ``b, mkConst ``c, mkConst ``poly [Level.zero],
      mkConst ``fixedA [Level.zero, Level.succ Level.zero]] do
    let member ← PreparedComponent.get (mkConst ``doc) root
    let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) root
    let perm := member.info.fixedParamPerms.perms[member.index]!
    perm.forallTelescope member.type fun fixed => do
      let goals ← ContextualComponent.create (mkConst ``doc) layout fixed
      unless (← goals.requested) == 0 do throwError "eager component slots"
      let motive ← goals.motive member.index
      unless (← goals.motive member.index) == motive && (← goals.requested) == 1 do
        throwError "motive slot not shared"
      let row ← PreparedComponentStep.get (mkConst ``doc) root layout
      let step ← withLocalDeclD `laterEntry (mkConst ``Nat) fun entry => do
        let step ← goals.step member.index
        unless !((← step.mvarId!.getDecl).lctx.contains entry.fvarId!) &&
            !((← goals.context member.index).contains entry.fvarId!) do
          throwError "later entry escaped into an earlier obligation"
        return step
      unless (← goals.step member.index) == step && (← goals.requested) == row.motives.size do
        throwError "step did not request exactly its direct motives"
      let principle ← realizeGlobalConstNoOverloadCore (root.constName! ++ `fixpoint_induct)
      let proof ← goals.assemble (mkConst principle root.constLevels!)
      unless (← goals.requested) == row.motives.size do throwError "assembly created unused slots"
      unless ← isDefEq (← inferType proof) (mkConst ``True) do
        throwError "unused point did not retain the original trivial motive"
      audit (← mkLambdaFVars fixed proof)

achates_tv_component_layout_begin doc self
achates_tv_component_layout_member doc self 0
achates_tv_component_layout_finish doc self 1
achates_tv_component_step doc self

private def selfMotive (layout : PreparedComponentLayout.Layout) (fixed : Array Expr) : MetaM Expr := do
  let row := layout.row 0
  let perm := row.member.info.fixedParamPerms.perms[0]!
  withLocalDeclD `approx (layout.typeAt fixed 0) fun approx => do
    let body ← forallTelescope (layout.typeAt fixed 0) fun xs _ => do
      let target := mkAppN (mkConst ``self) (perm.buildArgs fixed xs)
      mkForallFVars xs (← mkAppM ``Sem.Tv.Converges
        #[mkApp (mkConst ``Eq [Level.one]) (mkConst ``JInt),mkAppN approx xs,target])
    mkLambdaFVars #[approx] body

-- A reached point retains its genuine observation and step. This checks
-- more than all-True applications: a self edge's step is precisely its IH.
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) (mkConst ``self)
  let member := (layout.row 0).member
  member.info.fixedParamPerms.perms[0]!.forallTelescope member.type fun fixed => do
    let goals ← ContextualComponent.create (mkConst ``doc) layout fixed
    goals.assignMotive 0 (← selfMotive layout fixed)
    let step ← goals.step 0
    let (_,body) ← step.mvarId!.intro `approx
    let (ih,body) ← body.intro `ih
    body.assign (mkFVar ih)
    let principle ← realizeGlobalConstNoOverloadCore (``self ++ `fixpoint_induct)
    audit (← mkLambdaFVars fixed (← goals.assemble (mkConst principle)))

/-- error: tv.component.point.index -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) (mkConst ``b)
  let goals ← ContextualComponent.create (mkConst ``doc) layout #[]
  discard <| goals.step layout.size

/-- error: tv.component.point.unfinished -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) (mkConst ``self)
  let member := (layout.row 0).member
  member.info.fixedParamPerms.perms[0]!.forallTelescope member.type fun fixed => do
    let goals ← ContextualComponent.create (mkConst ``doc) layout fixed
    goals.assignMotive 0 (← selfMotive layout fixed)
    let principle ← realizeGlobalConstNoOverloadCore (``self ++ `fixpoint_induct)
    discard <| goals.assemble (mkConst principle)

/-- error: tv.component.point.unfinished -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) (mkConst ``self)
  let member := (layout.row 0).member
  member.info.fixedParamPerms.perms[0]!.forallTelescope member.type fun fixed => do
    let goals ← ContextualComponent.create (mkConst ``doc) layout fixed
    goals.assignMotive 0 (← selfMotive layout fixed)
    discard <| goals.step 0
    let principle ← realizeGlobalConstNoOverloadCore (``self ++ `fixpoint_induct)
    discard <| goals.assemble (mkConst principle)

/-- error: tv.component.point.repeated -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) (mkConst ``self)
  let member := (layout.row 0).member
  member.info.fixedParamPerms.perms[0]!.forallTelescope member.type fun fixed => do
    let goals ← ContextualComponent.create (mkConst ``doc) layout fixed
    let motive ← selfMotive layout fixed
    goals.assignMotive 0 motive
    goals.assignMotive 0 motive

-- Assigning the outer step to an unfinished child must not pass completion.
/-- error: tv.component.point.unfinished -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) (mkConst ``self)
  let member := (layout.row 0).member
  member.info.fixedParamPerms.perms[0]!.forallTelescope member.type fun fixed => do
    let goals ← ContextualComponent.create (mkConst ``doc) layout fixed
    goals.assignMotive 0 (← selfMotive layout fixed)
    let step ← goals.step 0
    step.mvarId!.assign (← mkFreshExprMVar (← step.mvarId!.getType))
    let principle ← realizeGlobalConstNoOverloadCore (``self ++ `fixpoint_induct)
    discard <| goals.assemble (mkConst principle)

/-- error: tv.component.point.context -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) (mkConst ``self)
  let member := (layout.row 0).member
  member.info.fixedParamPerms.perms[0]!.forallTelescope member.type fun fixed => do
    let goals ← ContextualComponent.create (mkConst ``doc) layout fixed
    withLocalDeclD `lateValue (mkConst ``JInt) fun value => do
      let motive ← withLocalDeclD `approx (layout.typeAt fixed 0) fun approx => do
        let leaf ← mkAppM ``JResult.ok #[value]
        mkLambdaFVars #[approx] (← mkAppM ``Sem.Tv.Converges
          #[mkApp (mkConst ``Eq [Level.one]) (mkConst ``JInt),approx,leaf])
      -- This is a valid admissible observation. Its refusal is solely the
      -- later entry's escaped local, rather than an unsupported predicate.
      discard <| Induction.admissible motive
      goals.assignMotive 0 motive

end AchatesProof.Tv.ContextualComponentTests
