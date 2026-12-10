import AchatesProof.Tv.PreparedFixedPoint
import AchatesExec

namespace AchatesProof.Tv.PreparedFixedPointTests
open Lean Meta Elab Command Lean.Order PackedInduction

mutual
  def a.{u} (α : Type u) (x : α) (n : JInt) : JResult α :=
    b (Java.isub n 1#32) α x
  partial_fixpoint
  def b.{u} (n : JInt) (α : Type u) (x : α) : JResult α :=
    c α (Java.isub n 1#32) x
  partial_fixpoint
  def c.{u} (α : Type u) (n : JInt) (x : α) : JResult α :=
    a α x (Java.isub n 1#32)
  partial_fixpoint
end

mutual
  def higherA.{u,v} (α : Type u) (x : α) (β : Type v) (y : β) (n : JInt) : JResult (α × β) :=
    higherB β (Java.isub n 1#32) y α x
  partial_fixpoint
  def higherB.{u,v} (β : Type v) (n : JInt) (y : β) (α : Type u) (x : α) : JResult (α × β) :=
    higherA α x β y (Java.isub n 1#32)
  partial_fixpoint
end

-- Both compiler representations of a singleton: the model itself and a
-- generated anchor when a fixed binder follows a varying binder.
def single (n : JInt) : JResult JInt := single (Java.isub n 1#32)
partial_fixpoint
def reordered (n : JInt) (stride : JInt) : JResult JInt :=
  reordered (Java.isub n stride) stride
partial_fixpoint
def ordinary (n : JInt) : JResult JInt := .ok n

def doc : Sem.Ir.Doc := {}
def otherDoc : Sem.Ir.Doc := {}

private def audit (type proof : Expr) : MetaM Unit := do
  let type ← instantiateMVars type
  let proof ← instantiateMVars proof
  if #[type,proof].any (fun e => e.hasFVar || e.hasMVar || e.hasLevelMVar || e.hasLooseBVars) then
    throwError "prepared fixed-point proof is not closed"
  let name ← withOptions (Elab.async.set · false) <|
    mkAuxLemma [] type proof (cache := false)
  unless (← collectAxioms name).all
      (fun n => [``propext, ``Classical.choice, ``Quot.sound].contains n) do
    throwError "prepared fixed-point proof has unexpected axioms"

private def assertCold (names : Array Name) : MetaM Unit := do
  for name in names do
    for suffix in [`fixpoint_induct, `mutual_fixpoint_induct] do
      if (← getEnv).contains (name ++ suffix) then
        throwError "prepared interface realized a standard induction principle"

achates_tv_source doc.methods
achates_tv_source otherDoc.methods
/-- error: tv.fixed_point.metadata -/
#guard_msgs in
achates_tv_fixed_point doc ordinary
/-- error: tv.fixed_point.closed -/
#guard_msgs in
achates_tv_fixed_point doc (fun n => single n)
/-- error: tv.fixed_point.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedFixedPoint.get (mkConst ``doc) (mkConst ``single)
/-- error: tv.fixed_point.unprepared -/
#guard_msgs in
achates_tv_fixed_point_member doc single

achates_tv_fixed_point doc a.{0}
achates_tv_fixed_point doc c.{1}
achates_tv_fixed_point doc single
achates_tv_fixed_point doc reordered
achates_tv_fixed_point doc higherA.{0,1}
achates_tv_fixed_point doc higherB.{1,0}

/-- error: tv.fixed_point.member.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedFixedPoint.getMember (mkConst ``doc) (mkConst ``a [Level.zero])

achates_tv_fixed_point_member doc a.{0}
achates_tv_fixed_point_member doc b.{0}
achates_tv_fixed_point_member doc c.{0}
achates_tv_fixed_point_member doc a.{1}
achates_tv_fixed_point_member doc b.{1}
achates_tv_fixed_point_member doc c.{1}
achates_tv_fixed_point_member doc single
achates_tv_fixed_point_member doc reordered
achates_tv_fixed_point_member doc higherA.{0,1}
achates_tv_fixed_point_member doc higherB.{0,1}
achates_tv_fixed_point_member doc higherA.{1,0}
achates_tv_fixed_point_member doc higherB.{1,0}

/-- error: tv.fixed_point.equation.unprepared: AchatesProof.Tv.PreparedFixedPointTests.reordered -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedFixedPoint.unfold (mkConst ``doc) (mkConst ``reordered) #[]

achates_tv_component_member_at doc reordered 0
achates_tv_fixed_point_equation doc reordered

run_cmd liftTermElabM do
  let model := mkConst ``reordered
  forallTelescope (← inferType model) fun args _ => do
    let updated := mkApp2 (mkConst ``Java.isub) args[0]! args[1]!
    let expected ← mkEq (mkAppN model args) (mkApp2 model updated args[1]!)
    let proof ← PreparedFixedPoint.unfold (mkConst ``doc) model args
    audit (← mkForallFVars args expected) (← mkLambdaFVars args proof)
  if (← getEnv).contains (``reordered ++ `eq_def) then
    throwError "prepared equation realized the compiler's unfolding theorem"

/-- error: tv.fixed_point.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedFixedPoint.get (mkConst ``otherDoc) (mkConst ``single)
/-- error: tv.fixed_point.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedFixedPoint.get (mkConst ``doc) (mkConst ``a [Level.ofNat 2])

achates_tv_fixed_point_equation otherDoc ? ordinary
achates_tv_fixed_point_equation otherDoc ? absent
achates_tv_fixed_point_equation otherDoc ? single

run_cmd liftTermElabM do
  let model := mkConst ``single
  forallTelescope (← inferType model) fun args _ => do
    let proof ← PreparedFixedPoint.unfold (mkConst ``otherDoc) model args
    unless (← inferType proof).isAppOfArity ``Eq 3 do
      throwError "prepared singleton did not produce an equation"
  if (← getEnv).contains (``single ++ `eq_def) then
    throwError "prepared singleton realized the compiler's unfolding theorem"

-- Freshly kernel-check original-model links, with every member's actual
-- fixed/varying permutation. This is not merely a comparison of inferred
-- types of two copies of the prepared point.
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  for (name, levels) in [( ``a, [Level.zero]), (``b, [Level.zero]), (``c, [Level.zero]),
      (``a, [Level.one]), (``b, [Level.one]), (``c, [Level.one]), (``single, []),
      (``reordered, []), (``higherA, [Level.zero, Level.one]),
      (``higherB, [Level.zero, Level.one]), (``higherA, [Level.one, Level.zero]),
      (``higherB, [Level.one, Level.zero])] do
    let model := mkConst name levels
    let some info := PartialFixpoint.eqnInfoExt.find? (← getEnv) name
      | throwError "missing fixed-point metadata"
    assertCold info.declNames
    let prepared ← PreparedFixedPoint.get doc model
    unless prepared.root == info.declNameNonRec && prepared.size == info.declNames.size do
      throwError "prepared interface changed its block"
    let same ← PreparedFixedPoint.prepare doc model
    unless prepared.point == same.point && prepared.link == same.link do
      throwError "prepared block was computed again"
    for value in #[prepared.domain, prepared.order, prepared.functional,
        prepared.monotone, prepared.point, prepared.link] do
      unless value.isConst && !value.hasLevelMVar do
        throwError "prepared family is not a closed named declaration"
      let decl ← getConstInfo value.constName!
      if ← isProp decl.type then
        audit (← inferType value) value
      else
        unless value.constName!.toString.contains "_tv_data" do
          throwError "prepared data has another declaration kind"
    let first ← getConstInfoDefn info.declNames[0]!
    let firstType := first.type.instantiateLevelParams first.levelParams levels
    info.fixedParamPerms.perms[0]!.forallTelescope firstType fun fixed => do
      unless prepared.fixedCount == fixed.size do throwError "wrong fixed binder count"
      let point := mkAppN prepared.point fixed
      let joint := mkAppN prepared.original fixed
      let link := mkAppN prepared.link fixed
      audit (← mkForallFVars fixed (← mkEq joint point)) (← mkLambdaFVars fixed link)
      let i := info.declNames.idxOf name
      let own ← getConstInfoDefn name
      let ownType := own.type.instantiateLevelParams own.levelParams levels
      let perm := info.fixedParamPerms.perms[i]!
      forallTelescope (← perm.instantiateForall ownType fixed) fun xs _ => do
        let actual := mkAppN model (perm.buildArgs fixed xs)
        let projected ← PProdN.projM prepared.size i point
        let expected ← mkEq actual (mkAppN projected xs)
        let proof := mkExpectedPropHint (← mkEqRefl actual) expected
        audit (← mkForallFVars (fixed ++ xs) expected)
          (← mkLambdaFVars (fixed ++ xs) proof)
      let member ← PreparedFixedPoint.getMember doc model
      let sameMember ← PreparedFixedPoint.prepareMember doc model
      unless member.projection == sameMember.projection && member.link == sameMember.link do
        throwError "prepared member was computed again"
      let link := mkAppN member.link fixed
      audit (← mkForallFVars fixed (← inferType link)) (← mkLambdaFVars fixed link)
    assertCold info.declNames

private def divergent.{u} (α : Type u) : Observation (JInt → JResult α) where
  holds f := ∀ n, f n = .div
  admissible := admissible_pi_apply (fun (_ : JInt) (result : JResult α) => result = .div)
    fun _ => admissible_flatOrder _ rfl

-- Construct an actual least-fixed-point proof using only the prepared
-- interface and member projections. Each cross-member edge uses its own
-- callee's IH; an unfolding equation alone cannot prove divergence.
run_cmd liftTermElabM do
  for level in [Level.zero, Level.one] do
    let doc := mkConst ``doc
    let model := mkConst ``a [level]
    let some info := PartialFixpoint.eqnInfoExt.find? (← getEnv) ``a
      | throwError "missing fixed-point metadata"
    let prepared ← PreparedFixedPoint.get doc model
    let first ← getConstInfoDefn info.declNames[0]!
    let firstType := first.type.instantiateLevelParams first.levelParams [level]
    info.fixedParamPerms.perms[0]!.forallTelescope firstType fun fixed => do
      let α := mkAppN prepared.domain fixed
      let inst := mkAppN prepared.order fixed
      let F := mkAppN prepared.functional fixed
      let observations ← info.declNames.mapM fun name => do
        let member ← PreparedFixedPoint.getMember doc (mkConst name [level])
        let type ← whnf (mkAppN member.domain fixed)
        forallTelescope type fun _ result => do
          let_expr JResult β := result | throwError "test member has wrong result"
          mkAppOptM ``Observation.along
            #[α, mkAppN member.domain fixed, inst, mkAppN member.order fixed,
              ← mkAppM ``divergent #[β], mkAppN member.projection fixed]
      let tail ← mkAppOptM ``Observation.and #[α, inst, observations[1]!, observations[2]!]
      let whole ← mkAppOptM ``Observation.and #[α, inst, observations[0]!, tail]
      let source ← mkAppOptM ``Observation.holds #[α, inst, whole]
      let rules ← info.declNames.mapIdxM fun i name => do
        let some own := PartialFixpoint.eqnInfoExt.find? (← getEnv) name
          | throwError "missing member metadata"
        let some next := own.value.getUsedConstants.find? info.declNames.contains
          | throwError "test member has no direct edge"
        let j := info.declNames.idxOf next
        withLocalDeclD `joint α fun joint => do
          withLocalDeclD `ih (mkApp source joint) fun ih => do
            let ihs := #[← mkAppM ``And.left #[ih],
              ← mkAppM ``And.left #[← mkAppM ``And.right #[ih]],
              ← mkAppM ``And.right #[← mkAppM ``And.right #[ih]]]
            let step ← withLocalDeclD `n (mkConst ``JInt) fun n => do
              let one := mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) (mkNatLit 1)
              mkLambdaFVars #[n] (mkApp ihs[j]! (← mkAppM ``Java.isub #[n, one]))
            let rule ← mkLambdaFVars #[joint, ih] step
            let expected ← mkAppOptM ``Rule #[α, inst, F, source, observations[i]!]
            unless ← isDefEq (← inferType rule) expected do
              throwError "prepared projection lost a direct IH"
            return mkExpectedPropHint rule expected
      let tailRule ← mkAppOptM ``Rule.and
        #[α, inst, F, source, observations[1]!, observations[2]!, rules[1]!, rules[2]!]
      let rule ← mkAppOptM ``Rule.and
        #[α, inst, F, source, observations[0]!, tail, rules[0]!, tailRule]
      let proof ← mkAppOptM ``prove #[α, inst, F, mkAppN prepared.monotone fixed, whole, rule]
      for i in [:3] do
        let memberProof ← PProdN.projM 3 i proof
        let own ← getConstInfoDefn info.declNames[i]!
        let ownType := own.type.instantiateLevelParams own.levelParams [level]
        let perm := info.fixedParamPerms.perms[i]!
        let expected ← forallTelescope (← perm.instantiateForall ownType fixed) fun xs _ => do
          let actual := mkAppN (mkConst info.declNames[i]! [level]) (perm.buildArgs fixed xs)
          let_expr JResult β := (← inferType actual) | throwError "wrong member result"
          mkForallFVars xs (← mkEq actual (← mkAppOptM ``JResult.div #[β]))
        audit (← mkForallFVars fixed expected) (← mkLambdaFVars fixed memberProof)
    assertCold info.declNames

end AchatesProof.Tv.PreparedFixedPointTests
