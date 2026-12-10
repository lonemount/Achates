import AchatesProof.Tv.Source
import Lean

/-! One fixed-point member per preparation command. Readers never discover a
missing index by searching the block, or a missing dependency row by visiting
all members. These are construction data; the kernel checks their consumers. -/
namespace AchatesProof.Tv.PreparedComponent
open Lean Meta

structure Member where
  index : Nat
  info : Elab.PartialFixpoint.EqnInfo
  type : Expr
  parameterNames : Array Name
  deriving Inhabited

private initialize members : EnvExtension (ClosedMetadata.Cache Member) ←
  ClosedMetadata.register Member
private initialize dependencies : EnvExtension (ClosedMetadata.Cache (Array Nat)) ←
  ClosedMetadata.register (Array Nat)

private def key (doc model : Expr) : MetaM Expr := do
  unless model.isConst && !model.hasMVar && !model.hasLevelMVar &&
      !doc.hasFVar && !doc.hasMVar && !doc.hasLevelMVar && !doc.hasLooseBVars do
    throwError "tv.component.closed"
  mkAppM ``Prod.mk #[doc, model]

def registered (doc : Expr) : MetaM Bool := do
  return (← Source.find? (← mkAppM ``Sem.Ir.Doc.methods #[doc])).isSome

def get (doc model : Expr) : MetaM Member := do
  let some member ← ClosedMetadata.find? members (← key doc model)
    | throwError "tv.component.member.unprepared"
  return member

private def findMember? (doc model : Expr) : MetaM (Option Member) := do
  unless model.isConst do return none
  ClosedMetadata.find? members (← key doc model)

def hasMember (doc model : Expr) : MetaM Bool := do
  return (← findMember? doc model).isSome

def index (doc model : Expr) : MetaM Nat := do
  return (← get doc model).index

def parameterNames (doc model : Expr) : MetaM (Array Name) := do
  return (← get doc model).parameterNames

def usedIndices (doc model : Expr) : MetaM (Array Nat) := do
  let some used ← ClosedMetadata.find? dependencies (← key doc model)
    | throwError "tv.component.dependencies.unprepared"
  return used

/-- Legacy discovery is confined to unregistered handwritten inputs. -/
def memberIndex (doc model : Expr) (info : Elab.PartialFixpoint.EqnInfo) : MetaM Nat := do
  if let some member ← findMember? doc model then return member.index
  if ← registered doc then return ← index doc model
  let some i := info.declNames.idxOf? model.constName! | throwError "tv.component.index"
  return i

def modelParameterNames (doc model : Expr) : MetaM (Array Name) := do
  if let some member ← findMember? doc model then return member.parameterNames
  if ← registered doc then return ← parameterNames doc model
  forallTelescope (← inferType model) fun xs _ =>
    xs.mapM fun x => return (← x.fvarId!.getDecl).userName

def modelType (doc model : Expr) : MetaM Expr := do
  if let some member ← findMember? doc model then return member.type
  if ← registered doc then return (← get doc model).type
  inferType model

def usedMembers (doc model : Expr) (info : Elab.PartialFixpoint.EqnInfo) : MetaM (Array Nat) := do
  if let some used ← ClosedMetadata.find? dependencies (← key doc model) then return used
  if ← registered doc then return ← usedIndices doc model
  let constants := info.value.getUsedConstantsAsSet
  return info.declNames.zipIdx.filterMap fun (name, i) =>
    if constants.contains name then some i else none

/-- The explicit index is checked by one array access. Parameter discovery
visits only this member's type, with the actual universe levels. -/
def prepareMember (doc model : Expr) (index : Nat) : MetaM Member := do
  let query ← key doc model
  if let some member ← ClosedMetadata.find? members query then
    unless member.index == index do throwError "tv.component.index"
    return member
  let some info := Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) model.constName!
    | throwError "tv.component.metadata"
  unless info.declNames[index]? == some model.constName! do throwError "tv.component.index"
  let type ← inferType model
  let parameterNames ← forallTelescope type fun xs _ =>
    xs.mapM fun x => return (← x.fvarId!.getDecl).userName
  let member : Member := {index, info, type, parameterNames}
  ClosedMetadata.remember members query member
  return member

/-- Match recursive constants by the block's unique generated anchor. The
body's referenced members must already have exact checked index rows. A
sparse sorted array preserves the induction principle's declaration order. -/
def prepareDependencies (doc model : Expr) : MetaM (Array Nat) := do
  let query ← key doc model
  if let some used ← ClosedMetadata.find? dependencies query then return used
  let member ← get doc model
  let mut used := #[]
  for name in member.info.value.getUsedConstants do
    if let some info := Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name then
      if info.declNameNonRec == member.info.declNameNonRec then
        let target ← get doc (mkConst name model.constLevels!)
        unless member.info.declNames[target.index]? == some name do
          throwError "tv.component.index"
        used := used.push target.index
  used := used.qsort (· < ·)
  ClosedMetadata.remember dependencies query used
  return used

/-- Lean can reorder a source mutual block into SCC order. An explicit
position selects one member without assuming the writer knows that order. -/
def modelAt (doc anchor : Expr) (index : Nat) : MetaM Expr := do
  discard <| key doc anchor
  let some info := Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) anchor.constName!
    | throwError "tv.component.metadata"
  let some name := info.declNames[index]? | throwError "tv.component.index"
  return mkConst name anchor.constLevels!

def prepareMemberAt (doc anchor : Expr) (index : Nat) : MetaM Member := do
  prepareMember doc (← modelAt doc anchor index) index

def prepareDependenciesAt (doc anchor : Expr) (index : Nat) : MetaM (Array Nat) := do
  prepareDependencies doc (← modelAt doc anchor index)

elab "achates_tv_component_member " doc:term:max model:term:max index:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let model ← Elab.Term.elabTerm model none
    let doc ← instantiateMVars doc
    discard <| Source.get (← mkAppM ``Sem.Ir.Doc.methods #[doc])
    discard <| prepareMember doc (← instantiateMVars model) index.getNat

elab "achates_tv_component_dependencies " doc:term:max model:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let model ← Elab.Term.elabTerm model none
    discard <| prepareDependencies (← instantiateMVars doc) (← instantiateMVars model)

elab "achates_tv_component_member_at " doc:term:max anchor:term:max index:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let anchor ← Elab.Term.elabTerm anchor none
    discard <| prepareMemberAt (← instantiateMVars doc) (← instantiateMVars anchor) index.getNat

elab "achates_tv_component_dependencies_at " doc:term:max anchor:term:max index:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let anchor ← Elab.Term.elabTerm anchor none
    discard <| prepareDependenciesAt (← instantiateMVars doc) (← instantiateMVars anchor) index.getNat

end AchatesProof.Tv.PreparedComponent
