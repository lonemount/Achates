import AchatesProof.Tv.ContextualComponent
import AchatesExec

namespace AchatesProof.Tv.PreparedPackedStepTests
open Lean Meta Elab Command Lean.Order PackedInduction

mutual
  def a (stride n : JInt) : JResult JInt := b (Java.isub n stride) stride
  partial_fixpoint
  def b (n stride : JInt) : JResult JInt := a stride (Java.isub n stride)
  partial_fixpoint
end
def doc : Sem.Ir.Doc := {}
def otherDoc : Sem.Ir.Doc := {}

private def divergent : Observation (JInt → JResult JInt) where
  holds f := ∀ n, f n = .div
  admissible := admissible_pi_apply (fun (_ : JInt) (result : JResult JInt) => result = .div)
    fun _ => admissible_flatOrder _ rfl

private def audit (type proof : Expr) : MetaM Unit := do
  let type ← instantiateMVars type
  let proof ← instantiateMVars proof
  unless #[type,proof].all (fun e => !e.hasFVar && !e.hasMVar &&
      !e.hasLevelMVar && !e.hasLooseBVars) do throwError "packed step is not closed"
  let name ← withOptions (Elab.async.set · false) <|
    mkAuxLemma [] type proof (cache := false)
  unless (← collectAxioms name).all
      (fun n => [``propext, ``Classical.choice, ``Quot.sound].contains n) do
    throwError "packed step has unexpected axioms"

/-- error: tv.packed_step.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedPackedStep.get (mkConst ``doc) (mkConst ``a)

achates_tv_source doc.methods
achates_tv_source otherDoc.methods
/-- error: tv.fixed_point.unprepared -/
#guard_msgs in
achates_tv_packed_step doc a
achates_tv_fixed_point doc a
achates_tv_fixed_point_member doc a
achates_tv_component_member doc a 0
achates_tv_component_member doc b 1
achates_tv_component_layout_begin doc a
achates_tv_component_layout_member doc a 0
achates_tv_component_layout_member doc a 1
achates_tv_component_layout_finish doc a 2
achates_tv_component_dependencies doc a
achates_tv_component_dependencies doc b
achates_tv_component_step doc a
achates_tv_component_step doc b
/-- error: tv.fixed_point.member.unprepared -/
#guard_msgs in
achates_tv_packed_step doc a
achates_tv_fixed_point_member doc b
achates_tv_packed_step doc a
achates_tv_packed_step doc b
achates_tv_packed_step doc b
/-- error: tv.packed_step.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedPackedStep.get (mkConst ``otherDoc) (mkConst ``a)

run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let joint ← PreparedFixedPoint.get doc (mkConst ``a)
  let member ← PreparedComponent.get doc (mkConst ``a)
  let layout ← PreparedComponentLayout.getPrepared doc (mkConst ``a)
  let rows ← #[mkConst ``a, mkConst ``b].mapM fun model => PreparedPackedStep.get doc model
  member.info.fixedParamPerms.perms[0]!.forallTelescope member.type fun fixed => do
    let α := mkAppN joint.domain fixed
    let inst := mkAppN joint.order fixed
    let F := mkAppN joint.functional fixed
    let motive ← whnf (← mkAppM ``Observation.holds #[mkConst ``divergent])
    let hadm ← mkAppM ``Observation.admissible #[mkConst ``divergent]
    let observations := rows.map (·.observationAt fixed motive hadm)
    let whole ← mkAppOptM ``Observation.and #[α, inst, observations[0]!, observations[1]!]
    let source ← mkAppOptM ``Observation.holds #[α, inst, whole]
    let rules ← rows.mapIdxM fun i row => do
      let selectors ← row.direct.mapM fun j => do
        withLocalDeclD `joint α fun x => do
          withLocalDeclD `ih (mkApp source x) fun ih => do
            let selected ← mkAppM (if j == 0 then ``And.left else ``And.right) #[ih]
            mkLambdaFVars #[x, ih] selected
      let stepRow ← PreparedComponentStep.get doc (layout.model i) layout
      let stepType := stepRow.typeAt fixed (fun _ => motive)
      let step ← forallBoundedTelescope stepType (some (2 * row.direct.size)) fun xs goal => do
        unless row.direct.size == 1 do throwError "test member is not one-edge"
        withLocalDeclD `n (mkConst ``JInt) fun n => do
          let next ← mkAppM ``Java.isub #[n, fixed[0]!]
          let proof := mkApp xs[1]! next
          let expected ← instantiateForall goal #[n]
          unless ← isDefEq (← inferType proof) expected do
            throwError "prepared step type changed its equation"
          mkLambdaFVars (xs.push n) proof
      let rule ← row.ruleAt fixed (fun _ => motive) hadm source selectors step
      let expected ← mkAppOptM ``Rule #[α, inst, F, source, observations[i]!]
      audit (← mkForallFVars fixed expected) (← mkLambdaFVars fixed rule)
      -- A selector for the wrong approximant must not kernel-check, even
      -- when all members have identical types and the same motive.
      let wrong ← withLocalDeclD `joint α fun x => do
        withLocalDeclD `ih (mkApp source x) fun ih => do
          let selected ← mkAppM (if row.direct[0]! == 0 then ``And.right else ``And.left) #[ih]
          mkLambdaFVars #[x, ih] selected
      let bad ← row.ruleAt fixed (fun _ => motive) hadm source #[wrong] step
      let refused ← withoutModifyingEnv do
        try
          audit (← mkForallFVars fixed expected) (← mkLambdaFVars fixed bad)
          pure false
        catch _ => pure true
      unless refused do throwError "wrong direct selector was accepted"
      return rule
    let rule ← mkAppOptM ``Rule.and
      #[α, inst, F, source, observations[0]!, observations[1]!, rules[0]!, rules[1]!]
    let proof ← mkAppOptM ``prove
      #[α, inst, F, mkAppN joint.monotone fixed, whole, rule]
    for i in [:2] do
      let proof ← mkAppM (if i == 0 then ``And.left else ``And.right) #[proof]
      let own := (layout.row i).member
      let perm := own.info.fixedParamPerms.perms[i]!
      let expected ← forallTelescope (layout.typeAt fixed i) fun xs _ => do
        mkForallFVars xs (← mkEq (mkAppN (layout.model i) (perm.buildArgs fixed xs))
          (← mkAppOptM ``JResult.div #[mkConst ``JInt]))
      audit (← mkForallFVars fixed expected) (← mkLambdaFVars fixed proof)
  for name in [``a, ``b] do
    for suffix in [`fixpoint_induct, `mutual_fixpoint_induct] do
      if (← getEnv).contains (name ++ suffix) then
        throwError "packed step realized standard induction"

private def contextMotive (layout : PreparedComponentLayout.Layout) (fixed : Array Expr)
    (root : Nat) : MetaM Expr := do
  withLocalDeclD `approx (layout.typeAt fixed root) fun approx => do
    withLocalDeclD `n (mkConst ``JInt) fun n => do
      let body ← mkAppM ``Sem.Tv.Converges
        #[mkApp (mkConst ``Eq [Level.one]) (mkConst ``JInt), mkApp approx n,
          ← mkAppOptM ``JResult.div #[mkConst ``JInt]]
      mkLambdaFVars #[approx] (← mkForallFVars #[n] body)

-- The contextual consumer uses prepared families, not a generated curried
-- principle. Its fixed argument is local to this induction.
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let member ← PreparedComponent.get doc (mkConst ``a)
  let layout ← PreparedComponentLayout.getPrepared doc (mkConst ``a)
  member.info.fixedParamPerms.perms[0]!.forallTelescope member.type fun fixed => do
    for root in [:2] do
      let goals ← ContextualComponent.create doc layout fixed
      let motive ← contextMotive layout fixed root
      for i in [:2] do
        goals.assignMotive i motive
      for i in [:2] do
        let step ← goals.step i
        let type ← whnf (← inferType step)
        let proof ← forallBoundedTelescope type (some 2) fun xs goal => do
          withLocalDeclD `n (mkConst ``JInt) fun n => do
            let next ← mkAppM ``Java.isub #[n, fixed[0]!]
            let proof := mkApp xs[1]! next
            unless ← isDefEq (← inferType proof) (← instantiateForall goal #[n]) do
              throwError "contextual step has the wrong equation"
            mkLambdaFVars (xs.push n) proof
        step.mvarId!.assign proof
      let proof ← goals.assemblePacked root
      let perm := member.info.fixedParamPerms.perms[root]!
      let expected ← forallTelescope (layout.typeAt fixed root) fun xs _ => do
        mkForallFVars xs (← mkAppM ``Sem.Tv.Converges
          #[mkApp (mkConst ``Eq [Level.one]) (mkConst ``JInt),
            mkAppN (layout.model root) (perm.buildArgs fixed xs),
            ← mkAppOptM ``JResult.div #[mkConst ``JInt]])
      audit (← mkForallFVars fixed expected) (← mkLambdaFVars fixed proof)
    -- A requested but unreached dependency takes the prepared trivial
    -- family. Its pending step is discharged without assuming it was reached.
    let goals ← ContextualComponent.create doc layout fixed
    discard <| goals.step 0
    let proof ← goals.assemblePacked 0
    audit (← mkForallFVars fixed (← inferType proof)) (← mkLambdaFVars fixed proof)
    -- A reached member with an unfinished step is never replaced by True.
    let unfinished ← ContextualComponent.create doc layout fixed
    unfinished.assignMotive 0 (← contextMotive layout fixed 0)
    discard <| unfinished.step 0
    let refused ← try
      discard <| unfinished.assemblePacked 0
      pure false
    catch _ => pure true
    unless refused do throwError "unfinished packed step was accepted"
  for name in [``a, ``b] do
    for suffix in [`fixpoint_induct, `mutual_fixpoint_induct] do
      if (← getEnv).contains (name ++ suffix) then
        throwError "contextual packed assembly realized standard induction"

end AchatesProof.Tv.PreparedPackedStepTests
