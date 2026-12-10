import AchatesProof.Tv.PreparedComponentStep
import AchatesProof.Tv.PreparedPackedStep

/-! Program-point obligations belong to one induction's lexical context.
Only a requested member and its direct motive dependencies acquire slots.
Nothing in this table is stored in the environment's closed-fact caches. -/
namespace AchatesProof.Tv.ContextualComponent
open Lean Meta

private structure Slot where
  motive : Expr
  admissible : Expr
  step : Option Expr := none
  reached : Bool := false

structure Goals where
  private doc : Expr
  private layout : PreparedComponentLayout.Layout
  private fixed : Array Expr
  private lctx : LocalContext
  private instances : LocalInstances
  private slots : IO.Ref (PersistentHashMap Nat Slot)

def create (doc : Expr) (layout : PreparedComponentLayout.Layout) (fixed : Array Expr) : MetaM Goals := do
  let lctx ← getLCtx
  let instances ← getLocalInstances
  let slots ← IO.mkRef {}
  return {doc, layout, fixed, lctx, instances, slots}

private def Goals.slot (goals : Goals) (i : Nat) : MetaM Slot := do
  unless i < goals.layout.size do throwError "tv.component.point.index"
  if let some slot := (← goals.slots.get).find? i then return slot
  withLCtx goals.lctx goals.instances do
    let motive ← mkFreshExprMVar (goals.layout.motiveTypeAt goals.fixed i)
    let admissible ← mkFreshExprMVar (goals.layout.admissibleTypeAt goals.fixed i motive)
    let slot : Slot := {motive, admissible}
    goals.slots.modify (·.insert i slot)
    return slot

def Goals.motive (goals : Goals) (i : Nat) : MetaM Expr := do
  return (← goals.slot i).motive

/-- Each program point keeps exactly the induction's original context. A
later call site's local facts cannot enter an earlier member's motive. -/
def Goals.context (goals : Goals) (i : Nat) : MetaM LocalContext := do
  return (← (← goals.motive i).mvarId!.getDecl).lctx

def Goals.assignMotive (goals : Goals) (i : Nat) (motive : Expr) : MetaM Unit := do
  let slot ← goals.slot i
  if slot.reached then throwError "tv.component.point.repeated"
  for fvar in (collectFVars {} motive).fvarIds do
    unless goals.lctx.contains fvar do throwError "tv.component.point.context"
  let admissible ← Induction.admissible motive
  slot.motive.mvarId!.assign motive
  slot.admissible.mvarId!.assign admissible
  goals.slots.modify (·.insert i {slot with reached := true})

/-- Preparing the step requests precisely its own and directly used motives.
The step itself is created at the base, even when requested from another
member's step context. -/
def Goals.step (goals : Goals) (i : Nat) : MetaM Expr := do
  let slot ← goals.slot i
  if let some step := slot.step then return step
  let row ← PreparedComponentStep.get goals.doc (goals.layout.model i) goals.layout
  let motives ← row.motives.mapM goals.motive
  let type := (mkAppN row.typeFamily (goals.fixed ++ motives)).headBeta
  let step ← withLCtx goals.lctx goals.instances do
    mkFreshExprMVar (← instantiateMVars type)
  -- Requesting direct motives may have inserted slots; retain those updates.
  goals.slots.modify (·.insert i {slot with step := some step})
  return step

/-- Number of requested members, for demand and boundary diagnostics. -/
def Goals.requested (goals : Goals) : IO Nat := do
  return (← goals.slots.get).foldl (fun n _ _ => n + 1) 0

/-- Final application still has every original premise in metadata order.
Only unreached points take the prepared trivial families; an unfinished
reached point is a refusal. This aggregate application is a separate boundary
from the demand-driven obligations above. -/
def Goals.assemble (goals : Goals) (principle : Expr) : MetaM Expr := do
  let slots ← goals.slots.get
  slots.forM fun i slot => do
    if slot.reached then
      let some step := slot.step | throwError "tv.component.point.unfinished"
      unless ← step.mvarId!.isAssigned do throwError "tv.component.point.unfinished"
    else
      slot.motive.mvarId!.assign (goals.layout.trivialAt goals.fixed i)
      slot.admissible.mvarId!.assign (goals.layout.admissibleAt goals.fixed i)
  slots.forM fun _ slot => do
    if slot.reached then
      let some step := slot.step | throwError "tv.component.point.unfinished"
      if (← instantiateMVars step).hasExprMVar then throwError "tv.component.point.unfinished"
  let motive := fun i => match slots.find? i with
    | some slot => slot.motive
    | none => goals.layout.trivialAt goals.fixed i
  let mut motives := #[]
  let mut adms := #[]
  let mut steps := #[]
  for i in [:goals.layout.size] do
    motives := motives.push (motive i)
    adms := adms.push <| match slots.find? i with
      | some slot => slot.admissible
      | none => goals.layout.admissibleAt goals.fixed i
    let step ← match slots.find? i with
      | some {reached := true, step := some step, ..} => pure step
      | slot? => do
        let row ← PreparedComponentStep.get goals.doc (goals.layout.model i) goals.layout
        let trivial := row.trivialAt goals.fixed motive
        if let some step := slot?.bind (·.step) then step.mvarId!.assign trivial
        pure trivial
    steps := steps.push step
  return mkAppN principle (goals.fixed ++ motives ++ adms ++ steps)

private inductive PackedTree where
  | leaf (index : Nat) (observation : Expr)
  | branch (size : Nat) (observation : Expr) (left right : PackedTree)

private def PackedTree.observation : PackedTree → Expr
  | .leaf _ observation | .branch _ observation _ _ => observation

private def PackedTree.size : PackedTree → Nat
  | .leaf _ _ => 1
  | .branch size _ _ _ => size

private partial def packedTree (α inst : Expr) (observations : Array Expr)
    (start count : Nat) : MetaM PackedTree := do
  if count == 0 then throwError "tv.component.point.empty"
  if count == 1 then return .leaf start observations[start]!
  let leftCount := count / 2
  let left ← packedTree α inst observations start leftCount
  let right ← packedTree α inst observations (start + leftCount) (count - leftCount)
  let observation ← mkAppOptM ``PackedInduction.Observation.and
    #[α, inst, left.observation, right.observation]
  return .branch count observation left right

private def PackedTree.select (tree : PackedTree) (proof : Expr) (index : Nat) : Expr :=
  match tree with
  | .leaf _ _ => proof
  | .branch _ _ left right =>
    if index < left.size then left.select (.proj ``And 0 proof) index
    else right.select (.proj ``And 1 proof) (index - left.size)

private def PackedTree.rule (tree : PackedTree) (α inst F source : Expr)
    (rules : Array Expr) : MetaM Expr := do
  match tree with
  | .leaf index _ => return rules[index]!
  | .branch _ _ left right =>
    mkAppOptM ``PackedInduction.Rule.and
      #[α, inst, F, source, left.observation, right.observation,
        ← left.rule α inst F source rules, ← right.rule α inst F source rules]

/-- Contextual assembly over one permitted model block. All closed facts
come from prepared families: no compiler principle, equation discovery or
other block is read. Only the walk's contextual motives/steps remain local.
The source of every member's rule is the complete joint observation. -/
def Goals.assemblePacked (goals : Goals) (rootIndex : Nat) : MetaM Expr := do
  unless rootIndex < goals.layout.size do throwError "tv.component.point.index"
  let joint ← PreparedFixedPoint.get goals.doc (goals.layout.model rootIndex)
  unless joint.size == goals.layout.size && joint.fixedCount == goals.fixed.size do
    throwError "tv.component.point.block"
  let slots ← goals.slots.get
  slots.forM fun _ slot => do
    if slot.reached then
      let some step := slot.step | throwError "tv.component.point.unfinished"
      unless ← step.mvarId!.isAssigned do throwError "tv.component.point.unfinished"
  slots.forM fun i slot => do
    unless slot.reached do
      slot.motive.mvarId!.assign (goals.layout.trivialAt goals.fixed i)
      slot.admissible.mvarId!.assign (goals.layout.admissibleAt goals.fixed i)
  slots.forM fun _ slot => do
    if slot.reached then
      let some step := slot.step | throwError "tv.component.point.unfinished"
      if (← instantiateMVars step).hasExprMVar then throwError "tv.component.point.unfinished"
  let motive := fun i => match slots.find? i with
    | some slot => slot.motive
    | none => goals.layout.trivialAt goals.fixed i
  let admissible := fun i => match slots.find? i with
    | some slot => slot.admissible
    | none => goals.layout.admissibleAt goals.fixed i
  let α := mkAppN joint.domain goals.fixed
  let inst := mkAppN joint.order goals.fixed
  let F := mkAppN joint.functional goals.fixed
  let mut rows := #[]
  let mut observations := #[]
  for i in [:goals.layout.size] do
    let row ← PreparedPackedStep.get goals.doc (goals.layout.model i)
    rows := rows.push row
    observations := observations.push (row.observationAt goals.fixed (motive i) (admissible i))
  let tree ← packedTree α inst observations 0 observations.size
  let source ← mkAppOptM ``PackedInduction.Observation.holds #[α, inst, tree.observation]
  let mut rules := #[]
  for i in [:goals.layout.size] do
    let row := rows[i]!
    let step ← match slots.find? i with
      | some {reached := true, step := some step, ..} => pure step
      | slot? => do
        let stepRow ← PreparedComponentStep.get goals.doc (goals.layout.model i) goals.layout
        let trivial := stepRow.trivialAt goals.fixed motive
        if let some step := slot?.bind (·.step) then step.mvarId!.assign trivial
        pure trivial
    let selectors ← row.direct.mapM fun j => do
      unless j < goals.layout.size do throwError "tv.component.point.index"
      withLocalDeclD `joint α fun x => do
        withLocalDeclD `ih (mkApp source x) fun ih =>
          mkLambdaFVars #[x, ih] (tree.select ih j)
    rules := rules.push (← row.ruleAt goals.fixed motive (admissible i) source selectors step)
  let rule ← tree.rule α inst F source rules
  let proof ← mkAppOptM ``PackedInduction.prove
    #[α, inst, F, mkAppN joint.monotone goals.fixed, tree.observation, rule]
  let proof := tree.select proof rootIndex
  let own := (goals.layout.row rootIndex).member
  let perm := own.info.fixedParamPerms.perms[rootIndex]!
  let actual ← forallTelescope (goals.layout.typeAt goals.fixed rootIndex) fun xs _ =>
    mkLambdaFVars xs (mkAppN (goals.layout.model rootIndex) (perm.buildArgs goals.fixed xs))
  let expected := mkApp (motive rootIndex) actual
  -- Give callers an original-model type even when that definition is
  -- irreducible to the ordinary meta reducer. The kernel checks the link.
  return mkExpectedPropHint proof expected

end AchatesProof.Tv.ContextualComponent
