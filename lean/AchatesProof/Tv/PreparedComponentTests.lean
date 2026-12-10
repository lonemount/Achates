import AchatesProof.Tv.TestWords
import AchatesProof.Tv.Walk
import AchatesProof.Tv.PreparedComponentStep

namespace AchatesProof.Tv.PreparedComponentTests
open Lean Meta Elab Command

def load (name : String) : Sem.Ir.Expr := .load (.local name)
def left : Sem.Ir.Method := {
  id := "Cycle#left(II)I", params := [{name := "stride", ty := .I}, {name := "n", ty := .I}],
  ret := {ty := .I},
  body := [.ite (.cmp "icmpgt" (load "n") (.const .I "0"))
    [.assign "n" (.binop "isub" (load "n") (.const .I "1")),
     .assign "r" (.call "Cycle#right(II)I" [load "n", load "stride"] (some "static")),
     .ret (some (load "r"))]
    [.ret (some (load "stride"))]]}
def right : Sem.Ir.Method := {
  id := "Cycle#right(II)I", params := [{name := "n", ty := .I}, {name := "stride", ty := .I}],
  ret := {ty := .I}, body := [
    .assign "r" (.call "Cycle#left(II)I" [load "stride", load "n"] (some "exact")),
    .ret (some (load "r"))]}
mutual
  def leftModel (stride n : JInt) : JResult JInt := do
    if Java.icmpgt n 0#32 then
      let n := Java.isub n 1#32
      let r ← rightModel n stride
      .ok r
    else .ok stride
  partial_fixpoint
  def rightModel (n stride : JInt) : JResult JInt := do
    let r ← leftModel stride n
    .ok r
  partial_fixpoint
end
def doc : Sem.Ir.Doc := {methods := [.lifted left, .lifted right]}
def otherDoc : Sem.Ir.Doc := {methods := [.lifted left, .lifted right]}
def ordinary (n : JInt) : JResult JInt := .ok n

private def audit (proof : Expr) : MetaM Unit := do
  -- Always check this construction, including after a legacy proof was
  -- warmed with the same type. A proof cache must not skip the test.
  let name ← withOptions (Elab.async.set · false) <| mkAuxLemma [] (← inferType proof) proof
  unless (← collectAxioms name).all
      (fun name => [``propext, ``Classical.choice, ``Quot.sound].contains name) do
    throwError "component proof has unexpected axioms"

-- Exercise legacy discovery before registration. Its warm declarations
-- never replace the explicit scheduled metadata.
achates_tv_test_equations doc leftModel

run_cmd liftTermElabM do
  audit (← Walk.buildTyped (mkConst ``doc) (mkConst ``right) (mkConst ``rightModel))
  audit (← Walk.buildTypedBackward (mkConst ``doc) (mkConst ``right) (mkConst ``rightModel))

/-- error: tv.source.unprepared -/
#guard_msgs in
achates_tv_component_member doc leftModel 0
achates_tv_source doc.methods
achates_tv_source otherDoc.methods
achates_tv_select doc.methods "Cycle#left(II)I"
achates_tv_select doc.methods "Cycle#right(II)I"

/-- error: tv.component.member.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.buildTypedBackward (mkConst ``doc) (mkConst ``right) (mkConst ``rightModel)
/-- error: tv.component.index -/
#guard_msgs in
achates_tv_component_member doc leftModel 1
/-- error: tv.component.index -/
#guard_msgs in
achates_tv_component_member doc leftModel 2
/-- error: tv.component.metadata -/
#guard_msgs in
achates_tv_component_member doc ordinary 0

achates_tv_component_member doc leftModel 0
achates_tv_component_member doc leftModel 0
/-- error: tv.component.index -/
#guard_msgs in
achates_tv_component_member doc leftModel 1
/-- error: tv.component.member.unprepared -/
#guard_msgs in
achates_tv_component_dependencies doc leftModel
achates_tv_component_member doc rightModel 1
/-- error: tv.component.layout.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let root := mkConst ``leftModel
  let member ← PreparedComponent.get (mkConst ``doc) root
  discard <| PreparedComponentLayout.get (mkConst ``doc) root member.info
/-- error: tv.component.layout.stage.unprepared -/
#guard_msgs in
achates_tv_component_layout_member doc leftModel 0
achates_tv_component_layout_begin doc leftModel
achates_tv_component_layout_begin doc rightModel
/-- error: tv.component.layout.incomplete -/
#guard_msgs in
achates_tv_component_layout_finish doc leftModel 0
/-- error: tv.component.layout.stage.unprepared -/
#guard_msgs in
achates_tv_component_layout_member doc leftModel 1
achates_tv_component_layout_member doc leftModel 0
achates_tv_component_layout_member doc rightModel 0
/-- error: tv.component.layout.incomplete -/
#guard_msgs in
achates_tv_component_layout_finish doc rightModel 1
achates_tv_component_layout_member doc rightModel 1
achates_tv_component_layout_finish doc leftModel 2
achates_tv_component_layout_finish doc rightModel 2
/-- error: tv.component.layout.index -/
#guard_msgs in
achates_tv_component_layout_member doc leftModel 2
/-- error: tv.component.step.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.buildTypedBackward (mkConst ``doc) (mkConst ``right) (mkConst ``rightModel)
achates_tv_component_dependencies doc leftModel
achates_tv_component_dependencies doc rightModel
achates_tv_component_dependencies doc leftModel
achates_tv_component_step doc leftModel
achates_tv_component_step doc rightModel

/-- error: tv.helper.order.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| Walk.buildTyped (mkConst ``doc) (mkConst ``right) (mkConst ``rightModel)
achates_tv_helper_scope doc leftModel "excluded"
achates_tv_helper_scope doc rightModel "excluded"
achates_tv_helper_order_begin doc leftModel "method"
achates_tv_helper_order_step doc leftModel "method" 0
achates_tv_helper_order_step doc leftModel "method" 1
achates_tv_helper_order_finish doc leftModel "method" 2
achates_tv_helper_order_begin doc rightModel "method"
achates_tv_helper_order_step doc rightModel "method" 0
achates_tv_helper_order_step doc rightModel "method" 1
achates_tv_helper_order_finish doc rightModel "method" 2
achates_tv_packed_step doc leftModel
achates_tv_packed_step doc rightModel

run_cmd liftTermElabM do
  let left ← PreparedComponent.get (mkConst ``doc) (mkConst ``leftModel)
  let right ← PreparedComponent.get (mkConst ``doc) (mkConst ``rightModel)
  unless left.index == 0 && right.index == 1 &&
      left.parameterNames == #[`stride, `n] && right.parameterNames == #[`n, `stride] do
    throwError "member positions/parameter order changed"
  unless (← PreparedComponent.usedIndices (mkConst ``doc) (mkConst ``leftModel)) == #[1] &&
      (← PreparedComponent.usedIndices (mkConst ``doc) (mkConst ``rightModel)) == #[0] do
    throwError "recursive dependency changed"
  for (method, model) in [(mkConst ``left, mkConst ``leftModel), (mkConst ``right, mkConst ``rightModel)] do
    audit (← Walk.buildTyped (mkConst ``doc) method model)
    audit (← Walk.buildTypedBackward (mkConst ``doc) method model)

/-- error: tv.component.member.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedComponent.get (mkConst ``otherDoc) (mkConst ``leftModel)
/-- error: tv.component.dependencies.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedComponent.usedIndices (mkConst ``otherDoc) (mkConst ``leftModel)

-- Indexed anchor commands cover precisely one member, in Lean's order.
achates_tv_component_member_at otherDoc rightModel 0
achates_tv_component_member_at otherDoc rightModel 1
achates_tv_component_dependencies_at otherDoc rightModel 0
achates_tv_component_dependencies_at otherDoc rightModel 1
/-- error: tv.component.index -/
#guard_msgs in
achates_tv_component_member_at otherDoc rightModel 2
/-- error: tv.component.index -/
#guard_msgs in
achates_tv_component_dependencies_at otherDoc rightModel 2
run_cmd liftTermElabM do
  let row ← PreparedComponent.get (mkConst ``otherDoc) (mkConst ``leftModel)
  unless row.index == 0 do throwError "anchor index changed"
  unless (← PreparedComponent.usedIndices (mkConst ``otherDoc) (mkConst ``rightModel)) == #[0] do
    throwError "anchor dependency changed"

-- Self references and multiple references use declaration order, even
-- when the body mentions the later member first. Another block is ignored.
def self (n : JInt) : JResult JInt := self n
partial_fixpoint
mutual
  def a (n : JInt) : JResult JInt := do
    let x ← c n
    let y ← a x
    b y
  partial_fixpoint
  def b (n : JInt) : JResult JInt := a n
  partial_fixpoint
  def c (n : JInt) : JResult JInt := do
    let x ← self n
    a x
  partial_fixpoint
end
achates_tv_component_member doc self 0
achates_tv_component_dependencies doc self
achates_tv_component_member doc a 0
achates_tv_component_member doc b 1
achates_tv_component_member doc c 2
achates_tv_component_dependencies doc a
achates_tv_component_dependencies doc b
achates_tv_component_dependencies doc c
run_cmd liftTermElabM do
  for (model, expected) in [(mkConst ``self, #[0]), (mkConst ``a, #[0, 1, 2]),
      (mkConst ``b, #[0]), (mkConst ``c, #[0])] do
    unless (← PreparedComponent.usedIndices (mkConst ``doc) model) == expected do
      throwError "sparse dependency order changed"

def poly.{u} (α : Type u) (x : α) : JResult α := poly α x
partial_fixpoint
achates_tv_component_member doc poly.{0} 0
achates_tv_component_dependencies doc poly.{0}
/-- error: tv.component.member.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedComponent.get (mkConst ``doc) (mkConst ``poly [Level.succ Level.zero])
/-- error: tv.component.closed -/
#guard_msgs in
achates_tv_component_member doc (self 0#32) 0
/-- error: tv.component.closed -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `doc (mkConst ``Sem.Ir.Doc) fun doc => do
    discard <| PreparedComponent.get doc (mkConst ``leftModel)

-- Two fixed type parameters and their values exchange binder positions
-- between members, with different universe instantiations.
mutual
  def fixedA.{u,v} (α : Type u) (β : Type v) (a : α) (b : β) (n : JInt) : JResult α :=
    fixedB β α b a (Java.isub n 1#32)
  partial_fixpoint
  def fixedB.{u,v} (β : Type v) (α : Type u) (b : β) (a : α) (n : JInt) : JResult α :=
    fixedA α β a b n
  partial_fixpoint
end
achates_tv_component_member_at doc fixedA.{0,1} 0
achates_tv_component_member_at doc fixedA.{0,1} 1
achates_tv_component_layout_begin doc fixedA.{0,1}
achates_tv_component_layout_member doc fixedA.{0,1} 0
achates_tv_component_layout_member doc fixedA.{0,1} 1
achates_tv_component_layout_finish doc fixedB.{0,1} 2

-- Exact keys, branch-local stages, fixed-argument families and fresh kernel
-- checking apply independently of the method proof builders.
def aliasDoc : Sem.Ir.Doc := doc
/-- error: tv.component.layout.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedComponentLayout.getPrepared (mkConst ``aliasDoc) (mkConst ``leftModel)

achates_tv_component_layout_begin doc poly.{0}
achates_tv_component_layout_member doc poly.{0} 0
achates_tv_component_layout_finish doc poly.{0} 1
/-- error: tv.component.layout.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let root := mkConst ``poly [Level.succ Level.zero]
  let some info := PartialFixpoint.eqnInfoExt.find? (← getEnv) root.constName!
    | throwError "missing test metadata"
  discard <| PreparedComponentLayout.get (mkConst ``doc) root info
/-- error: tv.component.layout.closed -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `openDoc (mkConst ``Sem.Ir.Doc) fun doc => do
    discard <| PreparedComponentLayout.getPrepared doc (mkConst ``leftModel)

run_cmd liftTermElabM do
  for root in [mkConst ``leftModel, mkConst ``poly [Level.zero],
      mkConst ``fixedA [Level.zero, Level.succ Level.zero]] do
    let member ← PreparedComponent.get (mkConst ``doc) root
    let layout ← PreparedComponentLayout.get (mkConst ``doc) root member.info
    for i in [:layout.size] do
      let row := layout.row i
      unless layout.indices.find? row.model.constName! == some i &&
          row.member.index == i && row.model.constLevels! == root.constLevels! do
        throwError "layout identity changed"
      let perm := member.info.fixedParamPerms.perms[i]!
      forallTelescope row.member.type fun xs _ => do
        let fixed := perm.pickFixed xs
        unless ← isDefEq (layout.typeAt fixed i)
            (← perm.instantiateForall row.member.type fixed) do
          throwError "varying type family changed"
        let trivial := layout.trivialAt fixed i
        unless ← isDefEq (layout.motiveTypeAt fixed i) (← inferType trivial) do
          throwError "motive type family changed"
        unless ← isDefEq (layout.admissibleTypeAt fixed i trivial)
            (← inferType (layout.admissibleAt fixed i)) do
          throwError "admissibility type family changed"
        let adm ← mkLambdaFVars xs (layout.admissibleAt fixed i)
        audit adm

-- An unfinished stage can be retried after a missing row is supplied;
-- no failed command publishes its successor.
def stagedDoc : Sem.Ir.Doc := {methods := [.lifted left, .lifted right]}
achates_tv_source stagedDoc.methods
achates_tv_component_member stagedDoc leftModel 0
achates_tv_component_layout_begin stagedDoc leftModel
achates_tv_component_layout_member stagedDoc leftModel 0
/-- error: tv.component.member.unprepared -/
#guard_msgs in
achates_tv_component_layout_member stagedDoc leftModel 1
/-- error: tv.component.layout.stage.unprepared -/
#guard_msgs in
achates_tv_component_layout_finish stagedDoc leftModel 2
achates_tv_component_member stagedDoc rightModel 1
achates_tv_component_layout_member stagedDoc leftModel 1
achates_tv_component_layout_finish stagedDoc rightModel 2

def rollbackDoc : Sem.Ir.Doc := {methods := [.lifted left, .lifted right]}
achates_tv_source rollbackDoc.methods
achates_tv_component_member rollbackDoc leftModel 0
achates_tv_component_member rollbackDoc rightModel 1
run_cmd liftTermElabM do
  withoutModifyingEnv do
    let doc := mkConst ``rollbackDoc
    let root := mkConst ``leftModel
    PreparedComponentLayout.prepareBegin doc root
    PreparedComponentLayout.prepareMember doc root 0
    PreparedComponentLayout.prepareMember doc root 1
    PreparedComponentLayout.prepareFinish doc root 2
    let member ← PreparedComponent.get doc root
    discard <| PreparedComponentLayout.get doc root member.info
/-- error: tv.component.layout.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let member ← PreparedComponent.get (mkConst ``rollbackDoc) (mkConst ``leftModel)
  discard <| PreparedComponentLayout.get (mkConst ``rollbackDoc) (mkConst ``leftModel) member.info
/-- error: tv.component.layout.stage.unprepared -/
#guard_msgs in
achates_tv_component_layout_member rollbackDoc leftModel 0

-- Step families use only the member and its own direct edges. Compare
-- against Lean's independent generated principle, and kernel check the
-- generalized unused-member proof with arbitrary other motives.
private def checkSteps (doc root : Expr) : MetaM Unit := do
  let member ← PreparedComponent.get doc root
  let layout ← PreparedComponentLayout.getPrepared doc root
  let principle ← realizeGlobalConstNoOverloadCore (root.constName! ++ `fixpoint_induct)
  let rootPerm := member.info.fixedParamPerms.perms[member.index]!
  rootPerm.forallTelescope member.type fun fixed => do
    withLocalDeclsD ((Array.range layout.size).map fun i =>
        (`motive, fun _ => pure (layout.motiveTypeAt fixed i))) fun motives => do
      withLocalDeclsD ((Array.range layout.size).map fun i =>
          (`adm, fun _ => pure (layout.admissibleTypeAt fixed i motives[i]!))) fun adms => do
        let mut applied := mkAppN (mkConst principle root.constLevels!) (fixed ++ motives ++ adms)
        for i in [:layout.size] do
          let row ← PreparedComponentStep.prepare doc (layout.model i)
          let ty ← whnf (← inferType applied)
          unless ty.isForall && (← isDefEq ty.bindingDomain! (row.typeAt fixed (motives[·]!))) do
            throwError "step family differs from Lean's induction step at {i}"
          let trivial := row.trivialAt fixed (motives[·]!)
          let wanted := row.typeAt fixed (fun j => if i == j then layout.trivialAt fixed i else motives[j]!)
          unless ← isDefEq (← inferType trivial) wanted do
            throwError "trivial step family differs at {i}"
          audit (← mkLambdaFVars (fixed ++ motives) trivial)
          let step ← mkFreshExprMVar ty.bindingDomain!
          applied := mkApp applied step

/-- error: tv.component.step.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``stagedDoc) (mkConst ``leftModel)
  discard <| PreparedComponentStep.get (mkConst ``stagedDoc) (mkConst ``leftModel) layout
achates_tv_component_step doc leftModel
achates_tv_component_step doc leftModel
achates_tv_component_step_at doc rightModel 1
/-- error: tv.component.index -/
#guard_msgs in
achates_tv_component_step_at doc rightModel 2

achates_tv_component_dependencies_at doc fixedA.{0,1} 0
achates_tv_component_dependencies_at doc fixedA.{0,1} 1
run_cmd liftTermElabM do
  for root in [mkConst ``leftModel, mkConst ``rightModel, mkConst ``poly [Level.zero],
      mkConst ``fixedA [Level.zero, Level.succ Level.zero]] do
    checkSteps (mkConst ``doc) root

-- A row with a self edge and several edges in a different textual order.
achates_tv_component_layout_begin doc a
achates_tv_component_layout_member doc a 0
achates_tv_component_layout_member doc a 1
achates_tv_component_layout_member doc a 2
achates_tv_component_layout_finish doc a 3
run_cmd liftTermElabM do
  checkSteps (mkConst ``doc) (mkConst ``a)

/-- error: tv.component.step.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``doc) (mkConst ``leftModel)
  discard <| PreparedComponentStep.get (mkConst ``otherDoc) (mkConst ``leftModel) layout
/-- error: tv.component.step.closed -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `openDoc (mkConst ``Sem.Ir.Doc) fun doc => do
    discard <| PreparedComponentStep.prepare doc (mkConst ``leftModel)
/-- error: tv.component.layout.unprepared -/
#guard_msgs in
achates_tv_component_step doc poly.{1}
/-- error: tv.component.dependencies.unprepared -/
#guard_msgs in
achates_tv_component_step stagedDoc leftModel
achates_tv_component_dependencies stagedDoc leftModel
achates_tv_component_dependencies stagedDoc rightModel
run_cmd liftTermElabM do
  withoutModifyingEnv do
    discard <| PreparedComponentStep.prepare (mkConst ``stagedDoc) (mkConst ``leftModel)
/-- error: tv.component.step.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let layout ← PreparedComponentLayout.getPrepared (mkConst ``stagedDoc) (mkConst ``leftModel)
  discard <| PreparedComponentStep.get (mkConst ``stagedDoc) (mkConst ``leftModel) layout
achates_tv_component_step stagedDoc leftModel

end AchatesProof.Tv.PreparedComponentTests
