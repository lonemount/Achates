import AchatesProof.Tv.PreparedComponent

/-! Scope rows and helper orders over prepared member edges. Readers use
the published orders directly. -/
namespace AchatesProof.Tv.PreparedHelperOrder
open Lean Meta

inductive Scope where
  | excluded
  | method
  | loop (root : Expr)
  deriving Inhabited, BEq

inductive Mode where
  | all
  | method
  | loop
  deriving Inhabited, BEq

private def Mode.code : Mode → Nat
  | .all => 0
  | .method => 1
  | .loop => 2

private structure State where
  pending : List (Bool × Nat) := []
  marks : PersistentHashMap Nat Bool := {}
  reverseOrder : List Nat := []
  order : List Nat := []

private initialize scopes : EnvExtension (ClosedMetadata.Cache Scope) ←
  ClosedMetadata.register Scope
private initialize states : EnvExtension (ClosedMetadata.Cache State) ←
  ClosedMetadata.register State
private initialize orders : EnvExtension (ClosedMetadata.Cache (List Nat)) ←
  ClosedMetadata.register (List Nat)

private def memberKey (doc model : Expr) : MetaM Expr := do
  unless model.isConst && !model.hasMVar && !model.hasLevelMVar &&
      !doc.hasFVar && !doc.hasMVar && !doc.hasLevelMVar && !doc.hasLooseBVars do
    throwError "tv.helper.closed"
  mkAppM ``Prod.mk #[doc, model]

private def orderKey (doc root : Expr) (mode : Mode) : MetaM Expr := do
  mkAppM ``Prod.mk #[← memberKey doc root, toExpr mode.code]

private def stateKey (doc root : Expr) (mode : Mode) (stage : Nat) : MetaM Expr := do
  mkAppM ``Prod.mk #[← orderKey doc root mode, toExpr stage]

def getScope (doc model : Expr) : MetaM Scope := do
  let some scope ← ClosedMetadata.find? scopes (← memberKey doc model)
    | throwError "tv.helper.scope.unprepared"
  return scope

/-- Scope is construction data, checked again at the actual program point.
The explicit loop owner must be a prepared member of the same block. -/
def prepareScope (doc model : Expr) (scope : Scope) : MetaM Unit := do
  let key ← memberKey doc model
  let member ← PreparedComponent.get doc model
  if let .loop root := scope then
    discard <| memberKey doc root
    let owner ← PreparedComponent.get doc root
    unless owner.info.declNameNonRec == member.info.declNameNonRec &&
        root.constLevels! == model.constLevels! do
      throwError "tv.helper.scope.block"
  if let some previous ← ClosedMetadata.find? scopes key then
    unless previous == scope do throwError "tv.helper.scope.conflict"
    return
  ClosedMetadata.remember scopes key scope

def checkScope (doc model : Expr) (scope : Option Name) : MetaM Unit := do
  unless ← PreparedComponent.registered doc do return
  let expected := match scope with
    | none => Scope.method
    | some name => .loop (mkConst name model.constLevels!)
  unless (← getScope doc model) == expected do throwError "tv.helper.scope.mismatch"

def find? (doc root : Expr) (mode : Mode) : MetaM (Option (List Nat)) := do
  ClosedMetadata.find? orders (← orderKey doc root mode)

def get (doc root : Expr) (mode : Mode) : MetaM (List Nat) := do
  let some order ← find? doc root mode
    | throwError "tv.helper.order.unprepared"
  return order

def prepareBegin (doc root : Expr) (mode : Mode) : MetaM Unit := do
  let member ← PreparedComponent.get doc root
  let key ← stateKey doc root mode 0
  if (← ClosedMetadata.find? states key).isSome then return
  ClosedMetadata.remember states key {pending := [(false, member.index)]}

private def state (doc root : Expr) (mode : Mode) (stage : Nat) : MetaM State := do
  let some state ← ClosedMetadata.find? states (← stateKey doc root mode stage)
    | throwError "tv.helper.order.stage.unprepared"
  return state

private def included (doc root : Expr) (mode : Mode) (index : Nat) : MetaM Bool := do
  if mode == .all then return true
  let model ← PreparedComponent.modelAt doc root index
  return (← getScope doc model) == (if mode == .method then .method else .loop root)

private def advance (doc root : Expr) (rootIndex : Nat) (old : State)
    (follow : Nat → MetaM Bool) : MetaM State := do
  match old.pending with
    | [] => match old.reverseOrder with
      | [] => throwError "tv.helper.order.complete"
      | i :: rest => pure {old with reverseOrder := rest, order := i :: old.order}
    | (exit, i) :: pending => do
      if exit then
        unless old.marks.find? i == some false do throwError "tv.helper.order.mark"
        let reverseOrder := if i == rootIndex then old.reverseOrder
          else i :: old.reverseOrder
        pure {old with pending, marks := old.marks.insert i true, reverseOrder}
      else match old.marks.find? i with
        | some true => pure {old with pending}
        | some false => throwError "tv.helper.order.cycle"
        | none => do
          let model ← PreparedComponent.modelAt doc root i
          let used ← PreparedComponent.usedIndices doc model
          let pending ← used.foldrM (init := (true, i) :: pending) fun j pending => do
            if j != rootIndex && (← follow j) then return (false, j) :: pending
            return pending
          pure {old with pending, marks := old.marks.insert i false}

/-- One member event, or one order cell. Predecessors and visited marks are
persistent; saving a state never copies a whole component marks array. -/
def prepareStep (doc root : Expr) (mode : Mode) (stage : Nat) : MetaM Unit := do
  let old ← state doc root mode stage
  let key ← stateKey doc root mode (stage + 1)
  if (← ClosedMetadata.find? states key).isSome then return
  let next ← advance doc root (← PreparedComponent.index doc root) old (included doc root mode)
  ClosedMetadata.remember states key next

/-- Publish a completed forward list by reference. No graph, list or marks
traversal is hidden in completion or in a reader's cache miss. -/
def prepareFinish (doc root : Expr) (mode : Mode) (stage : Nat) : MetaM Unit := do
  let state ← state doc root mode stage
  unless state.pending.isEmpty && state.reverseOrder.isEmpty do
    throwError "tv.helper.order.incomplete"
  ClosedMetadata.remember orders (← orderKey doc root mode) state.order

/-- Prepare one root's order within a model block. The emitter registers
the method and loop roots first. Scoped walks stop at those roots and
assign the reached joins to the current program point. -/
def prepareReached (doc root : Expr) (mode : Mode) : MetaM Unit := do
  let key ← orderKey doc root mode
  if (← ClosedMetadata.find? orders key).isSome then return
  let member ← PreparedComponent.get doc root
  unless member.info.declNames.size ≤ 128 && (← getScope doc root) == .excluded do
    throwError "tv.helper.order.root"
  let follow := fun i => do
    if mode == .all then return true
    let model ← PreparedComponent.modelAt doc root i
    let key ← memberKey doc model
    if (← ClosedMetadata.find? scopes key) == some .excluded then return false
    prepareScope doc model (if mode == .method then .method else .loop root)
    return true
  let mut next : State := {pending := [(false, member.index)]}
  while !next.pending.isEmpty || !next.reverseOrder.isEmpty do
    next ← advance doc root member.index next follow
  ClosedMetadata.remember orders key next.order

private def parseMode (mode : String) : MetaM Mode := do
  match mode with
  | "all" => return .all
  | "method" => return .method
  | "loop" => return .loop
  | _ => throwError "tv.helper.order.mode"

private def elabPair (doc model : Syntax) : Elab.Term.TermElabM (Expr × Expr) := do
  let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
  let model ← Elab.Term.elabTerm model none
  return (← instantiateMVars doc, ← instantiateMVars model)

elab "achates_tv_helper_scope " doc:term:max model:term:max kind:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, model) ← elabPair doc model
    let scope ← match kind.getString with
      | "excluded" => pure Scope.excluded
      | "method" => pure Scope.method
      | _ => throwError "tv.helper.scope.kind"
    prepareScope doc model scope

elab "achates_tv_helper_scope_in " doc:term:max model:term:max root:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, model) ← elabPair doc model
    let root ← Elab.Term.elabTerm root none
    prepareScope doc model (.loop (← instantiateMVars root))

elab "achates_tv_helper_order_begin " doc:term:max root:term:max mode:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, root) ← elabPair doc root
    prepareBegin doc root (← parseMode mode.getString)

elab "achates_tv_helper_order_step " doc:term:max root:term:max mode:str stage:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, root) ← elabPair doc root
    prepareStep doc root (← parseMode mode.getString) stage.getNat

elab "achates_tv_helper_order_finish " doc:term:max root:term:max mode:str stage:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, root) ← elabPair doc root
    prepareFinish doc root (← parseMode mode.getString) stage.getNat

elab "achates_tv_helper_order_reached " doc:term:max root:term:max mode:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, root) ← elabPair doc root
    prepareReached doc root (← parseMode mode.getString)

end AchatesProof.Tv.PreparedHelperOrder
