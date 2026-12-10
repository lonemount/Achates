import AchatesProof.Tv.PreparedComponent
import AchatesProof.Tv.Induction

/-! Closed induction rows, prepared one member at a time. Completion and
readers never enumerate a component. Contextual motives and steps belong to
the program-point walk, not to this closed table. -/
namespace AchatesProof.Tv.PreparedComponentLayout
open Lean Meta

structure Row where
  model : Expr
  member : PreparedComponent.Member
  typeFamily : Expr
  motiveTypeFamily : Expr
  admissibleTypeFamily : Expr
  trivialFamily : Expr
  admissibleFamily : Expr
  deriving Inhabited

structure Layout where
  size : Nat := 0
  rows : PersistentHashMap Nat Row := {}
  indices : PersistentHashMap Name Nat := {}
  deriving Inhabited

/-- Only completed layouts escape through `get`. Indices originate in the
checked fixed-point metadata and every slot has been visited exactly once. -/
def Layout.row (layout : Layout) (i : Nat) : Row :=
  (layout.rows.find? i).getD default

def Layout.model (layout : Layout) (i : Nat) : Expr := (layout.row i).model

def Layout.parameters (layout : Layout) (i : Nat) : Array Name :=
  (layout.row i).member.parameterNames

def Layout.typeAt (layout : Layout) (fixed : Array Expr) (i : Nat) : Expr :=
  (mkAppN (layout.row i).typeFamily fixed).headBeta

def Layout.motiveTypeAt (layout : Layout) (fixed : Array Expr) (i : Nat) : Expr :=
  (mkAppN (layout.row i).motiveTypeFamily fixed).headBeta

def Layout.admissibleTypeAt (layout : Layout) (fixed : Array Expr) (i : Nat) (motive : Expr) : Expr :=
  (mkAppN (layout.row i).admissibleTypeFamily (fixed.push motive)).headBeta

def Layout.trivialAt (layout : Layout) (fixed : Array Expr) (i : Nat) : Expr :=
  (mkAppN (layout.row i).trivialFamily fixed).headBeta

def Layout.admissibleAt (layout : Layout) (fixed : Array Expr) (i : Nat) : Expr :=
  (mkAppN (layout.row i).admissibleFamily fixed).headBeta

private structure State where
  count : Nat := 0
  layout : Layout

private initialize states : EnvExtension (ClosedMetadata.Cache State) ←
  ClosedMetadata.register State
private initialize layouts : EnvExtension (ClosedMetadata.Cache Layout) ←
  ClosedMetadata.register Layout

private def key (doc root : Expr) : MetaM Expr := do
  unless root.isConst && !root.hasMVar && !root.hasLevelMVar &&
      !doc.hasFVar && !doc.hasMVar && !doc.hasLevelMVar && !doc.hasLooseBVars do
    throwError "tv.component.layout.closed"
  let some info := Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) root.constName!
    | throwError "tv.component.metadata"
  let some first := info.declNames[0]? | throwError "tv.component.index"
  mkAppM ``Prod.mk #[doc, mkConst first root.constLevels!]

private def stageKey (doc root : Expr) (stage : Nat) : MetaM Expr := do
  mkAppM ``Prod.mk #[← key doc root, toExpr stage]

private def closed (e : Expr) : Bool :=
  !e.hasFVar && !e.hasMVar && !e.hasLevelMVar && !e.hasLooseBVars

/-- Read only this member's own type and permutation. The fixed-argument
family is in Lean's canonical fixed order, including for permuted members. -/
private def buildRow (model : Expr) (member : PreparedComponent.Member) : MetaM Row := do
  let perm := member.info.fixedParamPerms.perms[member.index]!
  perm.forallTelescope member.type fun fixed => do
    let type ← perm.instantiateForall member.type fixed
    let motiveType ← mkArrow type (mkSort .zero)
    let admissibleTypeFamily ← withLocalDeclD `motive motiveType fun motive => do
      mkLambdaFVars (fixed.push motive) (← Induction.admissibleType motive)
    let trivial ← withLocalDeclD `approx type fun x =>
      mkLambdaFVars #[x] (mkConst ``True)
    -- Reuse the resolved order. A second typeclass search can fail on a
    -- wide member even though its pointwise order has already been built.
    let admissibleType := (mkAppN admissibleTypeFamily (fixed.push trivial)).headBeta
    let_expr Lean.Order.admissible α order _ := admissibleType
      | throwError "tv.component.layout.admissible"
    let admissible ← mkAppOptM ``Lean.Order.admissible_const_true #[α, order]
    let row : Row := {
      model, member
      typeFamily := ← mkLambdaFVars fixed type
      motiveTypeFamily := ← mkLambdaFVars fixed motiveType
      admissibleTypeFamily
      trivialFamily := ← mkLambdaFVars fixed trivial
      admissibleFamily := ← mkLambdaFVars fixed admissible}
    unless closed row.typeFamily && closed row.motiveTypeFamily &&
        closed row.admissibleTypeFamily && closed row.trivialFamily && closed row.admissibleFamily do
      throwError "tv.component.layout.closed"
    return row

def prepareBegin (doc root : Expr) : MetaM Unit := do
  let member ← PreparedComponent.get doc root
  let query ← stageKey doc root 0
  if (← ClosedMetadata.find? states query).isSome then return
  ClosedMetadata.remember states query {layout := {size := member.info.declNames.size}}

private def getState (doc root : Expr) (stage : Nat) : MetaM State := do
  let some state ← ClosedMetadata.find? states (← stageKey doc root stage)
    | throwError "tv.component.layout.stage.unprepared"
  return state

/-- Stage i adds exactly member i, sharing the earlier tries. No prefix is
copied, no block scan discovers an index, and no completion drains work. -/
def prepareMember (doc root : Expr) (stage : Nat) : MetaM Unit := do
  let old ← getState doc root stage
  let query ← stageKey doc root (stage + 1)
  if (← ClosedMetadata.find? states query).isSome then return
  unless old.count == stage && stage < old.layout.size do
    throwError "tv.component.layout.index"
  let model ← PreparedComponent.modelAt doc root stage
  let member ← PreparedComponent.get doc model
  unless member.index == stage do throwError "tv.component.index"
  let row ← buildRow model member
  let layout := {old.layout with
    rows := old.layout.rows.insert stage row
    indices := old.layout.indices.insert model.constName! stage}
  ClosedMetadata.remember states query {count := stage + 1, layout}

def prepareFinish (doc root : Expr) (stage : Nat) : MetaM Unit := do
  let state ← getState doc root stage
  unless state.count == state.layout.size do throwError "tv.component.layout.incomplete"
  ClosedMetadata.remember layouts (← key doc root) state.layout

/-- Exact completed lookup, including for cache-isolation diagnostics. -/
def getPrepared (doc root : Expr) : MetaM Layout := do
  let some layout ← ClosedMetadata.find? layouts (← key doc root)
    | throwError "tv.component.layout.unprepared"
  return layout

/-- Registered documents require the completed table. Only unscheduled,
handwritten inputs can take this legacy whole-block discovery path. -/
def get (doc root : Expr) (info : Elab.PartialFixpoint.EqnInfo) : MetaM Layout := do
  if let some layout ← ClosedMetadata.find? layouts (← key doc root) then return layout
  if ← PreparedComponent.registered doc then return ← getPrepared doc root
  let mut layout : Layout := {size := info.declNames.size}
  for i in [:layout.size] do
    let model := mkConst info.declNames[i]! root.constLevels!
    let some memberInfo := Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) model.constName!
      | throwError "tv.component.metadata"
    let type ← inferType model
    let parameterNames ← forallTelescope type fun xs _ =>
      xs.mapM fun x => return (← x.fvarId!.getDecl).userName
    let row ← buildRow model {index := i, info := memberInfo, type, parameterNames}
    layout := {layout with
      rows := layout.rows.insert i row
      indices := layout.indices.insert model.constName! i}
  return layout

private def elabPair (doc root : Syntax) : Elab.Term.TermElabM (Expr × Expr) := do
  let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
  let root ← Elab.Term.elabTerm root none
  return (← instantiateMVars doc, ← instantiateMVars root)

elab "achates_tv_component_layout_begin " doc:term:max root:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, root) ← elabPair doc root
    prepareBegin doc root

elab "achates_tv_component_layout_member " doc:term:max root:term:max stage:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, root) ← elabPair doc root
    prepareMember doc root stage.getNat

elab "achates_tv_component_layout_finish " doc:term:max root:term:max stage:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, root) ← elabPair doc root
    prepareFinish doc root stage.getNat

end AchatesProof.Tv.PreparedComponentLayout
