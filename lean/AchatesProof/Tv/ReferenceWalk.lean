import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ContextualComponent
import AchatesProof.Tv.ProofConjunction
import AchatesProof.Tv.PreparedForward
import AchatesProof.Tv.NodeDiagnostic
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.LoopLocal
import AchatesProof.Tv.FieldClear
import AchatesProof.Tv.ReferenceControl
import AchatesProof.Tv.ReferenceEval
import AchatesProof.Tv.StaticContext
import AchatesProof.Tv.ReferenceBoundary
import AchatesProof.Tv.ReferenceStore
import AchatesProof.Tv.ReferenceFrame
import AchatesProof.Tv.UpdatedBoundary
import AchatesProof.Tv.ReferenceTerminal
import AchatesProof.Tv.ReadOrigin
import AchatesProof.Tv.ReferencePath
import AchatesProof.Tv.ReferenceInventory
import AchatesProof.Tv.ReferenceAllocation
import AchatesProof.Tv.ReferenceNestedAllocation
import AchatesProof.Tv.ReferenceObjectAllocation
import AchatesProof.Tv.ReferenceScalarCall
import AchatesProof.Tv.JdkScalarCall
import AchatesProof.Tv.JdkCopyCall
import AchatesProof.Tv.JdkFillCall
import AchatesProof.Tv.JdkArraycopyCall
import AchatesProof.Tv.ReferenceCallInput
import AchatesProof.Tv.ReferenceCallOutput
import AchatesProof.Tv.ReferenceCall
import AchatesProof.Tv.ReferenceCallTransport
import AchatesProof.Tv.Induction
import AchatesProof.Tv.MoveStore
import AchatesProof.Tv.FieldMove
import AchatesProof.Tv.FieldCopy
import AchatesProof.Tv.Settle
import AchatesProof.Tv.ReadsNil
import AchatesProof.Tv.CellsGraph
import Lean

/-! The relational node walk. The entry/call/loop builders supply evaluator
and root-boundary facts; this module consumes one node at a time. Facts are
indexed once, rather than scanning the growing local context at every read.
The generated theorem entry will supply its heap/path facts through this same
interface; no fact is inferred from equality of model tree values. -/
namespace AchatesProof.Tv.ReferenceWalk
open Lean Meta Elab Tactic

private def key (e : Expr) : Expr := e.consumeMData

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e

-- Normalize projections before indexing a successful relation. In a real
-- entry the terminal heap is initially `St.heap { locals, heap, statics }`,
-- while its boundary fact names `Entry.heap e`. Reduce that projection before
-- visiting its arguments, so unrelated locals are never traversed here.
private partial def propositionKey (e : Expr) : MetaM Expr := do
  let e ← withTransparency .reducible <| whnf e.consumeMData
  match e with
  | .app fn arg => return mkApp (← propositionKey fn) (← propositionKey arg)
  | _ => return e

/-- The signature data of a method of a recursive model block. -/
structure MemberEntry where
  id : Expr
  method : Expr
  writes : Expr
  words : Expr
  deriving Inhabited

structure RecursionMember extends MemberEntry where
  selected : Expr
  deriving Inhabited

/-- One fact of a loop point, in the motive's binder order. Each is
resupplied at a repeat edge from the walk's facts by its kind and key. -/
inductive LoopFact where
  | sim | heapState | staticsEq | slotBack
  | view (index : Nat) | length (index : Nat)
  | path (index : Nat) | safe (index : Nat) | origin (index : Nat)
  | alias (index : Nat) | node (index : Nat) | object (index : Nat)
  | rootRow (index : Nat) | slot (index : Nat) | maybe (index : Nat)
  | fresh (index : Nat) | handle (index : Nat) | cells
  deriving Inhabited

/-- An object the loop carries by its abstraction row: its keys, the row at
the schema's state and, for a root the loop varies, the index of its varying
model argument. Its views are decoded from the row at each point. -/
structure LoopObjectRoot where
  keys : Array Expr
  rowType : Expr
  model : Option Nat
  deriving Inhabited

/-- A root view of a heap-writing loop: its raw keys, its head certificate
and, for a root the loop writes, the index of its varying model argument. -/
structure LoopView where
  keys : Array Expr
  view : Expr
  model : Option Nat
  anchor : Expr
  /-- The view's type at the point it was taken. -/
  type : Expr := default
  /-- A row the model holds as a fixed handle: its model at each point is its
  own contents, and its length the anchor's. -/
  own : Bool := false
  /-- A row whose identity is the step's own (a join point's row the first
  call reached): its address is a point variable, the local naming it is
  this one, and its path and origins are its parent's through its slot. -/
  addr : Option String := none
  /-- For such a row, the varying argument holding the model's handle: `some`
  of contents as long as the row's. -/
  handle : Option Nat := none
  deriving Inhabited

structure LoopKeyed where
  keys : Array Expr
  proof : Expr
  /-- The certificate's type, closed in the loop's own context. -/
  type : Expr := default
  deriving Inhabited

/-- A carried child array held in a reference local the body rebinds to the
same row: its parent view's index, the parent's raw value, the slot's index
and the child's identity. At the point its slot holds the child. -/
structure LoopSlot where
  child : Array Expr
  childView : Nat
  parent : Nat
  parentRaw : Expr
  index : Expr
  childRaw : Expr
  deriving Inhabited

/-- A reference local the body sets to null: its varying model argument,
its binding, and its value and model when it is not null. At the point its
value is read off the model argument, which is null or that model. -/
structure LoopMaybe where
  var : Nat
  binding : Nat
  value : Expr
  model : Expr
  deriving Inhabited

/-- A reference local the body sets only to fresh primitive arrays: its
varying model argument (the handle the model reads its length from), its
binding, whether it may be null at the point, the varying argument its
array's view is named by (a model root's, or its own), the view's carrier,
its instance and element tag, and which origins it carries. At the point
its address, storage and contents are point variables, and its facts hold
when its argument is `some` (when it may not be null, the `none` case is
false). Its root occurrence is the last of the point's list. -/
structure LoopFresh where
  var : Nat
  binding : Nat
  maybe : Bool
  model : Nat
  carrier : Expr
  inst : Expr
  elem : Expr
  /-- The method, when the point carries the array's result origin. -/
  origin : Option Expr := none
  deriving Inhabited

/-- A varying closed-tree local: its actual local identity and its current
library tag observation. This grants no payload row. -/
structure LoopNode where
  binding : Nat
  var : Nat
  carrier : Expr
  inst : Expr
  deriving Inhabited

/-- The point of a loop's induction. Kept bindings are the locals the body
does not assign and the model's varying scalar parameters. -/
structure LoopSchema where
  /-- Snapshot contents named by the model call at this boundary. -/
  lengthSeeds : Array Expr := #[]
  bindings : Array (String × Expr)
  varying : Array (Nat × Nat)
  statics : Expr
  fixedHeap : Expr
  heapVaries : Bool
  /-- Types of the heap-state, static equality and read-slot certificates at the point. -/
  staticsEq : Option Expr := none
  heapState : Option Expr := none
  slotBack : Option Expr := none
  views : Array LoopView := #[]
  paths : Array LoopKeyed := #[]
  safe : Array LoopKeyed := #[]
  origins : Array LoopKeyed := #[]
  /-- Object views the loop keeps: their storage is fixed at every point. -/
  objects : Array LoopKeyed := #[]
  /-- Objects carried by their abstraction rows. -/
  objectRoots : Array LoopObjectRoot := #[]
  /-- A varying reference parameter that copies a fixed reference local: its
  varying index and the model value it equals at every point. -/
  aliases : Array (Nat × Expr) := #[]
  nodes : Array LoopNode := #[]
  /-- Child arrays carried with their parent slots. -/
  slots : Array LoopSlot := #[]
  /-- Reference locals the body sets to null. -/
  maybes : Array LoopMaybe := #[]
  /-- Reference locals the body sets to fresh arrays, and the root
  occurrences the point keeps beside theirs. -/
  fresh : Array LoopFresh := #[]
  roots : Option Expr := none
  /-- A join point's step values the join call passes as its varying
  arguments: each is the point's argument at that position. -/
  subst : Array (Expr × Nat) := #[]
  /-- The body keeps every reference cell (its stores are scalar, its callees
  certified): the point keeps the loop entry's (`CellsKept`). -/
  cells : Bool := false
  facts : Array LoopFact := #[]
  deriving Inhabited

/-- A join helper of a recursive block, at its first call: the point's
schema, and the walk that proves its own step from that point, given the
step's approximants and hypotheses by member. -/
structure RecursionJoin where
  schema : LoopSchema
  resume : MVarId → PersistentHashMap Nat Expr → PersistentHashMap Nat Expr → TacticM Unit

/-- One induction step of a recursive model block (see `RecursiveCall`).
Forward, the step runs at a method approximant below the interpreter and each
member's hypothesis is a conjunct of the induction hypothesis. Backward, the
step's model calls the block's approximants; a member's motive is fixed when
the walk first calls it (`reach`), from the call's own method record. -/
structure Recursion where
  forward : Bool
  names : Array Name
  levels : List Level := []
  hypotheses : PersistentHashMap Nat Expr
  indices : PersistentHashMap Name Nat := {}
  approxs : PersistentHashMap Nat Expr := {}
  fixed : Array Expr := #[]
  perms : Array Lean.Elab.FixedParamPerm := #[]
  below : Option Expr := none
  reach : Nat → RecursionMember → MetaM Unit := fun _ _ => pure ()
  /-- Backward: the fixed-point induction's context, the step's entry (the
  bindings every call site of this step shares), each member's motive and
  admissibility goal and varying-argument type, and the join helpers found
  so far, with the members still to prove. -/
  base : Option LocalContext := none
  entryPrefix : Array Expr := #[]
  walkBase : Option LocalContext := none
  obligations : Option ContextualComponent.Goals := none
  types : Nat → Expr := fun _ => default
  joins : Option (IO.Ref (PersistentHashMap Nat RecursionJoin)) := none
  pending : Option (IO.Ref (Array Nat)) := none

/-- Evaluator equations and successful boundary facts, indexed by their
actual terms. No proof search over the rest of a method occurs here. -/
structure Facts where
  statics : StaticContext.Cache := {}
  equations : Std.HashMap Expr Expr := {}
  propositions : Std.HashMap Expr Expr := {}
  arrays : Std.HashMap Expr Expr := {}
  objects : Std.HashMap Expr Expr := {}
  tags : Std.HashMap Expr Expr := {}
  nodeRestrictions : Std.HashMap Expr NodeReader.Restriction := {}
  fields : Std.HashMap (Expr × String × String) Expr := {}
  entryForest : Option Expr := none
  entryArgs : Option Expr := none
  methodSelected : Option Expr := none
  heapTyped : Option Expr := none
  heapState : Option Expr := none
  heapDomain : Option Expr := none
  /-- `CellsKept base current` inside a loop that keeps cells: `base` is the
  loop's entry heap. -/
  cells : Option Expr := none
  originalArgsLocated : Option Expr := none
  allocatedRoots : Std.HashSet Nat := {}
  nestedAllocations : ReferenceNestedAllocation.Cache := {}
  objectAllocations : ReferenceObjectAllocation.Cache := {}
  scalarCalls : ReferenceScalarCall.Cache := {}
  referenceCalls : ReferenceCall.Cache := {}
  callResult : Option Expr := none
  callFrame : Option Expr := none
  callExecution : Option Expr := none
  slotBack : Option Expr := none
  entryMembers : Std.HashMap Expr Expr := {}
  /-- Fixed boundary/read-slot spellings, never extended by later decoders. -/
  fixedViewSeeds : Array Expr := #[]
  /-- Recomputed from fixed seeds, current locals and their current graph. -/
  viewSeeds : Array Expr := #[]
  rootOccurrences : ReferenceFrame.Occurrences := {}
  /-- Routing hint only; both boundary builders check their actual heap premises. -/
  heapChanged : Bool := false
  entryArrays : Std.HashMap Expr Expr := {}
  entryObjects : Std.HashMap Expr Expr := {}
  entryFields : Std.HashMap (Expr × String × String) Expr := {}
  entryRows : Std.HashMap (Expr × Expr) Expr := {}
  scalarRows : Std.HashMap (Expr × Expr) Expr := {}
  rows : Std.HashMap (Expr × Expr) Expr := {}
  resultOrigins : Std.HashMap Expr Expr := {}
  /-- Actual input readers certify immutable reference results at this heap. -/
  immutableRows : Std.HashMap Expr Expr := {}
  ctorEntry : Option Expr := none
  receiverSound : Option Expr := none
  receiverOrigins : Std.HashMap Expr Expr := {}
  callReadiness : ReadinessGraph.Cache := {}
  readSafe : Std.HashMap Expr Expr := {}
  parents : ReferencePath.Parents := {}
  rootPaths : ReferenceOrigin.Paths := {}
  lengths : Std.HashMap Expr Expr := {}
  /-- Only this point call's model handles, for pruning length certificates. -/
  lengthSeeds : Array Expr := #[]
  divisions : Array (Expr × Expr × Expr) := #[]
  /-- Raw identities of loop root views: `v = .ref (some n)`, heap-independent. -/
  rawEqs : Std.HashMap Expr Expr := {}
  /-- A loop point's object rows, whose views are still to be decoded. -/
  pointRows : Array Expr := #[]
  /-- The recursive model block's induction step this walk is in. -/
  recursion : Option Recursion := none
  /-- The equations at the body's entry: a later call may name an entry
  model value by its own reading. -/
  entryEquations : Std.HashMap Expr Expr := {}

/-- Import only the supplied local facts, once at the body boundary. -/
def localFacts : MetaM Facts := do
  let mut facts : Facts := {}
  for decl in ← getLCtx do
    unless decl.isImplementationDetail do
      let type := (← instantiateMVars decl.type).consumeMData
      let proof := if decl.type.hasMVar then mkExpectedPropHint (mkFVar decl.fvarId) type
        else mkFVar decl.fvarId
      if decl.userName == `tv_heap_typed then
        facts := {facts with heapTyped := some (proof)}
      if decl.userName == `tv_entry_forest then
        facts := {facts with entryForest := some (proof)}
      if decl.userName == `tv_entry_args then
        facts := {facts with entryArgs := some (proof)}
      if decl.userName == `tv_entry_method then
        facts := {facts with methodSelected := some proof}
      if decl.userName == `tv_receiver_sound then
        facts := {facts with receiverSound := some proof}
      if decl.userName == `tv_slot_back then
        facts := {facts with slotBack := some proof}
      if type.isAppOfArity ``Sem.Tv.HeapState 7 then
        facts := {facts with
          heapState := some proof
          heapTyped := some (← mkAppM ``Sem.Tv.HeapState.typed #[proof])
          entryForest := some (← mkAppM ``Sem.Tv.HeapState.forest #[proof])}
        let a := type.getAppArgs
        let receiver ← reduce a[3]!
        if receiver.isAppOfArity ``Option.some 2 then
          let origin ← mkAppM ``Sem.Tv.receiverOrigin_own #[a[2]!,receiver.appArg!]
          let raw := (← inferType origin).getAppArgs[2]!
          facts := {facts with receiverOrigins := facts.receiverOrigins.insert (key raw) origin}
      if type.isAppOfArity ``Sem.Tv.SlotAnchor 4 then
        facts := {facts with statics := {facts.statics with anchor := some proof}}
      if type.isAppOfArity ``Sem.constantsAgree 3 then
        facts := {facts with statics := {facts.statics with agrees := some proof}}
      if type.isAppOfArity ``Sem.Tv.StaticValue 5 then
        facts := {facts with statics := {facts.statics with values := facts.statics.values.push proof}}
        -- The dedicated static index consumes this certificate. Do not traverse
        -- its scalar payload again as a general proposition key.
        continue
      if type.isAppOfArity ``Sem.Tv.OriginalArgsLocated 2 then
        facts := {facts with originalArgsLocated := some proof}
      if type.isAppOfArity ``Sem.ctorEntry 3 then
        facts := {facts with ctorEntry := some proof}
      if type.isAppOfArity ``Sem.Tv.ResultOrigin 5 then
        facts := {facts with resultOrigins := facts.resultOrigins.insert (key (← reduce type.getAppArgs[4]!)) proof}
      if type.isAppOfArity ``Sem.Tv.RootPath 6 then
        facts := {facts with rootPaths := ← ReferenceOrigin.insert facts.rootPaths proof}
      if type.isAppOfArity ``Sem.Tv.ReadSafe 5 then
        facts := {facts with readSafe := facts.readSafe.insert (key type.getAppArgs[4]!) proof}
      if type.isAppOfArity ``Sem.Tv.ArrayFacts 10 then
        let view := proof
        let raw ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
        let value := (← inferType raw).getAppArgs[2]!
        facts := {facts with arrays := (facts.arrays.insert (key type.getAppArgs[4]!) view).insert (key value) view}
      if type.isAppOfArity ``Sem.Tv.ObjectFacts 5 then
        let view := proof
        let raw ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
        let value := (← inferType raw).getAppArgs[2]!
        facts := {facts with objects := (facts.objects.insert (key type.getAppArgs[1]!) view).insert (key value) view}
      if type.isAppOfArity ``Sem.Tv.FieldFacts 7 then
        let a := type.getAppArgs
        let .lit (.strVal cls) ← reduce a[3]! | throwError "nonliteral field class"
        let .lit (.strVal name) ← reduce a[4]! | throwError "nonliteral field key"
        facts := {facts with fields := facts.fields.insert (a[2]!,cls,name) (proof)}
      if type.isAppOfArity ``Sem.Tv.Tagged 3 then
        facts := {facts with tags := facts.tags.insert (key type.getAppArgs[1]!) proof}
      if type.isAppOfArity ``Eq 3 then
        facts := {facts with equations := facts.equations.insert (key type.getAppArgs[1]!) (proof)}
        let lhs := type.getAppArgs[1]!
        if lhs.isAppOfArity ``Sem.accepts 4 then
          let a := lhs.getAppArgs
          let canonical := mkAppN lhs.getAppFn (a.set! 1 (← reduce a[1]!))
          facts := {facts with equations := facts.equations.insert (key canonical) proof}
        if lhs.isAppOfArity ``Sem.lookup 5 then
          let a := lhs.getAppArgs
          let canonical := mkAppN lhs.getAppFn
            (a.set! 3 (← reduce a[3]!) |>.set! 4 (← reduce a[4]!))
          facts := {facts with equations := facts.equations.insert (key canonical) proof}
        if let some row ← BoundaryRows.scalarKey? type.getAppArgs[1]! then
          facts := {facts with scalarRows := facts.scalarRows.insert row proof}
        -- A constructor placeholder's field row (nullable at the boundary):
        -- the entry decoding skips its subtree, so the row itself is indexed.
        else if let some row ← BoundaryRows.rowKey? type.getAppArgs[1]! then
          let lhs := type.getAppArgs[1]!
          if lhs.isAppOfArity ``Sem.abstract 7 then
            if decl.userName == `tv_node_row || (← BoundaryRows.flagValue lhs.getAppArgs[4]!) == some true then
              unless facts.rows.contains row do facts := {facts with rows := facts.rows.insert row proof}
      else if ← isProp type then
        facts := {facts with propositions := facts.propositions.insert (← propositionKey type) (proof)}
  if let some args := facts.entryArgs then
    let eq := (← inferType args).getAppArgs
    let entry := eq[1]!.appArg!
    let mut rest ← reduce eq[2]!
    let mut index := 0
    repeat
      if rest.isAppOf ``List.nil then break
      unless rest.isAppOfArity ``List.cons 3 do throwError "entry arguments are not a finite list"
      let value := rest.getAppArgs[1]!
      let tail := rest.getAppArgs[2]!
      let canonical ← reduce value
      unless canonical.isAppOf ``Sem.Val.int || canonical.isAppOf ``Sem.Val.long ||
          canonical.isAppOf ``Sem.Val.bool || canonical.isAppOf ``Sem.Val.byte ||
          canonical.isAppOf ``Sem.Val.short || canonical.isAppOf ``Sem.Val.char do
        let selected ← mkAppM ``getElem? #[eq[2]!,mkNatLit index]
        let someValue ← mkAppM ``Option.some #[value]
        let atIndex := mkExpectedPropHint (← ClassFacts.refl someValue) (← mkEq selected someValue)
        let member := mkAppN (mkConst ``List.mem_of_getElem? [Level.zero])
          #[mkConst ``Sem.Val,eq[2]!,mkNatLit index,value,atIndex]
        let originalMember := mkAppN (mkConst ``Sem.Tv.entry_member) #[entry,eq[2]!,value,args,member]
        let members := facts.entryMembers.insert (key value) originalMember
        facts := {facts with entryMembers := members.insert (key canonical) originalMember}
      index := index + 1
      rest ← reduce tail
  if let (some state,some args,some sound) := (facts.heapState,facts.entryArgs,facts.receiverSound) then
    let a := (← inferType state).getAppArgs
    let receiver ← reduce a[3]!
    let original := (← inferType args).getAppArgs[2]!
    let first ← mkAppM ``getElem? #[original,mkNatLit 0]
    let raw ← reduce first
    if receiver.isAppOfArity ``Option.some 2 && raw.isAppOfArity ``Option.some 2 then
      let n := receiver.appArg!
      let originalAt ← mkAppM ``Sem.Tv.entry_argument_at #[a[2]!,original,mkNatLit 0,raw.appArg!,args,← ClassFacts.refl first]
      let actual ← mkAppM ``And.right #[mkAppN sound #[n,← ClassFacts.refl a[3]!]]
      let origin ← mkAppM ``Sem.Tv.receiverOrigin_entry #[a[2]!,n,raw.appArg!,originalAt,actual]
      facts := {facts with receiverOrigins := facts.receiverOrigins.insert (key raw.appArg!) origin}
  if let some forest := facts.entryForest then
    let f := (← inferType forest).getAppArgs
    if (← isDefEq f[4]! (← mkAppM ``Sem.Entry.heap #[f[2]!])) &&
        (← isDefEq f[5]! (← mkAppM ``Sem.Entry.statics #[f[2]!])) then
      let back ← withLocalDeclD `n (mkConst ``Nat) fun n => do
        let scope ← mkAppM ``Sem.slotReach #[f[0]!,f[1]!,f[4]!,f[5]!,n]
        withLocalDeclD `member scope fun member => mkLambdaFVars #[n,member] member
      facts := {facts with slotBack := some back}
    if let some anchor := facts.statics.anchor then
      let entry := (← inferType anchor).getAppArgs[2]!
      let statics ← mkAppM ``Sem.Entry.statics #[entry]
      unless ← isDefEq f[5]! statics do throwError "static slots need their statics equality"
      let mut views := {}
      let mut index := {}
      let mut origins := facts.statics.origins
      for value in facts.statics.values do
        let v := (← inferType value).getAppArgs
        let raw := (← reduce v[4]!).consumeMData
        if let some view := facts.arrays[raw]? then views := views.insert raw view
        index := index.insert (← reduce v[3]!) value
        if raw.isAppOf ``Sem.Val.ref then index := index.insert raw value
        if raw.isAppOf ``Sem.Val.ref then
          origins := origins.insert raw (← mkAppM ``Sem.Tv.StaticValue.origin #[value])
      let staticFacts := {facts.statics with
        views := views,index := index,origins := origins
        staticsEq := some (← ClassFacts.refl statics)}
      facts := {facts with statics := staticFacts}
  return facts

private def equation (facts : Facts) (term : Expr) : MetaM (Expr × Expr) := do
  let term ← instantiateMVars term
  if let some proof := facts.equations[key term]? then
    return ((← instantiateMVars (← inferType proof)).getAppArgs[2]!,proof)
  let value ← reduce term
  return (value,← ClassFacts.refl term)

private def someEquation (facts : Facts) (term : Expr) : MetaM (Expr × Expr) := do
  let (value,proof) ← equation facts term
  let value ← reduce value
  unless value.isAppOfArity ``Option.some 2 do throwError "no successful evaluator fact for {term.getAppFn.constName!}"
  return (value.appArg!,proof)

/-- A lexical scalar join fixes its point on first arrival. The callback
receives that point's execution and resumes the ordinary node walk; it never
receives a completed proof to abstract. -/
private abbrev LocalJoin := MVarId → Expr → Expr → Option ReferenceEval.Locals → (Expr → MetaM Expr) →
  (MVarId → Facts → Option ReferenceEval.Locals → Expr → Expr → TacticM Unit) → TacticM Bool

private structure Context where
  doc : Expr
  calls : Expr
  method : Expr
  rel : Expr
  backward : Bool
  facts : Facts
  locals : Option ReferenceEval.Locals := none
  /-- Distinct bound states visited since the last locals generalization. -/
  localSteps : Nat := 0
  /-- Re-entering a continuation with the same state adds no local update. -/
  lastLocalState : Option Expr := none
  output : Expr
  result : Expr
  /-- The facts and locals where the body's walk started. -/
  entry : Option (Facts × Option ReferenceEval.Locals) := none
  /-- At a loop point that keeps cells, until its rows are restated: the
  facts at the loop's entry. -/
  loopEntry : Option Facts := none
  joins : Std.HashMap Expr LocalJoin := {}

private def evalFacts (c : Context) : ReferenceEval.Facts :=
  {equations := c.facts.equations,arrays := c.facts.arrays,fixedArrays := c.facts.statics.views,
    objects := c.facts.objects,tags := c.facts.tags,heapDomain := c.facts.heapDomain,heapState := c.facts.heapState,
    fields := c.facts.fields,heapTyped := c.facts.heapTyped,lengths := c.facts.lengths,
    divisions := c.facts.divisions}

/-- Retention is a function of the current bindings, never decoder history.
Before an allocation only its retention keys change: evaluation still needs
the old destination's facts. Caches are discarded after the new binding. -/
private def currentInventory (facts : Facts) (locals : Option ReferenceEval.Locals)
    (prune : Bool := true) : MetaM Facts := do
  -- A retained proof must also be findable at its own raw spelling: saved
  -- parents name that spelling even if a frame indexed only its identity.
  let mut arrays := facts.arrays
  let mut objects := facts.objects
  for (_,view) in facts.arrays.toArray do
    let raw := key (← inferType view).getAppArgs[4]!
    unless arrays.contains raw do arrays := arrays.insert raw view
  for (_,view) in facts.objects.toArray do
    let raw := key (← inferType view).getAppArgs[1]!
    unless objects.contains raw do objects := objects.insert raw view
  let facts := {facts with arrays,objects}
  let inventory ← ReferenceInventory.build facts.fixedViewSeeds locals facts.arrays facts.objects
    facts.fields facts.parents facts.rootPaths facts.rawEqs facts.rows facts.equations
  let facts := {facts with viewSeeds := inventory.live.toArray}
  unless prune do return facts
  let live := fun raw => inventory.live.contains (key raw)
  let tags := facts.tags.filter fun raw _ => live raw
  let mut models : Std.HashSet Expr := {}
  for (_,tag) in tags.toArray do models := models.insert (← NodeReader.modelKey tag)
  let mut lengthValues := inventory.arrays
  for content in facts.lengthSeeds do lengthValues := lengthValues.insert (key content)
  for (_,view) in facts.entryArrays.toArray do
    lengthValues := lengthValues.insert (key (← inferType view).getAppArgs[9]!)
  for value in lengthValues.toArray do
    if let some proof := facts.lengths[value]? then
      lengthValues := lengthValues.insert (key (← inferType proof).getAppArgs[2]!.appArg!.appArg!)
  return {facts with
    arrays := facts.arrays.filter fun raw _ => live raw
    objects := facts.objects.filter fun raw _ => live raw
    tags
    nodeRestrictions := facts.nodeRestrictions.filter fun model _ => models.contains model
    fields := facts.fields.filter fun (record,_,_) _ => inventory.records.contains (key record)
    rows := facts.rows.filter fun (_,raw) _ => live raw
    rootPaths := facts.rootPaths.filter fun raw _ => live raw
    parents := facts.parents.filter fun raw _ => live raw
    readSafe := facts.readSafe.filter fun raw _ => live raw
    resultOrigins := facts.resultOrigins.filter fun raw _ => live raw
    immutableRows := facts.immutableRows.filter fun raw _ => live raw
    receiverOrigins := facts.receiverOrigins.filter fun raw _ => live raw
    rawEqs := facts.rawEqs.filter fun raw _ => live raw
    lengths := facts.lengths.filter fun value _ => lengthValues.contains (key value)}

/-- The call's indexed node tags, with at most the current transition and
the heap-state's entry-to-current extension. No history is searched. -/
private def boundaryViews (facts : Facts) : MetaM BoundaryRows.Views := do
  let mut heapDomains := facts.heapDomain.toArray
  if let some state := facts.heapState then
    heapDomains := heapDomains.push (← mkAppM ``Sem.Tv.HeapState.domain #[state])
  return {
    arrays := facts.arrays
    objects := facts.objects
    tags := facts.tags
    scalarRows := facts.scalarRows
    rows := facts.rows
    nodeRestrictions := facts.nodeRestrictions
    equations := facts.equations
    fields := facts.fields
    heapDomains := heapDomains}

private def insertReadSafe (facts : Facts) (proof : Expr) : MetaM Facts := do
  let raw := (← inferType proof).getAppArgs[4]!
  return {facts with readSafe := (facts.readSafe.insert (key raw) proof).insert (key (← reduce raw)) proof}

/-- Keep only fixed input keys and current local values. Rebinding does not
leave a history of old read origins for later nodes to scan or transport. -/
private def liveReadSafe (facts : Facts) (locals : Option ReferenceEval.Locals) : Std.HashMap Expr Expr := Id.run do
  let mut live := {}
  for raw in facts.viewSeeds ++ (locals.map (·.bindings.map (key ∘ Prod.snd))).getD #[] do
    if let some safe := facts.readSafe[raw]? then live := live.insert raw safe
  return live

private def fieldReadSafe (c : Context) (state p value : Expr) : MetaM Facts := do
  -- A supplied scalar evaluator certificate needs no reference metadata.
  -- Keep that path usable even when no object-view inventory was supplied.
  let carrier ← reduce value
  if carrier.isAppOf ``Sem.Val.int || carrier.isAppOf ``Sem.Val.long || c.facts.objects.isEmpty then
    return c.facts
  let (obj,slot,_) ← ReferenceEval.fieldAt c.doc state p c.locals (evalFacts c)
  let o := (← inferType obj).getAppArgs
  let f := (← inferType slot).getAppArgs
  let mut facts := c.facts
  let reference ← reduce (← mkAppM ``Sem.Ty.isRef #[← mkAppM ``Sem.Ir.Field.ty #[f[5]!]])
  unless reference.isConstOf ``Bool.true do return facts
  if reference.isConstOf ``Bool.true then
    let (raw,_) ← ReferenceEval.rawReference (evalFacts c) value
    let (_,storedRaw) ← ReferenceEval.rawReference (evalFacts c) f[6]!
    let storedSlot ← mkEqTrans (← mkAppM ``Sem.Tv.FieldFacts.stored #[slot])
      (← mkAppM ``congrArg #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],storedRaw])
    let ctor ← if let some forest := c.facts.entryForest then do
        let receiver := (← inferType forest).getAppArgs[3]!
        pure (← isDefEq receiver (← mkAppM ``Option.some #[o[3]!]))
      else pure false
    let parent : ReferencePath.Parent := {
      raw := o[1]!,ctor := ctor,
      fieldKey := some (← mkAppM ``Prod.mk #[f[3]!,f[4]!]),
      fieldSlot := some storedSlot,record := some obj,
      field := some (← mkAppM ``Sem.Tv.FieldFacts.value_eq
        #[slot,(← inferType storedRaw).getAppArgs[2]!,storedRaw])}
    facts := {facts with parents := ((facts.parents.insert (key value) parent).insert (key raw) parent).insert (key f[6]!) parent}
    -- An array read from a field has the element tag of the field's declared
    -- type; its accepted descriptor fixes a decoded tag.
    let declared ← reduce (← mkAppM ``Sem.Ir.Field.ty #[f[5]!])
    if declared.isAppOfArity ``Sem.Ty.arr 1 then
      if let some view := facts.arrays[key value]? <|> facts.arrays[key raw]? then
        let v := (← inferType view).getAppArgs
        unless facts.equations.contains (key v[7]!) do
          let accepted ← mkAppM ``Sem.Tv.FieldFacts.accepted #[slot]
          let attempt ← observing? do
            -- Restated at the view's heap and raw value only where they are
            -- the slot's own, up to definitional unfolding.
            let wanted ← mkEq (← mkAppM ``Sem.accepts #[c.doc,v[3]!,declared,v[4]!]) (mkConst ``Bool.true)
            unless ← isDefEq (← inferType accepted) wanted do throwError "field acceptance at another value"
            let accepted := mkExpectedPropHint accepted wanted
            mkAppM ``Sem.Tv.accepted_array_element #[c.doc,v[3]!,declared.appArg!,v[7]!,v[4]!,v[6]!,v[8]!,
              ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view],← mkAppM ``Sem.Tv.ArrayFacts.stored #[view],accepted]
          if let some tag := attempt then
            facts := {facts with equations := facts.equations.insert (key v[7]!) tag}
  let fieldKey ← mkAppM ``Prod.mk #[f[3]!,f[4]!]
  let fieldRead ← mkAppM ``Sem.fieldRead #[f[6]!]
  let read ← match c.facts.equations[key fieldRead]? with
    | some proof => pure proof
    | none => mkAppM ``Sem.Tv.fieldRead_widen #[f[6]!]
  if let some path := facts.rootPaths[key o[1]!]? then
    let child ← mkAppM ``Sem.Tv.RootPath.field
      #[path,o[2]!,o[3]!,o[4]!,fieldKey,f[6]!,obj,← mkAppM ``Sem.Tv.FieldFacts.stored #[slot]]
    let path ← mkAppM ``Sem.Tv.RootPath.fieldRead #[child,read]
    facts := {facts with rootPaths := ← ReferenceOrigin.insert facts.rootPaths path}
  -- The parent's origin may be recorded at its canonical identity.
  let canonical ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[o[3]!]]
  let safe ← match facts.readSafe[key o[1]!]?, facts.readSafe[key canonical]? with
    | some safe, _ => pure (some safe)
    | none, some safe =>
      some <$> mkAppM ``Sem.Tv.ReadSafe.raw_eq #[safe,← mkEqSymm (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj])]
    | none, none => pure none
  let some safe := safe | return facts
  let child ← mkAppM ``Sem.Tv.ReadSafe.field
    #[safe,o[2]!,o[3]!,o[4]!,fieldKey,f[6]!,obj,← mkAppM ``Sem.Tv.FieldFacts.stored #[slot]]
  let proof ← mkAppM ``Sem.Tv.ReadSafe.fieldRead #[child,read]
  let raw := (← inferType proof).getAppArgs[4]!
  unless ← isDefEq raw value do throwError "field read origin has a different raw value"
  return {facts with readSafe := facts.readSafe.insert (key value) proof}

private def expression (c : Context) (state e : Expr) : MetaM (Expr × Expr) :=
  ReferenceEval.expression c.doc state e c.locals (evalFacts c)

private def unpack (goal : MVarId) (proof : Expr) : MetaM (MVarId × Array Expr) := goal.withContext do
  let type ← inferType proof
  if type.isAppOfArity ``And 2 then
    let args := type.getAppArgs ++ #[proof]
    return (goal,#[mkAppN (mkConst ``And.left) args,mkAppN (mkConst ``And.right) args])
  let (id,goal) ← goal.note `tv_element proof
  let branches ← goal.cases id
  let [branch] := branches.toList | throwError "array element expected one successful row"
  return (branch.mvarId,branch.fields)

/-- An earlier content of an array identity whose store chain ends at the
entry: the entry view of that identity has the handle's anchored length, and
the domain the heap state keeps since the entry keeps that length at the
current view of that identity or raw value (`ArrayFacts.length_of_domain`).
Proof `handle.len = current.len`. -/
private def domainLength (c : Context) (view handle : Expr) : MetaM (Option Expr) := do
  let domain ← if let some state := c.facts.heapState then
      some <$> mkAppM ``Sem.Tv.HeapState.domain #[state]
    else pure c.facts.heapDomain
  let some domain := domain | return none
  let (anchor,toAnchor) ← ReferenceEval.lengthAnchor (evalFacts c) handle
  let t := (← inferType view).getAppArgs
  for (_,entryView) in c.facts.entryArrays.toArray do
    let e := (← inferType entryView).getAppArgs
    unless e[9]!.consumeMData == anchor.consumeMData || (← withReducible <| isDefEq e[9]! anchor) do continue
    let lemma ← if ← isDefEq e[6]! t[6]! then pure ``Sem.Tv.ArrayFacts.length_of_domain
      else if ← isDefEq e[4]! t[4]! then pure ``Sem.Tv.ArrayFacts.length_of_domain_raw
      else continue
    let some kept ← observing? (mkAppM lemma #[domain,entryView,view]) | continue
    return some (← mkEqTrans toAnchor (← mkEqSymm kept))
  return none

/-- Select exactly this array slot, then decode its descriptor or child row.
The supplied index check and pairwise inversion are kernel-checked proofs;
no local-context or method scan occurs at a read. -/
private def elementRead (goal : MVarId) (c : Context) (state p : Expr) :
    MetaM (MVarId × Context × Expr × Expr × Expr) := goal.withContext do
  let p ← reduce p
  let a := p.getAppArgs
  let (view,array) ← ReferenceEval.arrayAt c.doc state a[0]! c.locals (evalFacts c)
  let t := (← inferType view).getAppArgs
  let (index,hi) ← expression c state a[1]!
  let index ← reduce index
  unless index.isAppOfArity ``Sem.Val.int 1 do throwError "array index is not an int"
  let i := index.appArg!
  let op ← mkAppM ``Java.checkIndex #[← mkAppM ``Option.some #[t[9]!],i]
  let some checked := c.facts.equations[key op]? | throwError "array read has no checked index"
  let bounds ← mkAppM ``Sem.Tv.array_checked_bound #[t[9]!,i,checked]
  let (elem,same) ← match c.facts.equations[key t[7]!]? with
    | some same => pure ((← inferType same).getAppArgs[2]!,same)
    | none => pure (t[7]!,← ClassFacts.refl t[7]!)
  let elem ← reduce elem
  let some tagName := elem.getAppFn.constName? | throwError "array element has no descriptor equation"
  let tag := tagName.getString!
  if tag ∈ ["I","J","Z","B","S","C"] then
    let some typed := c.facts.heapTyped | throwError "array read has no typed heap"
    let read := mkAppN (mkConst (Name.str `Sem.Tv ("read_array_" ++ tag)))
      #[c.doc,state,a[0]!,a[1]!,t[4]!,t[6]!,t[7]!,t[8]!,t[5]!,t[9]!,i,view,same,bounds,array,hi,typed]
    let value := (← inferType read).getAppArgs[2]!.appArg!
    let load := match tag with
      | "I" => ``AchatesProof.Array.iaload_ok | "J" => ``AchatesProof.Array.laload_ok
      | "Z" => ``AchatesProof.Array.zaload_ok | "B" => ``AchatesProof.Array.baload_ok
      | "S" => ``AchatesProof.Array.saload_ok | _ => ``AchatesProof.Array.caload_ok
    let modelProof ← mkAppM load #[t[9]!,i,bounds]
    let term ← ReferenceEval.modelKey (← inferType modelProof).getAppArgs[1]!
    if c.facts.equations.contains (key term) then return (goal,c,value,read,term)
    let (id,goal) ← goal.note `tv_element_model modelProof
    return (goal,{c with facts := {c.facts with equations := c.facts.equations.insert (key term) (mkFVar id)}},value,read,term)
  -- A child read before from this slot of the same storage keeps its view:
  -- its saved slot names the raw value, its view the model. The storage is
  -- compared by its term only, whether decoded, written by a move or a fresh
  -- allocation's.
  if elem.isAppOf ``Sem.Ty.arr then
    let heap ← mkAppM ``Sem.St.heap #[state]
    let wantedSlot ← mkAppM ``getElem? #[← mkAppM ``Sem.Arr.values #[t[8]!],← mkAppM ``BitVec.toNat #[i]]
    for (_,saved) in c.facts.parents.toArray do
      let (some j,some slot) := (saved.arrayIndex,saved.arraySlot) | continue
      -- Cheap checks only: no store history is unfolded here; a heap is read
      -- through local rebindings of its state.
      let rec heapOf (e : Expr) (fuel : Nat) : Expr := match fuel with
        | 0 => e
        | fuel+1 =>
          let e := e.consumeMData
          if e.isAppOfArity ``Sem.St.heap 1 then
            let st := e.appArg!.consumeMData
            if st.isAppOfArity ``Sem.St.bind 3 then heapOf (mkApp e.appFn! st.appFn!.appFn!.appArg!) fuel
            else if st.isAppOfArity ``Sem.St.mk 3 then heapOf st.getAppArgs[1]! fuel
            else e
          else e
      let same := fun (x y : Expr) => pure ((heapOf x 32).consumeMData == (heapOf y 32).consumeMData)
      unless ← same j i do continue
      let st := (← inferType slot).getAppArgs
      unless st.size == 3 do continue
      unless ← same st[1]! wantedSlot do continue
      let childRaw := st[2]!.appArg!
      let some childView := c.facts.arrays[key childRaw]? | continue
      let u := (← inferType childView).getAppArgs
      unless ← same u[3]! heap do continue
      let identity ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[u[6]!]]
      unless ← same childRaw identity do continue
      let some typed := c.facts.heapTyped | throwError "array read has no typed heap"
      let slot := mkExpectedPropHint slot (← mkEq wantedSlot (← mkAppM ``Option.some #[identity]))
      let read ← mkAppM ``Sem.Tv.read_elem_slot
        #[c.doc,state,a[0]!,a[1]!,t[6]!,t[7]!,t[8]!,i,identity,array,hi,typed,
          ← mkAppM ``Sem.Tv.ArrayFacts.stored #[view],slot]
      -- Stated at the parent view's own heap; its spelling and the child's
      -- agree through local rebindings only (checked above), so no store
      -- history is unfolded in Meta. The kernel checks the hints.
      let childAbs ← mkAppM ``Sem.Tv.ArrayFacts.abs #[childView]
      let childModel := (← inferType childAbs).getAppArgs[2]!.appArg!
      let childAbs := mkExpectedPropHint childAbs (mkAppN (← inferType childAbs).getAppFn
        ((← inferType childAbs).getAppArgs.set! 1
          (mkAppN (← inferType childAbs).getAppArgs[1]!.getAppFn
            ((← inferType childAbs).getAppArgs[1]!.getAppArgs.set! 3 t[3]!))))
      let pairwise ← mkAppM ``Sem.Tv.ArrayFacts.pairwise #[view]
      let elemModel := mkAppN (mkConst ``Sem.Tv.elem_model_of_slot)
        #[t[0]!,t[1]!,c.doc,t[3]!,t[8]!,t[9]!,i,bounds,pairwise,identity,childModel,slot,childAbs]
      let modelProof ← mkAppM ``AchatesProof.Array.aaload_ok #[t[9]!,i,bounds]
      let modelProof ← mkEqTrans modelProof (← mkAppM ``congrArg
        #[← mkAppOptM ``JResult.ok #[some (← inferType (← inferType elemModel).getAppArgs[1]!)],elemModel])
      let read ← mkEqTrans read (← mkAppM ``congrArg
        #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],← ClassFacts.refl (← mkAppM ``Sem.widen #[identity])])
      let term ← ReferenceEval.modelKey (← inferType modelProof).getAppArgs[1]!
      let (id,goal) ← goal.note `tv_element_model modelProof
      return (goal,{c with facts := {c.facts with equations := c.facts.equations.insert (key term) (mkFVar id)}},
        identity,read,term)
  let slot ← mkAppM ``Sem.Tv.array_slot_abs
    #[c.doc,← mkAppM ``Sem.St.heap #[state],t[8]!,t[9]!,i,bounds,
      ← mkAppM ``Sem.Tv.ArrayFacts.pairwise #[view]]
  let (goal,raw) ← unpack goal slot
  goal.withContext do
    let (_,parts) ← unpack goal raw[1]!
    let some typed := c.facts.heapTyped | throwError "array read has no typed heap"
    let stored ← mkAppM ``Sem.Tv.ArrayFacts.stored #[view]
    let read ← mkAppM ``Sem.Tv.read_elem_slot
      #[c.doc,state,a[0]!,a[1]!,t[6]!,t[7]!,t[8]!,i,raw[0]!,array,hi,typed,stored,parts[0]!]
    let accepted ← mkAppM ``Sem.Tv.array_slot_accepts
      #[c.doc,← mkAppM ``Sem.St.heap #[state],t[6]!,t[7]!,t[8]!,← mkAppM ``BitVec.toNat #[i],
        raw[0]!,typed,stored,parts[0]!]
    let modelElem := (← inferType parts[1]!).getAppArgs[2]!.appArg!
    let accepted ← mkAppM ``Sem.Tv.array_slot_retype
      #[c.doc,← mkAppM ``Sem.St.heap #[state],t[7]!,elem,raw[0]!,same,accepted]
    let (goal,c,value,widened,modelProof) : MVarId × Context × Expr × Expr × Expr ← if elem.isAppOf ``Sem.Ty.arr then do
      let inv ← mkAppM ``Sem.Tv.abs_array_facts
        #[c.doc,← mkAppM ``Sem.St.heap #[state],raw[0]!,modelElem,parts[1]!]
      let (goal,child) ← unpack goal inv
      let (goal,child) ← goal.withContext do unpack goal child[1]!
      let (goal,child) ← goal.withContext do unpack goal child[1]!
      let (goal,child) ← goal.withContext do unpack goal child[1]!
      goal.withContext do
        let childView := child[1]!
        let u := (← inferType childView).getAppArgs
        let facts ← if let some forest := c.facts.entryForest then do
            let statics ← StaticContext.element c.facts.statics forest view childView
              (← mkAppM ``BitVec.toNat #[i]) parts[0]!
            pure {c.facts with statics}
          else pure c.facts
        let c := {c with facts}
        let rawEq ← mkAppM ``Sem.Tv.ArrayFacts.raw #[childView]
        let rawValue := (← inferType rawEq).getAppArgs[2]!
        let parentRaw ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
        let canonical := (← inferType parentRaw).getAppArgs[2]!
        let safe ← if let some safe := c.facts.readSafe[key t[4]!]? then pure (some safe)
          else if let some safe := c.facts.readSafe[key canonical]? then
            pure (some (← mkAppM ``Sem.Tv.ReadSafe.raw_eq #[safe,← mkEqSymm parentRaw]))
          else pure none
        let facts ← if let some safe := safe then do
            let origin ← mkAppM ``Sem.Tv.ReadSafe.element
              #[safe,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,← mkAppM ``BitVec.toNat #[i],raw[0]!,view,parts[0]!]
            let facts ← insertReadSafe c.facts origin
            let origin ← mkAppM ``Sem.Tv.ReadSafe.raw_eq #[origin,rawEq]
            insertReadSafe facts origin
          else pure c.facts
        let facts ← if let some path ← ReferenceOrigin.atRaw c.facts.rootPaths t[4]! parentRaw then do
            let origin ← mkAppM ``Sem.Tv.RootPath.element
              #[path,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,← mkAppM ``BitVec.toNat #[i],raw[0]!,view,parts[0]!]
            let paths ← ReferenceOrigin.insert facts.rootPaths origin
            let origin ← mkAppM ``Sem.Tv.RootPath.raw_eq #[origin,rawEq]
            pure {facts with rootPaths := ← ReferenceOrigin.insert paths origin}
          else pure facts
        -- An element of a result-origin array has one (a row of a fresh array).
        let parentOrigin ← if let some origin := c.facts.resultOrigins[key (← reduce t[4]!)]? then pure (some origin)
          else if let some origin := c.facts.resultOrigins[key (← reduce canonical)]? then
            pure (some (← mkAppM ``Sem.Tv.ResultOrigin.raw_eq #[origin,← mkEqSymm parentRaw]))
          else pure none
        let facts ← if let some origin := parentOrigin then do
            let origin ← mkAppM ``Sem.Tv.ResultOrigin.element
              #[origin,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,← mkAppM ``BitVec.toNat #[i],raw[0]!,view,parts[0]!]
            let atIdentity ← mkAppM ``Sem.Tv.ResultOrigin.raw_eq #[origin,rawEq]
            let origins := facts.resultOrigins.insert (key (← reduce raw[0]!)) origin
            pure {facts with resultOrigins := origins.insert (key (← reduce rawValue)) atIdentity}
          else pure facts
        let slot ← mkEqTrans parts[0]! (← mkAppM ``congrArg
          #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],rawEq])
        let parent : ReferencePath.Parent := {raw := t[4]!,arrayIndex := some i,arraySlot := some slot}
        let facts := {facts with parents := (facts.parents.insert (key raw[0]!) parent).insert (key rawValue) parent}
        let shape ← mkAppM ``Sem.Tv.accepted_array_shape
          #[c.doc,← mkAppM ``Sem.St.heap #[state],elem.appArg!,u[7]!,raw[0]!,u[6]!,u[8]!,rawEq,
            ← mkAppM ``Sem.Tv.ArrayFacts.stored #[childView],accepted]
        let element ← mkAppM ``Sem.Tv.accepted_array_element
          #[c.doc,← mkAppM ``Sem.St.heap #[state],elem.appArg!,u[7]!,raw[0]!,u[6]!,u[8]!,rawEq,
            ← mkAppM ``Sem.Tv.ArrayFacts.stored #[childView],accepted]
        let (elementId,goal) ← goal.note `tv_child_element element
        let (id,goal) ← goal.note `tv_child_shape shape
        let c ← goal.withContext do
          let shapeTerm := (← inferType (mkFVar id)).getAppArgs[1]!
          pure {c with facts := {facts with
            arrays := (c.facts.arrays.insert (key raw[0]!) childView).insert (key rawValue) childView
            equations := ((c.facts.equations.insert (key shapeTerm) (mkFVar id)).insert
              (key u[7]!) (mkFVar elementId)).insert (key u[5]!)
                (← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[childView])}}
        goal.withContext do
          let widened ← mkAppM ``congrArg #[mkConst ``Sem.widen,rawEq]
          let modelProof ← mkAppM ``AchatesProof.Array.aaload_ok #[t[9]!,i,bounds]
          let change ← mkAppM ``congrArg #[← mkAppOptM ``JResult.ok #[some (← inferType modelElem)],
            ← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[childView]]
          return (goal,c,rawValue,widened,← mkEqTrans modelProof change)
    else throwError "unsupported array element descriptor"
    goal.withContext do
      let read ← mkEqTrans read (← mkAppM ``congrArg #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],widened])
      let term ← ReferenceEval.modelKey (← inferType modelProof).getAppArgs[1]!
      let (id,goal) ← goal.note `tv_element_model modelProof
      return (goal,{c with facts := {c.facts with equations := c.facts.equations.insert (key term) (mkFVar id)}},value,read,term)

private def direction (c : Context) :=
  mkConst (if c.backward then ``Sem.Tv.Direction.backward else ``Sem.Tv.Direction.forward)

private def rule (c : Context) (name : String) : Name :=
  Name.str `Sem.Tv.WithCalls.Reference (name ++ if c.backward then "_backward" else "_forward")

/-- Every node rule has the same two fixed result carriers. Supply those
arguments explicitly before attaching its evaluator or continuation proof. -/
private def app (c : Context) (name : String) (args : Array Expr) : MetaM Expr :=
  pure (mkAppN (mkConst (rule c name)) (#[c.output,c.result] ++ args))

private def target (c : Context) (sem model : Expr) : MetaM Expr :=
  pure (mkAppN (mkConst ``Sem.Tv.Reference.Simulates)
    #[mkApp (mkConst ``Sem.Out) c.output,c.result,direction c,c.rel,sem,model])

private def assignChecked (goal : MVarId) (proof : Expr) : MetaM Unit := do
  unless ← isDefEq (← inferType proof) (← goal.getType) do
    throwError "node rule does not match the current model"
  goal.assign proof

private def refine (goal : MVarId) (fn : Expr) : MetaM MVarId := do
  let type ← whnf (← inferType fn)
  unless type.isForall do throwError "missing node continuation"
  let next ← mkFreshExprMVar type.bindingDomain!
  assignChecked goal (mkApp fn next)
  return next.mvarId!

private def changeModel (goal : MVarId) (model next equality : Expr) : MetaM MVarId := do
  if model == next then return goal
  let old ← goal.getType
  let a := old.getAppArgs
  unless old.isAppOfArity ``Sem.Tv.Reference.Simulates 6 do throwError "expected a node simulation"
  let newTarget := mkAppN old.getAppFn (a.set! 5 next)
  let context := mkLambda `model .default (← inferType model)
    (mkAppN old.getAppFn (a.set! 5 (mkBVar 0)))
  goal.replaceTargetEq newTarget (← mkCongrArg context equality)

/-- An inner loop's exit tag, known where its loop exits, selects the
model's branch: a closed `Nat` tag test is decided by evaluation, and the
kernel checks the selected branch by `rfl`. -/
private partial def selectTag (goal : MVarId) (model : Expr) : MetaM (MVarId × Expr) := do
  let closedTag := fun (e : Expr) =>
    e.isAppOfArity ``ite 5 && (let cond := e.getAppArgs[1]!
      cond.isAppOfArity ``Eq 3 && cond.getAppArgs[0]!.isConstOf ``Nat && !cond.hasFVar && !cond.hasMVar)
  let e := model.consumeMData
  -- A loop's literal result enters its continuation's match only where that
  -- match ends in a closed tag test.
  if e.isAppOfArity ``Bind.bind 6 then
    -- A closed tag test bound by the continuation (an outline's exit that
    -- selects a join) is decided in place.
    let bound := e.getAppArgs[4]!.consumeMData
    if closedTag bound then
      let decision ← withTransparency .all <| whnf bound.getAppArgs[2]!
      let branch ← if decision.isAppOf ``Decidable.isTrue then pure (some bound.getAppArgs[3]!)
        else if decision.isAppOf ``Decidable.isFalse then pure (some bound.getAppArgs[4]!)
        else pure none
      if let some branch := branch then
        let next := mkAppN e.getAppFn (e.getAppArgs.set! 4 branch)
        let goal ← changeModel goal model next (mkExpectedPropHint (← ClassFacts.refl model) (← mkEq model next))
        return ← goal.withContext (selectTag goal next)
    let op ← whnfR e.getAppArgs[4]!
    unless op.isAppOfArity ``JResult.ok 2 do return (goal,model)
    let applied := (mkApp e.getAppArgs[5]! op.appArg!).headBeta
    let .reduced matched ← reduceMatcher? applied | return (goal,model)
    let matched := matched.headBeta
    unless closedTag matched.consumeMData do return (goal,model)
    let goal ← changeModel goal model matched (mkExpectedPropHint (← ClassFacts.refl model) (← mkEq model matched))
    return ← goal.withContext (selectTag goal matched)
  unless closedTag e do return (goal,model)
  let decision ← withTransparency .all <| whnf e.getAppArgs[2]!
  let next ← if decision.isAppOf ``Decidable.isTrue then pure e.getAppArgs[3]!
    else if decision.isAppOf ``Decidable.isFalse then pure e.getAppArgs[4]!
    else return (goal,model)
  let goal ← changeModel goal model next (mkExpectedPropHint (← ClassFacts.refl model) (← mkEq model next))
  goal.withContext (selectTag goal next)

/-- The fixed entry reader, selected by carrier and actual identity only. -/
private def entryNodeView (facts : Facts) (raw carrier : Expr) : MetaM (Option Expr) := do
  let some row := facts.entryRows[(carrier,key (← reduce raw))]? | return none
  let a := (← inferType row).getAppArgs[1]!.getAppArgs
  let some reader ← NodeReader.inspect? a[0]! a[1]! | return none
  return some (← NodeReader.tagged reader row)

/-- At most the current transition and the heap state's entry extension.
Both ends must match; a tag transports no payload information. -/
private def nodeViewAtHeap (facts : Facts) (heap view : Expr) : MetaM (Option Expr) := do
  let before := (← inferType view).getAppArgs[0]!
  if ← isDefEq before heap then return some view
  let mut domains := facts.heapDomain.toArray
  if let some state := facts.heapState then domains := domains.push (← mkAppM ``Sem.Tv.HeapState.domain #[state])
  for domain in domains do
    let a := (← inferType domain).getAppArgs
    if ← isDefEq a[0]! before then
      if ← isDefEq a[1]! heap then return some (← mkAppM ``Sem.Tv.Tagged.domain #[view,domain])
  return none

/-- A current raw spelling may be the canonical witness of an earlier
post-call row. Use its indexed proof; model equality supplies no identity. -/
private def indexedRawEq? (facts : Facts) (before after : Expr) : MetaM (Option Expr) := do
  let expected ← mkEq before after
  if ← isDefEq before after then return some (mkExpectedPropHint (← ClassFacts.refl before) expected)
  let some proof := facts.equations[key before]? | return none
  unless ← isDefEq (← inferType proof) expected do return none
  return some (mkExpectedPropHint proof expected)

/-- A snapshot's nullness follows from its finite tag mask. Its old
payload is never read as a value at the current heap. -/
private def nonnullModelEq (facts : Facts) (v raw identity model : Expr) : MetaM Expr := do
  -- A nullable post-call array retains its original raw-reference and
  -- nullness equations even while its address and model contents are opaque.
  let observed ← mkAppM ``Java.isnull #[model]
  for (term,proof) in facts.equations.toArray do
    if term.isAppOfArity ``Java.isnull 2 then
      if ← isDefEq term observed then
        let observedRaw := (← inferType proof).getAppArgs[2]!
        unless observedRaw.isAppOfArity ``BEq.beq 4 && observedRaw.getAppArgs[0]!.isConstOf ``Sem.Val do continue
        let prior := observedRaw.getAppArgs[2]!
        let earlier ← if ← isDefEq prior v then pure (some identity) else indexedRawEq? facts prior raw
        let some earlier := earlier | continue
        let canonical ← mkAppM ``Sem.Tv.raw_reference_isnull #[prior,raw.appArg!,earlier]
        let middle := (← inferType proof).getAppArgs[2]!
        unless ← isDefEq middle (← inferType canonical).getAppArgs[1]! do continue
        let same ← mkEqTrans proof canonical
        return ← mkAppM ``Sem.Tv.checkNonnull_of_isnull #[raw.appArg!,model,← mkEqSymm same]
  let rawEq ← mkAppM ``Java.checkNonnull_def #[raw.appArg!]
  let modelEq ← mkAppM ``Java.checkNonnull_def #[model]
  -- Checked composition: a model reference that is not literally `some`
  -- is read through its indexed equation.
  try mkAppM ``Eq.trans #[rawEq,← mkAppM ``Eq.symm #[modelEq]] catch _ => do
    let operand := model
    if let some view := facts.tags[key v]? <|> facts.tags[key raw]? then
      let view ← if ← isDefEq (← inferType view).getAppArgs[1]! raw then pure view
        else mkAppM ``Sem.Tv.Tagged.raw_eq #[view,identity]
      if let some same ← NodeReader.nonnull? view raw operand then return same
      if (← inferType view).getAppArgs[2]!.consumeMData.headBeta.isAppOfArity ``Option.map 4 then
        let current := view
        let currentRestriction := facts.nodeRestrictions[← NodeReader.modelKey current]?
        let mut views := #[view]
        let carrier ← NodeReader.sourceCarrier view
        let entry ← match ← entryNodeView facts v carrier with
          | some entry => pure (some entry)
          | none => entryNodeView facts raw carrier
        if let some entry := entry then
          if ← isDefEq (← inferType entry).getAppArgs[1]! raw then views := views.push entry
          else if ← isDefEq (← inferType entry).getAppArgs[1]! v then
            views := views.push (← mkAppM ``Sem.Tv.Tagged.raw_eq #[entry,identity])
        for view in views do
          let source ← NodeReader.modelKey view
          -- The consumed projection may already be a concrete payload. Its
          -- raw alias still has the source node's tag; use that source's
          -- actual reader equation to relate the two null checks.
          if let some known := facts.equations[key source]? then
            let t ← inferType known
            if t.isAppOfArity ``Eq 3 then
              let value ← reduce t.getAppArgs[2]!
              if value.isAppOf ``Option.some || value.isAppOf ``Option.none then
                if let some original ← NodeReader.nonnull? view raw source then
                  let check ← withLocalDeclD `sourceNode (← inferType source) fun x => do
                    mkLambdaFVars #[x] (← mkAppM ``Java.checkNonnull #[x])
                  let changed ← mkCongrArg check known
                  let decoded ← mkAppM ``Java.checkNonnull_def #[value]
                  -- mkEqTrans constructs a term without checking its middle.
                  -- A concrete source node does not establish that this
                  -- different projection is nonnull; retain the exact guard.
                  let left := (← inferType decoded).getAppArgs[2]!
                  let right := (← inferType modelEq).getAppArgs[2]!
                  if ← isDefEq left right then
                    let same ← mkEqTrans decoded (← mkEqSymm modelEq)
                    return ← mkEqTrans original (← mkEqTrans changed same)
          -- Inventory pruning keeps the live current model's mask. A
          -- snapshot's null check can use that mask after its tag has
          -- been transported to this heap; no payload equation moves.
          let restriction : Option NodeReader.Restriction ← match facts.nodeRestrictions[source]? with
            | some restriction => pure (some restriction)
            | none => do
              let some restriction := currentRestriction | pure none
              let some atHeap ← nodeViewAtHeap facts (← inferType current).getAppArgs[0]! view |
                pure none
              pure (some (← NodeReader.restrictionAt current atHeap restriction))
          let some restriction := restriction | continue
          let some projection ← NodeReader.projectionNonnull? view operand restriction | continue
          let some root ← NodeReader.nonnull? view raw source | continue
          return ← mkEqTrans root projection
    let reduced ← whnfR operand
    let some known := facts.equations[key operand]? <|> facts.equations[key reduced]? |
      throwError "model checks a reference with no indexed value"
    let value := (← inferType known).getAppArgs[2]!
    let known := mkExpectedPropHint known (← mkEq operand value)
    let checkFn ← withLocalDeclD `checked (← inferType operand) fun x => do
      mkLambdaFVars #[x] (← mkAppM ``Java.checkNonnull #[x])
    let rewritten ← mkCongrArg checkFn known
    let valueEq ← mkAppM ``Java.checkNonnull_def #[value]
    let middle ← mkAppM ``Eq.trans #[rawEq,← mkAppM ``Eq.symm #[valueEq]]
    mkAppM ``Eq.trans #[middle,← mkAppM ``Eq.symm #[rewritten]]

/-- Index this branch's finite restriction at the tested source model.
There is no scan of prior branches or the remaining method. -/
private def restrictNodeBranch (c : Context) (state cond value branch : Expr) : MetaM (Context × Option Expr) := do
  let cond ← reduce cond
  unless cond.isAppOfArity ``Sem.Ir.Cond.cmp 3 do return (c,none)
  let a := cond.getAppArgs
  let left ← reduce a[1]!
  let right ← reduce a[2]!
  let test := if left.isAppOf ``Sem.Ir.Expr.test then left else right
  unless test.isAppOfArity ``Sem.Ir.Expr.test 2 do return (c,none)
  let (raw,_) ← expression c state test.getAppArgs[1]!
  let some view := c.facts.tags[key raw]? | return (c,none)
  unless (← inferType view).getAppArgs[2]!.consumeMData.headBeta.isAppOfArity ``Option.map 4 do return (c,none)
  let index ← NodeReader.modelKey view
  let some restriction ← NodeReader.restrict? view value branch c.facts.nodeRestrictions[index]? | return (c,none)
  let mut restrictions := c.facts.nodeRestrictions.insert index restriction
  if let some entry ← entryNodeView c.facts raw (← NodeReader.sourceCarrier view) then
    if let some entry ← nodeViewAtHeap c.facts (← inferType view).getAppArgs[0]! entry then
      let entryIndex ← NodeReader.modelKey entry
      unless entryIndex == index do
        restrictions := restrictions.insert entryIndex (← NodeReader.restrictionAt view entry restriction)
  let c := {c with facts := {c.facts with nodeRestrictions := restrictions}}
  if let some impossible ← NodeReader.impossible? view restriction then return (c,some impossible)
  if (← reduce (← inferType restriction.proof).getAppArgs[1]!).isConstOf ``Bool.false then
    return (c,some (← mkNoConfusion (mkConst ``False) restriction.proof))
  return (c,none)

/-- The model can test an input snapshot after a write-back. Re-evaluate
only this condition through its original reader's tag at the current heap. -/
private def entryNodeCondition (c : Context) (state cond : Expr) : MetaM (Option (Expr × Expr)) := do
  let cond ← reduce cond
  unless cond.isAppOfArity ``Sem.Ir.Cond.cmp 3 do return none
  let a := cond.getAppArgs
  let left ← reduce a[1]!
  let right ← reduce a[2]!
  let test := if left.isAppOf ``Sem.Ir.Expr.test then left else right
  unless test.isAppOfArity ``Sem.Ir.Expr.test 2 do return none
  let (raw,_) ← expression c state test.getAppArgs[1]!
  let some view := c.facts.tags[key raw]? | return none
  unless (← inferType view).getAppArgs[2]!.consumeMData.headBeta.isAppOfArity ``Option.map 4 do return none
  let some entry ← entryNodeView c.facts raw (← NodeReader.sourceCarrier view) | return none
  let some entry ← nodeViewAtHeap c.facts (← mkAppM ``Sem.St.heap #[state]) entry | return none
  let facts := {(evalFacts c) with tags := c.facts.tags.insert (key raw) entry}
  return some (← ReferenceEval.condition c.doc state cond c.locals facts)

/-- A nullable node's raw reference and its projected model have the same
checked nullness. Align only this Boolean observation, leaving both arms fixed. -/
private def nullConditionEq? (c : Context) (state cond guard value : Expr) : MetaM (Option Expr) := do
  let cond ← reduce cond
  unless cond.isAppOfArity ``Sem.Ir.Cond.nullcmp 2 && guard.isAppOfArity ``Eq 3 &&
      guard.getAppArgs[0]!.isConstOf ``Bool && guard.getAppArgs[2]!.isConstOf ``Bool.true do
    return none
  let expected := guard.getAppArgs[1]!
  let .lit (.strVal op) ← reduce cond.getAppArgs[0]! | return none
  let lemma ← if op == "isnull" && expected.isAppOfArity ``Java.isnull 2 then
      pure ``Sem.Tv.isnull_eq_of_nonnull_check
    else if op == "notnull" && expected.isAppOfArity ``Java.notnull 2 then
      pure ``Sem.Tv.notnull_eq_of_nonnull_check
    else return none
  let (v,_) ← expression c state cond.getAppArgs[1]!
  let (raw,identity) ← ReferenceEval.rawReference (evalFacts c) v
  let some checked ← observing? (nonnullModelEq c.facts v raw identity expected.appArg!) | return none
  let same ← mkAppM lemma #[raw.appArg!,expected.appArg!,checked]
  let unfolded ← mkAppM (if op == "isnull" then ``Java.isnull_def else ``Java.notnull_def) #[raw.appArg!]
  let same ← mkEqTrans (← mkEqSymm unfolded) same
  unless ← isDefEq (← inferType same) (← mkEq value expected) do
    throwError "null condition differs from its raw observation"
  return some same

private def alignNodeCondition (c : Context) (state cond guard value proof : Expr) : MetaM (Expr × Expr) := do
  let (value,proof) ← NodeReader.alignCondition value proof guard
  if guard.isAppOfArity ``Eq 3 && guard.getAppArgs[0]!.isConstOf ``Bool then
    if !(← isDefEq value guard.getAppArgs[1]!) then
      if let some (entry,entryProof) ← entryNodeCondition c state cond then
        let (entry,entryProof) ← NodeReader.alignCondition entry entryProof guard
        if ← isDefEq entry guard.getAppArgs[1]! then return (entry,entryProof)
  return (value,proof)

/-- A call's written row names its current model reference only after the
call returns. Rewrite just this check's array operand by its indexed
equality; the continuation is not traversed. -/
private def checkOperand (goal : MVarId) (facts : Facts) (model : Expr) : MetaM (MVarId × Expr) := do
  let head ← ReferenceEval.modelHead model
  unless head.isAppOfArity ``Bind.bind 6 do return (goal,model)
  let a := head.getAppArgs
  let op := a[4]!
  unless op.isAppOfArity ``Java.checkIndex 3 || op.isAppOfArity ``Java.checkNonnull 2 do return (goal,model)
  let o := op.getAppArgs
  let some known := facts.equations[key o[1]!]? | return (goal,model)
  let value := (← inferType known).getAppArgs[2]!
  unless (← whnfR value).isAppOf ``Option.some do return (goal,model)
  let operand ← withLocalDeclD `checkOperand (← inferType o[1]!) fun x =>
    mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 4 (mkAppN op.getAppFn (o.set! 1 x))))
  let next := mkAppN head.getAppFn (a.set! 4 (mkAppN op.getAppFn (o.set! 1 value)))
  return (← changeModel goal head next (← mkCongrArg operand known),next)

/-- Every spelling that named the written object names its new view, restated
at that spelling's own identity equation. -/
private def restateObjects (old : Std.HashMap Expr Expr) (target newObj : Expr)
    (into : Std.HashMap Expr Expr) : MetaM (Std.HashMap Expr Expr) := do
  let mut result := into
  let n := (← inferType newObj).getAppArgs
  let stored ← mkAppM ``Sem.Tv.ObjectFacts.stored #[newObj]
  for (rawKey,v) in old.toArray do
    if result.contains rawKey then continue
    let a := (← inferType v).getAppArgs
    unless ← isDefEq a[3]! target do continue
    let restated ← mkAppOptM ``Sem.Tv.ObjectFacts.mk
      #[n[0]!,a[1]!,n[2]!,n[3]!,n[4]!,← mkAppM ``Sem.Tv.ObjectFacts.raw #[v],stored]
    result := result.insert rawKey restated
  return result

/-- The saved field edges and decoded field slots that separate sibling
children at a store. -/
private def siblingsOf (facts : Facts) : Option ReferenceFrame.Siblings := do
  let typed ← facts.heapTyped
  let mut parents : Std.HashMap Expr ReferenceFrame.SiblingParent := {}
  let mut elems : Std.HashMap Expr ReferenceFrame.ElemParent := {}
  for (child,parent) in facts.parents.toArray do
    if let (some key,some slot) := (parent.fieldKey,parent.fieldSlot) then
      parents := parents.insert child {raw := parent.raw,key,slot}
    if let (some index,some slot) := (parent.arrayIndex,parent.arraySlot) then
      elems := elems.insert child {raw := parent.raw,index,slot}
  return {parents,fields := facts.fields,elems,typed}

/-- `reads doc id = []` for the walk's method, evaluated once per theorem. -/
private def noReads (c : Context) (id : Expr) : MetaM Expr := do
  let memoKey := ("noreads",toString (← reduce id),"")
  if let some memo := c.facts.referenceCalls.memo then
    if let some proof := (← memo.get)[memoKey]? then return proof
  let proof ← match ← ReadsNil.proof? c.doc id with
    | some proof => pure proof
    | none => do
      unless (← ReadIndex.equation c.doc id).1.isAppOf ``List.nil do throwError "call needs its caller read-slot frame"
      pure (← ReadIndex.equation c.doc id).2
  if let some memo := c.facts.referenceCalls.memo then
    unless proof.hasFVar do memo.modify (·.insert memoKey proof)
  return proof

/-- Retain a proved node fact as a local definition. An asserted hypothesis
is applied to its proof when the goal is closed; the resulting beta reduction
can copy that proof into every later use. A let keeps the checked value shared. -/
private def defineProof (goal : MVarId) (name : Name) (proof : Expr) :
    MetaM (FVarId × MVarId) := goal.withContext do
  (← goal.define name (← inferType proof) proof).intro name

private def shareUpdate (goal : MVarId) (update : ReferenceStore.Update) :
    MetaM (MVarId × ReferenceStore.Update) := do
  let post ← reduce update.post
  let post ← if post.isAppOfArity ``Sem.St.mk 3 then do
      let a := post.getAppArgs
      pure (mkAppN post.getAppFn #[← reduce a[0]!,a[1]!,← reduce a[2]!])
    else pure update.post
  let (stateId,goal) ← (← goal.define `tv_store_state (mkConst ``Sem.St) post).intro `tv_store_state
  goal.withContext do
    let state := mkFVar stateId
    let heap ← mkAppM ``Sem.St.heap #[state]
    let atHeap := fun (proof : Expr) (index : Nat) => do
      let type ← inferType proof
      pure (mkExpectedPropHint proof (mkAppN type.getAppFn (type.getAppArgs.set! index heap)))
    let typed ← atHeap update.heapTyped.get! 1
    let (typedId,goal) ← defineProof goal `tv_current_heap_typed typed
    let tags ← atHeap update.tags 1
    let (tagsId,goal) ← defineProof goal `tv_current_tags tags
    let arrayView ← update.arrayView.mapM (fun view => atHeap view 3)
    let objectView ← update.objectView.mapM (fun view => atHeap view 0)
    let fieldView ← update.fieldView.mapM (fun view => atHeap view 1)
    return (goal,{update with
      post := state
      heapTyped := some (mkFVar typedId)
      tags := mkFVar tagsId
      arrayView := arrayView
      objectView := objectView
      fieldView := fieldView})

private def shareProof (goal : MVarId) (name : Name) (proof : Option Expr) :
    MetaM (MVarId × Option Expr) := goal.withContext do
  let some proof := proof | return (goal,none)
  let (id,goal) ← defineProof goal name proof
  return (goal,some (mkFVar id))

private def shareContinuation (goal : MVarId) (facts : Facts)
    (locals : Option ReferenceEval.Locals) (state : Expr) : MetaM (MVarId × Facts × Option ReferenceEval.Locals) := do
  let (heap,statics) ← goal.withContext do
    let heap ← withTransparency .reducible <| whnf (← mkAppM ``Sem.St.heap #[state])
    let statics ← withTransparency .reducible <| whnf (← mkAppM ``Sem.St.statics #[state])
    return (heap,statics)
  let forest ← goal.withContext do
    facts.entryForest.mapM fun proof => do
      let type ← inferType proof
      let a := type.getAppArgs
      -- Name the actual current heap, rather than keeping a replacement
      -- history in the invariant's type. The expected type is checked.
      let current := (a.set! 4 heap).set! 5 statics
      pure (mkExpectedPropHint proof (mkAppN type.getAppFn current))
  let heapState ← goal.withContext do
    facts.heapState.mapM fun proof => do
      let type ← inferType proof
      let current := (type.getAppArgs.set! 4 heap).set! 5
        statics
      pure (mkExpectedPropHint proof (mkAppN type.getAppFn current))
  let (goal,heapState) ← shareProof goal `tv_current_heap_state heapState
  let (goal,forest) ← shareProof goal `tv_current_forest forest
  let (goal,slots) ← shareProof goal `tv_current_slots facts.slotBack
  let mut currentGoal := goal
  let mut origins : Std.HashMap Expr Expr := {}
  for (raw,proof) in facts.resultOrigins.toArray do
    let (next,id) ← currentGoal.withContext do
      let type ← inferType proof
      let current := type.getAppArgs.set! 3 heap
      let (id,next) ← defineProof currentGoal `tv_current_result_origin
        (mkExpectedPropHint proof (mkAppN type.getAppFn current))
      return (next,id)
    currentGoal := next
    origins := origins.insert raw (mkFVar id)
  let mut readSafe := {}
  let mut shared : Std.HashMap Expr Expr := {}
  for (raw,proof) in facts.readSafe.toArray do
    let (next,current) ← currentGoal.withContext do
      if let some current := shared[proof]? then return (currentGoal,current)
      let type ← inferType proof
      let current := type.getAppArgs.set! 3 heap
      let (id,next) ← defineProof currentGoal `tv_current_read_origin
        (mkExpectedPropHint proof (mkAppN type.getAppFn current))
      return (next,mkFVar id)
    currentGoal := next
    shared := shared.insert proof current
    readSafe := readSafe.insert raw current
  let mut rootPaths := {}
  let mut sharedPaths : Std.HashMap Expr Expr := {}
  for (raw,proof) in facts.rootPaths.toArray do
    let (next,current) ← currentGoal.withContext do
      if let some current := sharedPaths[proof]? then return (currentGoal,current)
      let type ← inferType proof
      let current := type.getAppArgs.set! 1 heap
      let (id,next) ← defineProof currentGoal `tv_current_root_path
        (mkExpectedPropHint proof (mkAppN type.getAppFn current))
      return (next,mkFVar id)
    currentGoal := next
    sharedPaths := sharedPaths.insert proof current
    rootPaths := rootPaths.insert raw current
  let goal := currentGoal
  let (goal,locals) ← match locals with
    | none => pure (goal,none)
    | some env => goal.withContext do
      let (id,goal) ← defineProof goal `tv_store_locals env.sim
      pure (goal,some {env with sim := mkFVar id})
  return (goal,{facts with heapState,entryForest := forest,slotBack := slots,resultOrigins := origins,readSafe,rootPaths},locals)

private def storeReadSafe (facts : Facts) (locals : Option ReferenceEval.Locals)
    (update : ReferenceStore.Update) : MetaM (Std.HashMap Expr Expr) := do
  let mut result := {}
  let mut shared : Std.HashMap Expr Expr := {}
  for (raw,safe) in (liveReadSafe facts locals).toArray do
    let proof ← if let some proof := shared[safe]? then pure proof else do
      let a := (← inferType safe).getAppArgs
      pure (mkAppN (mkConst ``Sem.Tv.ReadSafe.sameGraph)
        #[a[0]!,a[1]!,a[2]!,a[3]!,← mkAppM ``Sem.St.heap #[update.post],a[4]!,safe,update.edges.get!])
    result := result.insert raw proof
    shared := shared.insert safe proof
  return result

private def storeScope (facts : Facts) (doc forest raw target identity : Expr) : MetaM Expr := do
  if let some safe := facts.readSafe[key raw]? <|> facts.readSafe[key (← reduce raw)]? then
    return ← mkAppM ``Sem.Tv.ReadSafe.store_scope #[safe,target,identity]
  let canonical := (← inferType identity).getAppArgs[2]!
  if let some safe := facts.readSafe[key canonical]? then
    let safe ← mkAppM ``Sem.Tv.ReadSafe.raw_eq #[safe,← mkEqSymm identity]
    return ← mkAppM ``Sem.Tv.ReadSafe.store_scope #[safe,target,identity]
  let f := (← inferType forest).getAppArgs
  let some member := facts.entryMembers[key raw]? <|> facts.entryMembers[key (← reduce raw)]? |
    throwError "store needs its original-root, read-path or fresh-allocation provenance"
  return ← mkAppM ``Sem.Tv.store_read_scope #[doc,f[1]!,f[2]!,raw,target,member,identity]

/-- Kept cells past a heap extension (an allocation). -/
private def cellsExtended (c : Context) (extension : Expr) : MetaM (Option Expr) := do
  let some kept := c.facts.cells | return none
  observing? do mkAppM ``Sem.Tv.CellsKept.trans #[kept,← mkAppM ``Sem.Tv.cellsKept_of_extension #[extension]]

/-- Kept cells past a store whose value is a scalar (`storePlace_cellsKept`),
from the store's own equation; none past any other store. -/
private def cellsStored (c : Context) (equation : Expr) : MetaM (Option Expr) := do
  let some kept := c.facts.cells | return none
  let e := (← inferType equation).getAppArgs
  let call := e[1]!
  unless call.isAppOfArity ``Sem.storePlace 4 do return none
  let a := call.getAppArgs
  let scalar ← mkAppM ``Sem.Tv.scalarValue #[a[3]!]
  unless (← reduce scalar).isConstOf ``Bool.true do return none
  let after ← whnfR e[2]!
  unless after.isAppOfArity ``Option.some 2 do return none
  let sure := mkExpectedPropHint (← ClassFacts.refl (mkConst ``Bool.true)) (← mkEq scalar (mkConst ``Bool.true))
  observing? do
    let step := mkAppN (mkConst ``Sem.Tv.storePlace_cellsKept) #[a[0]!,a[1]!,after.appArg!,a[2]!,a[3]!,equation,sure]
    mkAppM ``Sem.Tv.CellsKept.trans #[kept,step]

/-- Resolve an independently decoded receiver through its actual entry
position. This consults the fixed entry list and its indexed equality once;
no equality of Lean object values or scan of earlier nodes is involved. -/
private def receiverIdentity (facts : Facts) (forest raw target identity : Expr) : MetaM (Option Expr) := do
  let (some sound,some args) := (facts.receiverSound,facts.entryArgs) | return none
  let f := (← inferType forest).getAppArgs
  let receiver ← reduce f[3]!
  unless receiver.isAppOfArity ``Option.some 2 do return none
  let original := (← inferType args).getAppArgs[2]!
  let selected ← mkAppM ``getElem? #[original,mkNatLit 0]
  let value ← reduce selected
  unless value.isAppOfArity ``Option.some 2 do return none
  unless ← isDefEq value.appArg! raw do return none
  let arg ← mkAppM ``Sem.Tv.entry_argument_at
    #[f[2]!,original,mkNatLit 0,raw,args,← ClassFacts.refl selected]
  let received ← mkAppM ``And.right #[mkApp2 sound receiver.appArg! (← ClassFacts.refl f[3]!)]
  return some (← mkAppM ``Sem.Tv.receiver_at_identity
    #[f[2]!,receiver.appArg!,target,raw,received,arg,identity])

private def storeOrigins (facts : Facts) (update : ReferenceStore.Update) : MetaM (Std.HashMap Expr Expr) := do
  let mut origins : Std.HashMap Expr Expr := {}
  for (raw,origin) in facts.resultOrigins.toArray do
    let stored := (← inferType update.stored).getAppArgs[2]!
    let proof ← mkAppM ``Sem.Tv.ResultOrigin.scalar_set
      #[origin,update.target,stored.appArg!,update.replacement,update.stored,update.tags,update.edges.get!]
    origins := origins.insert raw proof
  return origins

private def storedHeapState (facts : Facts) (update : ReferenceStore.Update) (forest : Option Expr) :
    MetaM (Option Expr) := do
  let (some state,some forest,some typed) := (facts.heapState,forest,update.heapTyped) | return none
  let domain ← mkAppM ``Sem.Tv.domainExtends_of_tags #[update.tags]
  return some (← mkAppM ``Sem.Tv.HeapState.transport #[state,typed,domain,forest])

/-- Keep successful live rows at an allocation's actual post heap. The
location and extension supply a complete reach frame; stale rows from another
heap are never transported. Tags are rebuilt from those same successful rows. -/
private def rowsExtended (facts : Facts) (extension : Expr)
    (locations : Std.HashMap Expr Expr) : MetaM (Std.HashMap (Expr × Expr) Expr × Std.HashMap Expr Expr) := do
  let heaps := (← inferType extension).getAppArgs
  let mut rows := facts.rows
  let mut tags := facts.tags
  let mut laws : Std.HashMap Expr Expr := {}
  for (index,row) in facts.rows.toArray do
    let a := (← inferType row).getAppArgs[1]!.getAppArgs
    unless ← isDefEq a[3]! heaps[0]! do continue
    let some located := locations[key a[5]!]? <|> locations[key (← reduce a[5]!)]? | continue
    let frame ← mkAppM ``Sem.Tv.HeapExtension.located_frame #[extension,a[5]!,located]
    let law ← if let some law := laws[a[1]!]? then pure law else FrameReader.build a[0]! a[1]!
    laws := laws.insert a[1]! law
    let same ← mkAppM ``Sem.Tv.abstract_of_frame
      #[law,a[2]!,heaps[0]!,heaps[1]!,a[5]!,a[4]!,a[6]!,frame]
    let next ← mkEqTrans same row
    rows := rows.insert index next
    if let some reader ← NodeReader.inspect? a[0]! a[1]! then
      tags := tags.insert (key a[5]!) (← NodeReader.tagged reader next)
  return (rows,tags)

private def allocationFacts (goal : MVarId) (c : Context) (update : ReferenceAllocation.Update) :
    MetaM (MVarId × Facts) := do
  let some oldState := c.facts.heapState | throwError "allocation has no current heap-state certificate"
  let some typed := c.facts.heapTyped | throwError "allocation has no typed heap"
  let (goal,views) ← ReferenceAllocation.retain goal c.doc update c.facts.viewSeeds c.locals (evalFacts c) typed
  goal.withContext do
    let current := (← inferType update.heapState).getAppArgs
    let roots ← reduce current[6]!
    let freshRoot := roots.getAppArgs[1]!
    let mut paths := {}
    let mut locations : Std.HashMap Expr Expr := {}
    let mut seen : Std.HashMap Expr (Expr × Expr) := {}
    for (raw,path) in (ReferenceOrigin.live c.facts.rootPaths c.facts.viewSeeds c.locals).toArray do
      let (next,location) ← if let some pair := seen[path]? then pure pair else do
        let a := (← inferType path).getAppArgs
        let located ← mkAppM ``Sem.Tv.HeapState.path_located
          #[oldState,a[3]!,a[4]!,← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]
        let next ← mkAppM ``Sem.Tv.RootPath.extension_cons #[path,update.extension,located,freshRoot]
        pure (next,← mkAppM ``Sem.Tv.RootPath.located #[path,located])
      seen := seen.insert path (next,location)
      paths := paths.insert raw next
      locations := locations.insert raw location
    -- Proven locations also cover supplied view facts without a root-path hint.
    -- A view is indexed by its own raw value and by its canonical identity;
    -- each key gets the location stated at that key.
    for (raw,view) in c.facts.arrays.toArray do
      if views.arrays.contains raw then
        let own := (← inferType view).getAppArgs[4]!
        let located ← if raw == key own then mkAppM ``Sem.Tv.ArrayFacts.located #[view,typed]
          else mkAppM ``Sem.Tv.ArrayFacts.located_ref #[view,typed]
        if ← isDefEq (← inferType located).getAppArgs[1]! raw then
          locations := locations.insert raw located
    for (raw,view) in c.facts.objects.toArray do
      if views.objects.contains raw then
        let own := (← inferType view).getAppArgs[1]!
        let located ← if raw == key own then mkAppM ``Sem.Tv.ObjectFacts.located #[view,c.doc,typed]
          else mkAppM ``Sem.Tv.ObjectFacts.located_ref #[view,c.doc,typed]
        if ← isDefEq (← inferType located).getAppArgs[1]! raw then
          locations := locations.insert raw located
    let frame (raw : Expr) : MetaM Expr := do
      let some located := locations[key raw]? <|> locations[key (← reduce raw)]? |
        throwError "allocation frame has no actual stored location"
      mkAppM ``Sem.Tv.HeapExtension.located_frame #[update.extension,raw,located]
    let mut readSafe := {}
    for (raw,safe) in (liveReadSafe c.facts c.locals).toArray do
      readSafe := readSafe.insert raw (← mkAppM ``Sem.Tv.ReadSafe.frame #[safe,← frame raw])
    let mut origins := {}
    for (raw,origin) in c.facts.resultOrigins.toArray do
      -- Old origins are needed only while the reference remains live.
      if locations.contains raw then
        origins := origins.insert raw (← mkAppM ``Sem.Tv.ResultOrigin.frame #[origin,← frame raw])
    let viewType ← inferType update.view
    let isObject := viewType.isAppOfArity ``Sem.Tv.ObjectFacts 5
    let allocationArgs := (← inferType update.allocation).getAppArgs[1]!.getAppArgs
    let fresh := viewType.getAppArgs[if isObject then 3 else 6]!
    let safe ← if let some leaf := update.leaf then
        mkAppM ``Sem.Tv.HeapState.leaf_readSafe #[oldState,allocationArgs[1]!,fresh,update.allocation,leaf]
      else if isObject then
        mkAppM ``Sem.Tv.HeapState.object_readSafe #[oldState,allocationArgs[1]!,fresh,update.allocation]
      else mkAppM ``Sem.Tv.HeapState.array_readSafe #[oldState,allocationArgs[0]!,allocationArgs[1]!,fresh,update.allocation]
    readSafe := readSafe.insert (key update.raw) safe
    if let some args := c.facts.originalArgsLocated then
      let origin ← if let some leaf := update.leaf then
          mkAppOptM ``Sem.Tv.HeapState.leaf_resultOrigin
            #[some c.doc,some c.method,none,none,none,none,none,none,
              some oldState,some allocationArgs[1]!,some fresh,some update.allocation,some leaf,some args]
        else if isObject then
          mkAppOptM ``Sem.Tv.HeapState.object_resultOrigin
            #[some c.doc,some c.method,none,none,none,none,none,none,
              some oldState,some allocationArgs[1]!,some fresh,some update.allocation,some args]
        else
          mkAppOptM ``Sem.Tv.HeapState.array_resultOrigin
            #[some c.doc,some c.method,none,none,none,none,none,none,
              some oldState,some allocationArgs[0]!,some allocationArgs[1]!,some fresh,some update.allocation,some args]
      origins := origins.insert (key update.raw) origin
    let selected ← mkAppM ``getElem? #[current[6]!,mkNatLit 0]
    let path ← mkAppM ``Sem.Tv.rootPath_root #[c.doc,current[4]!,current[6]!,mkNatLit 0,freshRoot,← ClassFacts.refl selected]
    paths ← ReferenceOrigin.insert paths path
    let slots ← c.facts.slotBack.mapM fun back =>
      mkAppM ``Sem.Tv.HeapState.extension_slots #[oldState,update.extension,back]
    let arrays := if isObject then views.arrays else views.arrays.insert (key update.raw) update.view
    let objects := if isObject then views.objects.insert (key update.raw) update.view else views.objects
    let equations ← if isObject then pure c.facts.equations else do
      let arrayType ← if update.leaf.isSome then mkAppM ``Sem.Ty.arr #[viewType.getAppArgs[7]!] else pure allocationArgs[0]!
      let shape ← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ty.arrayShape #[arrayType]]
      pure (c.facts.equations.insert (key shape) (← ClassFacts.refl shape))
    let mut receiverOrigins := {}
    for raw in c.facts.viewSeeds ++ (c.locals.map (·.bindings.map (key ∘ Prod.snd))).getD #[] do
      if let some origin := c.facts.receiverOrigins[raw]? then
        receiverOrigins := receiverOrigins.insert raw origin
    if isObject then
      let origin ← mkAppM ``Sem.Tv.HeapState.object_receiverOrigin
        #[oldState,allocationArgs[1]!,fresh,update.allocation]
      receiverOrigins := receiverOrigins.insert (key update.raw) origin
    let tags ← mkAppM ``Sem.Tv.HeapExtension.tags #[update.extension]
    let fields ← ReferenceFields.transport c.doc current[4]! tags objects c.facts.fields
    let (rows,nodeTags) ← rowsExtended c.facts update.extension locations
    -- Every address stored before an array allocation differs from the fresh
    -- one: a later store into the fresh array frames each of them.
    let mut propositions := c.facts.propositions
    if !isObject then
      let allocated := (← inferType update.allocation).getAppArgs
      let call := allocated[1]!.getAppArgs
      let result := allocated[2]!
      let resultPair ← reduce result
      if (call.size == 3 || update.leaf.isSome) && resultPair.isAppOfArity ``Option.some 2 then
        let pair ← reduce resultPair.appArg!
        if pair.isAppOfArity ``Prod.mk 4 then
          let absent ← if update.leaf.isSome then
              mkAppM ``Sem.Tv.heap_alloc_fresh #[call[0]!,pair.getAppArgs[2]!,call[1]!,fresh,update.allocation]
            else
              mkAppM ``And.left #[← mkAppM ``Sem.Tv.allocArray_result
                #[call[0]!,call[1]!,call[2]!,pair.getAppArgs[2]!,pair.getAppArgs[3]!,update.allocation]]
          let mut seenViews : Std.HashSet Expr := {}
          for (_,view) in c.facts.arrays.toArray ++ c.facts.objects.toArray do
            if seenViews.contains view then continue
            seenViews := seenViews.insert view
            let isArrayView := (← inferType view).isAppOf ``Sem.Tv.ArrayFacts
            let stored ← mkAppM (if isArrayView then ``Sem.Tv.ArrayFacts.stored else ``Sem.Tv.ObjectFacts.stored) #[view]
            let attempt ← observing? (mkAppM ``Sem.Tv.stored_ne_absent #[stored,absent])
            if let some different := attempt then
              propositions := propositions.insert (← propositionKey (← inferType different)) different
    let facts := {c.facts with
      propositions
      arrays
      objects
      fields
      rows
      tags := nodeTags
      receiverOrigins
      heapState := some update.heapState
      cells := ← cellsExtended c update.extension
      entryForest := some (← mkAppM ``Sem.Tv.HeapState.forest #[update.heapState])
      heapTyped := some (← mkAppM ``Sem.Tv.HeapState.typed #[update.heapState])
      allocatedRoots := (c.facts.allocatedRoots.toArray.foldl (fun result i => result.insert (i+1))
        ({} : Std.HashSet Nat)).insert 0
      equations
      resultOrigins := origins,readSafe,rootPaths := paths,slotBack := slots,heapChanged := true}
    return (goal,facts)

private def pruneAllocationRoots (facts : Facts) (locals : Option ReferenceEval.Locals) : MetaM Facts := do
  let facts ← currentInventory facts locals false
  if facts.allocatedRoots.isEmpty then return facts
  let some state := facts.heapState | throwError "allocated roots lost their heap-state certificate"
  unless locals.isSome do throwError "allocation roots require the indexed live locals"
  let paths := ReferenceOrigin.live facts.rootPaths facts.viewSeeds locals
  let pruned ← ReferenceAllocation.prune state paths facts.allocatedRoots
  return {facts with
    heapState := some pruned.heapState
    entryForest := some (← mkAppM ``Sem.Tv.HeapState.forest #[pruned.heapState])
    rootPaths := pruned.paths
    rootOccurrences := pruned.occurrences
    allocatedRoots := pruned.allocated}

/-- A join helper's program point in a backward loop induction: its point's
facts and the walk that proves its step from that point, given the step's
own approximants and hypotheses by member. -/
private structure JoinPoint where
  schema : LoopSchema
  resume : MVarId → Context → Expr → Expr → PersistentHashMap Nat Expr → PersistentHashMap Nat Expr → TacticM Unit

/-- A loop model's group: the loop function and its join helpers, their
permutations and motives, the join points found so far, and the current
step's approximants and hypotheses by member. -/
private structure LoopGroup where
  names : Array Name
  indices : PersistentHashMap Name Nat
  root : Nat
  perms : Array Lean.Elab.FixedParamPerm
  fixed : Array Expr
  types : Nat → Expr
  obligations : ContextualComponent.Goals
  points : IO.Ref (PersistentHashMap Nat JoinPoint)
  pending : IO.Ref (Array Nat)
  approxs : PersistentHashMap Nat Expr := {}
  ihs : PersistentHashMap Nat Expr := {}
  assigned : Std.HashSet String
  stores : Bool
  calls : Bool := false
  nulled : Std.HashSet String := {}
  /-- The loop point's held value and model of each local it splits on. -/
  held : Std.HashMap String (Expr × Expr) := {}
  /-- The locals the body sets only to fresh arrays, and whether it allocates. -/
  freshNames : Std.HashMap String Expr := {}
  allocates : Bool := false

/-- A loop's repeat edge: the model's loop function (forward) or model
approximant (backward), its parameter permutation, the induction hypothesis
over the loop point and the loop's model group. -/
private structure LoopEdge where
  model : Expr
  perm : Option Lean.Elab.FixedParamPerm
  ih : Expr
  schema : LoopSchema
  group : Option LoopGroup := none
  deriving Inhabited

private inductive Kont where
  | terminal (expr : Expr)
  | seq (body : Expr) (path : String) (index : Nat) (outer : Kont) (expr : Expr)
  | block (id : Expr) (outer : Kont) (expr : Expr)
  | repeat (id : Expr) (edge : LoopEdge) (outer : Kont) (expr : Expr)

private def kontExpr : Kont → Expr
  | .terminal e | .seq _ _ _ _ e | .block _ _ e | .repeat _ _ _ e => e

/-- The local names a term's places mention, and whether it reaches an outline. -/
private partial def placeNames (e : Expr) (acc : Std.HashSet String × Bool) : Std.HashSet String × Bool :=
  if e.isAppOfArity ``Sem.Ir.Place.local 1 then
    match e.appArg!.consumeMData with
    | .lit (.strVal name) => (acc.1.insert name,acc.2)
    | _ => acc
  else if e.isAppOfArity ``Sem.Ir.Stmt.outlined 1 then (acc.1,true)
  else match e with
    | .app f a => placeNames a (placeNames f acc)
    | .mdata _ b => placeNames b acc
    | _ => acc

/-- The reference-typed locals and parameters of a method, by declaration. -/
private def referenceLocals (method : Expr) : MetaM (Std.HashSet String) := do
  let mut names : Std.HashSet String := {}
  for field in [``Sem.Ir.Method.params,``Sem.Ir.Method.locals] do
    let mut rest ← reduce (← mkAppM field #[method])
    while rest.isAppOfArity ``List.cons 3 do
      let item ← reduce rest.getAppArgs[1]!
      let a := item.getAppArgs
      if a.size ≥ 2 then
        if let .lit (.strVal name) ← reduce a[0]! then
          let ty ← reduce a[1]!
          if ty.isAppOf ``Sem.Ty.arr || ty.isAppOf ``Sem.Ty.cls then names := names.insert name
      rest ← reduce rest.getAppArgs[2]!
  return names

/-- The locals the rest of the method may read after a loop: every local a
remaining statement of the continuation names, and, where one of them is an
outline, every local an outline of the method names. -/
private partial def kontLocals (k : Kont) (method : Expr) : MetaM (Std.HashSet String) := do
  let mut acc : Std.HashSet String × Bool := ({},false)
  let mut k := k
  repeat
    match k with
    | .seq body _ _ outer _ =>
      acc := placeNames (← instantiateMVars body) acc
      k := outer
    | .block _ outer _ | .repeat _ _ outer _ => k := outer
    | .terminal _ => break
  if acc.2 then
    acc := placeNames (← reduce (← mkAppM ``Sem.Ir.Method.outlines #[method])) acc
  return acc.1

/-- Reassociate only the model's head bind (`ReferenceEval.normalizeBind`)
and change the goal by that equation. -/
private def pushBind (goal : MVarId) (model : Expr) (facts : ReferenceEval.Facts) : MetaM (MVarId × Expr) := goal.withContext do
  let head ← ReferenceEval.modelHead model
  let (selected,selection) ← ReferenceEval.nullableBind facts head
  let (selected,constructor) ← ReferenceEval.constructorBind facts selected
  let (result,association) ← ReferenceEval.normalizeBind selected
  if result == head then return (goal,model)
  let eq ← mkEqTrans selection (← mkEqTrans constructor association)
  let eq := mkExpectedPropHint eq (← mkEq model result)
  return (← changeModel goal model result eq,result)

private def exposeOp (e : Expr) : MetaM Expr := ReferenceEval.exposeOp e

/-- Advance the model's pending head reads by their own equations, one bind
at a time: a length always, an element or field read only where no IR node
remains to read it (a repeat edge). The continuation is not opened. -/
private partial def advanceReads (goal : MVarId) (facts : ReferenceEval.Facts) (model : Expr)
    (loads : Bool) : MetaM (MVarId × Expr) := goal.withContext do
  let (goal,model) ← pushBind goal model facts
  goal.withContext do
  let head ← exposeOp model
  unless head.isAppOfArity ``Bind.bind 6 do return (goal,model)
  let a := head.getAppArgs
  let op ← exposeOp a[4]!
  let some name := op.getAppFn.constName? | return (goal,model)
  unless name == ``Java.arraylength || (loads && name ∈ [``Java.getfield,``Java.getfieldZ,
      ``Java.getfieldB,``Java.getfieldS,``Java.getfieldC,``Java.iaload,``Java.laload,``Java.zaload,
      ``Java.baload,``Java.saload,``Java.caload,``Java.aaload]) do return (goal,model)
  let (value,eq) ← ReferenceEval.modelEquation facts op
  let value ← reduce value
  unless value.isAppOfArity ``JResult.ok 2 do return (goal,model)
  let eq := mkExpectedPropHint eq (← mkEq a[4]! value)
  let next := (mkApp a[5]! value.appArg!).headBeta
  let context ← withLocalDeclD `read (← inferType a[4]!) fun x =>
    mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 4 x))
  let eq := mkExpectedPropHint (← mkCongrArg context eq) (← mkEq model next)
  advanceReads (← changeModel goal model next eq) facts next loads

private def readOps : List Name := [``Java.getfield,``Java.getfieldZ,``Java.getfieldB,
  ``Java.getfieldS,``Java.getfieldC,``Java.iaload,``Java.laload,``Java.zaload,``Java.baload,
  ``Java.saload,``Java.caload,``Java.aaload]

private def accessOps : List Name := readOps ++ [``Java.arraylength,``Java.iastore,``Java.lastore,
  ``Java.zastore,``Java.bastore,``Java.sastore,``Java.castore,``Java.aastore,``Java.putfield,
  ``Java.putfieldZ,``Java.putfieldB,``Java.putfieldS,``Java.putfieldC]

/-- Inspect the next access under its actual binders. Only the Boolean
classification leaves their local context. -/
private partial def followingAccessUses (read : FVarId) (body : Expr) (atCall : Bool) : MetaM Bool := do
  let body ← exposeOp body
  unless body.isAppOfArity ``Bind.bind 6 do
    if let some matcher ← matchMatcherApp? body (alsoCasesOn := true) then
      return matcher.discrs.any (·.containsFVar read)
    return false
  let a := body.getAppArgs
  let op ← exposeOp a[4]!
  if op.getAppFn.constName?.any (· ∈ [``Java.idiv,``Java.irem,``Java.ldiv,``Java.lrem]) ||
      (op.isAppOf ``Java.arraylength && !op.containsFVar read) then
    let next := a[5]!.consumeMData
    unless next.isLambda do return false
    return ← withLocalDeclD next.bindingName! next.bindingDomain! fun value =>
      followingAccessUses read (next.bindingBody!.instantiate1 value) atCall
  let mut access := op
  while access.isAppOfArity ``Bind.bind 6 do access ← exposeOp access.getAppArgs[4]!
  let call := access.getAppFn.constName?.any fun n => !(`Java).isPrefixOf n
  let readAgain := atCall && access.getAppFn.constName?.any (· ∈ readOps)
  return (access.getAppFn.constName?.any (· ∈ accessOps) || call) &&
    (access.containsFVar read || readAgain)

/-- Advance the model's path reads at an access node: a read whose value the
very next access takes as its array or object (naming, "A path is read where
it is used"). The read the IR node itself performs is left in place. -/
private partial def advancePathReads (goal : MVarId) (facts : ReferenceEval.Facts) (model : Expr)
    (atCall : Bool := false) : MetaM (MVarId × Expr) := goal.withContext do
  let (goal,model) ← advanceReads goal facts model false
  goal.withContext do
  let head ← exposeOp model
  unless head.isAppOfArity ``Bind.bind 6 do return (goal,model)
  let a := head.getAppArgs
  let op ← exposeOp a[4]!
  if op.getAppFn.constName?.any (· ∈ [``Java.idiv,``Java.irem,``Java.ldiv,``Java.lrem]) then
    if let some proof := facts.equations[key op]? then
      let value ← reduce (← inferType proof).getAppArgs[2]!
      if value.isAppOfArity ``JResult.ok 2 then
        let result := (mkApp a[5]! value.appArg!).headBeta
        let context ← withLocalDeclD `quotient (← inferType a[4]!) fun x =>
          mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 4 x))
        let same := mkExpectedPropHint (← mkCongrArg context proof) (← mkEq model result)
        return ← advancePathReads (← changeModel goal model result same) facts result atCall
  unless op.getAppFn.constName?.any (· ∈ readOps) do return (goal,model)
  let next := a[5]!.consumeMData
  unless next.isLambda do return (goal,model)
  let used ← withLocalDeclD next.bindingName! next.bindingDomain! fun value =>
    followingAccessUses value.fvarId! (next.bindingBody!.instantiate1 value) atCall
  unless used do return (goal,model)
  let (value,eq) ← ReferenceEval.modelEquation facts op
  let value ← reduce value
  unless value.isAppOfArity ``JResult.ok 2 do return (goal,model)
  let eq := mkExpectedPropHint eq (← mkEq a[4]! value)
  let result := (mkApp a[5]! value.appArg!).headBeta
  let context ← withLocalDeclD `read (← inferType a[4]!) fun x =>
    mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 4 x))
  let eq := mkExpectedPropHint (← mkCongrArg context eq) (← mkEq model result)
  advancePathReads (← changeModel goal model result eq) facts result atCall

/-- Record the length of each written-back parent content: one write's
length equation on top of the parent's recorded anchor. -/
private def parentLengths (lengths views : Std.HashMap Expr Expr) : MetaM (Std.HashMap Expr Expr) := do
  let mut lengths := lengths
  for (_,view) in views.toArray do
    let content := (← inferType view).getAppArgs[9]!.consumeMData
    if lengths.contains content then continue
    unless content.isAppOfArity ``JArray.withElem 4 do continue
    let w := content.getAppArgs
    let step ← mkAppM ``Sem.Tv.withElem_length #[w[1]!,w[2]!,w[3]!]
    let (_,anchored) ← ReferenceEval.lengthAnchor {lengths} w[1]!
    lengths := lengths.insert content (← mkEqTrans step anchored)
  return lengths

/-- Bind the model's checked divisions at the head, each by its preceding
successful `check.divisor`; a division already bound reuses its quotient.
Advance the head after each division just as at the walk's entry. This
exposes a following branch or bind and takes any pending array length. -/
private partial def bindDivisions (goal : MVarId) (c : Context) (model : Expr) :
    MetaM (MVarId × Context × Expr) := goal.withContext do
  let head ← exposeOp model
  unless head.isAppOfArity ``Bind.bind 6 do return (goal,c,model)
  let a := head.getAppArgs
  let op ← exposeOp a[4]!
  let some name := op.getAppFn.constName? | return (goal,c,model)
  unless name ∈ [``Java.idiv,``Java.irem,``Java.ldiv,``Java.lrem] do return (goal,c,model)
  let context ← withLocalDeclD `quotient (← inferType a[4]!) fun x =>
    mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 4 x))
  for (call,q,hq) in c.facts.divisions do
    if call == op then
      let next := (mkApp a[5]! q).headBeta
      let eq := mkExpectedPropHint (← mkCongrArg context (mkExpectedPropHint hq (← mkEq a[4]! (← inferType hq).getAppArgs[2]!)))
        (← mkEq model next)
      let (goal,next) ← advanceReads (← changeModel goal model next eq) (evalFacts c) next false
      return ← bindDivisions goal c next
  let o := op.getAppArgs
  let divisor := o[o.size-1]!
  let check ← mkAppM ``Java.checkDivisor #[divisor]
  let some hc := c.facts.equations[key check]? | throwError "division has no preceding successful check"
  let success ← mkAppM (Name.str `Sem.Tv (name.getString! ++ "_checked")) #[o[o.size-2]!,divisor,hc]
  let fn := mkAppN (mkConst ``Sem.Tv.WithCalls.Reference.bind_known)
    #[mkApp (mkConst ``Sem.Out) c.output,← inferType o[o.size-2]!,
      c.result,direction c,c.rel,(← goal.getType).getAppArgs[4]!,op,a[5]!,success]
  let next ← refine goal fn
  let (q,next) ← next.intro `q
  let (hq,next) ← next.intro `hq
  next.withContext do
    let q := mkFVar q
    let facts := {c.facts with
      divisions := c.facts.divisions.push (op,q,mkFVar hq)
      equations := c.facts.equations.insert (key op) (mkFVar hq)}
    let c := {c with facts}
    let model := (mkApp a[5]! q).headBeta
    let (next,model) ← advanceReads next (evalFacts c) model false
    bindDivisions next c model

/-- A check whose sealed equation reduces to an exception: the proof
`op = throw e`, from that equation only. -/
private def checkThrows (op : Expr) : MetaM (Option Expr) := do
  let some name := op.getAppFn.constName? | return none
  let explicit ← match name with
    | ``Java.checkNonnull => pure #[op.appArg!]
    | ``Java.checkIndex => pure #[op.appFn!.appArg!,op.appArg!]
    | ``Java.checkNewsize => pure #[op.appArg!]
    | ``Java.checkDivisor => pure #[op.appArg!]
    | _ => return none
  let eq ← mkAppM (Name.str name.getPrefix (name.getString! ++ "_def")) explicit
  let value ← reduce (← inferType eq).getAppArgs[2]!
  unless value.isAppOfArity ``JResult.throw 2 do return none
  return some (mkExpectedPropHint eq (← mkEq op value))

/-- Replace the semantic computation of a node goal by a checked equation. -/
private def changeSem (goal : MVarId) (next equality : Expr) : MetaM MVarId := do
  let old ← goal.getType
  let a := old.getAppArgs
  unless old.isAppOfArity ``Sem.Tv.Reference.Simulates 6 do throwError "expected a node simulation"
  let newTarget := mkAppN old.getAppFn (a.set! 4 next)
  let context := mkLambda `sem .default (← inferType a[4]!)
    (mkAppN old.getAppFn (a.set! 4 (mkBVar 0)))
  goal.replaceTargetEq newTarget (← mkCongrArg context equality)

/-- A method's outline by its literal id, with its index in the method's list. -/
private def outlineOf (method id : Expr) : MetaM (Expr × Nat) := do
  let some target ← getNatValue? (← reduce id) | throwError "nonliteral outline id"
  let mut list ← reduce (← mkAppM ``Sem.Ir.Method.outlines #[method])
  let mut index := 0
  repeat
    unless list.isAppOfArity ``List.cons 3 do break
    let o := list.getAppArgs[1]!
    if (← getNatValue? (← reduce (← mkAppM ``Sem.Ir.Outline.id #[o]))) == some target then return (o,index)
    list ← reduce list.getAppArgs[2]!
    index := index + 1
  throwError "missing outline {target}"

/-- Locals the body assigns the null constant, at any depth. -/
private partial def nulledNames (body : Expr) (method : Option Expr := none) :
    MetaM (Std.HashSet String) := do
  let mut rest := body
  let mut names : Std.HashSet String := {}
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid loop body"
    let stmt ← reduce rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
    let a := stmt.getAppArgs
    let mut children := #[]
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let e ← reduce a[1]!
      if e.isAppOfArity ``Sem.Ir.Expr.const 2 then
        if (← reduce e.getAppArgs[1]!) == mkStrLit "null" then
          let .lit (.strVal name) ← reduce a[0]! | throwError "nonliteral loop destination"
          names := names.insert name
      -- A copy of a local: recorded as `dest ← source`, closed below.
      if e.isAppOfArity ``Sem.Ir.Expr.load 1 then
        let place ← reduce e.appArg!
        if place.isAppOfArity ``Sem.Ir.Place.local 1 then
          let .lit (.strVal source) ← reduce place.appArg! | throwError "nonliteral loop source"
          let .lit (.strVal name) ← reduce a[0]! | throwError "nonliteral loop destination"
          names := names.insert ("←" ++ name ++ "←" ++ source)
    | ``Sem.Ir.Stmt.ite => children := #[a[1]!,a[2]!]
    | ``Sem.Ir.Stmt.loop | ``Sem.Ir.Stmt.block => children := #[a[1]!]
    | ``Sem.Ir.Stmt.switch =>
      let mut cases ← reduce a[1]!
      while cases.isAppOfArity ``List.cons 3 do
        children := children.push (← reduce cases.getAppArgs[1]!).getAppArgs[3]!
        cases ← reduce cases.getAppArgs[2]!
      children := children.push a[2]!
    | ``Sem.Ir.Stmt.outlined =>
      let some m := method | throwError "loop body needs its method's outlines"
      let (outline,_) ← outlineOf m a[0]!
      children := #[← mkAppM ``Sem.Ir.Outline.body #[outline]]
    | _ => pure ()
    for child in children do
      for name in ← nulledNames child method do names := names.insert name
  return names

/-- The locals that may hold null after a body pass: assigned the null
constant, or a copy of such a local, to a fixed point over the copies. -/
private def nulledLocals (body : Expr) (method : Option Expr := none) : MetaM (Std.HashSet String) := do
  let found ← nulledNames body method
  let copies := found.toArray.filterMap fun n =>
    match n.splitOn "←" with
    | ["",dest,source] => some (dest,source)
    | _ => none
  let mut names : Std.HashSet String := found.fold (init := {}) fun acc n =>
    if n.startsWith "←" then acc else acc.insert n
  let mut changed := true
  while changed do
    changed := false
    for (dest,source) in copies do
      if names.contains source && !names.contains dest then
        names := names.insert dest
        changed := true
  return names

/-- The value an assignment gives its local, as `freshLocals` reads it. -/
private inductive AssignSource where
  | alloc (elem : Expr) | copy (source : String) | null | other

/-- Each assignment in a loop body by its destination: a primitive array
allocation (its descriptor), a copy of a local (its source), the null
constant or anything else. -/
private partial def assignSources (body : Expr) (method : Option Expr := none) :
    MetaM (Array (String × AssignSource)) := do
  let mut rest := body
  let mut found := #[]
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid loop body"
    let stmt ← reduce rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
    let a := stmt.getAppArgs
    let mut children := #[]
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let .lit (.strVal name) ← reduce a[0]! | throwError "nonliteral loop destination"
      let e ← reduce a[1]!
      let mut source := AssignSource.other
      if e.isAppOfArity ``Sem.Ir.Expr.newarray 2 then
        let ty ← reduce e.getAppArgs[0]!
        if ty.isAppOfArity ``Sem.Ty.arr 1 then
          let elem ← reduce ty.appArg!
          if elem.getAppFn.constName?.any (· ∈ [``Sem.Ty.I,``Sem.Ty.J,``Sem.Ty.Z,``Sem.Ty.B,``Sem.Ty.S,``Sem.Ty.C]) then
            source := .alloc elem
      if e.isAppOfArity ``Sem.Ir.Expr.load 1 then
        let place ← reduce e.appArg!
        if place.isAppOfArity ``Sem.Ir.Place.local 1 then
          let .lit (.strVal from_) ← reduce place.appArg! | throwError "nonliteral loop source"
          source := .copy from_
      if e.isAppOfArity ``Sem.Ir.Expr.const 2 then
        if (← reduce e.getAppArgs[1]!) == mkStrLit "null" then source := .null
      found := found.push (name,source)
    | ``Sem.Ir.Stmt.ite => children := #[a[1]!,a[2]!]
    | ``Sem.Ir.Stmt.loop | ``Sem.Ir.Stmt.block => children := #[a[1]!]
    | ``Sem.Ir.Stmt.switch =>
      let mut cases ← reduce a[1]!
      while cases.isAppOfArity ``List.cons 3 do
        children := children.push (← reduce cases.getAppArgs[1]!).getAppArgs[3]!
        cases ← reduce cases.getAppArgs[2]!
      children := children.push a[2]!
    | ``Sem.Ir.Stmt.outlined =>
      let some m := method | throwError "loop body needs its method's outlines"
      let (outline,_) ← outlineOf m a[0]!
      children := #[← mkAppM ``Sem.Ir.Outline.body #[outline]]
    | _ => pure ()
    for child in children do
      found := found ++ (← assignSources child method)
  return found

/-- The locals a loop body only ever sets to a fresh primitive array, directly
or by a copy of such a local, each with the arrays' element tag (one tag; a
local that may hold another value, or arrays of two tags, is not listed). -/
private def freshLocals (body : Expr) (method : Option Expr := none) (allowNull : Bool := false) :
    MetaM (Std.HashMap String Expr) := do
  let sources ← assignSources body method
  let mut tags : Std.HashMap String Expr := {}
  let mut changed := true
  while changed do
    changed := false
    for (name,_) in sources do
      if tags.contains name then continue
      let mine := sources.filter (·.1 == name) |>.map (·.2)
      let mut tag : Option Expr := none
      let mut ok := true
      for source in mine do
        if allowNull && source matches .null then continue
        let this ← match source with
          | .alloc elem => pure (some elem)
          | .copy from_ => pure tags[from_]?
          | .null | .other => pure none
        match this, tag with
        | none, _ => ok := false
        | some t, none => tag := some t
        | some t, some t' => unless t == t' do ok := false
      if ok then
        if let some t := tag then
          tags := tags.insert name t
          changed := true
  return tags

/-- One scan of a loop body: whether it writes the heap (a store or a
call), whether it allocates, and the locals it assigns; an outline's body is
scanned in place of its node. -/
private partial def loopEffects (body : Expr) (method : Option Expr := none) :
    MetaM (Bool × Bool × Std.HashSet String × Bool) := do
  let mut rest := body
  let mut stores := false
  let mut other := false
  let mut calls := false
  let mut names : Std.HashSet String := {}
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid loop body"
    let stmt ← reduce rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
    let a := stmt.getAppArgs
    if (← reduce (← mkAppM ``Sem.callNode #[stmt])).isAppOf ``Option.some then
      stores := true
      calls := true
    let mut children := #[]
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let .lit (.strVal name) ← reduce a[0]! | throwError "nonliteral loop destination"
      names := names.insert name
      let e ← reduce a[1]!
      if e.isAppOf ``Sem.Ir.Expr.newarray || e.isAppOf ``Sem.Ir.Expr.multianewarray ||
          e.isAppOf ``Sem.Ir.Expr.new then other := true
    | ``Sem.Ir.Stmt.store => stores := true
    | ``Sem.Ir.Stmt.ite => children := #[a[1]!,a[2]!]
    | ``Sem.Ir.Stmt.loop | ``Sem.Ir.Stmt.block => children := #[a[1]!]
    | ``Sem.Ir.Stmt.switch =>
      let mut cases ← reduce a[1]!
      while cases.isAppOfArity ``List.cons 3 do
        children := children.push (← reduce cases.getAppArgs[1]!).getAppArgs[3]!
        cases ← reduce cases.getAppArgs[2]!
      children := children.push a[2]!
    | ``Sem.Ir.Stmt.outlined =>
      let some m := method | throwError "loop body needs its method's outlines"
      let (outline,_) ← outlineOf m a[0]!
      children := #[← mkAppM ``Sem.Ir.Outline.body #[outline]]
    | _ => pure ()
    for child in children do
      let (s,o,n,k) ← loopEffects child method
      stores := stores || s
      other := other || o
      calls := calls || k
      for name in n do names := names.insert name
  return (stores,other,names,calls)

/-- The Sim of a loop point's names from the walk's current names. Each
name is looked up once; the kernel checks the lookups. -/
private partial def projectLocals (doc state envNames envSim names : Expr) : MetaM Expr := do
  let ns ← reduce names
  if ns.isAppOf ``List.nil then return ← mkAppM ``Sem.sim_nil #[doc,state]
  unless ns.isAppOfArity ``List.cons 3 do throwError "invalid loop names"
  let pair ← reduce ns.getAppArgs[1]!
  let name := pair.getAppArgs[2]!
  let value := pair.getAppArgs[3]!
  let lookup ← mkAppM ``Sem.lookup #[envNames,name]
  let someValue ← reduce lookup
  unless someValue.isAppOfArity ``Option.some 2 do throwError "loop local {name} is absent"
  let h ← if ← isDefEq someValue.appArg! value then
      pure (mkAppN envSim #[name,value,← ClassFacts.refl lookup])
    else do
      let current ← mkAppM ``Sem.Tv.LoopLocal.value #[← mkAppM ``Sem.St.locals #[state],name]
      unless ← isDefEq current value do throwError "loop local {name} differs from the walk's state"
      mkAppM ``Sem.Tv.LoopLocal.looked #[doc,state,envNames,envSim,name,someValue.appArg!,← ClassFacts.refl lookup]
  return mkAppN (mkConst ``Sem.sim_cons) #[doc,state,ns.getAppArgs[2]!,name,value,h,
    ← projectLocals doc state envNames envSim ns.getAppArgs[2]!]

private def setArg (e : Expr) (i : Nat) (v : Expr) : Expr :=
  mkAppN e.getAppFn (e.getAppArgs.set! i v)

private def lengthOf (x : Expr) : MetaM Expr := do
  mkAppM ``List.length #[← mkAppM ``Subtype.val #[x]]

/-- Group an indexed fact map by certificate, keeping those with a live key. -/
private def liveKeyed (map : Std.HashMap Expr Expr) (live : Std.HashSet Expr) : Array LoopKeyed := Id.run do
  let mut groups : Array LoopKeyed := #[]
  for (raw,proof) in map.toArray do
    match groups.findIdx? (·.proof == proof) with
    | some i => groups := groups.modify i fun g => {g with keys := g.keys.push raw}
    | none => groups := groups.push {keys := #[raw],proof}
  return groups.filter fun g => g.keys.any live.contains

/-- The element type of a model reference's `Option` type. -/
private def optionCarrier (x : Expr) : MetaM Expr := do
  let type ← whnfD (← inferType x)
  unless type.isAppOfArity ``Option 1 do throwError "model reference is not an Option"
  return type.appArg!

/-- The value of a reference local the body sets to null, read off its model
argument: null when the argument is, else the value it had at the point. -/
private def maybeValue (x value : Expr) : MetaM Expr := do
  let null ← mkAppM ``Sem.Val.ref #[← mkAppOptM ``Option.none #[mkConst ``Nat]]
  let carrier ← optionCarrier x
  let f ← withLocalDeclD `held carrier fun y => mkLambdaFVars #[y] value
  mkAppOptM ``Option.elim #[some carrier,some (mkConst ``Sem.Val),some x,some null,some f]

/-- `Option.elim x none (fun y => some y)`: a point's case split on a model
argument, reduced by the split itself. -/
private def optionElim (x onNone : Expr) (onSome : Expr → MetaM Expr) : MetaM Expr := do
  let carrier ← optionCarrier x
  let f ← withLocalDeclD `held carrier fun y => do mkLambdaFVars #[y] (← onSome y)
  mkAppOptM ``Option.elim #[some carrier,some (← inferType onNone),some x,some onNone,some f]

/-- A schema expression at a point's arguments: the step values a join call
passes are the point's own arguments. -/
private def atPoint (schema : LoopSchema) (xs : Array Expr) (e : Expr) : Expr :=
  if schema.subst.isEmpty then e else
    e.replaceFVars (schema.subst.map (·.1)) (schema.subst.map fun (_,k) => xs[k]!)

/-- The raw value of a fresh array at a point address. -/
private def freshRaw (addr : Expr) : MetaM Expr := do
  mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[addr]]

/-- The root occurrence of a fresh array: neither nullable nor building, as
its allocation states it. -/
private def freshRoot (addr : Expr) : MetaM Expr := do
  mkAppM ``Sem.Tv.LiveRoot.mk #[← freshRaw addr,mkConst ``Bool.false,mkConst ``Bool.false]

/-- A point's root occurrences: the kept ones, then each fresh array's own
when its argument is `some`. -/
private def pointRoots (schema : LoopSchema) (xs : Array Expr) (fresh : Array (Expr × Expr × Expr)) :
    MetaM (Option Expr) := do
  let some kept := schema.roots | return none
  let rootType := mkConst ``Sem.Tv.LiveRoot
  let nil ← mkListLit rootType []
  let mut tail := nil
  for j in (List.range schema.fresh.size).reverse do
    let f := schema.fresh[j]!
    let (addr,_,_) := fresh[j]!
    let one ← mkListLit rootType [← freshRoot addr]
    let part ← optionElim xs[f.var]! nil fun _ => pure one
    tail ← mkAppM ``HAppend.hAppend #[part,tail]
  return some (← mkAppM ``HAppend.hAppend #[kept,tail])

/-- A fresh array's facts at a point, over the handle `y` its argument
holds: its view named by its model argument, its read origin, its result
origin where carried and, when a root names its view, its handle's length. -/
private def freshFacts (doc : Expr) (heapState : Expr) (heap : Expr) (xs : Array Expr) (f : LoopFresh)
    (point : Expr × Expr × Expr) (y : Expr) : MetaM Expr := do
  let (addr,storage,contents) := point
  let raw ← freshRaw addr
  let s := heapState.getAppArgs
  let view := mkAppN (mkConst ``Sem.Tv.ArrayFacts) #[f.carrier,f.inst,doc,heap,raw,xs[f.model]!,addr,f.elem,storage,contents]
  let mut parts := #[view,mkAppN (mkConst ``Sem.Tv.ReadSafe) #[doc,s[1]!,s[2]!,heap,raw]]
  if let some m := f.origin then parts := parts.push (mkAppN (mkConst ``Sem.Tv.ResultOrigin) #[doc,m,s[2]!,heap,raw])
  if f.model != f.var then parts := parts.push (← mkEq (← lengthOf contents) (← lengthOf y))
  return mkAndN parts.toList

/-- The point's state, names and hypothesis types at given point values. -/
private def loopPoint (doc : Expr) (schema : LoopSchema) (xs : Array Expr) (locals : Expr)
    (point : Option (Expr × Expr)) (views : Array (Expr × Expr))
    (fresh : Array (Expr × Expr × Expr) := #[]) (addrs : Array (Option Expr) := #[]) :
    MetaM (Expr × Array Expr) := do
  let (heap,statics) := point.getD (schema.fixedHeap,schema.statics)
  let state ← mkAppM ``Sem.St.mk #[locals,heap,statics]
  let rowRaw := fun (j : Nat) => do
    let some a := addrs[j]?.join | throwError "loop row view has no point address"
    freshRaw a
  let mut values := schema.bindings.map (·.2)
  for node in schema.nodes do
    values := values.set! node.binding (← mkAppM ``Sem.Tv.LoopLocal.value #[locals,mkStrLit schema.bindings[node.binding]!.1])
  for (b,v) in schema.varying do
    let old ← reduce values[b]!
    let some ctor := old.getAppFn.constName? | throwError "loop local is not a value"
    unless ctor ∈ [``Sem.Val.int,``Sem.Val.long,``Sem.Val.bool,``Sem.Val.byte,``Sem.Val.short,``Sem.Val.char] do
      throwError "loop carries the reference local {schema.bindings[b]!.1}"
    values := values.set! b (← mkAppM ctor #[xs[v]!])
  for m in schema.maybes do
    values := values.set! m.binding (← maybeValue xs[m.var]! m.value)
  let null ← mkAppM ``Sem.Val.ref #[← mkAppOptM ``Option.none #[mkConst ``Nat]]
  for j in [:schema.fresh.size] do
    let f := schema.fresh[j]!
    let raw ← freshRaw fresh[j]!.1
    values := values.set! f.binding (← optionElim xs[f.var]! null fun _ => pure raw)
  for j in [:schema.views.size] do
    let some name := schema.views[j]!.addr | continue
    let some b := schema.bindings.findIdx? (·.1 == name) | throwError "loop row {name} is not a local"
    values := values.set! b (← rowRaw j)
  let roots ← pointRoots schema xs fresh
  let pairType := mkApp2 (mkConst ``Prod [Level.zero,Level.zero]) (mkConst ``String) (mkConst ``Sem.Val)
  let mut pairs := []
  for i in (List.range schema.bindings.size).reverse do
    pairs := mkAppN (mkConst ``Prod.mk [Level.zero,Level.zero])
      #[mkConst ``String,mkConst ``Sem.Val,mkStrLit schema.bindings[i]!.1,values[i]!]::pairs
  let names ← mkListLit pairType pairs
  let mut types := #[← mkAppM ``Sem.Sim #[doc,state,names]]
  for fact in schema.facts.extract 1 schema.facts.size do
    match fact with
    | .heapState =>
      let type := setArg (setArg schema.heapState.get! 4 heap) 5 statics
      types := types.push (match roots with | some r => setArg type 6 r | none => type)
    | .staticsEq =>
      types := types.push (← mkEq statics schema.staticsEq.get!.getAppArgs[2]!)
    | .slotBack =>
      let type := schema.slotBack.get!
      types := types.push (← forallBoundedTelescope type (some 2) fun ys body => do
        let member ← inferType ys[1]!
        withLocalDeclD `member (setArg (setArg member 2 heap) 3 statics) fun m =>
          mkForallFVars #[ys[0]!,m] body)
    | .view j =>
      let t := schema.views[j]!.type
      -- A root the loop does not write keeps its model, hence its contents.
      let (model,contents) ← match schema.views[j]!.model with
        | some v => pure (xs[v]!,views[j]!.2)
        | none =>
          if schema.views[j]!.own then pure (← mkAppM ``Option.some #[views[j]!.2],views[j]!.2)
          else pure (t.getAppArgs[5]!,t.getAppArgs[9]!)
      let mut args := t.getAppArgs.set! 3 heap |>.set! 5 model |>.set! 8 views[j]!.1 |>.set! 9 contents
      if schema.views[j]!.addr.isSome then
        args := args.set! 4 (← rowRaw j) |>.set! 6 (addrs[j]!.get!)
      types := types.push (mkAppN t.getAppFn args)
    | .length j => types := types.push (← mkEq (← lengthOf views[j]!.2) (← lengthOf schema.views[j]!.anchor))
    | .path j =>
      let type := setArg schema.paths[j]!.type 1 heap
      types := types.push (match roots with | some r => setArg type 2 r | none => type)
    | .safe j => types := types.push (setArg schema.safe[j]!.type 3 heap)
    | .origin j => types := types.push (setArg schema.origins[j]!.type 3 heap)
    | .object j => types := types.push (setArg schema.objects[j]!.type 0 heap)
    | .rootRow j =>
      let r := schema.objectRoots[j]!
      let lhs := setArg r.rowType.getAppArgs[1]! 3 heap
      let rhs := r.rowType.getAppArgs[2]!
      types := types.push (← mkEq lhs (match r.model with
        | some v => mkApp rhs.appFn! xs[v]!
        | none => rhs))
    | .node j =>
      let n := schema.nodes[j]!
      let some reader ← NodeReader.inspect? n.carrier n.inst | throwError "loop lost its node reader"
      types := types.push (← mkAppM ``Sem.Tv.Tagged #[heap,values[n.binding]!,mkApp reader.tag xs[n.var]!])
    | .alias j => types := types.push (← mkEq xs[schema.aliases[j]!.1]! schema.aliases[j]!.2)
    | .maybe j =>
      let m := schema.maybes[j]!
      let x := xs[m.var]!
      types := types.push (← mkAppM ``Or #[← mkEq x (← mkAppOptM ``Option.none #[← optionCarrier x]),
        ← mkEq x m.model])
    | .slot j =>
      let s := schema.slots[j]!
      let selected ← mkAppM ``getElem? #[← mkAppM ``Sem.Arr.values #[views[s.parent]!.1],
        ← mkAppM ``BitVec.toNat #[s.index]]
      let childRaw ← if schema.views[s.childView]!.addr.isSome then rowRaw s.childView else pure s.childRaw
      types := types.push (← mkEq selected (← mkAppM ``Option.some #[childRaw]))
    | .fresh j =>
      let f := schema.fresh[j]!
      let some heapState := schema.heapState | throwError "fresh loop array needs the heap state"
      let onNone := if f.maybe then mkConst ``True else mkConst ``False
      types := types.push (← optionElim xs[f.var]! onNone (freshFacts doc heapState heap xs f fresh[j]!))
    | .handle j =>
      let some v := schema.views[j]!.handle | throwError "loop row has no handle"
      let contents := views[j]!.2
      types := types.push (← optionElim xs[v]! (mkConst ``False) fun y => do
        mkEq (← lengthOf contents) (← lengthOf y))
    | .cells => types := types.push (← mkAppM ``Sem.Tv.CellsKept #[schema.fixedHeap,heap])
    | .sim => pure ()
  return (state,types.map (atPoint schema xs))

private partial def rootList (xs : Expr) : MetaM (Array Expr) := do
  let xs ← reduce xs
  if xs.isAppOf ``List.nil then return #[]
  unless xs.isAppOfArity ``List.cons 3 do throwError "forest roots are not a finite list"
  return #[xs.getAppArgs[1]!] ++ (← rootList xs.getAppArgs[2]!)

/-- Allocated root indices after a move: the source occurrence leaves, the
destination comes first, and the others keep their order after it. -/
private def movedAllocated (allocated : Std.HashSet Nat) (source target : Nat) : Std.HashSet Nat :=
  allocated.fold (init := {}) fun result j =>
    if j == source then result
    else if j == target then result.insert 0
    else result.insert (j + 1 - ((if source < j then 1 else 0) + (if target < j then 1 else 0)))

/-- Allocated root indices after a copy: the source, then the destination,
then the others in their order. -/
private def orderedAllocated (allocated : Std.HashSet Nat) (source target : Nat) : Std.HashSet Nat :=
  allocated.fold (init := {}) fun result j =>
    if j == source then result.insert 0
    else if j == target then result.insert 1
    else result.insert (j + 2 - ((if source < j then 1 else 0) + (if target < j then 1 else 0)))

/-- The literal root index of a root path. -/
private def pathIndex (path : Expr) : MetaM Nat := do
  let some i ← getNatValue? (← whnf (← inferType path).getAppArgs[3]!) |
    throwError "root occurrence has no literal index"
  return i

/-- A permutation placing the requested occurrences first, the rest after,
each selected as the actual list element. -/
private partial def rootOrder (available wanted : Array Expr) : MetaM (Array Expr × Expr) := do
  let list := fun (xs : Array Expr) => mkListLit (mkConst ``Sem.Tv.LiveRoot) xs.toList
  if wanted.isEmpty then return (available,← mkAppM ``List.Perm.refl #[← list available])
  let some i ← available.findIdxM? (fun r => isDefEq r wanted[0]!) |
    throwError "move needs its separate live-root occurrences"
  let before := available.extract 0 i
  let after := available.extract (i+1) available.size
  let selected := available[i]!
  let (tail,permutation) ← rootOrder (before ++ after) (wanted.extract 1 wanted.size)
  let move ← mkAppOptM ``List.perm_middle
    #[some (mkConst ``Sem.Tv.LiveRoot),some selected,some (← list before),some (← list after)]
  return (#[selected] ++ tail,← mkAppM ``List.Perm.trans #[move,← mkAppM ``List.Perm.cons #[selected,permutation]])

/-- A local's current value and, when it names an array view, that view. -/
private def localArray (c : Context) (name : String) : MetaM (Expr × Option Expr) := do
  let some env := c.locals | throwError "loop row needs the walk's local names"
  let some i := env.index[name]? | throwError "loop row {name} is not a local"
  let value := env.bindings[i]!.2
  let raw ← reduce value
  return (value,c.facts.arrays[key value]? <|> c.facts.arrays[key raw]?)

private def loopFactKind : LoopFact → String
  | .sim => "local" | .heapState => "heap-state" | .staticsEq => "static equality" | .slotBack => "read-slot"
  | .view _ => "root view" | .length _ => "length" | .path _ => "root path"
  | .safe _ => "read origin" | .origin _ => "result origin" | .alias _ => "reference alias"
  | .node _ => "closed-tree tag"
  | .object _ => "object view" | .rootRow _ => "object row" | .slot _ => "parent slot"
  | .maybe _ => "null or held reference" | .fresh _ => "fresh array" | .handle _ => "row handle"
  | .cells => "kept cells"

private def keyed (map : Std.HashMap Expr Expr) (keys : Array Expr) : Option Expr :=
  match keys.findSome? (fun k => map[k]? <|> map[k.consumeMData]?) with
  | some found => some found
  | none => map.toArray.findSome? fun (k,v) =>
      if keys.any (·.consumeMData == k.consumeMData) then some v else none

/-- A root view in the loop's form: its element tag by its decoded tag
equation, and, where the loop passes the root as its contents, its model as
those contents. -/
private def loopView (equations : Std.HashMap Expr Expr) (view : Expr) (contents : Bool) : MetaM Expr := do
  let t := (← inferType view).getAppArgs
  let view ← if let some same := equations[t[7]!.consumeMData]? then
      mkAppM ``Sem.Tv.ArrayFacts.retag #[view,same]
    else pure view
  if contents then mkAppM ``Sem.Tv.ArrayFacts.canonical #[view] else pure view

/-- An object view restated at another spelling of its heap and raw value.
The stored fact keeps its address and object; its heap is the requested one
up to full unfolding (checked here, and by the kernel through the hint). -/
private def restateObject (view : Expr) (e : Array Expr) (rawEq : Expr) : MetaM Expr := do
  let stored ← mkAppM ``Sem.Tv.ObjectFacts.stored #[view]
  let s := (← inferType stored).getAppArgs
  let getArgs := s[1]!.getAppArgs
  unless ← withTransparency .all (isDefEq getArgs[0]! e[0]!) do throwError "object view at another heap"
  let wanted ← mkEq (← mkAppM ``Sem.Heap.get #[e[0]!,e[3]!]) s[2]!
  unless ← isDefEq getArgs[1]! e[3]! do throwError "object view at another address"
  let stored := mkExpectedPropHint stored wanted
  unless ← isDefEq (← inferType rawEq).getAppArgs[1]! e[1]! do throwError "object view at another raw value"
  let proof := mkAppN (mkConst ``Sem.Tv.ObjectFacts.mk) #[e[0]!,e[1]!,e[2]!,e[3]!,e[4]!,rawEq,stored]
  unless ← isDefEq s[2]! (← mkAppM ``Option.some #[← mkAppM ``Sem.Obj.obj #[e[2]!,e[4]!]]) do
    throwError "object view with other fields"
  return proof

/-- A raw value's identity equation `raw = .ref (some n)`, from its current
array or object view or its loop raw equation. -/
private def rawIdentity (c : Context) (raw : Expr) : MetaM (Option Expr) := do
  if let some eq := c.facts.rawEqs[key raw]? then return some eq
  if let some view := c.facts.objects[key raw]? then
    let eq ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
    if ← isDefEq (← inferType eq).getAppArgs[1]! raw then return some eq
  if let some view := c.facts.arrays[key raw]? then
    let eq ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
    if ← isDefEq (← inferType eq).getAppArgs[1]! raw then return some eq
  return none

/-- An origin fact found under a point's key, restated at the point's raw
spelling when it names the same identity. -/
private def originAt (c : Context) (proof : Option Expr) (lemma : Name) (expected : Expr) :
    MetaM (Option Expr) := do
  let some proof := proof | return none
  if ← isDefEq (← inferType proof) expected then return some proof
  let wanted := expected.getAppArgs[4]!
  let some identity ← rawIdentity c wanted | return some proof
  let restated ← mkAppM lemma #[proof,← mkEqSymm identity]
  if ← isDefEq (← inferType restated) expected then return some restated
  return some proof

/-- Supply one loop-point fact from the walk's indexed facts at this state.
The expected type is the induction's binder; the kernel checks the match. -/
private def loopFact (c : Context) (state : Expr) (schema : LoopSchema) (fact : LoopFact)
    (expected : Expr) : MetaM Expr := do
  let found ← match fact with
    | .sim =>
      let some env := c.locals | throwError "loop point needs the walk's local names"
      pure (some (← projectLocals c.doc state env.names env.sim expected.getAppArgs[2]!))
    | .heapState =>
      let some state := c.facts.heapState | pure none
      if ← isDefEq (← inferType state) expected then pure (some state) else
        -- The iteration's own allocations are dropped; the point's
        -- occurrences are reordered to the point's list.
        let wanted ← rootList expected.getAppArgs[6]!
        let available ← rootList (← inferType state).getAppArgs[6]!
        let (ordered,permutation) ← rootOrder available wanted
        let reordered ← mkAppM ``Sem.Tv.HeapState.perm #[state,permutation]
        let rootType := mkConst ``Sem.Tv.LiveRoot
        let kept ← mkListLit rootType (ordered.extract 0 wanted.size).toList
        let rest ← mkListLit rootType (ordered.extract wanted.size ordered.size).toList
        let appended ← mkAppM ``HAppend.hAppend #[kept,rest]
        let hinted := mkExpectedPropHint reordered (setArg (← inferType reordered) 6 appended)
        pure (some (← mkAppM ``Sem.Tv.HeapState.prefix #[hinted]))
    | .staticsEq => pure c.facts.statics.staticsEq
    | .node j => do
      let n := schema.nodes[j]!
      let some env := c.locals | throwError "closed-tree loop needs its local names"
      let name := mkStrLit schema.bindings[n.binding]!.1
      let lookup ← mkAppM ``Sem.lookup #[env.names,name]
      let source ← reduce lookup
      unless source.isAppOfArity ``Option.some 2 do throwError "closed-tree loop local is absent"
      let raw ← reduce source.appArg!
      let mut tagged := c.facts.tags[key raw]? <|> c.facts.tags[key source.appArg!]?
      if let some view := c.facts.objects[key raw]? <|> c.facts.objects[key source.appArg!]? then
        tagged := some (← mkAppM ``Sem.Tv.ObjectFacts.tagged #[view])
      if tagged.isNone then
        let row ← mkAppOptM ``Sem.abstract #[some n.carrier,some n.inst,some c.doc,
          some expected.getAppArgs[0]!,some (mkConst ``Bool.true),some raw,some (mkConst ``Bool.false)]
        let views : BoundaryRows.Views := {
          arrays := c.facts.arrays
          objects := c.facts.objects
          fields := c.facts.fields
          tags := c.facts.tags
          rows := c.facts.rows
          scalarRows := c.facts.scalarRows
          equations := c.facts.equations}
        let (_,proof) ← BoundaryRows.read views row
        let some reader ← NodeReader.inspect? n.carrier n.inst | throwError "loop lost its node reader"
        tagged := some (← NodeReader.tagged reader proof)
      let some actualTag := tagged | pure none
      let same ← mkAppM ``Sem.Tv.LoopLocal.of_sim #[c.doc,state,env.names,env.sim,name,raw,← ClassFacts.refl lookup]
      let proof ← mkAppM ``Sem.Tv.Tagged.raw_eq #[actualTag,← mkEqSymm same]
      unless ← withOptions (fun opts => opts.setBool `smartUnfolding false) <|
          withTransparency .all <| isDefEq (← inferType proof) expected do
        throwError "loop node has a different heap or library tag"
      pure (some (mkExpectedPropHint proof expected))
    | .slotBack => pure c.facts.slotBack
    | .view j =>
      let found ← match schema.views[j]!.addr with
        | some name => do
          -- A step's own row, by its local, at its own address.
          let (_,view) ← localArray c name
          match view with
          | some view => pure (some (← mkAppM ``Sem.Tv.ArrayFacts.reraw
              #[view,← ClassFacts.refl (← freshRaw (← inferType view).getAppArgs[6]!)]))
          | none => pure none
        | none => pure (keyed c.facts.arrays schema.views[j]!.keys)
      let some view := found | pure none
      -- The current view may spell the raw identity canonically.
      let raw := expected.getAppArgs[4]!
      let view ← if (← inferType view).getAppArgs[4]! == raw then pure view else
        match c.facts.rawEqs[key raw]? with
        | some same => mkAppM ``Sem.Tv.ArrayFacts.reraw #[view,same]
        | none => pure view
      let mut found := none
      for (tagged,contents) in [(false,false),(true,false),(false,true),(true,true)] do
        let candidate ← if tagged then loopView c.facts.equations view contents
          else if contents then mkAppM ``Sem.Tv.ArrayFacts.canonical #[view] else pure view
        if ← isDefEq (← inferType candidate) expected then
          found := some candidate
          break
      pure found
    | .length _ =>
      let content := expected.getAppArgs[1]!.appArg!.appArg!
      pure (some (← ReferenceEval.lengthAnchor (evalFacts c) content).2)
    | .path j =>
      -- A path is restated at the point's occurrence list and index.
      let roots := expected.getAppArgs[2]!
      let index := expected.getAppArgs[3]!
      let root := expected.getAppArgs[4]!
      let selected ← mkAppM ``getElem? #[roots,index]
      let occurrence := mkExpectedPropHint (← ClassFacts.refl selected) (← mkEq selected (← mkAppM ``Option.some #[root]))
      match keyed c.facts.rootPaths schema.paths[j]!.keys with
      | some path =>
        if ← isDefEq (← inferType path) expected then pure (some path)
        else pure (some (← mkAppM ``Sem.Tv.RootPath.reindex #[path,occurrence]))
      | none => pure none
    | .safe j => originAt c (keyed c.facts.readSafe schema.safe[j]!.keys) ``Sem.Tv.ReadSafe.raw_eq expected
    | .origin j => originAt c (keyed c.facts.resultOrigins schema.origins[j]!.keys) ``Sem.Tv.ResultOrigin.raw_eq expected
    | .rootRow _ =>
      -- The object's row is read at this state and named by its model.
      let lhs := expected.getAppArgs[1]!
      let wanted := expected.getAppArgs[2]!.appArg!
      let views : BoundaryRows.Views := {
        arrays := c.facts.arrays,objects := c.facts.objects,scalarRows := c.facts.scalarRows
        rows := c.facts.rows,equations := c.facts.equations,fields := c.facts.fields}
      try
        let (value,proof) ← BoundaryRows.read views lhs
        let (_,proof) ← BoundaryRows.atModel views lhs value proof wanted
        pure (some proof)
      catch _ => pure none
    | .object j =>
      let some view := keyed c.facts.objects schema.objects[j]!.keys | pure none
      if ← isDefEq (← inferType view) expected then pure (some view) else
        -- The current view may spell the raw identity differently.
        let e := expected.getAppArgs
        let rawEq ← if let some same := c.facts.rawEqs[key e[1]!]? then pure same
          else mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
        try
          pure (some (← restateObject view e rawEq))
        catch _ => pure none
    | .fresh j =>
      -- Null: nothing is stated. Otherwise the local's current view, read
      -- and result origins, and its handle's length.
      let f := schema.fresh[j]!
      let a := expected.getAppArgs
      let arg := a[2]!
      let (value,argEq) : Expr × Option Expr ← do
        let value ← whnfD arg
        if value.isAppOf ``Option.none || value.isAppOfArity ``Option.some 2 then pure (value,none)
        else match c.facts.equations[key arg]? with
          | some known => pure (← whnfD (← inferType known).getAppArgs[2]!,some known)
          | none => pure (value,none)
      if value.isAppOf ``Option.none then
        if f.maybe then pure (some (mkExpectedPropHint (mkConst ``True.intro) expected)) else pure none
      else if value.isAppOfArity ``Option.some 2 then
        let y := value.appArg!
        let some env := c.locals | throwError "fresh loop array needs the walk's local names"
        let name := schema.bindings[f.binding]!.1
        let some i := env.index[name]? | throwError "fresh loop array {name} is not a local"
        let local_ := env.bindings[i]!.2
        let raw ← reduce local_
        let body ← whnfR (a[4]!.beta #[y])
        let mut wanted := #[]
        let mut rest := body
        for _ in [:(2 + (if f.origin.isSome then 1 else 0) + (if f.model != f.var then 1 else 0)) - 1] do
          unless rest.isAppOfArity ``And 2 do throwError "fresh loop array facts are not a conjunction"
          wanted := wanted.push rest.getAppArgs[0]!
          rest := rest.getAppArgs[1]!
        wanted := wanted.push rest
        let some view := c.facts.arrays[key local_]? <|> c.facts.arrays[key raw]? | pure none
        let addr := (← inferType view).getAppArgs[6]!
        let view ← mkAppM ``Sem.Tv.ArrayFacts.reraw #[view,← ClassFacts.refl (← freshRaw addr)]
        let mut proofs := #[]
        let mut found := none
        for (tagged,contents) in [(false,false),(true,false),(false,true),(true,true)] do
          let candidate ← if tagged then loopView c.facts.equations view contents
            else if contents then mkAppM ``Sem.Tv.ArrayFacts.canonical #[view] else pure view
          if ← isDefEq (← inferType candidate) wanted[0]! then
            found := some candidate
            break
        let some viewProof := found | pure none
        proofs := proofs.push viewProof
        let some safe := c.facts.readSafe[key local_]? <|> c.facts.readSafe[key raw]? | pure none
        unless ← isDefEq (← inferType safe) wanted[1]! do throwError "fresh loop array {name} has another read origin"
        proofs := proofs.push (mkExpectedPropHint safe wanted[1]!)
        if f.origin.isSome then
          let some origin := c.facts.resultOrigins[key local_]? <|> c.facts.resultOrigins[key raw]? |
            throwError "fresh loop array {name} has no result origin"
          unless ← isDefEq (← inferType origin) wanted[2]! do throwError "fresh loop array {name} has another result origin"
          proofs := proofs.push (mkExpectedPropHint origin wanted[2]!)
        if f.model != f.var then
          let eq := wanted[wanted.size - 1]!.getAppArgs
          let some same ← ReferenceEval.sameLength (evalFacts c) eq[1]!.appArg!.appArg! eq[2]!.appArg!.appArg! |
            throwError "fresh loop array {name} has another length than its handle"
          proofs := proofs.push same
        let mut conj := proofs[proofs.size - 1]!
        for k in (List.range (proofs.size - 1)).reverse do
          conj ← mkAppM ``And.intro #[proofs[k]!,conj]
        match argEq with
        | none => pure (some (mkExpectedPropHint conj expected))
        | some known =>
          -- The argument is `some` by its indexed equation.
          let motive ← withLocalDeclD `held (← inferType arg) fun x =>
            mkLambdaFVars #[x] (mkAppN expected.getAppFn (a.set! 2 x))
          let atValue := mkExpectedPropHint conj (mkApp motive (← inferType known).getAppArgs[2]!).headBeta
          pure (some (← mkEqMPR (← mkCongrArg motive known) atValue))
      else pure none
    | .cells =>
      -- Threaded from the point by every heap change of the body; at the
      -- loop's entry the heap is the entry's own.
      let found ← match c.facts.cells with
        | some kept => do
          if ← isDefEq (← inferType kept) expected then pure (some kept) else pure none
        | none => pure none
      if found.isSome then pure found
      else if ← isDefEq expected.getAppArgs[0]! expected.getAppArgs[1]! then
        pure (some (mkExpectedPropHint (← mkAppM ``Sem.Tv.cellsKept_refl #[expected.getAppArgs[0]!]) expected))
      else pure none
    | .handle _ =>
      -- The model's handle is `some` of contents as long as the row's.
      let a := expected.getAppArgs
      let arg := a[2]!
      let value ← whnfD arg
      let (value,argEq) : Expr × Option Expr ← if value.isAppOfArity ``Option.some 2 then pure (value,none) else
        match c.facts.equations[key arg]? with
        | some known => pure (← whnfD (← inferType known).getAppArgs[2]!,some known)
        | none => pure (value,none)
      if value.isAppOfArity ``Option.some 2 then
        let y := value.appArg!
        let body ← whnfR (a[4]!.beta #[y])
        let eq := body.getAppArgs
        match ← ReferenceEval.sameLength (evalFacts c) eq[1]!.appArg!.appArg! eq[2]!.appArg!.appArg! with
        | none => pure none
        | some same =>
          match argEq with
          | none => pure (some (mkExpectedPropHint same expected))
          | some known =>
            let motive ← withLocalDeclD `held (← inferType arg) fun x =>
              mkLambdaFVars #[x] (mkAppN expected.getAppFn (a.set! 2 x))
            let atValue := mkExpectedPropHint same (mkApp motive (← inferType known).getAppArgs[2]!).headBeta
            pure (some (← mkEqMPR (← mkCongrArg motive known) atValue))
      else pure none
    | .maybe _ =>
      -- The argument is null, or the held model by its indexed equation.
      let a := expected.getAppArgs
      let arg := a[0]!.getAppArgs[1]!
      let held := a[1]!.getAppArgs[2]!
      let value ← whnfR arg
      if value.isAppOf ``Option.none then
        pure (some (← mkAppOptM ``Or.inl #[some a[0]!,some a[1]!,some (← ClassFacts.refl arg)]))
      else if ← isDefEq arg held then
        pure (some (← mkAppOptM ``Or.inr #[some a[0]!,some a[1]!,some (← ClassFacts.refl arg)]))
      else if let some known := c.facts.equations[key arg]? then
        if ← isDefEq (← inferType known).getAppArgs[2]! held then
          pure (some (← mkAppOptM ``Or.inr #[some a[0]!,some a[1]!,some known]))
        else pure none
      else pure none
    | .slot j =>
      -- The child's recorded parent slot, over the parent's current storage.
      let s := schema.slots[j]!
      let rowKeys ← match schema.views[s.childView]!.addr with
        | some name => do
          let (value,_) ← localArray c name
          pure #[value,← reduce value]
        | none => pure (s.child.push s.childRaw)
      let saved := rowKeys.findSome? fun k => c.facts.parents[key k]?
      match saved.bind (·.arraySlot) with
      | some slot =>
        if ← isDefEq (← inferType slot) expected then pure (some (mkExpectedPropHint slot expected))
        else pure none
      | none => pure none
    | .alias _ =>
      let eq := expected.getAppArgs
      if ← isDefEq eq[1]! eq[2]! then pure (some (← ClassFacts.refl eq[1]!))
      else
        let value := eq[1]!
        if let some known := c.facts.equations[value.consumeMData]? then pure (some known)
        else pure none
  let some proof := found | throwError "loop point lacks its {loopFactKind fact} fact"
  unless ← isDefEq (← inferType proof) expected do
    throwError "loop point's {loopFactKind fact} fact differs from the loop's"
  return proof

/-- Bind the heap point: the heap and statics (a call returns its own), then
each root view's storage and contents. -/
private partial def withHeapPoint {α : Type} (vary : Bool) (elements : Array (Expr × Bool)) (fresh : Array Expr)
    (k : Option (Expr × Expr) → Array (Expr × Expr) → Array (Option Expr) → Array (Expr × Expr × Expr) →
      Array Expr → MetaM α) : MetaM α := do
  unless vary do return ← k none #[] #[] #[] #[]
  withLocalDeclD `heap (mkConst ``Sem.Heap) fun h => do
    withLocalDeclD `statics (mkConst ``Sem.Statics) fun st => do
      let rec go (j : Nat) (views : Array (Expr × Expr)) (addrs : Array (Option Expr))
          (fs : Array (Expr × Expr × Expr)) (vars : Array Expr) : MetaM α := do
        if j < elements.size then
          let (carrier,addr) := elements[j]!
          let withAddr := fun (body : Option Expr → MetaM α) => do
            if addr then withLocalDeclD `address (mkConst ``Nat) fun n => body (some n) else body none
          withAddr fun n => do
            withLocalDeclD `storage (mkConst ``Sem.Arr) fun a => do
              withLocalDeclD `contents (← mkAppM ``JArray #[carrier]) fun ys =>
                go (j+1) (views.push (a,ys)) (addrs.push n) fs (vars ++ n.toArray ++ #[a,ys])
        else if j < elements.size + fresh.size then
          withLocalDeclD `address (mkConst ``Nat) fun n => do
            withLocalDeclD `storage (mkConst ``Sem.Arr) fun a => do
              withLocalDeclD `contents (← mkAppM ``JArray #[fresh[j - elements.size]!]) fun ys =>
                go (j+1) views addrs (fs.push (n,a,ys)) (vars ++ #[n,a,ys])
        else k (some (h,st)) views addrs fs vars
      go 0 #[] #[] #[] #[h,st]

private partial def withHypotheses {α : Type} (types : Array Expr) (k : Array Expr → MetaM α)
    (i : Nat := 0) (hs : Array Expr := #[]) : MetaM α := do
  if i ≥ types.size then return ← k hs
  withLocalDeclD (Name.mkSimple s!"tv_loop_{i}") types[i]! fun h =>
    withHypotheses types k (i+1) (hs.push h)

private def parameterNames (fn : Expr) : MetaM (Array Name) := do
  forallTelescope (← inferType fn) fun xs _ => xs.mapM fun x => return (← x.fvarId!.getDecl).userName

/-- A state's heap or statics through local bindings, optionally exposing
shared states. An assignment changes neither field. -/
private partial def stateField (field : Name) (state : Expr) (unfoldShared : Bool := true) : MetaM Expr := do
  let s := state.consumeMData
  if s.isAppOfArity ``Sem.St.bind 3 then return ← stateField field s.getAppArgs[0]! unfoldShared
  if s.isAppOfArity ``Sem.St.mk 3 then
    return if field == ``Sem.St.heap then s.getAppArgs[1]! else s.getAppArgs[2]!
  if unfoldShared && s.isFVar then
    if let some value := (← s.fvarId!.getDecl).value? then return ← stateField field value unfoldShared
  mkAppM field #[state]

/-- An array in a local that is a row of a root occurrence, read from an
actual parent slot, in a loop body that stores. -/
private def rootRow (c : Context) (stores : Bool) (value : Expr) : Bool :=
  stores && c.facts.arrays.contains (key value) &&
    !c.facts.rootOccurrences.contains (key value) &&
    (c.facts.parents[key value]?.any fun parent =>
      parent.arrayIndex.isSome && parent.arraySlot.isSome &&
        c.facts.rootOccurrences.contains (key parent.raw))

/-- The schema of a loop point at this state: the locals the loop body leaves
alone, the point's varying scalars and, for a storing body, the heap's root
views, lengths, root paths and read and result origins. -/
private def pointSchema (c : Context) (state : Expr) (varyingNames : Array Name) (varying : Array Expr)
    (assigned : Std.HashSet String) (stores : Bool) (calls : Bool := false)
    (candidates : Array Expr := #[]) (fixedNames : Array Name := #[])
    (nulled : Std.HashSet String := {}) (heldAt : Std.HashMap String (Expr × Expr) := {})
    (freshNames : Std.HashMap String Expr := {}) (allocates : Bool := false)
    (base : Option LocalContext := none) (readAfter : Std.HashSet String := {})
    (cellsBody : Option Expr := none) :
    MetaM LoopSchema := do
  let some env := c.locals | throwError "loop needs the walk's local names"
  -- A fixed model handle can name an earlier content of a mutable row.
  -- Its existing length proof must survive replacing the current row view.
  -- The call interface bounds this inventory; no assignment history is kept.
  let mut lengthSeeds := #[]
  for argument in candidates do
    let model ← match c.facts.equations[key argument]? with
      | some same => whnfR (← inferType same).getAppArgs[2]!
      | none => whnfR argument
    if model.isAppOfArity ``Option.some 2 && c.facts.lengths.contains (key model.appArg!) then
      lengthSeeds := lengthSeeds.push model.appArg!
  -- A join point's values from the step that first calls it: those the call
  -- passes are the point's own arguments; a row with such an identity has a
  -- point address.
  let stepLocal := fun (e : Expr) => base.any fun lctx => (collectFVars {} e).fvarIds.any (!lctx.contains ·)
  let mut subst : Array (Expr × Nat) := #[]
  if base.isSome then
    for k in [:varying.size] do
      let a := varying[k]!.consumeMData
      if a.isFVar && stepLocal a && !subst.any (·.1 == a) then subst := subst.push (a,k)
  let mut bindings : Array (String × Expr) := #[]
  let mut varyingAt : Array (Nat × Nat) := #[]
  let mut aliases : Array (Nat × Expr) := #[]
  let mut nodes : Array LoopNode := #[]
  -- A reference local holding a child array of a root, which the model passes
  -- as its own varying snapshot: carried as a view with that model argument.
  let mut aliasViews : Array (Nat × Expr) := #[]
  -- A row of a root in a local the body keeps, which the model passes as a
  -- fixed handle: carried as a view of its own contents.
  let mut ownViews : Array (String × Expr) := #[]
  let mut maybes : Array LoopMaybe := #[]
  -- Reference locals the body sets only to fresh arrays: varying index,
  -- binding, name and value here.
  let mut freshAt : Array (Nat × Nat × String × Expr) := #[]
  let mut matched : Std.HashSet Nat := {}
  let mut seen : Std.HashSet String := {}
  for (irName,value) in env.bindings do
    if seen.contains irName then continue
    seen := seen.insert irName
    if let some v := varyingNames.findIdx? (· == Name.mkSimple irName) then
      matched := matched.insert v
      let scalar := (← reduce value).getAppFn.constName?.any
        (· ∈ [``Sem.Val.int,``Sem.Val.long,``Sem.Val.bool,``Sem.Val.byte,``Sem.Val.short,``Sem.Val.char])
      if !scalar then
        let carrier ← inferType varying[v]!
        let inst? ← try pure (some (← synthInstance (← mkAppM ``Sem.Abs #[carrier]))) catch _ => pure none
        if let some inst := inst? then
          if (← NodeReader.inspect? carrier inst).isSome then
            nodes := nodes.push {binding := bindings.size,var := v,carrier,inst}
            bindings := bindings.push (irName,value)
            continue
      -- A reference the body sets only to fresh arrays: its address varies.
      if !scalar && freshNames.contains irName && !nulled.contains irName && (stores || allocates) then
        freshAt := freshAt.push (v,bindings.size,irName,value)
        bindings := bindings.push (irName,value)
        continue
      -- A reference the body sets to null, not null here, whose model is a
      -- held reference: null or that model at every point.
      if !scalar && nulled.contains irName then
        let raw ← reduce value
        -- The held model as the point outside states it (a split's own
        -- argument names it by its equation).
        let model ← match c.facts.equations[key varying[v]!]? with
          | some known => pure (← inferType known).getAppArgs[2]!
          | none => pure varying[v]!
        let held ← whnfR model
        let null ← if raw.isAppOfArity ``Sem.Val.ref 1 then pure ((← reduce raw.appArg!).isAppOf ``Option.none)
          else pure false
        if !null && held.isAppOfArity ``Option.some 2 then
          maybes := maybes.push {var := v,binding := bindings.size,value,model}
          bindings := bindings.push (irName,value)
          continue
        -- Null here, at a join of the loop: the loop point's held value.
        if null && held.isAppOf ``Option.none then
          if let some (heldValue,heldModel) := heldAt[irName]? then
            maybes := maybes.push {var := v,binding := bindings.size,value := heldValue,model := heldModel}
            bindings := bindings.push (irName,heldValue)
            continue
      -- A row of a root the body stores into: its parent slot is carried.
      let child := rootRow c stores value
      if !scalar && child then
        aliasViews := aliasViews.push (v,key value)
        bindings := bindings.push (irName,value)
        continue
      if !scalar then
        -- A reference copy keeps its identity; its model is a fixed value.
        let mut model := varying[v]!
        if let some known := c.facts.equations[model.consumeMData]? then
          model := (← inferType known).getAppArgs[2]!
        aliases := aliases.push (v,model)
      else varyingAt := varyingAt.push (bindings.size,v)
      bindings := bindings.push (irName,value)
    else if !assigned.contains irName then
      -- A row of a root the model holds as a fixed handle, or that the rest
      -- of the method reads after the loop: carried as a view of its own
      -- contents with its parent slot.
      if (fixedNames.contains (Name.mkSimple irName) || readAfter.contains irName) && rootRow c stores value then
        ownViews := ownViews.push (irName,key value)
      bindings := bindings.push (irName,value)
  let mut roots : Array (Expr × Nat) := #[]
  for v in [:varyingNames.size] do
    if matched.contains v then continue
    if ← isDefEq (← inferType varying[v]!) (mkConst ``Unit) then continue
    let isRoot := match varyingNames[v]! with
      | .str .anonymous text => text.startsWith "#"
      | _ => false
    unless isRoot do throwError "no IR local for loop parameter {varyingNames[v]!}"
    roots := roots.push (varying[v]!,v)
  if !roots.isEmpty && !stores then throwError "loop varies a root it does not store"
  let statics ← stateField ``Sem.St.statics state
  let fixedHeap ← stateField ``Sem.St.heap state
  let mut schema : LoopSchema := {lengthSeeds,bindings,varying := varyingAt,statics,fixedHeap,heapVaries := stores || allocates,aliases,nodes,maybes}
  let mut facts := #[LoopFact.sim]
  for j in [:aliases.size] do facts := facts.push (.alias j)
  for j in [:nodes.size] do facts := facts.push (.node j)
  for j in [:maybes.size] do facts := facts.push (.maybe j)
  if stores || allocates then
    let some heapState := c.facts.heapState | throwError "loop heap needs its heap state"
    let heapStateType ← inferType heapState
    let slotBackType ← c.facts.slotBack.mapM inferType
    let staticsEqType ← c.facts.statics.staticsEq.mapM inferType
    schema := {schema with heapState := some heapStateType,staticsEq := staticsEqType,slotBack := slotBackType}
    facts := facts.push .heapState
    if staticsEqType.isSome then facts := facts.push .staticsEq
    if c.facts.slotBack.isSome then facts := facts.push .slotBack
    -- Fresh arrays: each one's view template and model argument; one held
    -- here gives up its root occurrence, which the point restates at its
    -- own address.
    let mut fresh : Array LoopFresh := #[]
    let mut freshRaws : Std.HashSet Expr := {}
    let mut removed : Std.HashSet Nat := {}
    if !freshAt.isEmpty then
      let occurrences ← ReferenceFrame.occurrences (some (← mkAppM ``Sem.Tv.HeapState.forest #[heapState]))
      let origin := if c.facts.originalArgsLocated.isSome then some c.method else none
      for (v,b,irName,value) in freshAt do
        let raw ← reduce value
        let handle ← optionCarrier varying[v]!
        unless handle.isAppOfArity ``JArray 1 do throwError "fresh loop local {irName} is not an array handle"
        let carrier := handle.appArg!
        let isNull ← if raw.isAppOfArity ``Sem.Val.ref 1 then pure ((← reduce raw.appArg!).isAppOf ``Option.none)
          else pure false
        if isNull then
          let model ← match c.facts.equations[key varying[v]!]? with
            | some known => pure (← inferType known).getAppArgs[2]!
            | none => pure varying[v]!
          unless (← whnfD model).isAppOf ``Option.none do
            throwError "fresh loop local {irName} is null with a held model"
          let inst ← synthInstance (mkApp (mkConst ``Sem.Abs) carrier)
          let elem := freshNames[irName]!
          fresh := fresh.push {
            var := v,binding := b,maybe := true,model := v,carrier := carrier
            inst := inst,elem := elem,origin := origin}
        else
          let some view := c.facts.arrays[key value]? <|> c.facts.arrays[key raw]? |
            throwError "fresh loop local {irName} has no view"
          let t := (← inferType view).getAppArgs
          -- Named by a varying root's model, else by the local's own.
          let model ← match ← roots.findM? (fun (term,_) => pure (term.consumeMData == t[5]!.consumeMData)) with
            | some (_,r) => pure r
            | none =>
              unless ← isDefEq t[5]! varying[v]! do throwError "fresh loop array {irName} has another model"
              pure v
          let some (index,_) := occurrences[key raw]? <|> occurrences[key value]? |
            throwError "fresh loop local {irName} is not a root occurrence"
          removed := removed.insert index
          freshRaws := ((freshRaws.insert (key value)).insert (key raw)).insert (key t[4]!)
          -- At a join point another arrival may hold it null.
          fresh := fresh.push {
            var := v,binding := b,maybe := base.isSome,model := model,carrier := t[0]!
            inst := t[1]!,elem := t[7]!,origin := origin}
      let mut kept := #[]
      let mut index := 0
      for root in ← rootList heapStateType.getAppArgs[6]! do
        unless removed.contains index do kept := kept.push root
        index := index + 1
      schema := {schema with roots := some (← mkListLit (mkConst ``Sem.Tv.LiveRoot) kept.toList)}
    let mut live : Std.HashSet Expr := {}
    for (raw,_) in c.facts.rootOccurrences.toArray do
      unless freshRaws.contains raw do live := live.insert raw
    let rootKeys := live
    for (_,value) in bindings do
      unless freshRaws.contains (key value) do live := live.insert (key value)
    -- A varying root's model names the array root view it belongs to.
    let rootModel := fun (t : Array Expr) => do
      let mut model := none
      let mut contents := false
      let aliasTerms ← aliasViews.mapM fun (v,_) => do
        let term := varying[v]!
        match c.facts.equations[term.consumeMData]? with
          | some known => pure ((← inferType known).getAppArgs[2]!,v)
          | none => pure (term,v)
      for (term,v) in roots ++ aliasTerms do
        if term.consumeMData == t[5]!.consumeMData then model := some v
        else
          -- The model call may pass the root as its contents.
          let passed ← whnfR term
          if passed.isAppOfArity ``Option.some 2 && passed.appArg!.consumeMData == t[9]!.consumeMData then
            model := some v
            contents := true
      return (model,contents)
    let rootArrays := liveKeyed c.facts.arrays rootKeys
    let mut arrayModels : Array Nat := #[]
    for group in rootArrays do
      if let (some v,_) ← rootModel (← inferType group.proof).getAppArgs then arrayModels := arrayModels.push v
    -- Objects carried by their rows: a varying object root, read as the
    -- loop's model argument, and, when the body calls, every live object
    -- (a callee may replace an argument's cells by others of equal abstraction),
    -- read as its model here. Their views are decoded at each point.
    let rowViews : BoundaryRows.Views := {
      arrays := c.facts.arrays,objects := c.facts.objects,scalarRows := c.facts.scalarRows
      rows := c.facts.rows,equations := c.facts.equations,fields := c.facts.fields}
    let rowAt := fun (carrier inst : Expr) (o : Array Expr) => mkAppOptM ``Sem.abstract
      #[some carrier,some inst,some c.doc,some o[0]!,some (mkConst ``Bool.false),some o[1]!,
        some (mkConst ``Bool.false)]
    let mut objectRoots : Array LoopObjectRoot := #[]
    for (term,v) in roots do
      if arrayModels.contains v then continue
      let carrier ← inferType term
      let some inst ← (try some <$> synthInstance (mkApp (mkConst ``Sem.Abs) carrier) catch _ => pure none) | continue
      for group in liveKeyed c.facts.objects rootKeys do
        if objectRoots.any fun r => r.keys.any group.keys.contains then continue
        let lhs ← rowAt carrier inst (← inferType group.proof).getAppArgs
        let attempt ← observing? do
          let (value,proof) ← BoundaryRows.read rowViews lhs
          let (value,proof) ← BoundaryRows.atModel rowViews lhs value proof term
          unless ← isDefEq value term do throwError "a different object model"
          pure proof
        if let some proof := attempt then
          objectRoots := objectRoots.push {keys := group.keys,rowType := ← inferType proof,model := some v}
          break
    -- A body that keeps every reference cell, holding an array local from
    -- before the loop that the point would not carry, keeps the entry's
    -- cells (`CellsKept`); an object that only locals the loop does not use
    -- hold is then not carried (a callee may write it; the point reaches it
    -- from its parent).
    let usedValues : Std.HashSet Expr := bindings.foldl (init := {}) fun acc (irName,value) =>
      if (fixedNames ++ varyingNames).contains (Name.mkSimple irName) then acc.insert (key value) else acc
    let mut provisional := rootKeys
    for (_,k) in aliasViews do provisional := provisional.insert k
    for (_,k) in ownViews do provisional := provisional.insert k
    let lacking := bindings.any fun (irName,value) =>
      fixedNames.contains (Name.mkSimple irName) && c.facts.arrays.contains (key value) &&
        !provisional.contains (key value)
    let cellsMode ← match cellsBody with
      | some body => if calls && lacking then CellsGraph.bodyKept c.doc body else pure false
      | none => pure false
    let dropped := fun (g : LoopKeyed) => cellsMode && !g.keys.any fun k => rootKeys.contains k || usedValues.contains k
    if calls then
      for group in liveKeyed c.facts.objects live do
        if objectRoots.any fun r => r.keys.any group.keys.contains then continue
        if dropped group then continue
        -- The object's carrier is its entry or call row's.
        let some (carrier,inst) ← c.facts.equations.toArray.findSomeM? fun (lhs,_) => do
            if lhs.isAppOfArity ``Sem.abstract 7 && group.keys.contains (key lhs.getAppArgs[5]!) then
              return some (lhs.getAppArgs[0]!,lhs.getAppArgs[1]!)
            return none
          | continue
        let lhs ← rowAt carrier inst (← inferType group.proof).getAppArgs
        let attempt ← observing? do
          let (value,proof) ← BoundaryRows.read rowViews lhs
          -- Named, where it is one, by the loop call's own model argument.
          for candidate in candidates do
            unless ← isDefEq (← inferType candidate) (← inferType value) do continue
            let (named,named') ← BoundaryRows.atModel rowViews lhs value proof candidate
            if ← isDefEq named candidate then return named'
          pure proof
        if let some proof := attempt then
          objectRoots := objectRoots.push {keys := group.keys,rowType := ← inferType proof,model := none}
    -- Arrays held in the fields of the other live objects are carried as
    -- views: their objects' fields are fixed at every point.
    let fixedObjects := (liveKeyed c.facts.objects live).filter fun g =>
      !objectRoots.any (fun r => r.keys.any g.keys.contains) && !dropped g
    let mut arrayKeys := rootKeys
    for (_,k) in aliasViews do arrayKeys := arrayKeys.insert k
    for (_,k) in ownViews do arrayKeys := arrayKeys.insert k
    for group in fixedObjects do
      let o := (← inferType group.proof).getAppArgs
      for ((list,_,_),field) in c.facts.fields.toArray do
        if list.consumeMData == o[4]!.consumeMData then
          arrayKeys := arrayKeys.insert (key (← inferType field).getAppArgs[6]!)
    for k in arrayKeys do live := live.insert k
    let mut views := #[]
    for group in liveKeyed c.facts.arrays arrayKeys do
      if group.keys.any freshRaws.contains then continue
      let t := (← inferType group.proof).getAppArgs
      let (model,contents) ← rootModel t
      let own := model.isNone && ownViews.any fun (_,k) => group.keys.contains k
      let proof ← loopView c.facts.equations group.proof (contents || own)
      let (anchor,_) ← ReferenceEval.lengthAnchor (evalFacts c) t[9]!
      views := views.push {keys := group.keys,view := proof,model,anchor,type := ← inferType proof,own}
    -- A fresh array null here is named by the one root without a view, if
    -- there is one, else by its own model.
    let unviewed := roots.filter fun (_,v) =>
      !(views.any (·.model == some v) || objectRoots.any (·.model == some v) || fresh.any (·.model == v))
    let nullFresh := (Array.range fresh.size).filter fun j => fresh[j]!.maybe
    if !nullFresh.isEmpty && !unviewed.isEmpty then
      unless nullFresh.size == 1 && unviewed.size == 1 do
        throwError "loop fresh arrays and roots without views do not pair"
      let (term,v) := unviewed[0]!
      unless ← isDefEq (← inferType term) (← inferType varying[fresh[nullFresh[0]!]!.var]!) do
        throwError "loop root {varyingNames[v]!} has another type than its fresh array"
      fresh := fresh.modify nullFresh[0]! fun f => {f with model := v}
    for (_,v) in roots do
      unless views.any (·.model == some v) || objectRoots.any (·.model == some v) || fresh.any (·.model == v) do
        throwError "loop root {varyingNames[v]!} has no root view"
    -- Each carried row: its view, its parent's view and its parent slot.
    let mut slots : Array LoopSlot := #[]
    let rows := aliasViews.map (fun (v,k) => (toString varyingNames[v]!,k,some v)) ++
      ownViews.map fun (name,k) => (name,k,none)
    for (name,k,v) in rows do
      let some childView := views.findIdx? (·.keys.contains k) |
        throwError "loop row {name} has no view"
      let t := views[childView]!.type.getAppArgs
      let stepRow := stepLocal t[4]! || stepLocal t[6]!
      -- A step's own row is named by its own contents; its model argument is
      -- only a handle of its length.
      if stepRow then
        let some handle := v | throwError "loop row {name} has no varying handle"
        views := views.modify childView fun w => {w with addr := some name,model := none,own := true,handle := some handle}
      unless stepRow || (views[childView]!.model == v && (v.isSome || views[childView]!.own)) do
        throwError "loop row {name} has another model"
      let some parent := c.facts.parents[k]? | throwError "loop row {name} has no parent"
      let (some index,some slot) := (parent.arrayIndex,parent.arraySlot) |
        throwError "loop row {name} has no parent slot"
      let some parentView := views.findIdx? (·.keys.contains (key parent.raw)) |
        throwError "loop row {name} has no parent view"
      let childRaw := (← inferType slot).getAppArgs[2]!.appArg!
      let childKeys := views[childView]!.keys
      if stepRow && stepLocal parent.raw then throwError "loop row {name} has a step's own parent"
      let slotFact : LoopSlot := {child := childKeys,childView,parent := parentView,parentRaw := parent.raw,index,childRaw}
      slots := slots.push slotFact
    let mut rowRaws : Std.HashSet Expr := {}
    for w in views do
      if w.addr.isSome then
        for k in w.keys do rowRaws := rowRaws.insert k
        rowRaws := rowRaws.insert (key w.type.getAppArgs[4]!)
    for j in [:views.size] do
      facts := facts.push (.view j)
      if (views[j]!.model.isSome || views[j]!.own) && views[j]!.addr.isNone then facts := facts.push (.length j)
      if views[j]!.handle.isSome then facts := facts.push (.handle j)
    for j in [:slots.size] do facts := facts.push (.slot j)
    -- A loop that calls decodes its objects at each point, so an array local
    -- held from before it, read through the model's fixed handle, has no view
    -- here. A body that keeps every reference cell keeps its entry's rows:
    -- the point carries `CellsKept` from the entry and restates the local.
    if cellsMode then
      schema := {schema with cells := true}
      facts := facts.push .cells
    let typed := fun (groups : Array LoopKeyed) => groups.mapM fun g => do
      return {g with type := ← inferType g.proof}
    -- An array local the loop neither uses nor carries keeps no path or
    -- origin: a move in the body may cover it, and after the loop it has no
    -- view to use one with.
    let used := varyingNames ++ fixedNames
    let mut pathLive := live
    for (irName,value) in bindings do
      let k := key value
      if !used.contains (Name.mkSimple irName) && c.facts.arrays.contains k &&
          !arrayKeys.contains k && !rootKeys.contains k then
        pathLive := pathLive.erase k
    let unfresh := fun (groups : Array LoopKeyed) => groups.filter fun g =>
      !g.keys.any freshRaws.contains && !g.keys.any rowRaws.contains
    let mut paths ← typed (unfresh (liveKeyed c.facts.rootPaths pathLive))
    let safe ← typed (unfresh (liveKeyed c.facts.readSafe pathLive))
    let origins ← typed (unfresh (liveKeyed c.facts.resultOrigins pathLive))
    -- At a point with fresh arrays, paths name their occurrence in the kept list.
    if !removed.isEmpty then
      let mut renumbered := #[]
      for g in paths do
        let some i ← getNatValue? (← reduce g.type.getAppArgs[3]!) | throwError "loop root path has no finite occurrence"
        if removed.contains i then continue
        let shift := removed.toArray.filter (· < i) |>.size
        renumbered := renumbered.push {g with type := setArg g.type 3 (mkNatLit (i - shift))}
      paths := renumbered
    let objects ← typed fixedObjects
    for j in [:paths.size] do facts := facts.push (.path j)
    for j in [:safe.size] do facts := facts.push (.safe j)
    for j in [:origins.size] do facts := facts.push (.origin j)
    for j in [:objects.size] do facts := facts.push (.object j)
    for j in [:objectRoots.size] do facts := facts.push (.rootRow j)
    for j in [:fresh.size] do facts := facts.push (.fresh j)
    schema := {schema with views,paths,safe,origins,objects,objectRoots,slots,fresh}
  return {schema with facts,subst}

/-- A point's motive: over the point's model arguments, locals and, for a
storing body, heap and root views, its hypotheses, then the given leaf. -/
private def pointMotive (c : Context) (schema : LoopSchema) (approxType varyingType : Expr)
    (leaf : Expr → Array Expr → Expr → MetaM Expr) : MetaM Expr := do
  let elements := schema.views.map fun v => (v.type.getAppArgs[0]!,v.addr.isSome)
  withLocalDeclD `approx approxType fun approx => do
    forallTelescope varyingType fun xs _ => do
      withLocalDeclD `locals (mkConst ``Sem.Locals) fun locals => do
        withHeapPoint schema.heapVaries elements (schema.fresh.map (·.carrier)) fun heap views addrs fs vars => do
          let (point,types) ← loopPoint c.doc schema xs locals heap views fs addrs
          withHypotheses types fun hs => do
            mkLambdaFVars #[approx] (← mkForallFVars (xs ++ #[locals] ++ vars ++ hs) (← leaf approx xs point))

/-- Empty contents of a carrier: a point value nothing is stated about. -/
private def emptyContents (carrier : Expr) : MetaM Expr := do
  let type ← whnfR (← mkAppM ``JArray #[carrier])
  unless type.isAppOfArity ``Subtype 2 do throwError "array contents are not a subtype"
  let nil ← mkAppOptM ``List.nil #[some carrier]
  let p := type.appArg!
  let proof := mkExpectedPropHint (← mkAppM ``Nat.zero_le #[mkNatLit 2147483647]) (p.beta #[nil])
  mkAppOptM ``Subtype.mk #[some (← inferType nil),some p,some nil,some proof]

/-- A fresh array's point values at this state: its local's address and
its view's storage and contents; placeholders where the local is null (its
facts are then `True`). -/
private def freshArgs (c : Context) (schema : LoopSchema) (f : LoopFresh) : MetaM (Expr × Expr × Expr) := do
  let some env := c.locals | throwError "fresh loop array needs the walk's local names"
  let name := schema.bindings[f.binding]!.1
  let some i := env.index[name]? | throwError "fresh loop array {name} is not a local"
  let value := env.bindings[i]!.2
  let raw ← reduce value
  if raw.isAppOfArity ``Sem.Val.ref 1 then
    if (← reduce raw.appArg!).isAppOfArity ``Option.some 2 then
      let some view := c.facts.arrays[key value]? <|> c.facts.arrays[key raw]? |
        throwError "fresh loop array {name} has no view"
      let t := (← inferType view).getAppArgs
      return (t[6]!,t[8]!,t[9]!)
  return (mkNatLit 0,← mkAppM ``Sem.Arr.i #[← emptyContents (mkConst ``JInt)],← emptyContents f.carrier)

/-- Apply a point's induction statement at this state: the model arguments,
the state's locals and heap, the current root views, then each hypothesis
resupplied from the walk's facts. -/
private def applyPoint (c : Context) (state : Expr) (schema : LoopSchema) (proof : Expr)
    (xs : Array Expr) : MetaM Expr := do
  let mut applied := mkAppN proof xs
  applied := mkApp applied (← mkAppM ``Sem.St.locals #[state])
  if schema.heapVaries then
    applied := mkApp applied (← mkAppM ``Sem.St.heap #[state])
    applied := mkApp applied (← mkAppM ``Sem.St.statics #[state])
    for view in schema.views do
      if let some name := view.addr then
        let (_,some current) ← localArray c name | throwError "loop point lacks its row {name}"
        let t := (← inferType current).getAppArgs
        applied := mkAppN applied #[t[6]!,t[8]!,t[9]!]
        continue
      let some current := keyed c.facts.arrays view.keys |
        throwError "loop point lacks its root view {← view.keys.mapM ppExpr}"
      let t := (← inferType current).getAppArgs
      applied := mkAppN applied #[t[8]!,t[9]!]
    for f in schema.fresh do
      let (addr,storage,contents) ← freshArgs c schema f
      applied := mkAppN applied #[addr,storage,contents]
  for fact in schema.facts do
    let type ← whnf (← inferType applied)
    unless type.isForall do throwError "invalid loop induction point"
    applied := mkApp applied (← loopFact c state schema fact type.bindingDomain!)
  return applied

/-- Two views of one raw value: their value arguments agree by definition. -/
private def sameRaw (pre post : Expr) (index : Nat) : MetaM Expr := do
  let v := (← inferType pre).getAppArgs[index]!
  unless ← isDefEq v (← inferType post).getAppArgs[index]! do throwError "views of different values"
  ClassFacts.refl v

/-- The element tag and length of a kept row: the earlier ones
(`ArrayFacts.kept_tag`, `ArrayFacts.kept_length`). A row read from
its parent's slot is also named by its post-call model, which the model's
re-read through that slot reaches (`model`); a decoded field's view has its
own model equations. -/
private def keptTag (c : Context) (preChild view raw kept : Expr) (equationsR lengthsR : IO.Ref (Std.HashMap Expr Expr))
    (model : Bool) : MetaM Unit := do
  let p := (← inferType preChild).getAppArgs
  let t := (← inferType view).getAppArgs
  let prior ← if ← isDefEq p[4]! raw then pure preChild else mkAppM ``Sem.Tv.ArrayFacts.at_identity #[preChild]
  -- The model's later reads of the row name it by its post-call model, at
  -- the spelling an indexed read key reduces it to.
  if model then
    let modelEq := mkAppN (mkConst ``Sem.Tv.ArrayFacts.modelEq) (t.push view)
    let reduced ← reduce t[5]!
    let atReduced := mkExpectedPropHint modelEq (← mkEq reduced (← inferType modelEq).getAppArgs[2]!)
    equationsR.modify fun eqs => (eqs.insert (key t[5]!) modelEq).insert (key reduced) atReduced
  let same ← ClassFacts.refl raw
  if let some tag ← observing? (mkAppM ``Sem.Tv.ArrayFacts.kept_tag #[kept,prior,view,same]) then
    let tag ← if let some known := c.facts.equations[key p[7]!]? then mkEqTrans tag known else pure tag
    equationsR.modify (·.insert (key t[7]!) tag)
  if let some length ← observing? (mkAppM ``Sem.Tv.ArrayFacts.kept_length #[kept,prior,view,same]) then
    let (_,anchored) ← ReferenceEval.lengthAnchor (evalFacts c) p[9]!
    let anchored ← mkEqTrans length anchored
    lengthsR.modify (·.insert (key t[9]!) anchored)

/-- A value's parent named by a field fact (a loop point keeps field facts,
not parents): an object view whose fields store it. -/
private def fieldParent? (c : Context) (raw : Expr) : MetaM (Option ReferencePath.Parent) := do
  for ((list,_,_),fv) in c.facts.fields.toArray do
    let f := (← inferType fv).getAppArgs
    unless ← isDefEq f[6]! raw do continue
    for (_,o) in c.facts.objects.toArray do
      let a := (← inferType o).getAppArgs
      unless a[4]!.consumeMData == list.consumeMData do continue
      let key ← mkAppM ``Prod.mk #[f[3]!,f[4]!]
      let slot ← mkAppM ``Sem.Tv.FieldFacts.stored #[fv]
      return some {raw := a[1]!,fieldKey := some key,fieldSlot := some slot,record := some o,field := some fv}
  return none

/-- A pre-call view naming `raw` as its identity by another spelling. -/
private def spellingOf? (c : Context) (raw : Expr) : MetaM (Option Expr) := do
  let raw ← whnfR raw
  unless raw.isAppOfArity ``Sem.Val.ref 1 do return none
  for (_,view) in c.facts.arrays.toArray do
    let p := (← inferType view).getAppArgs
    if (← whnfR p[4]!).isAppOf ``Sem.Val.ref then continue
    let identity ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
    if ← isDefEq (← inferType identity).getAppArgs[2]! raw then return some view
  return none

/-- A value's identity `raw = .ref (some n)` from its view's, at whichever
spelling the view states. -/
private def childIdentity (c : Context) (raw identity : Expr) : MetaM Expr := do
  let e := (← inferType identity).getAppArgs
  if ← isDefEq e[1]! raw then return identity
  if ← isDefEq e[2]! raw then return ← ClassFacts.refl raw
  let some eq := c.facts.rawEqs[key raw]? | throwError "no identity for a kept value"
  return eq

/-- A field slot restated to name its child by the child's raw spelling, which
later points and calls share (`toAddress : value = .ref (some n)`,
`identity : raw = .ref (some n)`). -/
private def slotAtRaw (slot raw toAddress identity : Expr) : MetaM Expr := do
  let value := (← inferType slot).getAppArgs[2]!.appArg!
  if ← isDefEq value raw then return slot
  let some_ ← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)]
  mkEqTrans slot (← mkCongrArg some_ (← mkEqTrans toAddress (← mkEqSymm identity)))

/-- Record a restated parent under the child's raw spelling and, where the
child's identity names it otherwise, under its canonical spelling, each with
its slot stated at that spelling (`slot` names the child by `raw`). -/
private def recordParent (parentsR : IO.Ref ReferencePath.Parents) (parent : ReferencePath.Parent)
    (raw slot identity : Expr) (field : Bool) : MetaM Unit := do
  let at_ := fun (slot : Expr) => if field then {parent with fieldSlot := some slot} else {parent with arraySlot := some slot}
  parentsR.modify (·.insert (key raw) (at_ slot))
  let canonical := (← inferType identity).getAppArgs[2]!
  if (← inferType identity).getAppArgs[1]!.consumeMData != raw.consumeMData then return
  let some_ ← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)]
  let slot' ← mkEqTrans slot (← mkCongrArg some_ identity)
  parentsR.modify (·.insert (key canonical) (at_ slot'))

/-- A slot's stored value as the child's address. -/
private def slotAddress (value identity : Expr) : MetaM Expr := do
  let e := (← inferType identity).getAppArgs
  if ← isDefEq value e[2]! then return ← ClassFacts.refl e[2]!
  if ← isDefEq value e[1]! then return identity
  throwError "slot holds another value"

/-- The post-call view of a live value without one, after a call whose
callee keeps every reference cell (`kept : CellsKept pre post`): its saved
parents lead to a post-call view, field by field (`field_after_kept`) and
element by element (`slot_after_kept`). Each parent is restated at its
post-call view, and the row's view is read from its parent as an element read
reads it. -/
private partial def keptView (c : Context) (kept : Expr) (goalR : IO.Ref MVarId)
    (arraysR objectsR : IO.Ref (Std.HashMap Expr Expr)) (fields : Std.HashMap (Expr × String × String) Expr)
    (parentsR : IO.Ref ReferencePath.Parents) (equationsR lengthsR : IO.Ref (Std.HashMap Expr Expr))
    (raw : Expr) (fuel : Nat) (climbing : Bool := false) : MetaM (Option (Expr × Bool)) := do
  if let some v := (← arraysR.get)[key raw]? then return some (v,true)
  if let some v := (← objectsR.get)[key raw]? then
    -- An object a row's parent chain passes through keeps its own slot in
    -- its parent, restated here for a later step to climb, and its view the
    -- earlier address (a point decodes its records at fresh ones).
    if climbing && fuel > 0 then
      if let some pre := c.facts.objects[key raw]? then
        if let some restated ← observing? do
            let identity ← childIdentity c raw (← mkAppM ``Sem.Tv.ObjectFacts.raw #[pre])
            let restated ← mkAppM ``Sem.Tv.ObjectFacts.at_same #[v,identity,identity]
            pure (restated,identity) then
          let canonical := (← inferType restated.2).getAppArgs[2]!
          objectsR.modify fun m => (m.insert (key raw) restated.1).insert (key canonical) restated.1
      if let some parent ← (do if let some p := c.facts.parents[key raw]? then pure (some p) else fieldParent? c raw) then
        if let (some _,some slot) := (parent.fieldKey,parent.fieldSlot) then
          if let some (postParent,false) ← keptView c kept goalR arraysR objectsR fields parentsR equationsR lengthsR
              parent.raw (fuel-1) true then
            (← goalR.get).withContext do
            if let (some preParent,some pre) := (c.facts.objects[key parent.raw]?,c.facts.objects[key raw]?) then
              if let some (identity,toAddress) ← observing? do
                  let identity ← childIdentity c raw (← mkAppM ``Sem.Tv.ObjectFacts.raw #[pre])
                  pure (identity,← slotAddress (← inferType slot).getAppArgs[2]!.appArg! identity) then
                if let some slot' ← observing? (mkAppM ``Sem.Tv.field_after_kept
                    #[kept,preParent,postParent,← sameRaw preParent postParent 1,slot,toAddress]) then
                  recordParent parentsR parent raw (← slotAtRaw slot' raw toAddress identity) identity true
    return some ((← objectsR.get)[key raw]?.getD v,false)
  -- An identity spelling of a value restated by its view's own spelling.
  if let some preChild ← spellingOf? c raw then
    let p := (← inferType preChild).getAppArgs
    if fuel > 0 then
      if let some (post,true) ← keptView c kept goalR arraysR objectsR fields parentsR equationsR lengthsR
          p[4]! (fuel-1) then
        let restated? ← (← goalR.get).withContext do
          observing? (mkAppM ``Sem.Tv.ArrayFacts.at_same
            #[post,← mkAppM ``Sem.Tv.ArrayFacts.raw #[preChild],← ClassFacts.refl raw])
        if let some restated := restated? then
          arraysR.modify (·.insert (key raw) restated)
          return some (restated,true)
  if fuel == 0 then return none
  let some parent ← (do if let some p := c.facts.parents[key raw]? then pure (some p) else fieldParent? c raw) |
    return none
  let some (postParent,isArray) ← keptView c kept goalR arraysR objectsR fields parentsR equationsR lengthsR
      parent.raw (fuel-1) true |
    return none
  (← goalR.get).withContext do
  -- The earlier identity of this value: an array's, or an object's.
  let (preChild,isObject) ← match c.facts.arrays[key raw]?,c.facts.objects[key raw]? with
    | some v,_ => pure (v,false)
    | none,some o => pure (o,true)
    | none,none => return none
  let identity ← mkAppM (if isObject then ``Sem.Tv.ObjectFacts.raw else ``Sem.Tv.ArrayFacts.raw) #[preChild]
  let some identity ← observing? (childIdentity c raw identity) | return none
  if isArray then
    if isObject then return none
    let (some index,some slot) := (parent.arrayIndex,parent.arraySlot) | return none
    let some preParent := c.facts.arrays[key parent.raw]? | return none
    let pre := (← inferType preParent).getAppArgs
    let tag ← match c.facts.equations[key pre[7]!]? with
      | some eq => pure (← inferType eq).getAppArgs[2]!
      | none => pure pre[7]!
    let isRef ← mkAppM ``Sem.Ty.isRef #[pre[7]!]
    let refTag ← if (← reduce isRef).isConstOf ``Bool.true then
        pure (mkExpectedPropHint (← ClassFacts.refl (mkConst ``Bool.true)) (← mkEq isRef (mkConst ``Bool.true)))
      else
        let some eq := c.facts.equations[key pre[7]!]? | return none
        let tagRef ← mkAppM ``Sem.Ty.isRef #[tag]
        unless (← reduce tagRef).isConstOf ``Bool.true do return none
        mkEqTrans (← mkCongrArg (mkConst ``Sem.Ty.isRef) eq)
          (mkExpectedPropHint (← ClassFacts.refl (mkConst ``Bool.true)) (← mkEq tagRef (mkConst ``Bool.true)))
    let some slot' ← observing? (mkAppM ``Sem.Tv.slot_after_kept #[kept,preParent,postParent,← sameRaw preParent postParent 4,refTag,slot]) |
      return none
    let canonical := (← inferType identity).getAppArgs[2]!
    parentsR.modify fun m => (m.insert (key raw) {parent with arraySlot := some slot'}).insert
      (key canonical) {parent with arraySlot := some slot'}
    let post := (← inferType postParent).getAppArgs
    let i ← mkAppM ``BitVec.toNat #[index]
    let childRaw := (← inferType slot').getAppArgs[2]!.appArg!
    let bound := mkAppN (mkConst ``Sem.Tv.array_slot_bound) (post ++ #[i,childRaw,postParent,slot'])
    let absSlot ← mkAppM ``Sem.Tv.array_slot_abs
      #[c.doc,post[3]!,post[8]!,post[9]!,index,bound,← mkAppM ``Sem.Tv.ArrayFacts.pairwise #[postParent]]
    -- The model's post-call read of this slot (`aaload_ok`), as an element read records it.
    if let some read ← observing? (mkAppM ``AchatesProof.Array.aaload_ok #[post[9]!,index,bound]) then
      let term ← ReferenceEval.modelKey (← inferType read).getAppArgs[1]!
      equationsR.modify (·.insert (key term) read)
    let some toAddress ← observing? (slotAddress childRaw identity) | return none
    let (goal,found) ← unpack (← goalR.get) absSlot
    goalR.set goal
    let view? ← goal.withContext do
      let (goal,parts) ← unpack goal found[1]!
      goalR.set goal
      goal.withContext do
        let same ← mkAppM ``Option.some.inj #[← mkEqTrans (← mkEqSymm parts[0]!) slot']
        let some facts ← observing? (mkAppM ``Sem.Tv.abs_array_facts
          #[c.doc,post[3]!,found[0]!,(← inferType parts[1]!).getAppArgs[2]!.appArg!,parts[1]!]) | return none
        let (goal,child) ← unpack goal facts
        goalR.set goal
        goal.withContext do
          let (goal,child) ← unpack goal child[1]!
          goalR.set goal
          goal.withContext do
            let (goal,child) ← unpack goal child[1]!
            goalR.set goal
            goal.withContext do
              let (goal,child) ← unpack goal child[1]!
              goalR.set goal
              goal.withContext do
                observing? (mkAppM ``Sem.Tv.ArrayFacts.at_same #[child[1]!,← mkEqTrans same toAddress,identity])
    let some view := view? | return none
    (← goalR.get).withContext do keptTag c preChild view raw kept equationsR lengthsR true
    arraysR.modify (·.insert (key raw) view)
    return some (view,true)
  else
    let (some fieldKey,some slot) := (parent.fieldKey,parent.fieldSlot) | return none
    let some preParent := c.facts.objects[key parent.raw]? | return none
    let some toAddress ← observing? (slotAddress (← inferType slot).getAppArgs[2]!.appArg! identity) | return none
    let some slot' ← observing? (mkAppM ``Sem.Tv.field_after_kept #[kept,preParent,postParent,← sameRaw preParent postParent 1,slot,toAddress]) |
      return none
    recordParent parentsR parent raw (← slotAtRaw slot' raw toAddress identity) identity true
    let postFields := (← inferType postParent).getAppArgs[4]!
    let k ← reduce fieldKey
    let .lit (.strVal cls) ← reduce k.getAppArgs[2]! | return none
    let .lit (.strVal name) ← reduce k.getAppArgs[3]! | return none
    let some fact := fields[(postFields,cls,name)]? | return none
    let w := (← inferType fact).getAppArgs[6]!
    let same ← mkAppM ``Option.some.inj
      #[← mkEqTrans (← mkEqSymm (← mkAppM ``Sem.Tv.FieldFacts.stored #[fact])) slot']
    let hw ← mkEqTrans same toAddress
    if isObject then
      -- An object child: its post-call record is the parent field's.
      let some view := (← objectsR.get)[key w]? | return none
      let some restated ← observing? (mkAppM ``Sem.Tv.ObjectFacts.at_same #[view,hw,identity]) | return none
      objectsR.modify (·.insert (key raw) restated)
      return some (restated,false)
    let some view := (← arraysR.get)[key w]? | return none
    let some restated ← observing? (mkAppM ``Sem.Tv.ArrayFacts.at_same #[view,hw,identity]) | return none
    keptTag c preChild restated raw kept equationsR lengthsR false
    arraysR.modify (·.insert (key raw) restated)
    return some (restated,true)

/-- At a loop point that keeps cells, an array local held from before the
loop that the point carries no view of: restated from its view at the loop's
entry, through its entry parents, against the point's decoded records, by the
point's `CellsKept` hypothesis (`keptView`). -/
private def pointKept (goal : MVarId) (c : Context) (facts : Facts) (kept : Expr)
    (locals : ReferenceEval.Locals) : MetaM (MVarId × Facts) := goal.withContext do
  let goalR ← IO.mkRef goal
  let arraysR ← IO.mkRef facts.arrays
  let objectsR ← IO.mkRef facts.objects
  let parentsR ← IO.mkRef facts.parents
  let equationsR ← IO.mkRef facts.equations
  let lengthsR ← IO.mkRef facts.lengths
  for (_,value) in locals.bindings do
    unless c.facts.arrays.contains (key value) && !facts.arrays.contains (key value) do continue
    let _ ← keptView c kept goalR arraysR objectsR facts.fields parentsR equationsR lengthsR value 64
  return (← goalR.get,{facts with
    arrays := ← arraysR.get,objects := ← objectsR.get,parents := ← parentsR.get,equations := ← equationsR.get
    lengths := ← lengthsR.get})

/-- Introduce a point's arguments and hypotheses in a step goal and build the
walk's context there: the generalized locals and, for a storing body, the
heap facts replaced by the point's hypotheses. -/
private def introPointAt (goal : MVarId) (c : Context) (schema : LoopSchema) (xs : Array Expr)
    (held : Array (Option Expr)) (freshHeld : Array (Option Expr) := #[])
    (handleHeld : Array (Option Expr) := #[]) :
    MetaM (Option (MVarId × Context × Expr × Array Expr)) := do
  let (localsId,goal) ← goal.intro `locals
  -- Each view's binders: its point address (a step's own row), storage and contents.
  let mut offsets := #[]
  let mut next := 2
  for v in schema.views do
    offsets := offsets.push next
    next := next + (if v.addr.isSome then 3 else 2)
  let (heapIds,goal) ← if schema.heapVaries then goal.introNP (next + 3*schema.fresh.size)
    else pure (#[],goal)
  let (hypIds,goal) ← goal.introNP schema.facts.size
  goal.withContext do
    let heap := if schema.heapVaries then some (mkFVar heapIds[0]!,mkFVar heapIds[1]!) else none
    let views := (Array.range schema.views.size).map fun j =>
      let o := offsets[j]! + (if schema.views[j]!.addr.isSome then 1 else 0)
      (mkFVar heapIds[o]!,mkFVar heapIds[o+1]!)
    let addrs := (Array.range schema.views.size).map fun j =>
      if schema.views[j]!.addr.isSome then some (mkFVar heapIds[offsets[j]!]!) else none
    let freshVars := (Array.range schema.fresh.size).map fun j =>
      let b := next + 3*j
      (mkFVar heapIds[b]!,mkFVar heapIds[b+1]!,mkFVar heapIds[b+2]!)
    let (point,types) ← loopPoint c.doc schema xs (mkFVar localsId) heap views freshVars addrs
    let hyps := hypIds.map mkFVar
    -- A fresh array that may not be null, and a row's handle: their `none`
    -- case is false.
    let handleViews := (Array.range schema.views.size).filter fun j => schema.views[j]!.handle.isSome
    for i in [:schema.facts.size] do
      let impossible : Bool := match schema.facts[i]! with
        | .fresh j => !schema.fresh[j]!.maybe && freshHeld[j]!.isNone
        | .handle j => (handleViews.idxOf? j).any fun h => handleHeld[h]!.isNone
        | _ => false
      if impossible then
        goal.assign (← mkFalseElim (← goal.getType) (mkExpectedPropHint hyps[i]! (mkConst ``False)))
        return none
    -- After the split the point's occurrences are a finite list.
    let rootsLit ← if schema.roots.isNone then pure none else do
      let some i := schema.facts.findIdx? (· matches .heapState) | throwError "fresh loop array needs the heap state"
      pure (some (← mkListLit (mkConst ``Sem.Tv.LiveRoot) (← rootList types[i]!.getAppArgs[6]!).toList))
    let names := types[0]!.getAppArgs[2]!
    let mut values := schema.bindings.map (atPoint schema xs ·.2)
    for node in schema.nodes do
      values := values.set! node.binding (← mkAppM ``Sem.Tv.LoopLocal.value
        #[mkFVar localsId,mkStrLit schema.bindings[node.binding]!.1])
    for (b,v) in schema.varying do
      let old ← reduce values[b]!
      values := values.set! b (← mkAppM old.getAppFn.constName! #[xs[v]!])
    for j in [:schema.fresh.size] do
      let value ← match freshHeld[j]! with
        | some _ => freshRaw freshVars[j]!.1
        | none => mkAppM ``Sem.Val.ref #[← mkAppOptM ``Option.none #[mkConst ``Nat]]
      values := values.set! schema.fresh[j]!.binding value
    -- A step's own row: its local holds the point address.
    let mut rowRaws : Array (Option Expr) := #[]
    for j in [:schema.views.size] do
      match schema.views[j]!.addr, addrs[j]! with
      | some name,some a =>
        let raw ← freshRaw a
        rowRaws := rowRaws.push (some raw)
        let some b := schema.bindings.findIdx? (·.1 == name) | throwError "loop row {name} is not a local"
        values := values.set! b raw
      | _,_ => rowRaws := rowRaws.push none
    let mut facts := {c.facts with lengthSeeds := schema.lengthSeeds}
    -- A local the body sets to null is null in one case of the point and its
    -- held value in the other, where the argument names the held model.
    for i in [:schema.facts.size] do
      let .maybe j := schema.facts[i]! | continue
      let m := schema.maybes[j]!
      match held[j]! with
      | none =>
        values := values.set! m.binding (← mkAppM ``Sem.Val.ref #[← mkAppOptM ``Option.none #[mkConst ``Nat]])
      | some y =>
        values := values.set! m.binding (atPoint schema xs m.value)
        let eq ← mkAppM ``Or.resolve_left #[hyps[i]!,← mkAppM ``Option.some_ne_none #[y]]
        let arg := (← inferType eq).getAppArgs[1]!
        facts := {facts with equations := facts.equations.insert (key arg) eq}
        let model ← whnfR m.model
        if model.isAppOfArity ``Option.some 2 then
          let inj ← mkAppM ``Option.some.inj #[mkExpectedPropHint eq (← mkEq arg model)]
          let lengthOf ← withLocalDeclD `held (← inferType y) fun z => do
            mkLambdaFVars #[z] (← mkAppM ``List.length #[← mkAppM ``Subtype.val #[z]])
          let (_,anchored) ← ReferenceEval.lengthAnchor (evalFacts c) model.appArg!
          facts := {facts with lengths := facts.lengths.insert (key y) (← mkEqTrans (← mkCongrArg lengthOf inj) anchored)}
    let mut index : Std.HashMap String Nat := {}
    for i in [:schema.bindings.size] do
      index := index.insert schema.bindings[i]!.1 i
    let locals : ReferenceEval.Locals := {
      names,sim := hyps[0]!,index
      bindings := (Array.range schema.bindings.size).map fun i => (schema.bindings[i]!.1,values[i]!)}
    for i in [:schema.facts.size] do
      if let .alias j := schema.facts[i]! then
        facts := {facts with equations := facts.equations.insert (key xs[schema.aliases[j]!.1]!) hyps[i]!}
    if schema.heapVaries then
      let mut arrays : Std.HashMap Expr Expr := {}
      let mut cellsHyp := none
      let mut lengths := facts.lengths
      let mut equations := facts.equations
      let mut paths : ReferenceOrigin.Paths := {}
      let mut safe : Std.HashMap Expr Expr := {}
      let mut origins : Std.HashMap Expr Expr := {}
      let mut objects : Std.HashMap Expr Expr := {}
      let mut rows := facts.rows
      let mut pointRows := #[]
      let mut state? := none
      let mut slots := none
      let mut viewHyps : Array (Option Expr) := Array.replicate schema.views.size none
      let mut parents : ReferencePath.Parents := {}
      let mut freshPaths := #[]
      let mut rowSlots : Array (Nat × Nat × Expr × Expr × Expr) := #[]
      let mut freshIndex := 0
      if let some lit := rootsLit then freshIndex := (← rootList lit).size - (freshHeld.filter (·.isSome)).size
      let mut allocated := c.facts.allocatedRoots.filter (· < freshIndex)
      for i in [:schema.facts.size] do
        let h := hyps[i]!
        match schema.facts[i]! with
        | .heapState =>
          state? := some (match rootsLit with
            | some lit => mkExpectedPropHint h (setArg types[i]! 6 lit)
            | none => h)
        | .staticsEq =>
          facts := {facts with statics := {facts.statics with staticsEq := some h}}
        | .fresh j =>
          let f := schema.fresh[j]!
          let some y := freshHeld[j]! | continue
          let (addr,_,contents) := freshVars[j]!
          let raw ← freshRaw addr
          let some heapStateType := schema.heapState | throwError "fresh loop array needs the heap state"
          let wanted ← freshFacts c.doc heapStateType heap.get!.1 xs f freshVars[j]! y
          let mut rest := mkExpectedPropHint h wanted
          let mut parts := #[]
          let count := 2 + (if f.origin.isSome then 1 else 0) + (if f.model != f.var then 1 else 0)
          for _ in [:count - 1] do
            parts := parts.push (mkProj ``And 0 rest)
            rest ← mkAppM ``And.right #[rest]
          parts := parts.push rest
          let view := parts[0]!
          arrays := arrays.insert (key raw) view
          let rawEq ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
          facts := {facts with rawEqs := facts.rawEqs.insert (key raw) rawEq}
          let row ← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[view]
          equations := equations.insert (key (← inferType row).getAppArgs[1]!) row
          safe := safe.insert (key raw) parts[1]!
          if f.origin.isSome then origins := origins.insert (key raw) parts[2]!
          if f.model != f.var then lengths := lengths.insert (key contents) parts[count - 1]!
          let some lit := rootsLit | throwError "fresh loop array needs its occurrence list"
          let root ← freshRoot addr
          let selected ← mkAppM ``getElem? #[lit,mkNatLit freshIndex]
          let occurrence := mkExpectedPropHint (← ClassFacts.refl selected) (← mkEq selected (← mkAppM ``Option.some #[root]))
          freshPaths := freshPaths.push (raw,← mkAppM ``Sem.Tv.rootPath_root #[c.doc,heap.get!.1,lit,mkNatLit freshIndex,root,occurrence])
          allocated := allocated.insert freshIndex
          freshIndex := freshIndex + 1
        | .slotBack => slots := some h
        | .slot j =>
          -- A carried row: its parent path, and the model's read of the row
          -- from the parent's contents by the slot.
          let s := schema.slots[j]!
          let (some pv,some cv) := (viewHyps[s.parent]!,viewHyps[s.childView]!) |
            throwError "loop row slot precedes its views"
          let slotIndex := atPoint schema xs s.index
          let (childKeys,childRaw) := match rowRaws[s.childView]! with
            | some raw => (#[key raw],raw)
            | none => (s.child,s.childRaw)
          let parent : ReferencePath.Parent := {raw := s.parentRaw,arrayIndex := some slotIndex,arraySlot := some h}
          for k in childKeys do parents := parents.insert k parent
          parents := parents.insert (key childRaw) parent
          let t := (← inferType pv).getAppArgs
          let i ← mkAppM ``BitVec.toNat #[slotIndex]
          if rowRaws[s.childView]!.isSome then rowSlots := rowSlots.push (s.childView,s.parent,i,childRaw,h)
          let bound := mkAppN (mkConst ``Sem.Tv.array_slot_bound) (t ++ #[i,childRaw,pv,h])
          let childAbs ← mkAppM ``Sem.Tv.ArrayFacts.abs #[cv]
          let childModel := (← inferType childAbs).getAppArgs[2]!.appArg!
          let elemModel := mkAppN (mkConst ``Sem.Tv.elem_model_of_slot)
            #[t[0]!,t[1]!,t[2]!,t[3]!,t[8]!,t[9]!,slotIndex,bound,← mkAppM ``Sem.Tv.ArrayFacts.pairwise #[pv],
              childRaw,childModel,h,childAbs]
          let read ← mkAppM ``AchatesProof.Array.aaload_ok #[t[9]!,slotIndex,bound]
          let read ← mkEqTrans read (← mkAppM ``congrArg
            #[← mkAppOptM ``JResult.ok #[some (← inferType childModel)],elemModel])
          let term ← ReferenceEval.modelKey (← inferType read).getAppArgs[1]!
          equations := equations.insert (key term) read
        | .view j =>
          viewHyps := viewHyps.set! j (some h)
          match rowRaws[j]! with
          | some raw => arrays := arrays.insert (key raw) h
          | none => for raw in schema.views[j]!.keys do arrays := arrays.insert raw h
          let rawEq ← mkAppM ``Sem.Tv.ArrayFacts.raw #[h]
          facts := {facts with rawEqs := facts.rawEqs.insert (key (← inferType rawEq).getAppArgs[1]!) rawEq}
          unless schema.views[j]!.own do
            let row ← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[h]
            equations := equations.insert (key (← inferType row).getAppArgs[1]!) row
        | .length j =>
          lengths := lengths.insert (key views[j]!.2) h
          facts := {facts with lengthSeeds := facts.lengthSeeds.push views[j]!.2}
        | .handle j =>
          -- The row's contents are as long as the model's handle.
          let some hIndex := handleViews.idxOf? j | throwError "loop row has no handle"
          let some y := handleHeld[hIndex]! | continue
          let wanted ← mkEq (← lengthOf views[j]!.2) (← lengthOf y)
          lengths := lengths.insert (key views[j]!.2) (mkExpectedPropHint h wanted)
          facts := {facts with lengthSeeds := facts.lengthSeeds.push y}
        | .path j =>
          let h := match rootsLit with
            | some lit => mkExpectedPropHint h (setArg types[i]! 2 lit)
            | none => h
          for raw in schema.paths[j]!.keys do paths := paths.insert raw h
        | .safe j => for raw in schema.safe[j]!.keys do safe := safe.insert raw h
        | .origin j => for raw in schema.origins[j]!.keys do origins := origins.insert raw h
        | .object j => for raw in schema.objects[j]!.keys do objects := objects.insert raw h
        | .rootRow _ =>
          let lhs := (← inferType h).getAppArgs[1]!
          equations := equations.insert (key lhs) h
          if let some k ← BoundaryRows.rowKey? lhs then rows := rows.insert k h
          pointRows := pointRows.push h
        | .cells => cellsHyp := some h
        | .sim | .alias _ | .node _ | .maybe _ => pure ()
      for (raw,path) in freshPaths do paths := paths.insert (key raw) path
      -- A step's own row: its path and origins are its parent's, through its slot.
      for (child,parentView,i,childRaw,slot) in rowSlots do
        let some pv := viewHyps[parentView]! | throwError "loop row has no parent view"
        let t := (← inferType pv).getAppArgs
        let elementArgs := #[t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,i,childRaw,pv,slot]
        let parentKeys := schema.views[parentView]!.keys.push (key t[4]!)
        if let some path := parentKeys.findSome? (paths[·]?) then
          paths := paths.insert (key childRaw) (← mkAppM ``Sem.Tv.RootPath.element (#[path] ++ elementArgs))
        if let some parentSafe := parentKeys.findSome? (safe[·]?) then
          safe := safe.insert (key childRaw) (← mkAppM ``Sem.Tv.ReadSafe.element (#[parentSafe] ++ elementArgs))
        if let some origin := parentKeys.findSome? (origins[·]?) then
          origins := origins.insert (key childRaw) (← mkAppM ``Sem.Tv.ResultOrigin.element (#[origin] ++ elementArgs))
        let _ := child
      let some heapState := state? | throwError "loop step lost its heap state"
      -- The kept objects' field slots at the point: typed by the point's heap,
      -- named by their unchanged stored values.
      let typedPoint ← mkAppM ``Sem.Tv.HeapState.typed #[heapState]
      let mut fields : Std.HashMap (Expr × String × String) Expr := {}
      for ((list,cls,name),oldField) in c.facts.fields.toArray do
        for (_,view) in objects.toArray do
          let o := (← inferType view).getAppArgs
          unless o[4]!.consumeMData == list.consumeMData do continue
          let attempt ← observing? do
            let field ← ReferenceEval.typedSlot c.doc {heapTyped := some typedPoint} view (mkStrLit cls) (mkStrLit name)
              (some (← mkAppM ``Sem.Tv.FieldFacts.stored #[oldField]))
            let same ← mkAppM ``Option.some.inj
              #[← mkAppM ``Eq.trans #[← mkEqSymm (← mkAppM ``Sem.Tv.FieldFacts.stored #[field]),
                ← mkAppM ``Sem.Tv.FieldFacts.stored #[oldField]]]
            mkAppM ``Sem.Tv.FieldFacts.value_eq #[field,(← inferType oldField).getAppArgs[6]!,same]
          if let some field := attempt then fields := fields.insert (list,cls,name) field
          break
      facts := {facts with
        heapState := some heapState
        entryForest := some (← mkAppM ``Sem.Tv.HeapState.forest #[heapState])
        heapTyped := some (← mkAppM ``Sem.Tv.HeapState.typed #[heapState])
        heapDomain := none
        slotBack := slots
        arrays,lengths,equations,objects,fields,rows,pointRows
        rootPaths := paths,readSafe := safe,resultOrigins := origins
        parents,callReadiness := {},nestedAllocations := {},objectAllocations := {}
        heapChanged := true,cells := cellsHyp}
      if rootsLit.isSome then
        facts := {facts with
          allocatedRoots := allocated
          rootOccurrences := ← ReferenceFrame.occurrences facts.entryForest}
    for i in [:schema.facts.size] do
      if let .node _ := schema.facts[i]! then
        let tagged := hyps[i]!
        let raw := (← inferType tagged).getAppArgs[1]!
        facts := {facts with tags := (facts.tags.insert (key raw) tagged).insert (key (← reduce raw)) tagged}
    return some (goal,{c with facts,locals := some locals,loopEntry := if facts.cells.isSome then some c.facts else none},
      point,xs)

/-- Introduce a point's arguments, then split it on each local the body sets
to null: one point per case of its model argument. -/
private def introPoints (goal : MVarId) (c : Context) (schema : LoopSchema) (varyCount : Nat) :
    MetaM (Array (MVarId × Context × Expr × Array Expr)) := do
  let (xIds,goal) ← goal.introNP varyCount
  let mut variants : Array (MVarId × Array Expr × Array (Option Expr)) := #[(goal,xIds.map mkFVar,#[])]
  for m in schema.maybes do
    let mut next := #[]
    for (g,xs,held) in variants do
      let x := xs[m.var]!
      let carrier ← g.withContext (optionCarrier x)
      let subgoals ← g.cases x.fvarId!
      for sg in subgoals do
        let mut xs' := xs.map sg.subst.apply
        if sg.ctorName == ``Option.some then
          let y := sg.fields[0]!
          xs' := xs'.set! m.var (← sg.mvarId.withContext (mkAppM ``Option.some #[y]))
          next := next.push (sg.mvarId,xs',held.push (some y))
        else
          xs' := xs'.set! m.var (← mkAppOptM ``Option.none #[carrier])
          next := next.push (sg.mvarId,xs',held.push none)
    variants := next
  -- A local the body sets to fresh arrays, and a step's own row's handle:
  -- one point per case of the argument.
  let handles := schema.views.filterMap (·.handle)
  let vars := schema.fresh.map (·.var) ++ handles
  let mut split : Array (MVarId × Array Expr × Array (Option Expr) × Array (Option Expr)) :=
    variants.map fun (g,xs,held) => (g,xs,held,#[])
  for var in vars do
    let mut next := #[]
    for (g,xs,held,caseHeld) in split do
      let x := xs[var]!
      let carrier ← g.withContext (optionCarrier x)
      let subgoals ← g.cases x.fvarId!
      for sg in subgoals do
        let mut xs' := xs.map sg.subst.apply
        if sg.ctorName == ``Option.some then
          let y := sg.fields[0]!
          xs' := xs'.set! var (← sg.mvarId.withContext (mkAppM ``Option.some #[y]))
          next := next.push (sg.mvarId,xs',held,caseHeld.push (some y))
        else
          xs' := xs'.set! var (← mkAppOptM ``Option.none #[carrier])
          next := next.push (sg.mvarId,xs',held,caseHeld.push none)
    split := next
  split.filterMapM fun (g,xs,held,caseHeld) =>
    introPointAt g c schema xs held (caseHeld.extract 0 schema.fresh.size)
      (caseHeld.extract schema.fresh.size caseHeld.size)

/-- An indexed physical view at this exact heap can read a complete row.
Use that checked model equality instead of introducing another existential
address/field witness for the same read. A missing view or reader retains
the ordinary decoder; no model payload selects a heap identity. -/
private def currentRowFacts? (facts : Facts) (row : Expr) : MetaM (Option Facts) := do
  let t ← inferType row
  unless t.isAppOfArity ``Eq 3 do return none
  let a := t.getAppArgs
  unless a[1]!.isAppOfArity ``Sem.abstract 7 do return none
  let q := a[1]!.getAppArgs
  let raw := key (← reduce q[5]!)
  let view? := facts.arrays[raw]? <|> facts.objects[raw]?
  let some view := view? | return none
  let v ← inferType view
  let heap := v.getAppArgs[if v.isAppOf ``Sem.Tv.ArrayFacts then 3 else 0]!
  unless ← isDefEq heap q[3]! do return none
  let some (_,proof) ← observing? (BoundaryRows.read
    {arrays := facts.arrays,objects := facts.objects,fields := facts.fields,rows := facts.rows,
      scalarRows := facts.scalarRows,equations := facts.equations} a[1]!) | return none
  let result ← reduce a[2]!
  unless result.isAppOfArity ``Option.some 2 do return none
  let same ← mkAppM ``Option.some.inj #[← mkEqTrans (← mkEqSymm row) proof]
  return some {facts with equations := facts.equations.insert (key result.appArg!) same}

/-- Decode the views of the objects a loop point carries by their rows, at the
point's heap with its typing, as a call's output rows are decoded. -/
private def decodeRows (goal : MVarId) (c : Context) : TacticM (MVarId × Context) := do
  if c.facts.pointRows.isEmpty then return (goal,c)
  let some typed := c.facts.heapTyped | throwError "loop point rows need the point's heap typing"
  setGoals [goal]
  let mut facts := {c.facts with pointRows := #[]}
  for row in c.facts.pointRows do
    if let some reused ← (← getMainGoal).withContext (currentRowFacts? facts row) then
      facts := reused
      continue
    let decoded ← (← getMainGoal).withContext do
      let equation := (← inferType row).getAppArgs
      let a := equation[1]!.getAppArgs
      let model ← reduce equation[2]!
      unless model.isAppOfArity ``Option.some 2 do throwError "loop point row has no model value"
      let descriptor ← mkAppOptM ``Sem.Abs.descr #[some a[0]!,some a[1]!]
      let ty ← reduce (← mkAppM ``Sem.Descr.ty #[descriptor])
      EntryViews.buildFacts a[2]! a[3]! typed ty a[5]! model.appArg! row
    facts ← (← getMainGoal).withContext do
      let mut facts := facts
      for proof in decoded.equations do
        let type ← inferType proof
        facts := {facts with equations := facts.equations.insert (key type.getAppArgs[1]!) proof}
        if let some index ← BoundaryRows.scalarKey? type.getAppArgs[1]! then
          facts := {facts with scalarRows := facts.scalarRows.insert index proof}
        if let some index ← BoundaryRows.rowKey? type.getAppArgs[1]! then
          facts := {facts with rows := facts.rows.insert index proof}
      for view in decoded.tags do
        facts := {facts with tags := facts.tags.insert (key (← inferType view).getAppArgs[1]!) view}
      -- The decoded views are kept across the body's stores and allocations,
      -- at their raw spellings and identities.
      for view in decoded.arrays do
        let a := (← inferType view).getAppArgs
        let raw ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
        let identity ← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view]
        let canonical := key (← inferType raw).getAppArgs[2]!
        let arrays := (facts.arrays.insert (key a[4]!) view).insert canonical identity
        facts := {facts with arrays}
      for view in decoded.objects do
        let a := (← inferType view).getAppArgs
        let raw ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
        let identity ← mkAppM ``Sem.Tv.ObjectFacts.at_identity #[view]
        let canonical := key (← inferType raw).getAppArgs[2]!
        let objects := (facts.objects.insert (key a[1]!) view).insert canonical identity
        facts := {facts with objects}
      for view in decoded.fields do
        let a := (← inferType view).getAppArgs
        let .lit (.strVal cls) ← reduce a[3]! | throwError "nonliteral loop point field class"
        let .lit (.strVal name) ← reduce a[4]! | throwError "nonliteral loop point field name"
        facts := {facts with fields := facts.fields.insert (a[2]!,cls,name) view}
      pure facts
  facts ← (← getMainGoal).withContext do
    -- Newly decoded field values need their containing-root paths before a
    -- later store frames them. Keep paths the point already chose (in
    -- particular, a moved value's own root occurrence).
    let derived ← ReferenceOrigin.fields facts.rootPaths facts.objects facts.fields
    let mut paths := facts.rootPaths
    for (raw,path) in derived.toArray do
      unless paths.contains raw do paths := paths.insert raw path
    return {facts with rootPaths := paths}
  return (← getMainGoal,{c with facts})

/-- Decode a loop point's rows; at a point that keeps cells, then restate the
entry's rows against the decoded views (`pointKept`). -/
private def decodePointRows (goal : MVarId) (c : Context) : TacticM (MVarId × Context) := do
  let (goal,c) ← decodeRows goal c
  let (some entry,some kept,some locals) := (c.loopEntry,c.facts.cells,c.locals) | return (goal,c)
  let (goal,facts) ← pointKept goal {c with facts := entry} c.facts kept locals
  return (goal,{c with facts,loopEntry := none})

/-- Decode only nullable array rows consumed by this successful check. -/
@[noinline] private def decodeCheckedArrays (goal : MVarId) (c : Context) (state place op checkedFact : Expr) :
    TacticM (MVarId × Context) := goal.withContext do
  let (raw,_) ← expression c state (mkApp (mkConst ``Sem.Ir.Expr.load) place)
  let mut strictRows := #[]
  for (_,row) in c.facts.rows.toArray do
    let t ← inferType row
    unless t.isAppOfArity ``Eq 3 do continue
    let term := t.getAppArgs[1]!
    let result := t.getAppArgs[2]!
    unless term.isAppOfArity ``Sem.abstract 7 && result.isAppOfArity ``Option.some 2 do continue
    let r := term.getAppArgs
    unless (← reduce r[4]!).isConstOf ``Bool.true do continue
    let descriptor ← mkAppOptM ``Sem.Abs.descr #[some r[0]!,some r[1]!]
    let ty ← reduce (← mkAppM ``Sem.Descr.ty #[descriptor])
    unless ty.isAppOfArity ``Sem.Ty.arr 1 do continue
    let some identity ← indexedRawEq? c.facts r[5]! raw | continue
    unless ← isDefEq result.appArg! op.appArg! do continue
    let atRaw ← withLocalDeclD `raw (mkConst ``Sem.Val) fun value =>
      mkLambdaFVars #[value] (mkAppN term.getAppFn (r.set! 5 value))
    let row ← mkEqTrans (← mkEqSymm (← mkCongrArg atRaw identity)) row
    strictRows := strictRows.push (← mkAppM ``Sem.Tv.nullable_array_checked
      #[r[2]!,r[3]!,raw,r[6]!,result.appArg!,row,checkedFact])
  decodeRows goal {c with facts := {c.facts with pointRows := strictRows}}

/-- Keep a successful check's two spellings and decode only its consumed
nullable array row. Kept outside the large mutually recursive node walker. -/
@[noinline] private def afterChecked (goal : MVarId) (c : Context)
    (state stmt op original checkedFact : Expr) : TacticM (MVarId × Context) := goal.withContext do
  let modelFact := mkExpectedPropHint checkedFact
    (← mkEq original (← inferType checkedFact).getAppArgs[2]!)
  let facts := {c.facts with equations :=
    (c.facts.equations.insert (key op) checkedFact).insert (key original) modelFact}
  let c := {c with facts}
  if stmt.isAppOf ``Sem.Ir.Stmt.checkNonnull then
    decodeCheckedArrays goal c state stmt.getAppArgs[0]! op checkedFact
  else pure (goal,c)

/-- A narrowed null check consumes its own current source row and the
ordered branch certificate, then decodes exactly the requested target row. -/
private def decodeNarrowedCheck (goal : MVarId) (c : Context) (state place model : Expr) :
    TacticM (MVarId × Context) := goal.withContext do
  let head ← ReferenceEval.modelHead model
  unless head.isAppOfArity ``Bind.bind 6 do return (goal,c)
  let op := head.getAppArgs[4]!
  unless op.isAppOfArity ``Java.checkNonnull 2 do return (goal,c)
  let (raw,_) ← expression c state (mkApp (mkConst ``Sem.Ir.Expr.load) place)
  let some view := c.facts.tags[key raw]? | return (goal,c)
  unless (← inferType view).getAppArgs[2]!.consumeMData.headBeta.isAppOfArity ``Option.map 4 do return (goal,c)
  let carrier ← NodeReader.sourceCarrier view
  if ← isDefEq carrier (← inferType op.appArg!) then return (goal,c)
  let index ← NodeReader.modelKey view
  let some restriction := c.facts.nodeRestrictions[index]? | return (goal,c)
  let some source := c.facts.rows[(carrier,key (← reduce raw))]? | return (goal,c)
  let a := (← inferType source).getAppArgs[1]!.getAppArgs
  unless ← isDefEq a[3]! (← mkAppM ``Sem.St.heap #[state]) do return (goal,c)
  let some reader ← NodeReader.inspect? a[0]! a[1]! | return (goal,c)
  let current ← NodeReader.tagged reader source
  let some before ← nodeViewAtHeap c.facts a[3]! view | return (goal,c)
  let restriction ← NodeReader.restrictionAt before current restriction
  let mut candidates := #[current,view]
  if let some entry ← entryNodeView c.facts raw carrier then candidates := candidates.push entry
  let mut projected := none
  for candidate in candidates do
    if let some term ← NodeReader.projectionAt candidate current op.appArg! then
      projected := some term
      break
  let some requested := projected | return (goal,c)
  let row ← NodeReader.narrow current source requested restriction
  let restrictions := c.facts.nodeRestrictions.insert (← NodeReader.modelKey current) restriction
  let c := {c with facts := {c.facts with nodeRestrictions := restrictions}}
  let (goal,c) ← decodeRows goal {c with facts := {c.facts with pointRows := #[row]}}
  goal.withContext do
    let some equation := c.facts.equations[key requested]? | return (goal,c)
    let some rebuilt ← NodeReader.rebuildProjection? current requested equation restriction | return (goal,c)
    let source := (← inferType rebuilt).getAppArgs[1]!
    return (goal,{c with facts := {c.facts with equations := c.facts.equations.insert (key source) rebuilt}})

private def exec (c : Context) (state body : Expr) (k : Kont) : MetaM Expr :=
  pure (mkAppN (mkConst ``Sem.Tv.WithCalls.exec) #[c.output,c.doc,c.calls,c.method,state,body,kontExpr k])

private def args (c : Context) (state : Expr) : Array Expr := #[c.doc,c.calls,c.method,state]

/-- Bound concrete local-update histories using the actual `Sim` witness.
Only locals are generalized: the heap, statics and all indexed facts remain
those of the same state. Short paths retain their concrete continuation. -/
private def abstractLocals (goal : MVarId) (c : Context) (state compl model : Expr) (k : Kont) :
    MetaM (MVarId × Context × Expr) := goal.withContext do
  unless state.consumeMData.isAppOfArity ``Sem.St.bind 3 do return (goal,c,state)
  let some env := c.locals | return (goal,c,state)
  if c.lastLocalState.any (fun seen => seen.equal state) then return (goal,c,state)
  if c.localSteps < 8 then
    return (goal,{c with localSteps := c.localSteps + 1,lastLocalState := some state},state)
  -- Array-view retention uses the exact shared-state projection as its key.
  let heap ← stateField ``Sem.St.heap state false
  let statics ← stateField ``Sem.St.statics state false
  let predicate ← withLocalDeclD `state (mkConst ``Sem.St) fun point => do
    mkLambdaFVars #[point] (← target c (mkApp2 (kontExpr k) point compl) model)
  let next ← refine goal (← mkAppM ``Sem.sim_locals #[c.doc,state,env.names,predicate,env.sim])
  let (locals,next) ← next.intro `tvLocals
  next.withContext do
    let point ← mkAppM ``Sem.St.mk #[mkFVar locals,heap,statics]
    let simType ← mkAppM ``Sem.Sim #[c.doc,point,env.names]
    let next ← next.change (mkForall `sim .default simType (mkApp predicate point))
    let (sim,next) ← next.intro `tvSim
    let c := {c with locals := some {env with sim := mkFVar sim}
                     localSteps := 0, lastLocalState := some point}
    return (next,c,point)

private def kind (stmt : Expr) : String :=
  match stmt.getAppFn.constName!.getString! with
  | "ret" => "return" | "ite" => "if" | "brk" => "break" | "cont" => "continue"
  | "checkNonnull" => "check.nonnull" | "checkIndex" => "check.index" | "checkNewsize" => "check.newsize"
  | "checkDivisor" => "check.divisor" | k => k

/-- Build only the terminal's requested relation from indexed facts and
its exact scalar equalities. Current invariant facts must occur in the output
relation to contribute to the proof; they are not assumed implicitly. -/
private partial def successful (c : Context) (out model relation : Expr) : MetaM Expr := do
  if c.rel.isAppOfArity ``Sem.Tv.Reference.HeapResultRel 6 then
    let r := c.rel.getAppArgs
    let ordinary := mkAppN (mkConst ``Sem.Tv.Reference.ResultRel) r
    let rows ← successful {c with rel := ordinary} out model (mkApp2 ordinary out model)
    let some typed := c.facts.heapTyped | throwError "callee result needs its actual post-heap typing"
    let domain ← if let some state := c.facts.heapState then mkAppM ``Sem.Tv.HeapState.domain #[state]
      else if let some domain := c.facts.heapDomain then pure domain
      else throwError "callee result needs its actual allocation-domain certificate"
    let proof ← mkAppM ``And.intro #[rows,← mkAppM ``And.intro #[typed,domain]]
    unless ← isDefEq (← inferType proof) relation do throwError "callee heap facts have different entry or output identities"
    return proof
  if let some related := c.facts.callResult then
    let relatedType ← inferType related
    -- A caller with indexed entry facts can build its own boundary below.
    -- Avoid unfolding that boundary just to try another method's shortcut.
    let tryShortcut := if c.facts.entryForest.isSome &&
        relatedType.isAppOfArity ``Sem.Tv.Reference.ResultRel 8 &&
        c.rel.isAppOfArity ``Sem.Tv.Reference.ResultRel 6 then
      match relatedType.getAppArgs[3]!.consumeMData,c.rel.getAppArgs[3]!.consumeMData with
      | .lit (.strVal callee),.lit (.strVal caller) => callee == caller
      | _,_ => true
    else true
    if tryShortcut then
      if ← isDefEq relatedType relation then return related
    if c.rel.isAppOfArity ``Sem.Tv.Reference.ResultRel 6 && c.facts.entryForest.isNone then
      throwError "reference call needs its caller heap-state transport"
  -- The production result boundary already has indexed entry/current facts.
  -- Normalizing its heap and model as a proposition key would revisit every
  -- earlier store, before the goal-directed component reader can use them.
  if c.rel.isAppOfArity ``Sem.Tv.Reference.ResultRel 6 then
    if let (some forest,some args) := (c.facts.entryForest,c.facts.entryArgs) then
      let r := c.rel.getAppArgs
      let ctor ← mkAppM ``Sem.isCtor #[c.method]
      let ret ← mkAppM ``Sem.Ir.Ret.ty #[← mkAppM ``Sem.Ir.Method.ret #[c.method]]
      let reference ← mkAppM ``Sem.Ty.isRef #[ret]
      if !(← reduce r[4]!).isAppOf ``List.nil || c.facts.heapChanged ||
          (← reduce ctor).isConstOf ``Bool.true || (← reduce reference).isConstOf ``Bool.true then
        let some slots := c.facts.slotBack | throwError "updated heap needs its read-slot provenance"
        let typed ← if let some state := c.facts.heapState then
            some <$> mkAppM ``Sem.Tv.HeapState.typed #[state] else pure c.facts.heapTyped
        let domain ← if let some state := c.facts.heapState then
            some <$> mkAppM ``Sem.Tv.HeapState.domain #[state] else pure c.facts.heapDomain
        return ← UpdatedBoundary.build c.doc c.method c.rel out model forest args slots
          {arrays := c.facts.arrays,objects := c.facts.objects,scalarRows := c.facts.scalarRows,rows := c.facts.rows,
            equations := c.facts.equations,fields := c.facts.fields,tags := c.facts.tags,
            nodeRestrictions := c.facts.nodeRestrictions}
          {arrays := c.facts.entryArrays,objects := c.facts.entryObjects,scalarRows := c.facts.scalarRows,
            rows := c.facts.entryRows,
            equations := c.facts.equations.fold (init := c.facts.entryEquations)
              fun m k v => if m.contains k then m else m.insert k v,fields := c.facts.entryFields}
          c.facts.resultOrigins c.facts.receiverSound typed c.facts.rootPaths domain c.facts.immutableRows
          c.facts.methodSelected
      return ← ReferenceBoundary.build c.doc c.method c.rel out model forest args c.facts.methodSelected
  if let some proof := c.facts.propositions[← propositionKey relation]? then return proof
  if relation.isAppOf ``Sem.Tv.Forest then
    if let some proof := c.facts.entryForest then
      if ← isDefEq (← inferType proof) relation then return proof
  if relation.isAppOf ``Sem.Heap.typed then
    if let some proof := c.facts.heapTyped then
      if ← isDefEq (← inferType proof) relation then return proof
  if relation.isAppOf ``Sem.Tv.DomainExtends then
    if let some proof := c.facts.heapDomain then
      if ← isDefEq (← inferType proof) relation then return proof
  let type ← reduce relation
  if type.isConstOf ``True then return mkConst ``True.intro
  if type.isAppOfArity ``Eq 3 then
    let proof ← ClassFacts.refl type.getAppArgs[1]!
    unless ← isDefEq (← inferType proof) type do throwError "successful result equality does not hold"
    return proof
  if type.isAppOfArity ``And 2 && !c.rel.isAppOfArity ``Sem.Tv.Reference.ResultRel 6 then
    return ← mkAppM ``And.intro
      #[← successful c out model type.getAppArgs[0]!,← successful c out model type.getAppArgs[1]!]

  throwError "missing successful output relation"

/-- Normalize a terminal's pure selector by the same operand-only rule used
before a call. No remaining model or proof is part of the selector equation. -/
private def nullableTerminal (facts : Facts) (model : Expr) : MetaM (Expr × Expr) := do
  let (normalized,associated) ← ReferenceEval.normalizeBind model
  let head ← ReferenceEval.modelHead normalized
  let (selected,selection) ← ReferenceEval.nullableResult {equations := facts.equations} head
  return (selected,mkExpectedPropHint (← mkEqTrans associated selection) (← mkEq model selected))

/-- A returned node projection consumes only its actual source row and the
ordered branch mask. It never reconstructs a payload from a tag alone. -/
private def projectedReturn (c : Context) (out model : Expr) : TacticM Context := do
  let target ← reduce (← inferType model)
  unless target.isAppOfArity ``Option 1 do return c
  let out ← reduce out
  unless out.isAppOfArity ``Sem.Out.fine 2 do return c
  let tuple ← reduce out.appArg!
  let pair ← reduce tuple.getAppArgs[3]!
  let returned ← reduce pair.getAppArgs[3]!
  unless returned.isAppOfArity ``Option.some 2 do return c
  let raw := returned.appArg!
  let some view := c.facts.tags[key raw]? | return c
  let carrier ← NodeReader.sourceCarrier view
  if ← isDefEq carrier target then return c
  let some restriction := c.facts.nodeRestrictions[(← NodeReader.modelKey view)]? | return c
  let some source := c.facts.rows[(carrier,key (← reduce raw))]? | return c
  let a := (← inferType source).getAppArgs[1]!.getAppArgs
  unless ← isDefEq a[3]! tuple.getAppArgs[2]! do return c
  let some reader ← NodeReader.inspect? a[0]! a[1]! | return c
  let current ← NodeReader.tagged reader source
  let restriction ← NodeReader.restrictionAt view current restriction
  let mut candidates := #[current,view]
  if let some entry ← entryNodeView c.facts raw carrier then candidates := candidates.push entry
  let mut projected := none
  for candidate in candidates do
    if let some term ← NodeReader.projectionAt candidate current model then
      projected := some term
      break
  let some requested := projected | return c
  let row ← NodeReader.narrow current source requested restriction
  let ret ← mkAppM ``Sem.Ir.Method.ret #[c.method]
  let nullable ← mkAppM ``Sem.Ir.Ret.nullable #[ret]
  let row ← mkAppM ``Sem.Tv.abstract_nullable_of_strict #[c.doc,a[3]!,a[5]!,nullable,requested,row]
  let equation := (← inferType row).getAppArgs
  let some index ← BoundaryRows.rowKey? equation[1]! | throwError "projected return has no reader key"
  let mut immutableRows := c.facts.immutableRows
  if let some typed := c.facts.heapTyped then
    if let some proof ← ImmutableGraph.ofRow? c.doc a[3]! typed row then
      let raw := (← inferType proof).getAppArgs[2]!
      immutableRows := immutableRows.insert (key (← reduce raw)) proof
  return {c with facts := {c.facts with
    immutableRows
    rows := c.facts.rows.insert index row
    equations := c.facts.equations.insert (key equation[1]!) row}}

/-- Close only an explicit successful boundary. Both computations must expose
their successes before the actual output relation is constructed. -/
private def close (goal : MVarId) (c : Context) (sem model : Expr) : TacticM Unit := do
  let (sem,hsem) ← if let some proof ← ReferenceTerminal.equation? sem (evalFacts c) c.facts.nodeRestrictions then
      pure ((← inferType proof).getAppArgs[2]!,proof)
    else equation c.facts sem
  -- The entry decoder also records `applied model = result`, where result
  -- is universally quantified. Do not replace an already explicit success
  -- by that opaque variable at the successful terminal.
  let (normalized,normalization) ← nullableTerminal c.facts model
  let modelValue ← reduce normalized
  let (model,hmodel) ← if modelValue.isAppOfArity ``JResult.ok 2 then
      pure (modelValue,mkExpectedPropHint normalization (← mkEq model modelValue))
    else do
      let (value,equality) ← ReferenceEval.modelEquation (evalFacts c) normalized
      pure (value,← mkEqTrans normalization equality)
  let sem ← reduce sem
  let model ← reduce model
  unless sem.isAppOfArity ``JResult.ok 2 && model.isAppOfArity ``JResult.ok 2 do
    throwError "boundary requires an explicit successful heap and model result"
  let c ← projectedReturn c sem.appArg! model.appArg!
  let relation := mkApp2 c.rel sem.appArg! model.appArg!
  let proof ← successful c sem.appArg! model.appArg! relation
  let proof ← if c.backward then
      mkAppM ``Sem.Tv.converges_ok #[← withLocalDeclD `b (← inferType model.appArg!) fun b => do
        withLocalDeclD `a (← inferType sem.appArg!) fun a => mkLambdaFVars #[b,a] (mkApp2 c.rel a b),
        model.appArg!,sem.appArg!,proof]
    else mkAppM ``Sem.Tv.converges_ok #[c.rel,sem.appArg!,model.appArg!,proof]
  -- Change each computation by its own local equation, never by a packed
  -- entry heap. The kernel checks the equations and the result relation.
  let old ← goal.getType
  let new ← target c sem model
  let equality ← mkAppM ``congrArg #[← withLocalDeclD `s (← inferType sem) fun s => do
      mkLambdaFVars #[s] (← target c s (← inferType hmodel).getAppArgs[1]!),hsem]
  let modelEquality ← mkAppM ``congrArg #[← withLocalDeclD `m (← inferType model) fun m => do
      mkLambdaFVars #[m] (← target c sem m),hmodel]
  let equality ← mkEqTrans equality modelEquality
  let transport ← mkAppM ``Eq.mpr #[equality,proof]
  unless ← isDefEq (← inferType transport) old do throwError "boundary equations do not match the current node"
  unless ← isDefEq (← inferType proof) new do throwError "boundary relation has a different carrier"
  goal.assign transport

private partial def replaceRepeat (k : Kont) (id : Expr) (edge : LoopEdge) : Kont :=
  match k with
  | .repeat i e outer expr =>
    if i == id then .repeat i edge outer expr else .repeat i e (replaceRepeat outer id edge) expr
  | .seq b p n outer expr => .seq b p n (replaceRepeat outer id edge) expr
  | .block i outer expr => .block i (replaceRepeat outer id edge) expr
  | .terminal e => .terminal e

/-- The enclosing loop group whose join helper the model calls at its head. -/
private partial def joinAt (k : Kont) (backward : Bool) (model : Expr) :
    MetaM (Option (Expr × LoopEdge × Nat)) := do
  let head ← exposeOp model
  unless head.isAppOfArity ``Bind.bind 6 do return none
  let op ← exposeOp head.getAppArgs[4]!
  let rec go (k : Kont) : Option (Expr × LoopEdge × Nat) :=
    match k with
    | .repeat id edge outer _ =>
      match edge.group with
      | some g =>
        let found := if backward then
            g.approxs.toArray.findSome? fun (j, approx) =>
              if j != g.root && approx == op.getAppFn then some j else none
          else
            (op.getAppFn.constName?.bind g.indices.find?).filter (· != g.root)
        match found with
        | some j => some (id,edge,j)
        | none => go outer
      | none => go outer
    | .seq _ _ _ outer _ | .block _ outer _ => go outer
    | .terminal _ => none
  return go k

/-- Rewrite a model operation's operands by their indexed equations until it
is the wanted operation; the proof is `op = wanted` up to definitional
equality. -/
private def rewriteOperands (equations : Std.HashMap Expr Expr) (op wanted : Expr) :
    MetaM (Option Expr) := do
  if ← isDefEq op wanted then return some (← ClassFacts.refl op)
  let mut current := op
  let mut proof ← ClassFacts.refl op
  for j in [:op.getAppNumArgs] do
    let o := current.getAppArgs
    -- A projection of a decoded record is looked up at its reduced spelling.
    let known ← match equations[o[j]!.consumeMData]? with
      | some known => pure (some known)
      | none => do
        let reduced ← whnfR o[j]!
        if reduced == o[j]! then pure none else
        match equations[reduced.consumeMData]? with
        | some known => pure (some (mkExpectedPropHint known (← mkEq o[j]! (← inferType known).getAppArgs[2]!)))
        | none => pure none
    let some known := known | continue
    let value := (← inferType known).getAppArgs[2]!
    let context ← withLocalDeclD `operand (← inferType o[j]!) fun x =>
      mkLambdaFVars #[x] (mkAppN current.getAppFn (o.set! j x))
    proof ← mkEqTrans proof (← mkCongrArg context known)
    current := mkAppN current.getAppFn (o.set! j value)
    if ← isDefEq current wanted then return some proof
  return none

/-- A reference stored into an array slot moves its root's tree under the
destination root (ownership section 5): the source occurrence leaves the
forest, the destination array's abstraction takes the source's at the slot,
and every other view is framed by its separate tree. -/
private def moveStoreStep (goal : MVarId) (c : Context) (state place rhs value hv model : Expr)
    (k : Kont) : TacticM (MVarId × Context × Expr × Expr) := goal.withContext do
  let a := place.getAppArgs
  let (view,base) ← ReferenceEval.arrayAt c.doc state a[0]! c.locals (evalFacts c)
  let t := (← inferType view).getAppArgs
  let (elemTy,tag) ← match c.facts.equations[key t[7]!]? with
    | some eq => pure ((← inferType eq).getAppArgs[2]!,eq)
    | none => pure (t[7]!,← ClassFacts.refl t[7]!)
  let elemTy ← reduce elemTy
  unless elemTy.isAppOfArity ``Sem.Ty.arr 1 do throwError "array store needs its object move rule"
  let slotTy := elemTy.appArg!
  let tag := mkExpectedPropHint tag (← mkEq t[7]! elemTy)
  let (index,hi) ← expression c state a[1]!
  let index ← reduce index
  unless index.isAppOfArity ``Sem.Val.int 1 do throwError "store index is not an int"
  let i := index.appArg!
  let checkedOp ← mkAppM ``Java.checkIndex #[← mkAppM ``Option.some #[t[9]!],i]
  let some checked := c.facts.equations[key checkedOp]? | throwError "array store has no checked index"
  let bound ← mkAppM ``Sem.Tv.array_checked_bound #[t[9]!,i,checked]
  -- The stored reference: its identity, view and root occurrence.
  let (raw,identity) ← ReferenceEval.rawReference (evalFacts c) value
  let raw ← reduce raw
  let reference ← reduce raw.appArg!
  unless raw.isAppOfArity ``Sem.Val.ref 1 && reference.isAppOfArity ``Option.some 2 do
    throwError "array store of null needs its rule"
  let source := reference.appArg!
  let canonical ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[source]]
  let identity := mkExpectedPropHint identity (← mkEq value canonical)
  let some sourceView := c.facts.arrays[key value]? <|> c.facts.arrays[key raw]? |
    throwError "moved reference needs its array view"
  let sourceView ← mkAppM ``Sem.Tv.ArrayFacts.reraw #[sourceView,← ClassFacts.refl canonical]
  let u := (← inferType sourceView).getAppArgs
  let some (sourceIndex,sourceRoot) := c.facts.rootOccurrences[key raw]? <|> c.facts.rootOccurrences[key value]? |
    throwError "moved reference is not a live root"
  let some path ← ReferenceOrigin.atRaw c.facts.rootPaths t[4]! (← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]) |
    throwError "array store needs its live-root occurrence"
  let targetRoot := (← inferType path).getAppArgs[4]!
  let allocated := movedAllocated c.facts.allocatedRoots sourceIndex (← pathIndex path)
  let some heapState := c.facts.heapState | throwError "move needs its heap state"
  let some forest := c.facts.entryForest | throwError "move needs its heap forest"
  let hs := (← inferType heapState).getAppArgs
  let (ordered,permutation) ← rootOrder (← rootList hs[6]!) #[sourceRoot,targetRoot]
  let reordered ← mkAppM ``Sem.Tv.HeapState.perm #[heapState,permutation]
  let refsView ← mkAppM ``Sem.Tv.ArrayFacts.as_refs #[view,slotTy,tag]
  let rs := (← inferType refsView).getAppArgs[8]!.appArg!
  let stored ← mkAppM ``Sem.Tv.ArrayFacts.stored #[refsView]
  let sourceValue ← mkAppM ``Sem.Tv.LiveRoot.value #[ordered[0]!]
  let hv' := mkExpectedPropHint (← ClassFacts.refl canonical) (← mkEq sourceValue canonical)
  unless ← isDefEq sourceValue canonical do throwError "moved root has a different identity"
  let hsource ← mkAppM ``Sem.Tv.mutable_at_array
    #[c.doc,hs[4]!,source,u[7]!,u[8]!,← mkAppM ``Sem.Tv.ArrayFacts.stored #[sourceView]]
  let htarget ← mkAppM ``Sem.Tv.RootPath.reaches_view #[path,view]
  let (sourceElem,sourceTag) ← match c.facts.equations[key u[7]!]? with
    | some eq => pure ((← inferType eq).getAppArgs[2]!,eq)
    | none => pure (u[7]!,← ClassFacts.refl u[7]!)
  unless ← isDefEq sourceElem slotTy do throwError "moved array has a different element tag"
  let sourceTag := mkExpectedPropHint sourceTag (← mkEq u[7]! slotTy)
  let shape ← mkAppM ``Option.isNone #[← mkAppM ``Sem.Ty.arrayShape #[← mkAppM ``Sem.Ty.arr #[slotTy]]]
  let shapeEq := mkExpectedPropHint (← ClassFacts.refl shape) (← mkEq shape (mkConst ``Bool.false))
  unless (← reduce shape).isConstOf ``Bool.false do throwError "moved array has no accepted shape"
  let accepted ← mkAppM ``Sem.Tv.ArrayFacts.return_accepts #[sourceView,slotTy,sourceTag,shapeEq]
  let building := fun (r : Expr) => do
    let b ← mkAppM ``Sem.Tv.LiveRoot.building #[r]
    unless (← reduce b).isConstOf ``Bool.false do throwError "move needs settled roots"
    pure (mkExpectedPropHint (← ClassFacts.refl b) (← mkEq b (mkConst ``Bool.false)))
  let scope ← storeScope c.facts c.doc forest t[4]! t[6]! (← mkAppM ``Sem.Tv.ArrayFacts.raw #[view])
  let slotIndex ← mkAppM ``BitVec.toNat #[i]
  let moved ← mkAppM ``Sem.Tv.HeapState.move_elem
    #[ordered[0]!,ordered[1]!,reordered,t[6]!,source,slotIndex,slotTy,rs,stored,hv',hsource,htarget,
      accepted,← building ordered[0]!,scope]
  let storeEq ← mkAppM ``Sem.Tv.array_move_store
    #[c.doc,state,a[0]!,a[1]!,t[4]!,t[5]!,t[6]!,t[7]!,slotTy,t[8]!,t[9]!,i,value,source,view,tag,base,hi,
      bound,identity,accepted]
  let post := (← inferType storeEq).getAppArgs[2]!.appArg!
  -- The model's move: its sealed store at the source's abstraction.
  let sourceAbs ← mkAppM ``Sem.Tv.ArrayFacts.abs #[sourceView]
  let movedModel := (← inferType sourceAbs).getAppArgs[2]!.appArg!
  let bound' := mkExpectedPropHint bound (← mkLt slotIndex (← mkAppM ``JArray.nElems #[t[9]!]))
  let written ← mkAppM ``AchatesProof.Array.aastore_ok #[t[9]!,i,movedModel,bound']
  let head ← ReferenceEval.modelHead model
  unless head.isAppOfArity ``Bind.bind 6 do throwError "model has no move bind"
  let ma := head.getAppArgs
  let equations := c.facts.equations.insert (key u[5]!) (← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[sourceView])
  let some opEq ← rewriteOperands equations ma[4]! (← inferType written).getAppArgs[1]! |
    throwError "model uses a different move operation"
  let result := (← inferType written).getAppArgs[2]!
  let opEq ← mkEqTrans (mkExpectedPropHint opEq (← mkEq ma[4]! (← inferType written).getAppArgs[1]!)) written
  let binder ← withLocalDeclD `moved (← inferType ma[4]!) fun x => mkLambdaFVars #[x] (mkAppN head.getAppFn (ma.set! 4 x))
  let next := (mkApp ma[5]! result.appArg!).headBeta
  let modelEq := mkExpectedPropHint (← mkCongrArg binder opEq) (← mkEq model next)
  let goal ← changeModel goal model next modelEq
  let goal ← refine goal (← app c "store" (args c state ++ #[post,place,rhs,value,kontExpr k,next,c.rel,hv,storeEq]))
  goal.withContext do
  let (stateId,goal) ← (← goal.define `tv_move_state (mkConst ``Sem.St) post).intro `tv_move_state
  goal.withContext do
  let post' := mkFVar stateId
  let heap' ← mkAppM ``Sem.St.heap #[post']
  let atHeap := fun (proof : Expr) (index : Nat) => do
    let type ← inferType proof
    pure (mkExpectedPropHint proof (mkAppN type.getAppFn (type.getAppArgs.set! index heap')))
  let newState ← atHeap (mkProj ``And 0 moved) 4
  let (stateFact,goal) ← (← goal.define `tv_move_heap_state (← inferType newState) newState).intro `tv_move_heap_state
  goal.withContext do
  let newState := mkFVar stateFact
  let rest := mkProj ``And 1 moved
  let hns := mkProj ``And 0 rest
  let rest := mkProj ``And 1 rest
  let slotFrame := mkProj ``And 0 rest
  let tree := mkProj ``And 1 rest
  -- The destination's view after the move.
  let some law ← ReferenceFrame.arrayLaw t[0]! | throwError "move needs its abstraction frame law"
  let typed ← mkAppM ``Sem.Tv.HeapState.typed #[reordered]
  let updated ← mkAppM ``Sem.Tv.array_move_update
    #[law,c.doc,hs[4]!,← mkAppM ``Sem.Tv.LiveRoot.value #[ordered[1]!],t[4]!,t[5]!,t[6]!,slotTy,rs,t[9]!,
      slotIndex,source,movedModel,typed,← ValueGraph.buildLayout c.doc,tree,htarget,refsView,sourceAbs,hns]
  let updated ← atHeap updated 3
  let (viewId,goal) ← (← goal.define `tv_moved_array (← inferType updated) updated).intro `tv_moved_array
  goal.withContext do
  let newView := mkFVar viewId
  -- Every other view is framed by its separate tree or address.
  -- Field facts at the post-move heap: the move keeps every object's tag.
  let some_source ← mkAppM ``Option.some #[source]
  let rsAfter ← mkAppM ``JArray.withElem #[rs,slotIndex,some_source]
  let sameTypes ← withLocalDeclD `ty (mkConst ``Sem.Ty) fun ty => do
    mkLambdaFVars #[ty] (← mkAppM ``Sem.Tv.typeOk_refs #[rs,rsAfter,ty])
  let sameLengths ← mkAppM ``Sem.Tv.values_length_refs
    #[rs,rsAfter,← mkAppM ``Sem.Tv.withElem_length #[rs,slotIndex,some_source]]
  let refsBefore ← mkAppM ``Sem.Arr.refs #[rs]
  let elemTy ← mkAppM ``Sem.Ty.arr #[slotTy]
  let moveTags ← atHeap (← mkAppM ``Sem.Tv.array_set_tags
    #[hs[4]!,t[6]!,elemTy,elemTy,refsBefore,refsBefore,← mkAppM ``Sem.Arr.refs #[rsAfter],stored,
      ← ClassFacts.refl elemTy,← ClassFacts.refl refsBefore,sameTypes,sameLengths]) 1
  let update : ReferenceStore.Update := {
    post := post',equation := storeEq,model := next,modelEquation := modelEq,target := t[6]!
    replacement := (← inferType storeEq).getAppArgs[2]!.appArg!.getAppArgs[1]!.getAppArgs[2]!
    stored := stored,tags := moveTags,originalView := some refsView,arrayView := some newView}
  let (goal,retained) ← ReferenceFrame.build goal c.doc update c.facts.viewSeeds c.locals
    c.facts.rootOccurrences c.facts.rootPaths c.facts.entryForest c.facts.arrays c.facts.objects
    (fun proposition => return c.facts.propositions[← propositionKey proposition]?) c.facts.equations (siblingsOf c.facts)
  goal.withContext do
  let mut arrays := retained.arrays
  -- Every spelling that named the destination names its new view.
  for (rawKey,v) in c.facts.arrays.toArray do
    if v == view then arrays := arrays.insert rawKey newView
    else if ← isDefEq (← inferType v).getAppArgs[6]! t[6]! then
      arrays := arrays.insert rawKey
        (← mkAppM ``Sem.Tv.ArrayFacts.reraw #[newView,← mkAppM ``Sem.Tv.ArrayFacts.raw #[v]])
  arrays := arrays.insert (key t[4]!) newView
  let newForest ← mkAppM ``Sem.Tv.HeapState.forest #[newState]
  let slot ← mkAppM ``Sem.Tv.ArrayFacts.move_slot #[refsView,slotIndex,source,bound]
  let parent : ReferencePath.Parent := {raw := t[4]!,arrayIndex := some i,arraySlot := some slot}
  -- Read and result origins: what a value reaches now, it reached before
  -- or the source reached.
  let mut readSafe : Std.HashMap Expr Expr := {}
  if let some sourceSafe := c.facts.readSafe[key value]? <|> c.facts.readSafe[key raw]? then
    -- Stated at the source's identity: found by that spelling, or converted.
    let sourceSafe ← if ← isDefEq (← inferType sourceSafe).getAppArgs[4]! (← inferType identity).getAppArgs[2]! then
        pure sourceSafe
      else mkAppM ``Sem.Tv.ReadSafe.raw_eq #[sourceSafe,identity]
    let mut moved : Std.HashMap Expr Expr := {}
    for (rawKey,safe) in (liveReadSafe c.facts c.locals).toArray do
      let next ← if let some done := moved[safe]? then pure done else
        atHeap (← mkAppM ``Sem.Tv.ReadSafe.move_elem #[slotIndex,stored,hns,safe,sourceSafe]) 3
      moved := moved.insert safe next
      readSafe := readSafe.insert rawKey next
    let next ← atHeap (← mkAppM ``Sem.Tv.ReadSafe.move_elem #[slotIndex,stored,hns,sourceSafe,sourceSafe]) 3
    readSafe := (readSafe.insert (key value) next).insert (key canonical) next
  let mut origins : Std.HashMap Expr Expr := {}
  if let some sourceOrigin := c.facts.resultOrigins[key value]? <|> c.facts.resultOrigins[key raw]? then
    let sourceOrigin := mkExpectedPropHint sourceOrigin
      (setArg (← inferType sourceOrigin) 4 canonical)
    for (rawKey,origin) in c.facts.resultOrigins.toArray do
      origins := origins.insert rawKey
        (← atHeap (← mkAppM ``Sem.Tv.ResultOrigin.move_elem #[slotIndex,stored,hns,origin,sourceOrigin]) 3)
  let rsBound ← mkAppM ``Sem.Tv.ArrayFacts.refs_bound #[refsView,slotIndex,bound]
  let newRoots := (← inferType newForest).getAppArgs[6]!
  let first ← mkAppM ``getElem? #[newRoots,mkNatLit 0]
  let occurrence := mkExpectedPropHint (← ClassFacts.refl first) (← mkEq first (← mkAppM ``Option.some #[ordered[1]!]))
  let sourcePath ← atHeap (← mkAppOptM ``Sem.Tv.RootPath.moved_source
    #[some c.doc,none,some newRoots,some (mkNatLit 0),some ordered[1]!,none,some source,some slotIndex,none,none,
      some stored,some occurrence,some htarget,some rsBound]) 1
  -- Saved children of the destination keep their slots when their index
  -- differs from the moved one; another index cannot be told apart here.
  let storageEq ← mkAppM ``Sem.Tv.array_storage_refs #[view,slotTy,tag]
  let mut parents : ReferencePath.Parents := {}
  for (child,saved) in c.facts.parents.toArray do
    unless saved.raw.consumeMData == t[4]!.consumeMData do
      parents := parents.insert child saved
      continue
    let (some j,some slot) := (saved.arrayIndex,saved.arraySlot) | continue
    let jn ← mkAppM ``BitVec.toNat #[j]
    let ne ← mkAppM ``Ne #[jn,slotIndex]
    let some hne ← ReferenceEval.decideTrue? ne | continue
    let v := (← inferType slot).getAppArgs[2]!.appArg!
    let slot ← mkAppM ``Sem.Tv.moved_other_slot #[t[8]!,slotIndex,jn,source,v,storageEq,hne,slot]
    parents := parents.insert child {saved with arraySlot := some slot}
  let mut rootPaths ← ReferenceOrigin.initial (some newForest)
  rootPaths := (rootPaths.insert (key value) sourcePath).insert (key canonical) sourcePath
  -- The moved slot reads as the source's abstraction in the model.
  let read ← mkAppM ``Sem.Tv.aaload_moved #[t[9]!,i,movedModel,bound]
  let readKey ← ReferenceEval.modelKey (← inferType read).getAppArgs[1]!
  let movedFields ← ReferenceFields.transport c.doc heap' moveTags retained.objects c.facts.fields
  let facts := {c.facts with
    equations := c.facts.equations.insert (key readKey) read
    fields := movedFields
    arrays,objects := retained.objects
    heapState := some newState
    cells := none
    entryForest := some newForest
    heapTyped := some (← mkAppM ``Sem.Tv.HeapState.typed #[newState])
    heapDomain := none
    slotBack := ← c.facts.slotBack.mapM fun back => do
      let f := (← inferType newForest).getAppArgs
      mkAppM ``Sem.Tv.slotBack_frame #[c.doc,f[1]!,f[2]!,hs[4]!,heap',f[5]!,back,slotFrame]
    rootOccurrences := ← ReferenceFrame.occurrences (some newForest)
    rootPaths,readSafe,resultOrigins := origins
    parents := (parents.insert (key value) parent).insert (key canonical) parent
    lengths := ← parentLengths c.facts.lengths arrays
    allocatedRoots := allocated
    heapChanged := true}
  let locals ← ReferenceEval.after c.doc state post' c.locals
  let (goal,facts,locals) ← shareContinuation goal facts locals post'
  goal.withContext do
  -- The destination's own parents are written back in turn.
  let (goal,model,equality,views) ← ReferencePath.ascend goal c.doc update
    (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[t[6]!]]) c.facts.parents
    {arrays := facts.arrays,objects := facts.objects,rows := facts.rows,scalarRows := facts.scalarRows,
      fields := facts.fields,equations := facts.equations}
    c.facts.arrays c.facts.rootPaths c.facts.entryForest c.facts.heapTyped c.facts.equations
  goal.withContext do
    let lengths ← parentLengths facts.lengths views.arrays
    let facts := {facts with arrays := views.arrays,objects := views.objects,rows := views.rows,fields := views.fields,lengths,equations := views.equations}
    -- Live children keep their paths through their saved parents, rebuilt
    -- from the new forest's roots and the written-back parents' views.
    let live := c.facts.viewSeeds ++ ((c.locals.map (·.bindings.map (key ∘ Prod.snd))).getD #[])
    let (_,rebased) ← ReferencePath.rebase facts.parents facts.rootPaths facts.arrays facts.objects
      (evalFacts {c with facts}) live
    let facts := {facts with rootPaths := rebased}
    let goal ← changeModel goal next model equality
    return (goal,{c with facts,locals},post',model)

/-- Successful rows in separate live trees retain the same abstraction.
Field paths also cover nullable children with no decoded storage view. -/
private def rowsRetained (c : Context) (update : ReferenceStore.Update) :
    MetaM (Std.HashMap (Expr × Expr) Expr) := do
  let mut rows := c.facts.rows
  let some original := update.originalView | return rows
  let t := (← inferType original).getAppArgs
  let oldHeap := t[if (← inferType original).isAppOf ``Sem.Tv.ArrayFacts then 3 else 0]!
  let postHeap ← mkAppM ``Sem.St.heap #[update.post]
  let paths ← ReferenceOrigin.fields c.facts.rootPaths c.facts.objects c.facts.fields
  let mut laws : Std.HashMap Expr Expr := {}
  for (index,row) in c.facts.rows.toArray do
    let a := (← inferType row).getAppArgs[1]!.getAppArgs
    unless ← isDefEq a[3]! oldHeap do continue
    let some frame ← ReferenceFrame.retainedFrame? c.doc update c.facts.rootOccurrences paths c.facts.entryForest a[5]!
      | continue
    let law ← if let some law := laws[a[1]!]? then pure law else FrameReader.build a[0]! a[1]!
    laws := laws.insert a[1]! law
    let same ← mkAppM ``Sem.Tv.abstract_of_frame #[law,a[2]!,oldHeap,postHeap,a[5]!,a[4]!,a[6]!,frame]
    rows := rows.insert index (← mkEqTrans same row)
  return rows

/-- A field store keeps each old field value's successful row through the
field-child frame. Index actual slots first: an unrelated scalar store needs
no document-wide layout proof. Nullable class readers use their own frame law. -/
private def rowsAfterFieldStore (c : Context) (update : ReferenceStore.Update) :
    MetaM (Std.HashMap (Expr × Expr) Expr) := do
  let mut rows ← rowsRetained c update
  let (some original,some forest,some typed) := (update.originalView,c.facts.entryForest,c.facts.heapTyped) |
    return rows
  unless (← inferType original).isAppOf ``Sem.Tv.ObjectFacts do return rows
  let t := (← inferType original).getAppArgs
  let mut children : Std.HashMap Expr (String × String × Expr) := {}
  for ((list,cls,name),field) in c.facts.fields.toArray do
    if list.consumeMData == t[4]!.consumeMData then
      children := children.insert (key (← inferType field).getAppArgs[6]!) (cls,name,field)
  let pending ← c.facts.rows.toArray.filterM fun (_,row) => do
    let lhs := (← inferType row).getAppArgs[1]!
    unless lhs.isAppOfArity ``Sem.abstract 7 do return false
    let a := lhs.getAppArgs
    if !children.contains (key a[5]!) then return false
    isDefEq a[3]! t[0]!
  if pending.isEmpty then return rows
  let postHeap ← mkAppM ``Sem.St.heap #[update.post]
  let targetProof ← mkAppM ``Sem.Tv.ObjectFacts.raw #[original]
  let some path ← ReferenceOrigin.atRaw c.facts.rootPaths t[1]! targetProof | return rows
  let p := (← inferType path).getAppArgs
  let f := (← inferType forest).getAppArgs
  let member ← mkAppM ``List.mem_of_getElem? #[← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]
  let tree := mkAppN (mkConst ``Sem.Tv.Forest.trees) (f ++ #[forest,p[4]!,member])
  let toParent ← mkAppM ``Sem.Tv.RootPath.reaches_object #[path,original]
  let storedProof ← mkAppM ``Sem.Tv.ObjectFacts.stored #[original]
  let owned ← mkAppM ``Sem.valueClass #[c.doc,t[2]!]
  let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
  unless ownedValue.isConstOf ``Bool.false do return rows
  let mutable := mkAppN (mkConst ``Sem.Tv.mutable_at_object)
    #[c.doc,t[0]!,t[3]!,t[2]!,t[4]!,storedProof,ownedEq]
  let some layout ← ValueGraph.layout? c.doc | return rows
  for (k,row) in pending do
    let lhs := (← inferType row).getAppArgs[1]!
    let a := lhs.getAppArgs
    let (cls,name,field) := children[key a[5]!]!
    let value := (← inferType field).getAppArgs[6]!
    let some law ← observing? (FrameReader.build a[0]! a[1]!) | continue
    let slot ← mkAppM ``Sem.Tv.FieldFacts.stored #[field]
    let keyPair ← mkAppM ``Prod.mk #[mkStrLit cls,mkStrLit name]
    let frame ← observing? (mkAppOptM ``Sem.Tv.abstract_field_child_frame
      #[a[0]!,a[1]!,law,c.doc,t[0]!,← mkAppM ``Sem.Tv.LiveRoot.value #[p[4]!],t[3]!,t[2]!,t[4]!,keyPair,
        update.replacement,value,typed,layout,tree,toParent,storedProof,slot,mutable,a[4]!,a[6]!])
    let some frame := frame | continue
    let moved ← mkEqTrans frame row
    let wanted ← mkEq (setArg lhs 3 postHeap) (← inferType row).getAppArgs[2]!
    rows := rows.insert k (mkExpectedPropHint moved wanted)
  return rows

/-- Clear one nullable field. No source root is manufactured for null; edge
removal, the live forest and the protected frames have separate certificates. -/
private def clearFieldStep (goal : MVarId) (c : Context) (state place rhs value hv model : Expr)
    (k : Kont) : TacticM (MVarId × Context × Expr × Expr) := goal.withContext do
  let a := place.getAppArgs
  let (obj,slot,resolved) ← ReferenceEval.fieldAt c.doc state place c.locals (evalFacts c)
  let o := (← inferType obj).getAppArgs
  let f := (← inferType slot).getAppArgs
  let (raw,identity) ← ReferenceEval.rawReference (evalFacts c) value
  let canonical ← mkAppM ``Sem.Val.ref #[← mkAppOptM ``Option.none #[some (mkConst ``Nat)]]
  unless ← isDefEq raw canonical do throwError "field clear needs the actual null value"
  let identity := mkExpectedPropHint identity (← mkEq value canonical)
  let some heapState := c.facts.heapState | throwError "field clear needs its heap state"
  let hs := (← inferType heapState).getAppArgs
  let heap := hs[4]!
  let forest ← mkAppM ``Sem.Tv.HeapState.forest #[heapState]
  let stored ← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj]
  let fieldTy ← mkAppM ``Sem.Ir.Field.ty #[f[5]!]
  let accepts ← mkAppM ``Sem.accepts #[c.doc,heap,fieldTy,canonical]
  unless (← reduce accepts).isConstOf ``Bool.true do throwError "null field value has a different descriptor"
  let accepted := mkExpectedPropHint (← ClassFacts.refl accepts) (← mkEq accepts (mkConst ``Bool.true))
  let declsOf ← mkAppM ``Sem.fieldsOf #[c.doc,o[2]!]
  let found ← reduce declsOf
  unless found.isAppOfArity ``Option.some 2 do throwError "field clear has no declaring records"
  let keyPair ← mkAppM ``Prod.mk #[a[1]!,a[2]!]
  let checked ← mkAppM ``Sem.Tv.fieldTypesAt #[found.appArg!,keyPair,fieldTy]
  unless (← reduce checked).isConstOf ``Bool.true do throwError "field clear has conflicting descriptors"
  let sameTypes ← mkAppM ``Sem.Tv.fieldTypesAt_sound #[found.appArg!,keyPair,fieldTy,
    mkExpectedPropHint (← ClassFacts.refl checked) (← mkEq checked (mkConst ``Bool.true))]
  let nullable ← mkAppM ``Sem.Tv.fieldNullableAt #[found.appArg!,keyPair]
  unless (← reduce nullable).isConstOf ``Bool.true do throwError "field clear needs nullable declaring fields"
  let nullability ← mkAppM ``Sem.Tv.fieldNullableAt_sound #[found.appArg!,keyPair,
    mkExpectedPropHint (← ClassFacts.refl nullable) (← mkEq nullable (mkConst ``Bool.true))]
  let some path ← ReferenceOrigin.atRaw c.facts.rootPaths o[1]!
      (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj]) | throwError "field clear needs its live-root occurrence"
  let root := (← inferType path).getAppArgs[4]!
  let owned ← mkAppM ``Sem.valueClass #[c.doc,o[2]!]
  let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
  let isOwned := ownedValue.isConstOf ``Bool.false
  let receiver ← mkAppM ``Option.some #[o[3]!]
  let allowed ← if isOwned then
      mkAppOptM ``Or.inl #[some (← mkEq owned (mkConst ``Bool.false)),some (← mkEq hs[3]! receiver),
        some (mkExpectedPropHint ownedEq (← mkEq owned (mkConst ``Bool.false)))]
    else do
      let same ← receiverIdentity c.facts forest o[1]! o[3]! (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj])
      let same ← match same with
        | some same => pure same
        | none =>
          unless ← isDefEq hs[3]! receiver do throwError "immutable field clear needs its constructor receiver"
          pure (← ClassFacts.refl hs[3]!)
      mkAppOptM ``Or.inr #[some (← mkEq owned (mkConst ``Bool.false)),some (← mkEq hs[3]! receiver),some same]
  let mutableProp ← mkAppM ``Sem.Tv.MutableAt #[c.doc,heap,o[3]!]
  let b ← mkAppM ``Sem.Tv.LiveRoot.building #[root]
  let rootValue ← mkAppM ``Sem.Tv.LiveRoot.value #[root]
  let rootRef ← mkAppM ``Sem.Val.ref #[receiver]
  let buildingProp ← mkAppM ``And #[← mkEq b (mkConst ``Bool.true),← mkEq rootValue rootRef]
  let access ← if isOwned then
      mkAppOptM ``Or.inl #[some mutableProp,some buildingProp,some (← mkAppM ``Sem.Tv.mutable_at_object
        #[c.doc,heap,o[3]!,o[2]!,o[4]!,stored,ownedEq])]
    else do
      unless (← reduce b).isConstOf ``Bool.true do throwError "immutable field clear needs its building root"
      unless ← isDefEq rootValue o[1]! do throwError "immutable field clear needs its building root"
      let rootEq := mkExpectedPropHint (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj]) (← mkEq rootValue rootRef)
      let buildingEq := mkExpectedPropHint (← ClassFacts.refl b) (← mkEq b (mkConst ``Bool.true))
      mkAppOptM ``Or.inr #[some mutableProp,some buildingProp,some (← mkAppM ``And.intro #[buildingEq,rootEq])]
  let noSlot ← mkAppM ``Sem.Tv.RootPath.object_not_slot #[forest,path,obj,access]
  let scope ← storeScope c.facts c.doc forest o[1]! o[3]! (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj])
  let cleared ← mkAppM ``Sem.Tv.HeapState.clear_field
    #[heapState,o[3]!,o[2]!,o[4]!,keyPair,f[5]!,stored,found.appArg!,← ClassFacts.refl declsOf,
      sameTypes,nullability,accepted,allowed,noSlot,scope]
  let reference ← mkAppM ``Sem.Ty.isRef #[fieldTy]
  let storeEq ← mkAppM ``Sem.Tv.field_null_store
    #[c.doc,state,a[0]!,a[1]!,a[2]!,o[3]!,o[2]!,o[4]!,f[5]!,f[6]!,value,resolved,
      ← ClassFacts.refl reference,← mkAppM ``Sem.Tv.FieldFacts.accepted #[slot],identity,accepted]
  let post := (← inferType storeEq).getAppArgs[2]!.appArg!
  let head ← ReferenceEval.modelHead model
  let op := if head.isAppOfArity ``Bind.bind 6 then head.getAppArgs[4]! else head
  unless op.isAppOf ``Java.putfield do throwError "field clear model is not a store"
  let opProof ← ReferenceStore.storeDef (evalFacts c) op ``Java.putfield
  let result ← reduce (← inferType opProof).getAppArgs[2]!
  unless result.isAppOfArity ``JResult.ok 2 do throwError "field clear model is not successful"
  let (modelId,goal) ← (← goal.define `tv_cleared_model (← inferType result.appArg!) result.appArg!).intro `tv_cleared_model
  goal.withContext do
  let opProof := mkExpectedPropHint opProof (← mkEq op (← mkAppM ``JResult.ok #[mkFVar modelId]))
  let (next,modelEq) ← ReferenceStore.advance (evalFacts c) model opProof
  let goal ← changeModel goal model next modelEq
  let goal ← refine goal (← app c "store" (args c state ++ #[post,place,rhs,value,kontExpr k,next,c.rel,hv,storeEq]))
  let (stateId,goal) ← defineProof goal `tv_clear_state post
  goal.withContext do
  let post' := mkFVar stateId
  let heap' ← mkAppM ``Sem.St.heap #[post']
  let atHeap := fun (proof : Expr) (index : Nat) => do
    let type ← inferType proof
    pure (mkExpectedPropHint proof (setArg type index heap'))
  let (stateFact,goal) ← defineProof goal `tv_cleared_heap (← atHeap cleared 4)
  goal.withContext do
  let newState := mkFVar stateFact
  let updated ← mkAppM ``Sem.Tv.field_update
    #[c.doc,heap,o[1]!,o[2]!,o[3]!,o[4]!,a[1]!,a[2]!,f[5]!,f[6]!,canonical,obj,slot,accepted]
  let (objId,goal) ← defineProof goal `tv_cleared_object (← atHeap (mkProj ``And 0 updated) 0)
  goal.withContext do
  let (slotId,goal) ← defineProof goal `tv_cleared_slot (← atHeap (mkProj ``And 1 updated) 1)
  goal.withContext do
  let newObj := mkFVar objId
  let newSlot := mkFVar slotId
  let replacement := (← inferType storeEq).getAppArgs[2]!.appArg!.getAppArgs[1]!.getAppArgs[2]!
  let tags ← mkAppM ``Sem.Tv.set_tags
    #[heap,o[3]!,← mkAppM ``Sem.Obj.obj #[o[2]!,o[4]!],replacement,stored,← ClassFacts.refl o[2]!]
  let update : ReferenceStore.Update := {
    post := post',equation := storeEq,model := next,modelEquation := modelEq,target := o[3]!
    replacement,stored,tags,objectView := some newObj,fieldView := some newSlot,
    heapTyped := some (← mkAppM ``Sem.Tv.HeapState.typed #[newState]),
    originalView := some obj,originalSlot := some slot,after := some canonical}
  let (goal,retained) ← ReferenceFrame.build goal c.doc update c.facts.viewSeeds c.locals
    c.facts.rootOccurrences c.facts.rootPaths c.facts.entryForest c.facts.arrays c.facts.objects
    (fun proposition => return c.facts.propositions[← propositionKey proposition]?) c.facts.equations (siblingsOf c.facts)
  goal.withContext do
  let objRaw ← mkAppM ``Sem.Tv.ObjectFacts.raw #[newObj]
  let mut objects := (retained.objects.insert (key o[1]!) newObj).insert (key (← inferType objRaw).getAppArgs[2]!) newObj
  objects ← restateObjects c.facts.objects o[3]! newObj objects
  let (goal,fields) ← ReferenceStore.frameFields goal c.doc obj newObj newSlot c.facts.fields
  goal.withContext do
  let mut retainedFields ← ReferenceFields.transport c.doc heap' tags objects c.facts.fields
  for (index,view) in fields.toArray do retainedFields := retainedFields.insert index view
  let newForest ← mkAppM ``Sem.Tv.HeapState.forest #[newState]
  let rows ← rowsAfterFieldStore c update
  let mut readSafe : Std.HashMap Expr Expr := {}
  for (raw,safe) in (liveReadSafe c.facts c.locals).toArray do
    readSafe := readSafe.insert raw (← atHeap (← mkAppM ``Sem.Tv.ReadSafe.clear_field
      #[safe,o[3]!,o[2]!,o[4]!,keyPair,stored]) 3)
  let mut origins : Std.HashMap Expr Expr := {}
  for (raw,origin) in c.facts.resultOrigins.toArray do
    origins := origins.insert raw (← atHeap (← mkAppM ``Sem.Tv.ResultOrigin.clear_field
      #[origin,o[3]!,o[2]!,o[4]!,keyPair,stored]) 3)
  let rootPaths ← ReferenceOrigin.fields (← ReferenceOrigin.initial (some newForest)) objects retainedFields
  let mut parents : ReferencePath.Parents := {}
  for (child,saved) in c.facts.parents.toArray do
    if saved.raw.consumeMData == o[1]!.consumeMData then
      if let some savedKey := saved.fieldKey then
        if ← isDefEq savedKey keyPair then continue
    parents := parents.insert child saved
  let facts := {c.facts with
    arrays := retained.arrays,objects,fields := retainedFields,rows
    heapState := some newState,cells := none,entryForest := some newForest
    heapTyped := some (← mkAppM ``Sem.Tv.HeapState.typed #[newState]),heapDomain := none
    slotBack := ← c.facts.slotBack.mapM fun back =>
      mkAppM ``Sem.Tv.slotBack_clear_field #[c.doc,hs[1]!,hs[2]!,heap,hs[5]!,o[3]!,o[2]!,o[4]!,keyPair,stored,back]
    rootOccurrences := ← ReferenceFrame.occurrences (some newForest)
    rootPaths,readSafe,resultOrigins := origins,parents,heapChanged := true}
  let locals ← ReferenceEval.after c.doc state post' c.locals
  let (goal,facts,locals) ← shareContinuation goal facts locals post'
  goal.withContext do
  let (goal,model,equality,views) ← ReferencePath.ascend goal c.doc update
    (← mkAppM ``Sem.Val.ref #[receiver]) c.facts.parents
    {arrays := facts.arrays,objects := facts.objects,rows := facts.rows,scalarRows := facts.scalarRows,
      fields := facts.fields,equations := facts.equations}
    c.facts.arrays c.facts.rootPaths c.facts.entryForest c.facts.heapTyped c.facts.equations
  goal.withContext do
    let lengths ← parentLengths facts.lengths views.arrays
    let facts := {facts with arrays := views.arrays,objects := views.objects,rows := views.rows,fields := views.fields,lengths,equations := views.equations}
    let goal ← changeModel goal next model equality
    return (goal,{c with facts,locals},post',model)

/-- A reference store into a field of an owned object: the stored root moves
under the object and its occurrence leaves the forest. The field write, the
object's views, the moved source's path and every origin follow the move. -/
private def moveFieldStep (goal : MVarId) (c : Context) (state place rhs value hv model : Expr)
    (k : Kont) : TacticM (MVarId × Context × Expr × Expr) := goal.withContext do
  let a := place.getAppArgs
  let (obj,slot,resolved) ← ReferenceEval.fieldAt c.doc state place c.locals (evalFacts c)
  let o := (← inferType obj).getAppArgs
  let f := (← inferType slot).getAppArgs
  let fieldTy ← mkAppM ``Sem.Ir.Field.ty #[f[5]!]
  let ty ← reduce fieldTy
  -- The stored reference: its identity, view and root occurrence.
  let (raw,identity) ← ReferenceEval.rawReference (evalFacts c) value
  let raw ← reduce raw
  let reference ← reduce raw.appArg!
  if raw.isAppOfArity ``Sem.Val.ref 1 && reference.isAppOf ``Option.none then
    return ← clearFieldStep goal c state place rhs value hv model k
  unless raw.isAppOfArity ``Sem.Val.ref 1 && reference.isAppOfArity ``Option.some 2 do
    throwError "field store needs a known reference value"
  let source := reference.appArg!
  let canonical ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[source]]
  let identity := mkExpectedPropHint identity (← mkEq value canonical)
  let some (sourceIndex,sourceRoot) := c.facts.rootOccurrences[key raw]? <|> c.facts.rootOccurrences[key value]? |
    throwError "moved reference is not a live root"
  let some heapState := c.facts.heapState | throwError "move needs its heap state"
  let some forest := c.facts.entryForest | throwError "move needs its heap forest"
  let hs := (← inferType heapState).getAppArgs
  let heap := hs[4]!
  -- The source's acceptance at the field's descriptor and its mutability.
  let (accepted,hsource,sourceArray,immutable) ← if ty.isAppOfArity ``Sem.Ty.arr 1 then do
      let some sourceView := c.facts.arrays[key value]? <|> c.facts.arrays[key raw]? |
        throwError "moved reference needs its array view"
      let ownRaw ← reduce (← inferType sourceView).getAppArgs[4]!
      let sourceView ← if ownRaw.isAppOfArity ``Sem.Val.ref 1 then do
          if (← reduce ownRaw.appArg!).isAppOfArity ``Option.some 2 then
            mkAppM ``Sem.Tv.ArrayFacts.at_address #[sourceView]
          else pure sourceView
        else pure sourceView
      let sourceView ← mkAppM ``Sem.Tv.ArrayFacts.reraw #[sourceView,← ClassFacts.refl canonical]
      let u := (← inferType sourceView).getAppArgs
      let (sourceElem,sourceTag) ← match c.facts.equations[key u[7]!]? with
        | some eq => pure ((← inferType eq).getAppArgs[2]!,eq)
        | none => pure (u[7]!,← ClassFacts.refl u[7]!)
      unless ← isDefEq sourceElem ty.appArg! do throwError "moved array has a different element tag"
      let sourceTag := mkExpectedPropHint sourceTag (← mkEq u[7]! ty.appArg!)
      let shape ← mkAppM ``Option.isNone #[← mkAppM ``Sem.Ty.arrayShape #[ty]]
      unless (← reduce shape).isConstOf ``Bool.false do throwError "moved array has no accepted shape"
      let shapeEq := mkExpectedPropHint (← ClassFacts.refl shape) (← mkEq shape (mkConst ``Bool.false))
      let accepted ← mkAppM ``Sem.Tv.ArrayFacts.return_accepts #[sourceView,ty.appArg!,sourceTag,shapeEq]
      let hsource ← mkAppM ``Sem.Tv.mutable_at_array
        #[c.doc,heap,source,u[7]!,u[8]!,← mkAppM ``Sem.Tv.ArrayFacts.stored #[sourceView]]
      pure (accepted,hsource,some sourceView,none)
    else if ty.isAppOfArity ``Sem.Ty.cls 1 then do
      let some sourceView := c.facts.objects[key value]? <|> c.facts.objects[key raw]? |
        throwError "moved reference needs its object view"
      let ownRaw ← reduce (← inferType sourceView).getAppArgs[1]!
      let sourceView ← if ownRaw.isAppOfArity ``Sem.Val.ref 1 then do
          if (← reduce ownRaw.appArg!).isAppOfArity ``Option.some 2 then
            mkAppM ``Sem.Tv.ObjectFacts.at_address #[sourceView]
          else pure sourceView
        else pure sourceView
      let u := (← inferType sourceView).getAppArgs
      let sourceView ← mkAppOptM ``Sem.Tv.ObjectFacts.mk
        #[u[0]!,canonical,u[2]!,u[3]!,u[4]!,← ClassFacts.refl canonical,← mkAppM ``Sem.Tv.ObjectFacts.stored #[sourceView]]
      let owned ← mkAppM ``Sem.valueClass #[c.doc,u[2]!]
      let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
      let declared ← mkAppM ``Option.isNone #[← mkAppM ``Sem.findClass #[c.doc,ty.appArg!]]
      let sub ← mkAppM ``Option.getD #[← mkAppM ``Sem.subclass #[c.doc,u[2]!,ty.appArg!],mkConst ``Bool.false]
      let accepted ← mkAppM ``Sem.Tv.ObjectFacts.return_accepts
        #[sourceView,c.doc,ty.appArg!,← ClassFacts.refl declared,← ClassFacts.refl sub]
      if ownedValue.isConstOf ``Bool.false then
        let hsource ← mkAppM ``Sem.Tv.mutable_at_object
          #[c.doc,heap,source,u[2]!,u[4]!,← mkAppM ``Sem.Tv.ObjectFacts.stored #[sourceView],ownedEq]
        pure (accepted,hsource,none,none)
      else
        -- An immutable value is copied: it reaches only immutable objects.
        let expected ← mkAppM ``Sem.Tv.ImmutableReach #[c.doc,heap,canonical]
        let fromRow := c.facts.immutableRows[key canonical]? <|>
          c.facts.immutableRows[key value]? <|> c.facts.immutableRows[key raw]?
        let immutable ← if let some proof := fromRow then do
            if ← isDefEq (← inferType proof) expected then pure proof else
              mkAppM ``Sem.Tv.ObjectFacts.immutableReach
                #[sourceView,← mkAppM ``Sem.Tv.HeapState.typed #[heapState],← ValueGraph.buildLayout c.doc,
                  ownedEq]
          else
            mkAppM ``Sem.Tv.ObjectFacts.immutableReach
              #[sourceView,← mkAppM ``Sem.Tv.HeapState.typed #[heapState],← ValueGraph.buildLayout c.doc,
                ownedEq]
        pure (accepted,mkConst ``True.intro,none,some immutable)
    else throwError "field store has no reference descriptor"
  let accepted := mkExpectedPropHint accepted
    (← mkEq (← mkAppM ``Sem.accepts #[c.doc,heap,fieldTy,canonical]) (mkConst ``Bool.true))
  -- The destination object, its root occurrence and its declarations.
  let some path ← ReferenceOrigin.atRaw c.facts.rootPaths o[1]! (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj]) |
    throwError "field store needs its live-root occurrence"
  let targetRoot := (← inferType path).getAppArgs[4]!
  let targetIndex ← pathIndex path
  let allocated := if immutable.isSome then orderedAllocated c.facts.allocatedRoots sourceIndex targetIndex
    else movedAllocated c.facts.allocatedRoots sourceIndex targetIndex
  let (ordered,permutation) ← rootOrder (← rootList hs[6]!) #[sourceRoot,targetRoot]
  let reordered ← mkAppM ``Sem.Tv.HeapState.perm #[heapState,permutation]
  let sourceValue ← mkAppM ``Sem.Tv.LiveRoot.value #[ordered[0]!]
  -- A parameter root keeps its entry spelling; its view's raw equation names it.
  let hv' ← if ← isDefEq sourceValue canonical then
      pure (mkExpectedPropHint (← ClassFacts.refl canonical) (← mkEq sourceValue canonical))
    else
      let sourceView := c.facts.objects[key value]? <|> c.facts.objects[key raw]? <|>
        c.facts.arrays[key value]? <|> c.facts.arrays[key raw]?
      let some sourceView := sourceView | throwError "moved root has a different identity"
      let rawEq ← mkAppM (if (← inferType sourceView).isAppOf ``Sem.Tv.ArrayFacts then
        ``Sem.Tv.ArrayFacts.raw else ``Sem.Tv.ObjectFacts.raw) #[sourceView]
      unless ← isDefEq (← inferType rawEq).getAppArgs[1]! sourceValue do
        throwError "moved root has a different identity"
      let target ← mkEq sourceValue canonical
      unless ← isDefEq (← inferType rawEq) target do throwError "moved root has a different identity"
      pure (mkExpectedPropHint rawEq target)
  let ownedTarget ← mkAppM ``Sem.valueClass #[c.doc,o[2]!]
  let (ownedTargetValue,ownedTargetEq) ← ValueGraph.classEquation ownedTarget
  let targetOwned := ownedTargetValue.isConstOf ``Bool.false
  unless targetOwned || immutable.isSome do throwError "field move targets an immutable object"
  let htarget ← mkAppM ``Sem.Tv.RootPath.reaches_object #[path,obj]
  let declsOf ← mkAppM ``Sem.fieldsOf #[c.doc,o[2]!]
  let found ← reduce declsOf
  unless found.isAppOfArity ``Option.some 2 do throwError "field store has no declaring records"
  let keyPair ← mkAppM ``Prod.mk #[a[1]!,a[2]!]
  let checked ← mkAppM ``Sem.Tv.fieldTypesAt #[found.appArg!,keyPair,fieldTy]
  let check ← ClassFacts.refl checked
  unless ← isDefEq (← inferType check) (← mkEq checked (mkConst ``Bool.true)) do
    throwError "field store has conflicting declaring descriptors"
  let sameTypes ← mkAppM ``Sem.Tv.fieldTypesAt_sound #[found.appArg!,keyPair,fieldTy,check]
  let building := fun (r : Expr) => do
    let b ← mkAppM ``Sem.Tv.LiveRoot.building #[r]
    unless (← reduce b).isConstOf ``Bool.false do throwError "move needs a settled source root"
    pure (mkExpectedPropHint (← ClassFacts.refl b) (← mkEq b (mkConst ``Bool.false)))
  let scope ← storeScope c.facts c.doc forest o[1]! o[3]! (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj])
  -- A building constructor receiver whose own non-nullable reference fields
  -- hold references is settled first: its occurrence becomes an ordinary root.
  let (ordered,reordered) ← do
    let b ← mkAppM ``Sem.Tv.LiveRoot.building #[ordered[0]!]
    if !(← reduce b).isConstOf ``Bool.true then pure (ordered,reordered) else
    let some sourceObj := c.facts.objects[key value]? <|> c.facts.objects[key raw]? | pure (ordered,reordered)
    let s := (← inferType sourceObj).getAppArgs
    let check ← mkAppM ``Sem.Tv.fieldsNonnull #[c.doc,s[2]!,s[4]!]
    if !(← reduce check).isConstOf ``Bool.true then pure (ordered,reordered) else
    let settled ← mkAppM ``Sem.Tv.HeapState.settle
      #[reordered,source,s[2]!,s[4]!,hv',← mkAppM ``Sem.Tv.ObjectFacts.stored #[sourceObj],
        mkExpectedPropHint (← ClassFacts.refl check) (← mkEq check (mkConst ``Bool.true))]
    let roots ← reduce (← inferType settled).getAppArgs[6]!
    pure (ordered.set! 0 roots.getAppArgs[1]!,settled)
  let moved ← if let some immutable := immutable then do
      -- The target is an owned object, or this constructor's building receiver.
      let ft := (← inferType forest).getAppArgs
      let receiver ← mkAppM ``Option.some #[o[3]!]
      let mutableProp ← mkAppM ``Sem.Tv.MutableAt #[c.doc,heap,o[3]!]
      let b ← mkAppM ``Sem.Tv.LiveRoot.building #[ordered[1]!]
      let targetValue ← mkAppM ``Sem.Tv.LiveRoot.value #[ordered[1]!]
      let buildingProp ← mkAppM ``And #[← mkEq b (mkConst ``Bool.true),
        ← mkEq targetValue (← mkAppM ``Sem.Val.ref #[receiver])]
      let access ← if targetOwned then
          mkAppOptM ``Or.inl #[some mutableProp,some buildingProp,some (← mkAppM ``Sem.Tv.mutable_at_object
            #[c.doc,heap,o[3]!,o[2]!,o[4]!,← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj],ownedTargetEq])]
        else do
          unless (← reduce b).isConstOf ``Bool.true do throwError "immutable field store needs its building receiver"
          unless ← isDefEq targetValue o[1]! do throwError "immutable field store needs its building receiver"
          let rootEq := mkExpectedPropHint (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj])
            (← mkEq targetValue (← mkAppM ``Sem.Val.ref #[receiver]))
          let bEq := mkExpectedPropHint (← ClassFacts.refl b) (← mkEq b (mkConst ``Bool.true))
          mkAppOptM ``Or.inr #[some mutableProp,some buildingProp,some (← mkAppM ``And.intro #[bEq,rootEq])]
      let ownedEq ← mkEq ownedTarget (mkConst ``Bool.false)
      let receiverEq ← mkEq ft[3]! receiver
      let allowed ← if targetOwned then
          mkAppOptM ``Or.inl #[some ownedEq,some receiverEq,some ownedTargetEq]
        else if ← isDefEq ft[3]! receiver then
          mkAppOptM ``Or.inr #[some ownedEq,some receiverEq,some (← ClassFacts.refl ft[3]!)]
        else if let some same ← receiverIdentity c.facts forest o[1]! o[3]!
            (← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj]) then
          mkAppOptM ``Or.inr #[some ownedEq,some receiverEq,some same]
        else throwError "immutable field store targets an object outside its constructor receiver"
      let reachAt ← withLocalDeclD `v (mkConst ``Sem.Val) fun v => do
        mkLambdaFVars #[v] (← mkAppM ``Sem.Tv.ImmutableReach #[c.doc,heap,v])
      let hi ← mkAppM ``Eq.mpr #[← mkCongrArg reachAt hv',immutable]
      pure (← mkAppM ``Sem.Tv.HeapState.copy_field
        #[ordered[0]!,ordered[1]!,reordered,o[3]!,source,o[2]!,o[4]!,keyPair,f[5]!,
          ← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj],hv',← building ordered[0]!,hi,htarget,access,allowed,
          found.appArg!,← ClassFacts.refl declsOf,sameTypes,accepted,scope])
    else pure (← mkAppM ``Sem.Tv.HeapState.move_field
      #[ordered[0]!,ordered[1]!,reordered,o[3]!,source,o[2]!,o[4]!,keyPair,f[5]!,
        ← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj],ownedTargetEq,hv',hsource,htarget,
        found.appArg!,← ClassFacts.refl declsOf,sameTypes,accepted,← building ordered[0]!,scope])
  let isRef ← mkAppM ``Sem.Ty.isRef #[fieldTy]
  let storeEq ← mkAppM ``Sem.Tv.field_move_store
    #[c.doc,state,a[0]!,a[1]!,a[2]!,o[3]!,o[2]!,o[4]!,f[5]!,f[6]!,value,source,resolved,
      ← ClassFacts.refl isRef,← mkAppM ``Sem.Tv.FieldFacts.accepted #[slot],identity,accepted]
  let post := (← inferType storeEq).getAppArgs[2]!.appArg!
  -- The model's store: a field update of the object's model.
  let head ← ReferenceEval.modelHead model
  let op := if head.isAppOfArity ``Bind.bind 6 then head.getAppArgs[4]! else head
  let some opName := op.getAppFn.constName? | throwError "field model is not a store"
  unless opName == ``Java.putfield do throwError "field model is not a store"
  let opProof ← ReferenceStore.storeDef (evalFacts c) op ``Java.putfield
  let result ← reduce (← inferType opProof).getAppArgs[2]!
  unless result.isAppOfArity ``JResult.ok 2 do throwError "field model is not successful"
  let (modelId,goal) ← (← goal.define `tv_moved_model_object (← inferType result.appArg!) result.appArg!).intro `tv_moved_model_object
  goal.withContext do
  let opProof := mkExpectedPropHint opProof (← mkEq op (← mkAppM ``JResult.ok #[mkFVar modelId]))
  let (next,modelEq) ← ReferenceStore.advance (evalFacts c) model opProof
  let goal ← changeModel goal model next modelEq
  let goal ← refine goal (← app c "store" (args c state ++ #[post,place,rhs,value,kontExpr k,next,c.rel,hv,storeEq]))
  goal.withContext do
  let (stateId,goal) ← (← goal.define `tv_move_state (mkConst ``Sem.St) post).intro `tv_move_state
  goal.withContext do
  let post' := mkFVar stateId
  let heap' ← mkAppM ``Sem.St.heap #[post']
  let atHeap := fun (proof : Expr) (index : Nat) => do
    let type ← inferType proof
    pure (mkExpectedPropHint proof (mkAppN type.getAppFn (type.getAppArgs.set! index heap')))
  let newState ← atHeap (mkProj ``And 0 moved) 4
  let (stateFact,goal) ← (← goal.define `tv_move_heap_state (← inferType newState) newState).intro `tv_move_heap_state
  goal.withContext do
  let newState := mkFVar stateFact
  let rest := mkProj ``And 1 moved
  let hns := mkProj ``And 0 rest
  let rest := mkProj ``And 1 rest
  let slotFrame ← if immutable.isSome then pure rest else mkAppM ``And.left #[rest]
  -- The destination object's views after the move.
  let updated ← mkAppM ``Sem.Tv.field_update
    #[c.doc,heap,o[1]!,o[2]!,o[3]!,o[4]!,a[1]!,a[2]!,f[5]!,f[6]!,canonical,obj,slot,accepted]
  let newObj ← atHeap (mkProj ``And 0 updated) 0
  let newSlot ← atHeap (mkProj ``And 1 updated) 1
  let (objId,goal) ← (← goal.define `tv_stored_object (← inferType newObj) newObj).intro `tv_stored_object
  goal.withContext do
  let (slotId,goal) ← (← goal.define `tv_stored_field (← inferType newSlot) newSlot).intro `tv_stored_field
  goal.withContext do
  let newObj := mkFVar objId
  let newSlot := mkFVar slotId
  let stored ← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj]
  let replacement := (← inferType storeEq).getAppArgs[2]!.appArg!.getAppArgs[1]!.getAppArgs[2]!
  let tags ← mkAppM ``Sem.Tv.set_tags
    #[heap,o[3]!,← mkAppM ``Sem.Obj.obj #[o[2]!,o[4]!],replacement,stored,← ClassFacts.refl o[2]!]
  let update : ReferenceStore.Update := {
    post := post',equation := storeEq,model := next,modelEquation := modelEq,target := o[3]!
    replacement,stored,tags,objectView := some newObj,fieldView := some newSlot,
    heapTyped := some (← mkAppM ``Sem.Tv.HeapState.typed #[newState]),
    originalView := some obj,originalSlot := some slot,after := some canonical}
  -- Every other view is framed by its separate tree or address.
  let (goal,retained) ← ReferenceFrame.build goal c.doc update c.facts.viewSeeds c.locals
    c.facts.rootOccurrences c.facts.rootPaths c.facts.entryForest c.facts.arrays c.facts.objects
    (fun proposition => return c.facts.propositions[← propositionKey proposition]?) c.facts.equations (siblingsOf c.facts)
  goal.withContext do
  let objRaw ← mkAppM ``Sem.Tv.ObjectFacts.raw #[newObj]
  let mut objects := (retained.objects.insert (key o[1]!) newObj).insert (key (← inferType objRaw).getAppArgs[2]!) newObj
  objects ← restateObjects c.facts.objects o[3]! newObj objects
  let (goal,fields) ← ReferenceStore.frameFields goal c.doc obj newObj newSlot c.facts.fields
  goal.withContext do
  let mut retainedFields ← ReferenceFields.transport c.doc heap' tags objects c.facts.fields
  for (index,view) in fields.toArray do retainedFields := retainedFields.insert index view
  let newForest ← mkAppM ``Sem.Tv.HeapState.forest #[newState]
  let rows ← rowsAfterFieldStore c update
  -- Read and result origins: what a value reaches now, it reached before
  -- or the source reached.
  let ho ← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj]
  let mut readSafe : Std.HashMap Expr Expr := {}
  if let some sourceSafe := c.facts.readSafe[key value]? <|> c.facts.readSafe[key raw]? then
    -- Stated at the source's identity: found by that spelling, or converted.
    let sourceSafe ← if ← isDefEq (← inferType sourceSafe).getAppArgs[4]! (← inferType identity).getAppArgs[2]! then
        pure sourceSafe
      else mkAppM ``Sem.Tv.ReadSafe.raw_eq #[sourceSafe,identity]
    let mut done : Std.HashMap Expr Expr := {}
    for (rawKey,safe) in (liveReadSafe c.facts c.locals).toArray do
      let next ← if let some proof := done[safe]? then pure proof else
        atHeap (← mkAppM ``Sem.Tv.ReadSafe.move_field #[keyPair,ho,hns,safe,sourceSafe]) 3
      done := done.insert safe next
      readSafe := readSafe.insert rawKey next
    let next ← atHeap (← mkAppM ``Sem.Tv.ReadSafe.move_field #[keyPair,ho,hns,sourceSafe,sourceSafe]) 3
    readSafe := (readSafe.insert (key value) next).insert (key canonical) next
  let mut origins : Std.HashMap Expr Expr := {}
  if let some sourceOrigin := c.facts.resultOrigins[key value]? <|> c.facts.resultOrigins[key raw]? then
    let sourceOrigin := mkExpectedPropHint sourceOrigin (setArg (← inferType sourceOrigin) 4 canonical)
    if immutable.isNone then
      for (rawKey,origin) in c.facts.resultOrigins.toArray do
        origins := origins.insert rawKey
          (← atHeap (← mkAppM ``Sem.Tv.ResultOrigin.move_field #[keyPair,ho,hns,origin,sourceOrigin]) 3)
  if let some immutable := immutable then
    for (rawKey,origin) in c.facts.resultOrigins.toArray do
      origins := origins.insert rawKey
        (← atHeap (← mkAppM ``Sem.Tv.ResultOrigin.copy_field #[keyPair,ho,hns,immutable,origin]) 3)
  let newRoots := (← inferType newForest).getAppArgs[6]!
  let first ← mkAppM ``getElem? #[newRoots,mkNatLit 0]
  let occurrence := mkExpectedPropHint (← ClassFacts.refl first) (← mkEq first (← mkAppM ``Option.some #[ordered[1]!]))
  let present ← mkAppM ``Sem.Tv.FieldFacts.stored #[slot]
  let sourcePath ← atHeap (← mkAppOptM ``Sem.Tv.RootPath.moved_field_source
    #[some c.doc,none,some newRoots,some (mkNatLit 0),some ordered[1]!,none,some source,none,none,none,none,
      some ho,some occurrence,some htarget,some present]) 1
  let mut rootPaths ← ReferenceOrigin.initial (some newForest)
  -- Field children of the retained objects keep their paths from the new
  -- roots through the retained slots. Only a value without a path gets
  -- one: a root's own path and the moved source's path stay.
  for (raw,path) in (← ReferenceOrigin.fields rootPaths objects retainedFields).toArray do
    unless rootPaths.contains raw do rootPaths := rootPaths.insert raw path
  if immutable.isNone then
    rootPaths := (rootPaths.insert (key value) sourcePath).insert (key canonical) sourcePath
  let movedSlot ← mkAppM ``Sem.Tv.moved_field_slot #[o[4]!,keyPair,f[6]!,source,present]
  let ctor ← do
    let receiver := (← inferType forest).getAppArgs[3]!
    isDefEq receiver (← mkAppM ``Option.some #[o[3]!])
  let parent : ReferencePath.Parent := {raw := o[1]!,ctor,fieldKey := some keyPair,fieldSlot := some movedSlot}
  let mut parents : ReferencePath.Parents := {}
  for (child,saved) in c.facts.parents.toArray do
    -- A saved child of this field is replaced; other keys keep their slots.
    if saved.raw.consumeMData == o[1]!.consumeMData then
      if let some savedKey := saved.fieldKey then
        if ← isDefEq savedKey keyPair then continue
    parents := parents.insert child saved
  let facts := {c.facts with
    arrays := retained.arrays,objects,fields := retainedFields,rows
    heapState := some newState
    cells := none
    entryForest := some newForest
    heapTyped := some (← mkAppM ``Sem.Tv.HeapState.typed #[newState])
    heapDomain := none
    slotBack := ← c.facts.slotBack.mapM fun back => do
      let g := (← inferType newForest).getAppArgs
      mkAppM ``Sem.Tv.slotBack_frame #[c.doc,g[1]!,g[2]!,heap,heap',g[5]!,back,slotFrame]
    rootOccurrences := ← ReferenceFrame.occurrences (some newForest)
    rootPaths,readSafe,resultOrigins := origins
    parents := if immutable.isSome then parents else
      (parents.insert (key value) parent).insert (key canonical) parent
    allocatedRoots := allocated
    heapChanged := true}
  let _ := sourceArray
  let locals ← ReferenceEval.after c.doc state post' c.locals
  let (goal,facts,locals) ← shareContinuation goal facts locals post'
  goal.withContext do
  let (goal,model,equality,views) ← ReferencePath.ascend goal c.doc update
    (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[o[3]!]]) c.facts.parents
    {arrays := facts.arrays,objects := facts.objects,rows := facts.rows,scalarRows := facts.scalarRows,
                fields := facts.fields,equations := facts.equations}
    c.facts.arrays c.facts.rootPaths c.facts.entryForest c.facts.heapTyped c.facts.equations
  goal.withContext do
    let lengths ← parentLengths facts.lengths views.arrays
    let facts := {facts with arrays := views.arrays,objects := views.objects,rows := views.rows,fields := views.fields,lengths,equations := views.equations}
    let goal ← changeModel goal next model equality
    return (goal,{c with facts,locals},post',model)

/-- A model call of the recursive block: its member and, backward, the
member's model at the block's fixed arguments, which decodes the call. -/
private def recursionRoute (c : Context) (model : Expr) : MetaM (Option (Nat × Option Expr)) := do
  let some frame := c.facts.recursion | return none
  let head ← ReferenceEval.modelHead model
  unless head.isAppOfArity ``Bind.bind 6 do return none
  let op := head.getAppArgs[4]!.consumeMData
  let fn := op.getAppFn.consumeMData
  if frame.forward then
    let some name := fn.constName? | return none
    let some j := frame.indices.find? name | return none
    return some (j,none)
  let some j := frame.approxs.toArray.findSome? (fun (j, approx) => if approx == fn then some j else none) | return none
  let full := mkAppN (mkConst frame.names[j]! frame.levels) (frame.perms[j]!.buildArgs frame.fixed op.getAppArgs)
  return some (j,some full)

/-- The model arguments of a member's model at its ordinary arguments: a
nullary method's model takes the emitter's dummy unit. -/
private def modelArgs (fn : Expr) (models : Array Expr) : MetaM (Array Expr) := do
  let type ← whnf (← inferType fn)
  if type.isForall && type.bindingDomain!.isConstOf ``Unit then return #[mkConst ``Unit.unit]
  return models

/-- The binders of one argument row of a recursive member's motive, in the
order the walk applies them: raw value, model (unless fixed), position,
acceptance and abstraction row. `k` receives the row's facts. -/
private partial def withMotiveRows {α : Type} (doc method entry : Expr) (types : Array Expr)
    (fixedModel : Nat → Option Expr) (k : Array EntryGraph.RowArgument → Array Expr → MetaM α)
    (i : Nat := 0) (rows : Array EntryGraph.RowArgument := #[]) (binders : Array Expr := #[]) : MetaM α := do
  if i ≥ types.size then return ← k rows binders
  let params ← mkAppM ``Sem.ordinaryParams #[method]
  let param ← reduce (← mkAppM ``Option.get! #[← mkAppM ``getElem? #[params,mkNatLit i]])
  let heap ← mkAppM ``Sem.Entry.heap #[entry]
  withLocalDeclD `tv_value (mkConst ``Sem.Val) fun v => do
    let withModel := fun (body : Expr → Array Expr → MetaM α) => do
      match fixedModel i with
      | some t => body t #[]
      | none => withLocalDeclD `tv_model types[i]! fun x => body x #[x]
    withModel fun x xs => do
      let at_ ← mkEq (← mkAppM ``getElem? #[← mkAppM ``Sem.Entry.args #[entry],mkNatLit i])
        (← mkAppM ``Option.some #[v])
      let accepted ← mkEq (← mkAppM ``Sem.accepts #[doc,heap,← mkAppM ``Sem.Ir.Param.ty #[param],v])
        (mkConst ``Bool.true)
      let inst ← synthInstance (mkApp (mkConst ``Sem.Abs) types[i]!)
      let ctor ← mkAppM ``Bool.and #[← mkAppM ``Sem.isCtor #[method],← mkAppM ``BEq.beq #[mkNatLit i,mkNatLit 0]]
      let abstract ← mkAppOptM ``Sem.abstract #[some types[i]!,some inst,some doc,some heap,
        some (← mkAppM ``Sem.Ir.Param.nullable #[param]),some v,some ctor]
      let row ← mkEq abstract (← mkAppM ``Option.some #[x])
      withLocalDeclD `tv_at at_ fun ha => withLocalDeclD `tv_accepted accepted fun hc =>
        withLocalDeclD `tv_row row fun hr => do
          let r : EntryGraph.RowArgument := {value := v,model := x,atEntry := ha,accepted := hc,row := hr}
          withMotiveRows doc method entry types fixedModel k (i+1) (rows.push r) (binders ++ #[v] ++ xs ++ #[ha,hc,hr])

/-- The ordinary parameter types of a member's full model type. -/
private partial def parameterTypes (type : Expr) : MetaM (Array Expr) := do
  let type ← whnf type
  if type.isForall then
    if type.bindingDomain!.isConstOf ``Unit then return #[]
    return #[type.bindingDomain!] ++ (← parameterTypes type.bindingBody!)
  return #[]

/-- One member's motive over its entry: the listed words, constructor entry,
typed heap, argument rows and their count, then `leaf` at the rows' models. -/
private def memberEntry (doc fn : Expr) (m : MemberEntry) (fixedModel : Nat → Option Expr)
    (leaf : Expr → Array Expr → Array Expr → MetaM Expr)
    (extra : Expr → Array Expr → (Array Expr → MetaM Expr) → MetaM Expr) :
    MetaM Expr := do
  let types ← parameterTypes (← inferType fn)
  withLocalDeclD `tv_entry (mkConst ``Sem.Entry) fun e => do
    let a ← mkAppM ``Sem.A #[doc,m.id,m.words,e]
    let c ← mkAppM ``Sem.ctorEntry #[doc,m.id,e]
    let t ← mkAppM ``Sem.Heap.typed #[doc,← mkAppM ``Sem.Entry.heap #[e]]
    withLocalDeclD `tv_assumes a fun ha => withLocalDeclD `tv_constructor c fun hc =>
      withLocalDeclD `tv_heap_typed t fun ht => do
        withMotiveRows doc m.method e types fixedModel fun rows binders => do
          let length ← mkEq (← mkAppM ``List.length #[← mkAppM ``Sem.Entry.args #[e]]) (mkNatLit types.size)
          withLocalDeclD `tv_length length fun hl => do
            extra e (rows.map (·.model)) fun more => do
              mkForallFVars (#[e,ha,hc,ht] ++ binders ++ #[hl] ++ more) (← leaf e (rows.map (·.model)) more)

/-- A member's strong result relation and function instance. -/
private def memberRel (doc fn : Expr) (m : MemberEntry) (e : Expr) : MetaM Expr := do
  let type ← inferType fn
  let inst ← synthInstance (← mkAppM ``Sem.Fn #[type])
  mkAppOptM ``Sem.Tv.Reference.HeapResultRel #[some type,some inst,some doc,some m.id,some m.writes,some e]

private def forwardTarget (doc fn : Expr) (m : MemberEntry) (calls : Expr) : MetaM Expr :=
  memberEntry doc fn m (fun _ => none)
    (fun e models more => do
      let rel ← memberRel doc fn m e
      let state ← mkAppM ``Sem.St.mk #[more[0]!,← mkAppM ``Sem.Entry.heap #[e],← mkAppM ``Sem.Entry.statics #[e]]
      mkAppM ``Sem.Tv.Reference.Simulates #[mkConst ``Sem.Tv.Direction.forward,rel,
        mkApp2 calls state m.method,mkAppN fn (← modelArgs fn models)])
    (fun e _ k => withLocalDeclD `tv_locals (mkConst ``Sem.Locals) fun locals => do
      let params ← mkAppM ``Sem.Ir.Method.params #[m.method]
      let bound ← mkEq (← mkAppM ``Sem.bindParams
          #[doc,← mkAppM ``Sem.Entry.heap #[e],mkConst ``Bool.false,params,← mkAppM ``Sem.Entry.args #[e]])
        (← mkAppM ``Option.some #[locals])
      withLocalDeclD `tv_bound bound fun hb => k #[locals,hb])

def prepareForwardTarget (doc fn : Expr) (member : MemberEntry) : MetaM Unit := do
  PreparedForward.prepare .reference doc member.id fn fun calls =>
    return (← forwardTarget doc fn member calls, 0)

/-- The rows of a call's entry, in a member motive's binder order. -/
private def callRows (c : Context) (call : ReferenceCall.Call) (decodeOp : Expr) (fixedAt : Nat → Bool) :
    MetaM (Array Expr) := do
  let input := call.input.input
  let models := decodeOp.getAppArgs
  let mut binders := #[]
  for i in [:call.input.arguments.size] do
    let a := call.input.arguments[i]!
    let at_ ← mkAppM ``getElem? #[← mkAppM ``Sem.Entry.args #[input],mkNatLit i]
    let at_ := mkExpectedPropHint (← ClassFacts.refl at_) (← mkEq at_ (← mkAppM ``Option.some #[a.value]))
    let model := if fixedAt i then #[] else #[models[i]!]
    binders := binders ++ #[a.value] ++ model ++ #[at_,a.accepted,call.input.rows[i]!]
  let _ := c
  return binders

/-- The strong callee certificate of a call under a recursive block's
induction: a member's from its hypothesis, another callee's from its own
certificate (forward: transported below the step's approximant). -/
private def recursionCertificate (c : Context) (route : Option (Nat × Option Expr))
    (call : ReferenceCall.Call) (state : Expr) : MetaM (Option Expr) := do
  let some frame := c.facts.recursion | return none
  let input := call.input.input
  let entry := call.input.entry
  match route with
  | some (j,decodeOp) =>
    let member : RecursionMember := {id := call.target,method := call.callee,writes := call.metadata.writes,words := call.metadata.words,selected := call.selected}
    frame.reach j member
    let some ih := (frame.hypotheses.find? j) | throwError "recursive callee has no induction hypothesis"
    let ih ← instantiateMVars ih
    let decodeOp := decodeOp.getD call.op
    let fixedAt := fun i => !frame.forward && (frame.perms[j]!.pickFixed (Array.range decodeOp.getAppArgs.size)).contains i
    let rows ← callRows c call decodeOp fixedAt
    let count := call.input.arguments.size
    let lengthTerm ← mkAppM ``List.length #[← mkAppM ``Sem.Entry.args #[input]]
    let length := mkExpectedPropHint (← ClassFacts.refl lengthTerm) (← mkEq lengthTerm (mkNatLit count))
    let base := mkAppN ih (#[input,call.assumed,call.input.ctor,call.typed] ++ rows ++ #[length])
    if frame.forward then
      let hb ← mkAppM ``Sem.Tv.callEntry_rebind #[c.doc,state,entry,call.callee,call.values,call.input.bound]
      let applied := mkAppN base #[← mkAppM ``Sem.St.locals #[entry],hb]
      let r := (← inferType applied).getAppArgs[3]!
      let expected ← mkAppM ``Sem.Tv.Reference.Simulates
        #[mkConst ``Sem.Tv.Direction.forward,r,mkApp2 c.calls entry call.callee,call.op]
      unless ← isDefEq (← inferType applied) expected do
        throwError "recursive callee hypothesis has a different call"
      return some (mkExpectedPropHint applied expected)
    let rel := (← instantiateMVars (← inferType base)).getAppArgs[3]!.getAppArgs
    let applied ← mkAppOptM ``Sem.Tv.Reference.backward_call_run
      #[some rel[0]!,some rel[1]!,some c.doc,some call.target,some call.metadata.writes,some call.callee,some state,
        some entry,some call.values,some call.op,some call.selected,some call.input.bound,some base]
    return some applied
  | none =>
    let some body := call.body | throwError "reference callee has no certificate"
    let fn := call.op.getAppFn
    if frame.forward then
      let some below := frame.below | throwError "approximant call needs its interpreter bound"
      return some (← mkAppM ``Sem.Tv.Reference.entryHeapSimulations_call_below
        #[c.doc,call.target,fn,call.metadata.writes,call.metadata.words,c.calls,below,call.callee,state,entry,
          call.values,call.op,body,call.selected,call.input.bound,call.assumed,call.input.ctor,call.typed,
          call.input.applied])
    return some (← mkAppM ``Sem.Tv.Reference.entryHeapSimulations_call_backward
      #[c.doc,call.target,fn,call.metadata.writes,call.metadata.words,call.callee,state,entry,
        call.values,call.op,body,call.selected,call.input.bound,call.assumed,call.input.ctor,call.typed,
        call.input.applied])


/-- A caller value passed to a callee keeps its provenance when every
argument has one (a scalar or null by its empty reach) and the callee reads
no static slot (`HeapState.arg_resultOrigin`). -/
private def argumentOrigins (c : Context) (target input : Expr) (values : Array Expr)
    (prior args heap access domain : Expr) (resultOrigins : Std.HashMap Expr Expr) :
    MetaM (Std.HashMap Expr Expr) := do
  let mut resultOrigins := resultOrigins
  let mut pending := #[]
  for v in values do
    if resultOrigins.contains (key v) then continue
    if let some origin := c.facts.resultOrigins[key v]? <|> c.facts.resultOrigins[key (← reduce v)]? then
      pending := pending.push (v,origin)
  if pending.isEmpty then return resultOrigins
  let some readsNil ← ReadsNil.proof? c.doc target | return resultOrigins
  let before := (← inferType prior).getAppArgs[4]!
  let entry := (← inferType prior).getAppArgs[2]!
  let pred ← withLocalDeclD `v (mkConst ``Sem.Val) fun v => do
    mkLambdaFVars #[v] (← mkAppM ``Sem.Tv.ResultOrigin #[c.doc,c.method,entry,before,v])
  -- Each argument's origin; a scalar or null by its empty reach.
  let argOrigin := fun (v : Expr) => do
    let wanted := (mkApp pred v).headBeta
    if let some origin := c.facts.resultOrigins[key v]? <|> c.facts.resultOrigins[key (← reduce v)]? then
      if ← isDefEq (← inferType origin) wanted then return some (mkExpectedPropHint origin wanted)
    let raw ← reduce v
    let scalar ← mkAppM ``Sem.Tv.scalarValue #[v]
    let isNull ← if raw.isAppOfArity ``Sem.Val.ref 1 then
        pure ((← reduce raw.appArg!).isAppOf ``Option.none)
      else pure false
    let empty ← if (← reduce scalar).isConstOf ``Bool.true then
        pure (some (← mkAppM ``Sem.Tv.scalar_noReach #[before,v,← ClassFacts.refl (mkConst ``Bool.true)]))
      else if isNull then
        pure (some (mkExpectedPropHint (← mkAppM ``Sem.Tv.null_noReach #[before])
          (← withLocalDeclD `n (mkConst ``Nat) fun n => do
            mkForallFVars #[n] (← mkAppM ``Not #[← mkAppM ``Sem.reach #[before,v,n]]))))
      else pure none
    match empty with
    | some empty => return some (← mkAppM ``Sem.Tv.resultOrigin_scalar #[c.doc,c.method,entry,before,v,empty])
    | none => return none
  let mut all ← mkAppOptM ``List.forall_mem_nil #[some (mkConst ``Sem.Val),some pred]
  let mut tail ← mkListLit (mkConst ``Sem.Val) []
  for v in values.reverse do
    let some origin ← argOrigin v | return resultOrigins
    let cons ← mkAppOptM ``List.forall_mem_cons #[some (mkConst ``Sem.Val),some pred,some v,some tail]
    all ← mkAppM ``Iff.mpr #[cons,← mkAppM ``And.intro #[origin,all]]
    tail ← mkAppM ``List.cons #[v,tail]
  let argsList ← mkAppM ``Sem.Entry.args #[input]
  unless ← isDefEq argsList tail do return resultOrigins
  let everyArg := mkExpectedPropHint all (← withLocalDeclD `v (mkConst ``Sem.Val) fun v => do
    mkForallFVars #[v] (← mkArrow (← mkAppM ``Membership.mem #[argsList,v]) (mkApp pred v).headBeta))
  let inputHeap ← mkAppM ``Sem.Entry.heap #[input]
  let heapEq := mkExpectedPropHint (← ClassFacts.refl inputHeap) (← mkEq inputHeap before)
  for (v,_) in pending do
    let some i := values.idxOf? v | continue
    let selected ← mkAppM ``getElem? #[argsList,mkNatLit i]
    let member ← mkAppM ``List.mem_of_getElem?
      #[mkExpectedPropHint (← ClassFacts.refl selected) (← mkEq selected (← mkAppM ``Option.some #[v]))]
    -- The method is explicit: its literal id does not determine it.
    let attempt ← observing? do
      mkAppOptM ``Sem.Tv.HeapState.arg_resultOrigin
        #[some c.doc,some c.method,none,none,none,none,none,some prior,some target,some input,some heap,some v,
          some heapEq,some member,some access,some domain,some readsNil,some everyArg,some args]
    if let some origin := attempt then
      resultOrigins := (resultOrigins.insert (key v) origin).insert (key (← reduce v)) origin
  return resultOrigins

/-- Whether a loop body stores one of the given locals (a copy or move of
its value into the heap); an outline's body is scanned in place of its node. -/
private partial def storesLocal (body : Expr) (names : Array String) (method : Expr) : MetaM Bool := do
  let mut rest := body
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do return false
    let stmt ← reduce rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
    let a := stmt.getAppArgs
    let mut children := #[]
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.store =>
      let e ← reduce a[1]!
      if e.isAppOfArity ``Sem.Ir.Expr.load 1 then
        let place ← reduce e.appArg!
        if place.isAppOfArity ``Sem.Ir.Place.local 1 then
          if let .lit (.strVal name) ← reduce place.appArg! then
            if names.contains name then return true
    | ``Sem.Ir.Stmt.ite => children := #[a[1]!,a[2]!]
    | ``Sem.Ir.Stmt.loop | ``Sem.Ir.Stmt.block => children := #[a[1]!]
    | ``Sem.Ir.Stmt.switch =>
      let mut cases ← reduce a[1]!
      while cases.isAppOfArity ``List.cons 3 do
        children := children.push (← reduce cases.getAppArgs[1]!).getAppArgs[3]!
        cases ← reduce cases.getAppArgs[2]!
      children := children.push a[2]!
    | ``Sem.Ir.Stmt.outlined =>
      let (outline,_) ← outlineOf method a[0]!
      children := #[← mkAppM ``Sem.Ir.Outline.body #[outline]]
    | _ => pure ()
    for child in children do
      if ← storesLocal child names method then return true
  return false

/-- A loop whose body stores a local bound to the building constructor
receiver settles that receiver at its entry when it is ready: every pass
then starts from the same ordinary occurrence (a copy in the body would
settle it). Paths keep their positions; the receiver's own name the settled
occurrence. -/
private def settleForLoop (c : Context) (body : Expr) : MetaM Context := do
  let some state := c.facts.heapState | return c
  let some env := c.locals | return c
  let roots ← rootList (← inferType state).getAppArgs[6]!
  let mut found := none
  for i in [:roots.size] do
    if (← reduce (← mkAppM ``Sem.Tv.LiveRoot.building #[roots[i]!])).isConstOf ``Bool.true then
      found := some i
      break
  let some index := found | return c
  let root := roots[index]!
  let value ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
  let mut names := #[]
  for (name,v) in env.bindings do
    if (← reduce v).consumeMData == value.consumeMData then names := names.push name
  if names.isEmpty then return c
  unless ← storesLocal body names c.method do return c
  let some view := c.facts.objects[key value]? | return c
  let o := (← inferType view).getAppArgs
  let check ← mkAppM ``Sem.Tv.fieldsNonnull #[c.doc,o[2]!,o[4]!]
  unless (← reduce check).isConstOf ``Bool.true do return c
  let (_,toFront) ← rootOrder roots #[root]
  let reordered ← mkAppM ``Sem.Tv.HeapState.perm #[state,toFront]
  let rawEq ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
  let rootValue ← mkAppM ``Sem.Tv.LiveRoot.value #[root]
  let hv := mkExpectedPropHint rawEq (← mkEq rootValue (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[o[3]!]]))
  let settled ← mkAppM ``Sem.Tv.HeapState.settle
    #[reordered,o[3]!,o[2]!,o[4]!,hv,← mkAppM ``Sem.Tv.ObjectFacts.stored #[view],
      mkExpectedPropHint (← ClassFacts.refl check) (← mkEq check (mkConst ``Bool.true))]
  let settledRoots ← rootList (← inferType settled).getAppArgs[6]!
  let settledRoot := settledRoots[0]!
  let wanted := roots.set! index settledRoot
  let (_,back) ← rootOrder settledRoots wanted
  let restored ← mkAppM ``Sem.Tv.HeapState.perm #[settled,back]
  let literal ← mkListLit (mkConst ``Sem.Tv.LiveRoot) wanted.toList
  let restored := mkExpectedPropHint restored (setArg (← inferType restored) 6 literal)
  let mut paths : ReferenceOrigin.Paths := {}
  for (k,path) in c.facts.rootPaths.toArray do
    let p := (← inferType path).getAppArgs
    let some i ← getNatValue? (← reduce p[3]!) | continue
    let r := if i == index then settledRoot else p[4]!
    let selected ← mkAppM ``getElem? #[literal,mkNatLit i]
    let occurrence := mkExpectedPropHint (← ClassFacts.refl selected) (← mkEq selected (← mkAppM ``Option.some #[r]))
    let reachedType ← withLocalDeclD `n (mkConst ``Nat) fun n => do
      mkForallFVars #[n] (← mkArrow (← mkAppM ``Sem.reach #[p[1]!,p[5]!,n])
        (← mkAppM ``Sem.reach #[p[1]!,← mkAppM ``Sem.Tv.LiveRoot.value #[r],n]))
    let reached := mkExpectedPropHint (← mkAppM ``Sem.Tv.RootPath.reached #[path]) reachedType
    let moved ← mkAppOptM ``Sem.Tv.RootPath.mk
      #[some p[0]!,some p[1]!,some literal,some (mkNatLit i),some r,some p[5]!,some occurrence,some reached]
    paths := paths.insert k moved
  let forest ← mkAppM ``Sem.Tv.HeapState.forest #[restored]
  return {c with facts := {c.facts with
    heapState := some restored
    entryForest := some forest
    rootOccurrences := ← ReferenceFrame.occurrences (some forest)
    rootPaths := paths}}

/-- A map of expressions with every key and value renamed. -/
private def mapMap (f : Expr → Expr) (m : Std.HashMap Expr Expr) : Std.HashMap Expr Expr :=
  m.fold (init := {}) fun acc k v => acc.insert (f k) (f v)

/-- The walk's facts with every expression renamed (a step's entry bindings
replaced by another step's): the caches of local definitions are dropped,
and the shared callee certificates are kept. -/
private def mapFacts (f : Expr → Expr) (facts : Facts) : Facts :=
  let mapFields := fun (m : Std.HashMap (Expr × String × String) Expr) =>
    m.fold (init := {}) fun acc (e,a,b) v => acc.insert (f e,a,b) (f v)
  let mapRows := fun (m : Std.HashMap (Expr × Expr) Expr) =>
    m.fold (init := {}) fun acc (a,b) v => acc.insert (f a,f b) (f v)
  {facts with
    statics := StaticContext.map f facts.statics
    equations := mapMap f facts.equations
    propositions := mapMap f facts.propositions
    arrays := mapMap f facts.arrays
    objects := mapMap f facts.objects
    tags := mapMap f facts.tags
    nodeRestrictions := facts.nodeRestrictions.fold (init := {}) fun out model restriction =>
      out.insert (f model) {restriction with predicate := f restriction.predicate,proof := f restriction.proof}
    fields := mapFields facts.fields
    entryForest := facts.entryForest.map f
    entryArgs := facts.entryArgs.map f
    methodSelected := facts.methodSelected.map f
    heapTyped := facts.heapTyped.map f
    heapState := facts.heapState.map f
    heapDomain := facts.heapDomain.map f
    cells := facts.cells.map f
    originalArgsLocated := facts.originalArgsLocated.map f
    nestedAllocations := {}
    objectAllocations := {}
    scalarCalls := {methods := facts.scalarCalls.methods}
    referenceCalls := {facts.referenceCalls with bodies := {},frames := {},selections := {},reads := {}}
    callResult := facts.callResult.map f
    callFrame := facts.callFrame.map f
    callExecution := facts.callExecution.map f
    slotBack := facts.slotBack.map f
    entryMembers := mapMap f facts.entryMembers
    fixedViewSeeds := facts.fixedViewSeeds.map f
    viewSeeds := facts.viewSeeds.map f
    rootOccurrences := facts.rootOccurrences.fold (init := {}) fun acc k (i,r) => acc.insert (f k) (i,f r)
    entryArrays := mapMap f facts.entryArrays
    entryObjects := mapMap f facts.entryObjects
    entryFields := mapFields facts.entryFields
    entryRows := mapRows facts.entryRows
    scalarRows := mapRows facts.scalarRows
    rows := mapRows facts.rows
    resultOrigins := mapMap f facts.resultOrigins
    immutableRows := mapMap f facts.immutableRows
    ctorEntry := facts.ctorEntry.map f
    receiverSound := facts.receiverSound.map f
    receiverOrigins := mapMap f facts.receiverOrigins
    callReadiness := {}
    readSafe := mapMap f facts.readSafe
    parents := facts.parents.fold (init := {}) fun acc k p => acc.insert (f k) {p with
      raw := f p.raw,arrayIndex := p.arrayIndex.map f,arraySlot := p.arraySlot.map f
      fieldKey := p.fieldKey.map f,fieldSlot := p.fieldSlot.map f,record := p.record.map f,field := p.field.map f}
    rootPaths := mapMap f facts.rootPaths
    lengths := mapMap f facts.lengths
    lengthSeeds := facts.lengthSeeds.map f
    divisions := facts.divisions.map fun (a,b,c) => (f a,f b,f c)
    rawEqs := mapMap f facts.rawEqs
    pointRows := facts.pointRows.map f
    entryEquations := mapMap f facts.entryEquations}

private def mapLocals (f : Expr → Expr) (env : ReferenceEval.Locals) : ReferenceEval.Locals :=
  {env with names := f env.names,sim := f env.sim,bindings := env.bindings.map fun (n,v) => (n,f v)}

private def mapKeyed (f : Expr → Expr) (g : LoopKeyed) : LoopKeyed :=
  {g with keys := g.keys.map f,proof := f g.proof,type := f g.type}

/-- A point schema with every expression renamed. -/
private def mapSchema (f : Expr → Expr) (s : LoopSchema) : LoopSchema :=
  {s with
    lengthSeeds := s.lengthSeeds.map f
    bindings := s.bindings.map fun (n,v) => (n,f v)
    statics := f s.statics
    fixedHeap := f s.fixedHeap
    heapState := s.heapState.map f
    staticsEq := s.staticsEq.map f
    slotBack := s.slotBack.map f
    views := s.views.map fun v => {v with keys := v.keys.map f,view := f v.view,anchor := f v.anchor,type := f v.type}
    paths := s.paths.map (mapKeyed f)
    safe := s.safe.map (mapKeyed f)
    origins := s.origins.map (mapKeyed f)
    objects := s.objects.map (mapKeyed f)
    objectRoots := s.objectRoots.map fun r => {r with keys := r.keys.map f,rowType := f r.rowType}
    aliases := s.aliases.map fun (i,e) => (i,f e)
    nodes := s.nodes.map fun n => {n with carrier := f n.carrier,inst := f n.inst}
    slots := s.slots.map fun l => {l with
      child := l.child.map f,parentRaw := f l.parentRaw,index := f l.index,childRaw := f l.childRaw}
    maybes := s.maybes.map fun m => {m with value := f m.value,model := f m.model}
    fresh := s.fresh.map fun r => {r with carrier := f r.carrier,inst := f r.inst,elem := f r.elem,origin := r.origin.map f}
    roots := s.roots.map f}

/-- A continuation with every expression renamed; a loop inside it is not. -/
private partial def mapKont (f : Expr → Expr) : Kont → MetaM Kont
  | .terminal e => return .terminal (f e)
  | .seq body path index outer e => return .seq (f body) path index (← mapKont f outer) (f e)
  | .block id outer e => return .block (f id) (← mapKont f outer) (f e)
  | .repeat _ _ _ _ => throwError "recursive join inside a loop needs its loop's own point"

/-- A join helper of a recursive block at its first call: its point schema
over the method body's effects, relative to the step's entry, and its motive
over that entry and the point. The motive is closed in the induction's
context. -/
private def recursionJoinPoint (c : Context) (state body : Expr) (k : Kont) (j : Nat) (op : Expr)
    (bound : Expr → Expr) : MetaM (LoopSchema × Expr) := do
  let some rec := c.facts.recursion | throwError "recursive join outside its block"
  let fn := mkConst rec.names[j]! rec.levels
  let perm := rec.perms[j]!
  let paramNames ← parameterNames fn
  let varyingNames := perm.pickVarying paramNames
  let methodBody ← mkAppM ``Sem.Ir.Method.body #[c.method]
  let (stores,allocates,assigned,calls) ← loopEffects methodBody c.method
  -- A local the method sets only to null or fresh arrays: null or fresh here.
  let fresh ← freshLocals methodBody c.method (allowNull := true)
  let schema ← pointSchema c state varyingNames op.getAppArgs assigned stores calls op.getAppArgs
    (perm.pickFixed paramNames) {} {} fresh allocates rec.walkBase
  let type := (rec.types j)
  let inner ← pointMotive c schema type type fun approx xs point => do
    target c (← exec c point body k) (bound (mkAppN approx xs))
  let motive ← withLocalDeclD `approx type fun approx => do
    mkLambdaFVars #[approx] (← mkForallFVars rec.entryPrefix (inner.beta #[approx]))
  let some base := rec.base | throwError "recursive join needs its induction's context"
  for fvar in (collectFVars {} motive).fvarIds do
    unless base.contains fvar do throwError "recursive join point depends on its step"
  return (schema,motive)

/-- Current class masks after a call, from indexed prior observations and
its checked tag-preserving heap extension. No payload row is transported. -/
private def callRestrictions (c : Context) (beforeHeap heap domain : Expr)
    (tags : Array Expr) (rows : Std.HashMap (Expr × Expr) Expr) :
    MetaM (Std.HashMap Expr NodeReader.Restriction) := do
  let mut nodeRestrictions := c.facts.nodeRestrictions
  for view in tags do
    -- A prior tag survives the call's checked domain extension.
    -- It restricts the new reader's variants, not its payload.
    try
      let raw := (← inferType view).getAppArgs[1]!
      let carrier ← NodeReader.sourceCarrier view
      let some row := rows[(carrier,key (← reduce raw))]? <|> rows[(carrier,key raw)]? | continue
      let a := (← inferType row).getAppArgs[1]!.getAppArgs
      unless ← isDefEq a[3]! heap do continue
      let some reader ← NodeReader.inspect? a[0]! a[1]! | continue
      let current ← NodeReader.tagged reader row
      let before ← if let some object := c.facts.objects[key raw]? <|> c.facts.objects[key (← reduce raw)]? then
          pure (some (← mkAppM ``Sem.Tv.ObjectFacts.tagged #[object]))
        else pure (c.facts.tags[key raw]? <|> c.facts.tags[key (← reduce raw)]?)
      let some before := before | continue
      let oldRaw := (← inferType before).getAppArgs[1]!
      let before ← if ← isDefEq oldRaw a[5]! then pure before else do
        let same ← if let some same := c.facts.rawEqs[key a[5]!]? then do
            let t := (← inferType same).getAppArgs
            if (← isDefEq t[1]! a[5]!) && (← isDefEq t[2]! oldRaw) then
              pure (some (← mkEqSymm same)) else pure none
          else pure none
        let some same := same | throwError "prior tag needs its actual raw equality"
        mkAppM ``Sem.Tv.Tagged.raw_eq #[before,same]
      let sourceMask ← try
          pure (c.facts.nodeRestrictions[(← NodeReader.modelKey before)]?)
        catch err => if err.isRuntime then throw err else pure none
      let oldHeap := (← inferType before).getAppArgs[0]!
      let before ← if ← isDefEq oldHeap beforeHeap then pure before else do
        let mut certificates := c.facts.heapDomain.toArray
        if let some prior := c.facts.heapState then
          certificates := certificates.push (← mkAppM ``Sem.Tv.HeapState.domain #[prior])
        let mut found := none
        for certificate in certificates do
          let t := (← inferType certificate).getAppArgs
          if (← isDefEq t[0]! oldHeap) && (← isDefEq t[1]! beforeHeap) then
            found := some (← mkAppM ``Sem.Tv.Tagged.domain #[before,certificate])
            break
        let some transported := found | throwError "prior tag needs its current heap domain"
        pure transported
      let before ← mkAppM ``Sem.Tv.Tagged.domain #[before,domain]
      let restriction ← NodeReader.restrictionByTag before current row sourceMask
      let index ← NodeReader.modelKey current
      if let some prior := nodeRestrictions[index]? then
        if prior.possible.size == restriction.possible.size &&
            (restriction.possible.zip prior.possible).any (fun (next,old) => next && !old) then continue
      nodeRestrictions := nodeRestrictions.insert index restriction
    catch err => if err.isRuntime then throw err else pure ()
  return nodeRestrictions

/-- Rows held across a call without a post-call view, restated by a callee
certificate that every reference cell is kept (`CellsGraph.buildKept?`), and
a loop's kept cells past the call. -/
private def keptRows (c : Context) (callee frameInput heap statics value run : Expr) (goal : MVarId)
    (arrays objects equations : Std.HashMap Expr Expr) (fields : Std.HashMap (Expr × String × String) Expr)
    (live : Array Expr) (nodeRows : Bool := false) :
    MetaM (MVarId × Std.HashMap Expr Expr × Std.HashMap Expr Expr × ReferencePath.Parents × Std.HashMap Expr Expr ×
      Std.HashMap Expr Expr × Option Expr × Option Expr) :=
    goal.withContext do
  -- Rows only: a root occurrence (an argument, an allocation) is the call
  -- transport's to keep.
  let missing ← (live.filter fun raw => c.facts.arrays.contains (key raw) && !arrays.contains (key raw)).filterM
    fun raw => do
      let some view := c.facts.arrays[key raw]? | return false
      let identity ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
      let spellings := #[raw,(← inferType view).getAppArgs[4]!,(← inferType identity).getAppArgs[2]!]
      return !spellings.any fun e => c.facts.rootOccurrences.contains (key e)
  if missing.isEmpty && c.facts.cells.isNone && !nodeRows then
    return (goal,arrays,objects,c.facts.parents,equations,c.facts.lengths,none,none)
  let goalR ← IO.mkRef goal
  let arraysR ← IO.mkRef arrays
  let objectsR ← IO.mkRef objects
  let parentsR ← IO.mkRef c.facts.parents
  let equationsR ← IO.mkRef equations
  let lengthsR ← IO.mkRef c.facts.lengths
  let kept? ← match ← CellsGraph.buildKept? c.doc callee frameInput with
    | some cert => observing? (mkAppM' cert #[heap,statics,value,run])
    | none => pure none
  let cells ← match c.facts.cells,kept? with
    | some before,some kept => observing? (mkAppM ``Sem.Tv.CellsKept.trans #[before,kept])
    | _,_ => pure none
  if let some kept := kept? then
    for raw in missing do
      let _ ← keptView c kept goalR arraysR objectsR fields parentsR equationsR lengthsR raw 64
  -- A scalar row the callee cannot store into keeps its view (`ArraysKept`).
  let remaining ← missing.filterM fun raw => do return !(← arraysR.get).contains (key raw)
  if !remaining.isEmpty then
    if let some cert ← CellsGraph.buildKept? c.doc callee frameInput (arrays := true) then
      if let some all ← observing? (mkAppM' cert #[heap,statics,value,run]) then
        (← goalR.get).withContext do
        for raw in remaining do
          let some pre := c.facts.arrays[key raw]? | continue
          let p := (← inferType pre).getAppArgs
          let some law ← ReferenceFrame.arrayLaw p[0]! | continue
          let tagEq ← match c.facts.equations[key p[7]!]? with
            | some eq => pure eq
            | none => ClassFacts.refl p[7]!
          let isRef ← mkAppM ``Sem.Ty.isRef #[(← inferType tagEq).getAppArgs[2]!]
          unless (← reduce isRef).isConstOf ``Bool.false do continue
          let some scalar ← observing? (mkAppM ``Sem.Tv.ArrayFacts.scalarArray #[pre,tagEq,
              mkExpectedPropHint (← ClassFacts.refl (mkConst ``Bool.false)) (← mkEq isRef (mkConst ``Bool.false))]) |
            continue
          let some view ← observing? (mkAppM ``Sem.Tv.ArrayFacts.arrays_kept #[law,pre,all,scalar]) | continue
          arraysR.modify (·.insert (key raw) view)
  return (← goalR.get,← arraysR.get,← objectsR.get,← parentsR.get,← equationsR.get,← lengthsR.get,cells,kept?)

/-- Demand a slot-preservation certificate only for live node aliases
whose indexed row is still at the pre-call heap. -/
private def callNodeAliases (c : Context) (heap : Expr)
    (rows : Std.HashMap (Expr × Expr) Expr) (live : Array Expr) : MetaM (Array Expr) := do
  live.filterM fun value => do
    let raw := key (← reduce value)
    let some parent := c.facts.parents[raw]? <|> c.facts.parents[key value]? | return false
    unless parent.fieldKey.isSome && parent.fieldSlot.isSome do return false
    let some tag := c.facts.tags[raw]? <|> c.facts.tags[key value]? | return false
    let carrier ← try NodeReader.sourceCarrier tag catch err =>
      if err.isRuntime then throw err else return false
    if let some row := rows[(carrier,raw)]? then
      let a := (← inferType row).getAppArgs[1]!.getAppArgs
      if ← isDefEq a[3]! heap then return false
    return true

/-- Restate a current child node row at a live pre-call alias only when
its saved reference field is proved unchanged by the checked callee. The
payload is the post-call row's; an old row never supplies current fields. -/
private def keptNodeRows (c : Context) (heap : Expr) (kept : Option Expr)
    (live : Array Expr) (parents : ReferencePath.Parents) (objects : Std.HashMap Expr Expr)
    (fields : Std.HashMap (Expr × String × String) Expr)
    (rows : Std.HashMap (Expr × Expr) Expr) (tags equations : Std.HashMap Expr Expr) :
    MetaM (Std.HashMap (Expr × Expr) Expr × Std.HashMap Expr Expr × Std.HashMap Expr Expr × Array Expr × ReferencePath.Parents) := do
  let some kept := kept | return (rows,tags,equations,#[],parents)
  let mut parents := parents
  let mut rows := rows
  let mut equations := equations
  let mut fresh := #[]
  let mut visited : Std.HashSet Expr := {}
  for value in live do
    let raw := key (← reduce value)
    if visited.contains raw then continue
    visited := visited.insert raw
    let some tag := c.facts.tags[raw]? <|> c.facts.tags[key value]? | continue
    let carrier ← try NodeReader.sourceCarrier tag catch err =>
      if err.isRuntime then throw err else continue
    if let some current := rows[(carrier,raw)]? then
      let a := (← inferType current).getAppArgs[1]!.getAppArgs
      if ← isDefEq a[3]! heap then continue
    let some parent := c.facts.parents[raw]? <|> c.facts.parents[key value]? | continue
    let (some fieldKey,some slot) := (parent.fieldKey,parent.fieldSlot) | continue
    let some before := c.facts.objects[key parent.raw]? | continue
    let some after := objects[key parent.raw]? | continue
    let identity ← if raw.isAppOfArity ``Sem.Val.ref 1 then pure (some (← ClassFacts.refl raw))
      else pure (c.facts.rawEqs[raw]?)
    let some identity := identity | continue
    let target ← reduce (← inferType identity).getAppArgs[2]!
    unless target.isAppOfArity ``Sem.Val.ref 1 do continue
    let child := (← inferType slot).getAppArgs[2]!.appArg!
    let toAddress ← if ← isDefEq child raw then pure identity
      else if ← isDefEq child target then ClassFacts.refl target
      else continue
    let stored ← mkAppM ``Sem.Tv.field_after_kept
      #[kept,before,after,← sameRaw before after 1,slot,toAddress]
    let fieldKey ← reduce fieldKey
    let .lit (.strVal cls) ← reduce fieldKey.getAppArgs[2]! | continue
    let .lit (.strVal name) ← reduce fieldKey.getAppArgs[3]! | continue
    let fs := (← inferType after).getAppArgs[4]!
    let some field := fields[(fs,cls,name)]? | continue
    let w := (← inferType field).getAppArgs[6]!
    let same ← mkAppM ``Option.some.inj
      #[← mkEqTrans (← mkEqSymm (← mkAppM ``Sem.Tv.FieldFacts.stored #[field])) stored]
    let toTarget ← mkEqTrans same toAddress
    let alias ← mkEqTrans toTarget (← mkEqSymm identity)
    let some row := rows[(carrier,key (← reduce w))]? <|> rows[(carrier,key w)]? | continue
    let a := (← inferType row).getAppArgs[1]!.getAppArgs
    unless ← isDefEq a[3]! heap do continue
    let some reader ← NodeReader.inspect? a[0]! a[1]! | continue
    let atRaw ← withLocalDeclD `raw (mkConst ``Sem.Val) fun x =>
      mkLambdaFVars #[x] (mkAppN (mkConst ``Sem.abstract) (a.set! 5 x))
    let current ← mkEqTrans (← mkCongrArg atRaw (← mkEqSymm alias)) row
    let tag ← NodeReader.tagged reader current
    let t ← inferType current
    rows := rows.insert (carrier,raw) current
    -- A live model alias still names its old snapshot. Keep that tag's
    -- observation for null checks; only its payload row moves to this heap.
    equations := equations.insert (key t.getAppArgs[1]!) current
    -- Keep the same stored reference findable after a scalar write. The
    -- field-read bridge uses its proved address, never the model payload.
    let read := mkApp (mkConst ``Sem.fieldRead) w
    let evaluated ← mkAppM ``Sem.Tv.field_read_ref #[target.appArg!]
    let readEq ← mkEqTrans (← mkCongrArg (mkConst ``Sem.fieldRead) toTarget) evaluated
    equations := equations.insert (key read) readEq
    let currentSlot ← slotAtRaw stored raw toAddress identity
    parents := parents.insert raw {parent with fieldSlot := some currentSlot}
    fresh := fresh.push tag
  return (rows,tags,equations,fresh,parents)

/-- The model's index check against the view's contents (`op = exactOp`), or
none when it is the same check. An earlier model handle of this array checks
its length through the stores' length chain; a handle that is the view's own
model reads its contents by the view's model equation. -/
private def indexChange (c : Context) (view op exactOp i : Expr) : MetaM (Option Expr) := do
  if ← withReducible (isDefEq op exactOp) then return none
  let t := (← inferType view).getAppArgs
  unless op.isAppOfArity ``Java.checkIndex 3 do throwError "model checks a different array or index"
  let handle ← whnfR op.getAppArgs[1]!
  unless ← isDefEq op.getAppArgs[2]! i.appArg! do throwError "model checks a different array or index"
  let fromModel : MetaM (Option Expr) := do
    let contents ← mkAppM ``Option.some #[t[9]!]
    let modelEq := mkExpectedPropHint (mkAppN (mkConst ``Sem.Tv.ArrayFacts.modelEq) (t.push view))
      (← mkEq op.getAppArgs[1]! contents)
    let check ← withLocalDeclD `handle (← inferType op.getAppArgs[1]!) fun x => do
      mkLambdaFVars #[x] (← mkAppM ``Java.checkIndex #[x,op.getAppArgs[2]!])
    return some (mkExpectedPropHint (← mkCongrArg check modelEq) (← mkEq op exactOp))
  let fromLength (same : Expr) : MetaM (Option Expr) := do
    let proof ← mkAppM ``Sem.Tv.checkIndex_length #[handle.appArg!,t[9]!,op.getAppArgs[2]!,same]
    return some (mkExpectedPropHint proof (← mkEq op exactOp))
  if ← withReducible (isDefEq handle t[5]!) then return ← fromModel
  -- A recorded length equality avoids evaluating a chain of concrete writes.
  if handle.isAppOfArity ``Option.some 2 then
    if let some same ← ReferenceEval.sameLength (evalFacts c) handle.appArg! t[9]! then
      return ← fromLength same
  -- Named constants may need ordinary conversion before exposing `some`.
  -- Keep that original handle comparison when no length certificate matched.
  if ← isDefEq handle t[5]! then return ← fromModel
  unless handle.isAppOfArity ``Option.some 2 do throwError "model checks a different array or index"
  let some same ← domainLength c view handle.appArg! |
    throwError "model checks a different array or index"
  fromLength same

/-- Transport the fixed slot provenance and retained read-safe paths after
one completed call. Only the indexed current paths and root frames are read. -/
private def callReadState (c : Context) (currentState : Option Expr)
    (restored : Option ReferenceCallTransport.Transport) (heap statics staticsEq : Expr)
    (rebased : ReferenceOrigin.Paths) : MetaM (Option Expr × Std.HashMap Expr Expr) := do
  let slots ← currentState.mapM fun state => do
    let p := (← inferType state).getAppArgs
    if let (some anchor,some same) := (c.facts.statics.anchor,c.facts.statics.staticsEq) then
      mkAppM ``Sem.Tv.SlotAnchor.slot_back
        #[anchor,← mkAppM ``Sem.Tv.HeapState.forest #[state],← mkEqTrans staticsEq same]
    else mkAppM ``Sem.Tv.call_no_slot_back #[c.doc,p[1]!,p[2]!,heap,statics,← noReads c p[1]!]
  let mut readSafe := {}
  if let some state := currentState then
    let p := (← inferType state).getAppArgs
    if c.facts.statics.anchor.isNone then
      let empty ← noReads c p[1]!
      for (raw,_) in rebased.toArray do
        readSafe := readSafe.insert raw (← mkAppM ``Sem.Tv.call_no_read_safe
          #[c.doc,p[1]!,p[2]!,heap,raw,empty])
    else if let some transport := restored then
      for (raw,_) in rebased.toArray do
        let some safe := c.facts.readSafe[key raw]? | continue
        let some path := c.facts.rootPaths[key raw]? | continue
        let root := (← inferType path).getAppArgs[4]!
        let rootRaw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
        let some frame := transport.frames[key rootRaw]? | continue
        let frame ← mkAppM ``Sem.Tv.RootPath.call_frame #[path,frame]
        readSafe := readSafe.insert raw (← mkAppM ``Sem.Tv.ReadSafe.frame #[safe,frame])
  return (slots,readSafe)


private def arraycopyNode (goal : MVarId) (c : Context) (state stmt callNode model : Expr) (k : Kont) :
    TacticM (MVarId × ReferenceStore.Update × Expr) := goal.withContext do
  let some typed := c.facts.heapTyped | throwError "arraycopy has no typed heap"
  let call ← JdkArraycopyCall.build c.doc state stmt model c.locals (evalFacts c)
  let goal ← changeModel goal model call.model call.equality
  let element := (← inferType call.wrap).bindingDomain!.getAppArgs[0]!
  let dest := (← inferType call.dest).getAppArgs[6]!
  let name := if c.backward then ``Sem.Tv.Reference.jdk_arraycopy_backward else ``Sem.Tv.Reference.jdk_arraycopy_forward
  let next ← refine goal (mkAppN (mkConst name)
    #[element,c.output,c.result,c.doc,c.calls,c.method,state,stmt,call.target,call.args,call.values,
      dest,call.elem,call.wrap,call.op,kontExpr k,call.next,c.rel,← ClassFacts.refl callNode,
      call.evaluated,call.absent,call.row,call.nonnull])
  let (after,next) ← next.intro `tv_arraycopy_result
  let (succeeded,next) ← next.intro `tv_arraycopy_succeeded
  next.withContext do
    let tail := (mkApp call.next (← mkAppM ``Option.some #[mkFVar after])).headBeta
    let (update,lengths) ← JdkArraycopyCall.update c.doc state typed call (mkFVar after) (mkFVar succeeded) tail
    let (next,update) ← shareUpdate next update
    return (next,update,lengths)


private def copyNode (goal : MVarId) (c : Context) (state stmt callNode model : Expr) (k : Kont) :
    TacticM (MVarId × Context × Expr × Expr) := goal.withContext do
  let some typed := c.facts.heapTyped | throwError "copyOf has no typed heap"
  let call ← JdkCopyCall.build c.doc state stmt model c.locals (evalFacts c) typed
  let goal ← changeModel goal model call.model call.equality
  let carrier := (← inferType call.wrap).bindingDomain!
  let element := carrier.getAppArgs[0]!
  let name := if c.backward then ``Sem.Tv.Reference.jdk_copy_backward else ``Sem.Tv.Reference.jdk_copy_forward
  let next ← refine goal (mkAppN (mkConst name)
    #[element,c.output,c.result,c.doc,c.calls,c.method,state,stmt,call.destination,call.target,call.args,call.values,
      call.elem,call.wrap,call.op,kontExpr k,call.next,c.rel,← ClassFacts.refl callNode,call.evaluated,call.absent,call.row,call.nonnull])
  let (after,next) ← next.intro `tv_copied_array
  let (_,next) ← next.intro `tv_copy_succeeded
  next.withContext do
    let after := mkFVar after
    let tail := (mkApp call.next (← mkAppM ``Option.some #[after])).headBeta
    let destination ← reduce call.destination
    let inventory ← if destination.isAppOf ``Option.some then do
        let .lit (.strVal name) ← reduce destination.appArg! | throwError "copyOf destination is not a local name"
        pure (c.locals.map fun env => {env with bindings := env.bindings.filter (fun binding => binding.1 != name)})
      else pure c.locals
    let facts ← pruneAllocationRoots c.facts inventory
    let c := {c with facts}
    let some heapState := facts.heapState | throwError "copyOf has no heap-state certificate"
    let (next,update) ← JdkCopyCall.fresh next c.doc state heapState call after tail
    let (next,facts) ← allocationFacts next {c with locals := inventory} update
    next.withContext do
      let locals ← ReferenceEval.after c.doc state update.post c.locals
      let locals ← if destination.isAppOf ``Option.some then
          ReferenceEval.bind c.doc update.post destination.appArg! update.raw locals
        else pure locals
      let facts ← pruneAllocationRoots facts locals
      let (next,facts,locals) ← shareContinuation next facts locals update.post
      let post ← if destination.isAppOf ``Option.some then
          mkAppM ``Sem.St.bind #[update.post,destination.appArg!,update.raw]
        else pure update.post
      return (next,{c with facts,locals},post,tail)


/-- Only the current call's successful rows are inspected. The actual reader
and post-heap typing certify immutability; an object's raw equation gives
the address spelling without identifying values through model equality. -/
private def callImmutableRows (doc heap typed : Expr) (rows objects : Array Expr)
    (prior : Std.HashMap Expr Expr) : TacticM (Std.HashMap Expr Expr) := do
  let mut proofs := prior
  for row in rows do
    if let some proof ← ImmutableGraph.ofRow? doc heap typed row then
      let raw := (← inferType proof).getAppArgs[2]!
      proofs := (proofs.insert (key raw) proof).insert (key (← reduce raw)) proof
  for view in objects do
    let o := (← inferType view).getAppArgs
    let some proof := proofs[key o[1]!]? <|> proofs[key (← reduce o[1]!)]? | continue
    let expected ← mkAppM ``Sem.Tv.ImmutableReach #[doc,heap,o[1]!]
    unless ← isDefEq (← inferType proof) expected do continue
    let identity ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
    let same ← mkAppM ``congrArg #[mkApp2 (mkConst ``Sem.Tv.ImmutableReach) doc heap,identity]
    let canonical ← mkEqMP same proof
    proofs := proofs.insert (key (← inferType canonical).getAppArgs[2]!) canonical
  return proofs

private def callImmutableOrigins (doc method heap typed forest : Expr) (objects : Array Expr)
    (immutableRows : Std.HashMap Expr Expr) (origins : Std.HashMap Expr Expr) : TacticM (Std.HashMap Expr Expr) := do
  let mut resultOrigins := origins
  for view in objects do
    let o := (← inferType view).getAppArgs
    let immutable ← mkAppM ``Sem.valueClass #[doc,o[2]!]
    let (immutableValue,immutableEq) ← ValueGraph.classEquation immutable
    if immutableValue.isConstOf ``Bool.true then
      let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[o[3]!]]
      let expected ← mkAppM ``Sem.Tv.ImmutableReach #[doc,heap,raw]
      let fromRow := immutableRows[key raw]?
      let proof ← if let some proof := fromRow then do
          if ← isDefEq (← inferType proof) expected then pure (some proof) else pure none
        else if let some layout ← ValueGraph.cached? doc then
          some <$> mkAppM ``Sem.Tv.immutableReach_of_typed
            #[doc,heap,o[3]!,o[2]!,o[4]!,typed,layout,
              ← mkAppM ``Sem.Tv.ObjectFacts.stored #[view],immutableEq]
        else pure none
      if let some proof := proof then
        let entry := (← inferType forest).getAppArgs[2]!
        let origin ← mkAppM ``Sem.Tv.resultOrigin_immutable #[doc,method,entry,heap,
          ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[o[3]!]],proof]
        resultOrigins := resultOrigins.insert (key (← inferType origin).getAppArgs[4]!) origin
        let origin ← mkAppM ``Sem.Tv.ResultOrigin.raw_eq
          #[origin,← mkEqSymm (← mkAppM ``Sem.Tv.ObjectFacts.raw #[view])]
        resultOrigins := resultOrigins.insert (key (← reduce o[1]!)) origin
  return resultOrigins


/-- Expose just the head, retaining lexical lets and registered join calls.
Their definitions are introduced where encountered, never found by traversing
another branch or the rest of the method. -/
private partial def localModelHead (c : Context) (model : Expr) : MetaM Expr := do
  let e := model.consumeMData
  if e.isLet || c.joins.contains e.getAppFn || e.isAppOf ``Bind.bind ||
      e.isAppOf ``ite || e.isAppOf ``JResult.ok || e.isAppOf ``JResult.throw ||
      e.isAppOf ``JResult.div then return e
  if e.getAppFn.isLambda then return ← localModelHead c e.headBeta
  if e.getAppFn.isFVar then
    if let some value := (← e.getAppFn.fvarId!.getDecl).value? then
      return ← localModelHead c (mkAppN value e.getAppArgs).headBeta
  if let some name := e.getAppFn.constName? then
    if name.getRoot == `Java || (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name).isSome then
      return e
    if let some value ← unfoldDefinition? e then return ← localModelHead c value
  return e

/-- Share only scalar-parameter joins at a fixed heap. Other joins keep the
existing relational walk. Parameter names route to IR bindings; Sim and the
complete point type check every arrival. -/
private def scalarJoinSchema? (c : Context) (state value : Expr) : MetaM (Option LoopSchema) := do
  let some env := c.locals | return none
  lambdaTelescope value fun xs _ => do
    let mut names := #[]
    for x in xs do
      let decl ← x.fvarId!.getDecl
      if decl.type.isConstOf ``Unit then
        names := names.push decl.userName
        continue
      unless (← isDefEq decl.type (mkConst ``JInt)) || (← isDefEq decl.type (mkConst ``JLong)) do
        return none
      let name := toString decl.userName
      let some index := env.index[name]? | return none
      let raw ← reduce env.bindings[index]!.2
      unless raw.isAppOf ``Sem.Val.int || raw.isAppOf ``Sem.Val.long do return none
      unless ← isDefEq (← inferType raw.appArg!) decl.type do return none
      names := names.push (Name.mkSimple name)
    some <$> pointSchema c state names xs {} false


/-- The point obligation is declared in the join's lexical context before
its proof exists. First arrival fixes the IR point; subsequent arrivals
instantiate the same checked statement. Each direction owns its own joins. -/
private def withScalarJoin (goal : MVarId) (c : Context) (fn value : Expr)
    (schema : LoopSchema) (action : MVarId → Context → TacticM Unit) : TacticM Unit := goal.withContext do
  let lctx ← getLCtx
  let instances ← getLocalInstances
  let type ← mkFreshExprMVar (mkSort .zero)
  let proof ← mkFreshExprMVar type
  let (id,next) ← (← goal.define `tv_scalar_join type proof).intro `tv_scalar_join
  let handler : LocalJoin := fun arrival state model locals semantic resume => arrival.withContext do
    unless (← isDefEq (← stateField ``Sem.St.heap state) schema.fixedHeap) &&
        (← isDefEq (← stateField ``Sem.St.statics state) schema.statics) do return false
    -- A changed dead local need not be a join parameter. Check the lexical
    -- Sim interface before sharing; its failure keeps the ordinary walk.
    -- This inspects only the indexed point bindings, never the suffix.
    let compatible ← try
        let (_,types) ← loopPoint c.doc schema model.getAppArgs
          (← mkAppM ``Sem.St.locals #[state]) none #[]
        let _ ← loopFact {c with locals} state schema .sim types[0]!
        pure true
      catch err =>
        if err.isRuntime then throw err
        pure false
    unless compatible do return false
    unless ← type.mvarId!.isAssigned do
      let fnType ← inferType fn
      let pointType ← withLCtx lctx instances do
        let motive ← pointMotive c schema fnType fnType fun approx xs point => do
          target c (← semantic point) (mkAppN approx xs)
        pure (motive.beta #[fn])
      -- The proof goal was allocated at the definition, before any arrival's
      -- branch assumptions exist. Leave its checking to the ordinary kernel;
      -- do not scan the statement suffix or a completed proof here.
      type.mvarId!.assign pointType
      let count ← forallTelescope fnType fun xs _ => pure xs.size
      for (step,c',point,xs) in ← introPoints proof.mvarId! c schema count do
        step.withContext do
          resume step c'.facts c'.locals point (mkAppN value xs).headBeta
    let applied ← applyPoint {c with locals} state schema (mkFVar id) model.getAppArgs
    assignChecked arrival applied
    return true
  next.withContext <| action next {c with joins := c.joins.insert fn handler}
  -- A fixed-heap mismatch keeps the old walk and needs no lemma.
  unless ← proof.mvarId!.isAssigned do
    type.mvarId!.assign (mkConst ``True)
    proof.mvarId!.assign (mkConst ``True.intro)


/-- Separate the lexical-let handling from the mutually recursive node walk. -/
private def atScalarJoin (goal : MVarId) (c : Context) (state body model : Expr) (merge : Bool)
    (semantic : Expr → MetaM Expr)
    (resume : MVarId → Context → Expr → Expr → TacticM Unit) : TacticM Bool := goal.withContext do
  let exposed ← localModelHead c model
  if let .letE name ty value tail _ := exposed then
    if ty.isForall && (toString name).startsWith "jp" then
      unless body.isAppOfArity ``List.cons 3 do return false
      let stmt ← reduce body.getAppArgs[1]!
      unless stmt.getAppFn.constName? ∈ [some ``Sem.Ir.Stmt.ite,some ``Sem.Ir.Stmt.switch,
          some ``Sem.Ir.Stmt.block,some ``Sem.Ir.Stmt.loop,some ``Sem.Ir.Stmt.outlined] do return false
      let (id,next) ← (← goal.define name ty value).intro name
      next.withContext do
        let fn := mkFVar id
        let model := tail.instantiate1 fn
        if let some schema ← scalarJoinSchema? c state value then
          withScalarJoin next c fn value schema fun next c' => resume next c' state model
        else resume next c state model
    else
      -- Scalar lets may belong to the prefix inside an IR block. As in the
      -- scalar walk, expose those snapshots only at their if/switch; entering
      -- them before the block's assignments would lose captured IR aliases.
      unless body.isAppOfArity ``List.cons 3 do return false
      let stmt ← reduce body.getAppArgs[1]!
      unless stmt.isAppOf ``Sem.Ir.Stmt.ite || stmt.isAppOf ``Sem.Ir.Stmt.switch do return false
      resume goal c state (tail.instantiate1 value)
    return true
  if merge then
    if let some join := c.joins[exposed.getAppFn]? then
      return ← join goal state exposed c.locals semantic
        (fun next facts locals point expanded => resume next {c with facts,locals} point expanded)
  return false


mutual
  private partial def continuation (goal : MVarId) (c : Context) (state compl model : Expr) (k : Kont)
      (merge : Bool := false) : TacticM Unit := do
    let (goal,c,state) ← abstractLocals goal c state compl model k
    goal.withContext do
      let c := {c with facts := ← currentInventory c.facts c.locals}
      match k with
      | .seq body path index outer _ =>
        if compl.isConstOf ``Sem.Compl.normal then walk goal c state body model outer path index merge
        else continuation goal c state compl model outer
      | .block id outer _ =>
        if compl.isAppOfArity ``Sem.Compl.brk 1 then
          if (← reduce compl.appArg!) == (← reduce id) then
            continuation goal c state (mkConst ``Sem.Compl.normal) model outer true
          else continuation goal c state compl model outer
        else continuation goal c state compl model outer merge
      | .terminal expr => close goal c (mkApp2 expr state compl) model
      | .repeat id edge outer _ =>
        let repeating ← if compl.isConstOf ``Sem.Compl.normal then pure true
          else if compl.isAppOfArity ``Sem.Compl.cont 1 then
            pure ((← reduce compl.appArg!) == (← reduce id))
          else pure false
        if repeating then return ← repeatEdge goal c state model edge
        if compl.isAppOfArity ``Sem.Compl.brk 1 then
          if (← reduce compl.appArg!) == (← reduce id) then
            return ← continuation goal c state (mkConst ``Sem.Compl.normal) model outer
        continuation goal c state compl model outer

  private partial def moveStore (goal : MVarId) (c : Context) (state place rhs value hv model : Expr)
      (k : Kont) : TacticM Unit := goal.withContext do
    let (goal,c,post,next) ← moveStoreStep goal c state place rhs value hv model k
    goal.withContext do continuation goal c post (mkConst ``Sem.Compl.normal) next k

  private partial def moveField (goal : MVarId) (c : Context) (state place rhs value hv model : Expr)
      (k : Kont) : TacticM Unit := goal.withContext do
    let (goal,c,post,next) ← moveFieldStep goal c state place rhs value hv model k
    goal.withContext do continuation goal c post (mkConst ``Sem.Compl.normal) next k

  /-- Close a repeat edge by the loop's induction hypothesis at this point.
  Every hypothesis is resupplied from the walk's facts by its kind and key. -/
  private partial def repeatEdge (goal : MVarId) (c : Context) (state model : Expr)
      (edge : LoopEdge) : TacticM Unit := goal.withContext do
    let (goal,model) ← advanceReads goal (evalFacts c) model true
    -- An inner loop's known exit tag selects the branch that repeats.
    let exposed ← ReferenceEval.modelHead model
    let goal ← if exposed == model then pure goal else
      goal.withContext do changeModel goal model exposed (mkExpectedPropHint (← ClassFacts.refl model) (← mkEq model exposed))
    let model := exposed
    goal.withContext do
      let head ← exposeOp model
      unless head.isAppOfArity ``Bind.bind 6 do throwError "model has no loop repeat"
      let op ← exposeOp head.getAppArgs[4]!
      unless op.getAppFn == edge.model do throwError "model repeats a different loop"
      let xs := match edge.perm with
        | some perm => perm.pickVarying op.getAppArgs
        | none => op.getAppArgs
      let proof ← applyPoint c state edge.schema edge.ih xs
      unless ← isDefEq (← inferType proof) (← goal.getType) do
        throwError "loop repeat state or continuation differs"
      goal.assign proof

  /-- One induction per IR loop over the model's loop function and its join
  helpers: forward by the interpreter's loop induction (a join is unfolded by
  its equation where the model calls it), backward by the model's own fixed
  point, with one motive per member (a join's at the IR point where the model
  first calls it). The point is the model's varying arguments and the locals;
  a storing body adds the heap and its root views. The rest of the method
  stays in the motive's fixed continuation; nothing about it is abstracted. -/
  private partial def repeatingLoop (goal : MVarId) (c : Context) (state id body model : Expr)
      (k : Kont) (path : String) : TacticM Unit := goal.withContext do
    let ke := kontExpr k
    let goal ← refine goal (← app c "loop" (args c state ++ #[id,body,ke,model,c.rel]))
    -- Expose the method's own model at this point; the loop call is its head.
    let exposed ← ReferenceEval.modelHead model
    let goal ← if exposed == model then pure goal else
      changeModel goal model exposed (mkExpectedPropHint (← ClassFacts.refl model) (← mkEq model exposed))
    let (goal,model) ← pushBind goal exposed (evalFacts c)
    goal.withContext do
    let head ← exposeOp model
    let (goal,head) ← if head.isAppOfArity ``Bind.bind 6 then pure (goal,head) else do
      let eq ← mkEqSymm (← mkAppM ``bind_pure #[head])
      let result := (← inferType eq).getAppArgs[2]!
      pure (← changeModel goal model result eq,result)
    goal.withContext do
    unless head.isAppOfArity ``Bind.bind 6 do throwError "model has no loop function at this loop"
    let op ← exposeOp head.getAppArgs[4]!
    let fn := op.getAppFn
    -- A reference the body sets to null enters the loop as its model's
    -- `some` form, by its indexed equation: its point reads the case off it.
    let nulled ← nulledLocals body c.method
    let c ← settleForLoop c body
    let (goal,head,op) ← do
      let paramNames ← parameterNames fn
      let mut args := op.getAppArgs
      let mut eq ← ClassFacts.refl op
      for idx in [:args.size] do
        unless paramNames[idx]?.any (fun n => nulled.contains n.toString) do continue
        let some known := c.facts.equations[key args[idx]!]? | continue
        let held := (← inferType known).getAppArgs[2]!
        unless (← whnfR held).isAppOfArity ``Option.some 2 do continue
        let context ← withLocalDeclD `held (← inferType args[idx]!) fun x =>
          mkLambdaFVars #[x] (mkAppN fn (args.set! idx x))
        eq ← mkEqTrans eq (← mkCongrArg context known)
        args := args.set! idx held
      if args == op.getAppArgs then pure (goal,head,op) else
        let opNew := mkAppN fn args
        let headNew := mkAppN head.getAppFn (head.getAppArgs.set! 4 opNew)
        let context ← withLocalDeclD `loopCall (← inferType op) fun x =>
          mkLambdaFVars #[x] (mkAppN head.getAppFn (head.getAppArgs.set! 4 x))
        let current := (← goal.getType).getAppArgs[5]!
        let headEq := mkExpectedPropHint (← mkCongrArg context eq) (← mkEq current headNew)
        pure (← changeModel goal current headNew headEq,headNew,opNew)
    goal.withContext do
    let some name := fn.constName? | throwError "model has no loop function at this loop"
    let some info := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name |
      throwError "model has no loop function at this loop"
    let names := info.declNames
    let root ← PreparedComponent.memberIndex c.doc fn info
    let perms := info.fixedParamPerms.perms
    let perm := perms[root]!
    let fixed := perm.pickFixed op.getAppArgs
    let varying := perm.pickVarying op.getAppArgs
    let layout ← PreparedComponentLayout.get c.doc fn info
    let members := layout.model
    let types := layout.typeAt fixed
    let varyingNames := perm.pickVarying (← parameterNames fn)
    let (stores,other,assigned,calls) ← loopEffects body c.method
    let freshNames ← freshLocals body c.method
    -- A row read after the loop is carried only when the body stores no
    -- reference and calls nothing: neither can then replace its slot.
    let readAfter ← if calls || (← storesLocal body (← referenceLocals c.method).toArray c.method) then pure {}
      else kontLocals k c.method
    let schema ← pointSchema c state varyingNames varying assigned stores calls op.getAppArgs
      (perm.pickFixed (← parameterNames fn)) nulled {} freshNames other none readAfter (some body)
    let runType ← inferType (mkAppN (mkConst ``Sem.Tv.WithCalls.runLoop) #[c.doc,c.calls])
    let bound := fun (m : Expr) => mkAppN head.getAppFn (head.getAppArgs.set! 4 m)
    let call := fun (approx : Expr) (xs : Array Expr) =>
      bound (if c.backward then mkAppN approx xs else mkAppN fn (perm.buildArgs fixed xs))
    let rootMotive ← pointMotive c schema (if c.backward then (types root) else runType) (types root)
      fun approx xs point => do
        let sem := if c.backward then
            mkAppN (mkConst ``Sem.Tv.WithCalls.runLoop) #[c.doc,c.calls,c.method,point,id,body]
          else mkAppN approx #[c.method,point,id,body]
        target c (← mkAppM ``Sem.Tv.after #[sem,ke]) (call approx xs)
    let obligations ← ContextualComponent.create c.doc layout fixed
    if c.backward then obligations.assignMotive root rootMotive
    let held := schema.maybes.foldl (init := {}) fun (acc : Std.HashMap String (Expr × Expr)) m =>
      acc.insert schema.bindings[m.binding]!.1 (m.value,m.model)
    let group : LoopGroup := {
      names,indices := layout.indices,root,perms,fixed,types,obligations,assigned,stores,calls,nulled,held,freshNames
      allocates := other
      points := ← IO.mkRef {}
      pending := ← IO.mkRef #[]}
    let (rootStep,forwardInduction?) ← if c.backward then
        pure (← obligations.step root, none)
      else do
        let adm ← Induction.admissible rootMotive
        let induction := mkAppN (mkConst ``Sem.Tv.WithCalls.loop_induct) #[c.doc,c.calls,rootMotive,adm]
        let ty ← whnf (← inferType induction)
        unless ty.isForall do throwError "invalid loop induction principle"
        pure (← mkFreshExprMVar ty.bindingDomain!, some induction)
    let finishGoal := fun induction => do
      let applied ← applyPoint c state schema induction varying
      unless ← isDefEq (← inferType applied) (← goal.getType) do
        throwError "initial loop state differs from the model call"
      goal.assign applied
    -- Each member's step: one iteration (or the rest of one) from an
    -- arbitrary point of that member.
    let introMember := fun (step : MVarId) (i : Nat) => do
      if !c.backward then
        let (approxId,step) ← step.intro `approx
        let (ihId,step) ← step.intro `loopIH
        return (step,(({} : PersistentHashMap Nat Expr).insert root (mkFVar approxId)),
          (({} : PersistentHashMap Nat Expr).insert root (mkFVar ihId)))
      let some member := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) names[i]! |
        throwError "missing loop member metadata"
      let used ← PreparedComponent.usedMembers c.doc (members i) member
      let count := used.size
      let (approxIds,step) ← step.introNP count
      let (ihIds,step) ← step.introNP count
      let mut approxs : PersistentHashMap Nat Expr := {}
      let mut ihs := approxs
      for pos in [:used.size] do
        let j := used[pos]!
        approxs := approxs.insert j (mkFVar approxIds[pos]!)
        ihs := ihs.insert j (mkFVar ihIds[pos]!)
      return (step,approxs,ihs)
    let memberValue := fun (i : Nat) (args : Array Expr) (approxs : PersistentHashMap Nat Expr) => do
      let some member := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) names[i]! |
        throwError "missing loop member metadata"
      return (member.value.beta args).replace fun e =>
        if let some j := layout.indices.find? (e.getAppFn.constName?.getD .anonymous) then
          (approxs.find? j).map fun approx => mkAppN approx (perms[j]!.pickVarying e.getAppArgs)
        else none
    -- The loop function's step.
    let (step,approxs,ihs) ← introMember rootStep.mvarId! root
    for (step,c',point,xs) in ← introPoints step c schema varying.size do
      let (step,c') ← decodePointRows step c'
      step.withContext do
        let goalType ← step.getType
        let sem := goalType.getAppArgs[4]!
        let (step,recur) ← if c.backward then do
            let eq ← mkAppM ``Sem.Tv.WithCalls.loop_unfold #[c.doc,c.calls,c.method,point,id,body,ke]
            let next := (← inferType eq).getAppArgs[2]!
            pure (← changeSem step next (mkExpectedPropHint eq (← mkEq sem next)),
              ← mkAppM ``Sem.Tv.WithCalls.loopNext #[c.doc,c.calls,c.method,id,body,ke])
          else do
            let approx := (approxs.find? root).get!
            let eq ← mkAppM ``Sem.Tv.WithCalls.loopStep_exec #[c.doc,c.calls,approx,c.method,point,id,body,ke]
            let next := (← inferType eq).getAppArgs[2]!
            let recur ← withLocalDeclD `state (mkConst ``Sem.St) fun s =>
              mkLambdaFVars #[s] (mkAppN approx #[c.method,s,id,body])
            pure (← changeSem step next (mkExpectedPropHint eq (← mkEq sem next)),
              ← mkAppM ``Sem.Tv.loopNextWith #[recur,id,ke])
        step.withContext do
          let callArgs := perm.buildArgs fixed xs
          let current := (← step.getType).getAppArgs[5]!
          let (step,expanded) ← if c.backward then do
              let expanded := bound (← memberValue root callArgs approxs)
              pure (← changeModel step current expanded
                (mkExpectedPropHint (← ClassFacts.refl current) (← mkEq current expanded)),expanded)
            else do
              let eq ← PreparedFixedPoint.unfold c.doc fn callArgs
              let expanded := bound (← inferType eq).getAppArgs[2]!
              let context ← withLocalDeclD `loopCall (← inferType op) fun x =>
                mkLambdaFVars #[x] (bound x)
              pure (← changeModel step current expanded
                (mkExpectedPropHint (← mkCongrArg context eq) (← mkEq current expanded)),expanded)
          let edge : LoopEdge := {
            model := if c.backward then (approxs.find? root).getD fn else fn
            perm := if c.backward then none else some perm
            ih := (ihs.find? root).getD (mkConst ``True.intro)
            schema
            group := some {group with approxs,ihs}}
          walk step c' point body expanded (.repeat id edge k recur) (path ++ "/body") 0
    unless c.backward do
      let some induction := forwardInduction? | throwError "missing forward loop induction"
      finishGoal (mkApp induction rootStep)
      return
    -- Each join helper's step, from its program point.
    let mut cursor := 0
    while cursor < (← group.pending.get).size do
      let j := (← group.pending.get)[cursor]!
      cursor := cursor + 1
      let some point := ((← group.points.get).find? j) | throwError "missing loop join point"
      let (step,approxs,ihs) ← introMember (← obligations.step j).mvarId! j
      let varyCount ← forallTelescope (types j) fun xs _ => pure xs.size
      for (step,c',state',xs) in ← introPoints step c point.schema varyCount do
        let (step,c') ← decodePointRows step c'
        step.withContext do
          let value ← memberValue j (perms[j]!.buildArgs fixed xs) approxs
          point.resume step c' state' value approxs ihs
    let induction ← if ← PreparedFixedPoint.isPrepared c.doc fn then
        obligations.assemblePacked root
      else do
        let principle ← realizeGlobalConstNoOverloadCore (name ++ `fixpoint_induct)
        obligations.assemble (mkConst principle fn.constLevels!)
    finishGoal induction

  /-- A join helper of an enclosing loop at the model's head. Forward, the
  model call is unfolded by the helper's equation. Backward, the helper's
  point is fixed at its first call (this IR point, these facts) and its
  induction hypothesis closes the goal; its own step resumes the walk here. -/
  private partial def joinEdge (goal : MVarId) (c : Context) (state body model : Expr) (k : Kont)
      (path : String) (index : Nat) (loopId : Expr) (edge : LoopEdge) (j : Nat) : TacticM Unit :=
      goal.withContext do
    let some g := edge.group | throwError "join helper outside its loop group"
    let head ← exposeOp model
    let a := head.getAppArgs
    let op ← exposeOp a[4]!
    let bound := fun (m : Expr) => mkAppN head.getAppFn (a.set! 4 m)
    unless c.backward do
      let eq ← PreparedFixedPoint.unfold c.doc op.getAppFn op.getAppArgs
      let next := bound (← inferType eq).getAppArgs[2]!
      let context ← withLocalDeclD `joinCall (← inferType op) fun x => mkLambdaFVars #[x] (bound x)
      let goal ← changeModel goal model next (mkExpectedPropHint (← mkCongrArg context eq) (← mkEq model next))
      return ← walk goal c state body next k path index
    if ((← g.points.get).find? j).isNone then
      let varyingNames := g.perms[j]!.pickVarying (← parameterNames (mkConst g.names[j]!))
      let base ← g.obligations.context j
      let schema ← pointSchema c state varyingNames op.getAppArgs g.assigned g.stores g.calls op.getAppArgs
        (g.perms[j]!.pickFixed (← parameterNames (mkConst g.names[j]!))) g.nulled g.held g.freshNames g.allocates
        (some base)
      let motive ← pointMotive c schema (g.types j) (g.types j) fun approx xs point => do
        target c (← exec c point body k) (bound (mkAppN approx xs))
      for fvar in (collectFVars {} motive).fvarIds do
        unless base.contains fvar do throwError "loop join point depends on its loop step"
      g.obligations.assignMotive j motive
      let resume := fun (step : MVarId) (c' : Context) (point value : Expr)
          (approxs ihs : PersistentHashMap Nat Expr) => step.withContext do
        let current := (← step.getType).getAppArgs[5]!
        let expanded := bound value
        let step ← changeModel step current expanded
          (mkExpectedPropHint (← ClassFacts.refl current) (← mkEq current expanded))
        let edge' : LoopEdge := {edge with
          model := (approxs.find? g.root).getD edge.model
          ih := (ihs.find? g.root).getD edge.ih
          group := some {g with approxs,ihs}}
        walk step c' point body expanded (replaceRepeat k loopId edge') path index
      g.points.modify (·.insert j {schema,resume})
      g.pending.modify (·.push j)
    let some point := ((← g.points.get).find? j) | throwError "missing loop join point"
    let some ih := (g.ihs.find? j) | throwError "loop join has no induction hypothesis"
    let applied ← applyPoint c state point.schema ih op.getAppArgs
    unless ← isDefEq (← inferType applied) (← goal.getType) do
      throwError "loop join state or continuation differs"
    goal.assign applied

  /-- A join helper of the recursive block, backward: its point is fixed at
  its first call (this program point, the step's entry), and its induction
  hypothesis closes each call; its own step resumes the walk here. -/
  private partial def recursionJoin (goal : MVarId) (c : Context) (state body model : Expr) (k : Kont)
      (path : String) (index : Nat) (j : Nat) : TacticM Unit := goal.withContext do
    let some rec := c.facts.recursion | throwError "recursive join outside its block"
    let (some joins,some pending) := (rec.joins,rec.pending) | throwError "recursive join needs its block's join table"
    let head ← exposeOp model
    let (op,bound) ← if head.isAppOfArity ``Bind.bind 6 then do
        let a := head.getAppArgs
        pure (← exposeOp a[4]!,fun (m : Expr) => mkAppN head.getAppFn (a.set! 4 m))
      else pure (head,fun (m : Expr) => m)
    if ((← joins.get).find? j).isNone then
      let (schema,motive) ← recursionJoinPoint c state body k j op bound
      let some obligations := rec.obligations | throwError "recursive join has no contextual obligations"
      obligations.assignMotive j motive
      let some (entryFacts,entryLocals) := c.entry | throwError "recursive join needs its walk's entry"
      let varyCount ← forallTelescope (rec.types j) fun xs _ => pure xs.size
      let resume := fun (step : MVarId) (approxs ihs : PersistentHashMap Nat Expr) => step.withContext do
        let (prefixIds,step) ← step.introNP rec.entryPrefix.size
        step.withContext do
        let renamed := prefixIds.map mkFVar
        let f := fun (e : Expr) => e.replaceFVars rec.entryPrefix renamed
        let frame := {rec with hypotheses := ihs,approxs,entryPrefix := renamed,walkBase := some (← getLCtx)}
        let facts := {mapFacts f entryFacts with recursion := some frame}
        let locals := entryLocals.map (mapLocals f)
        let c0 : Context := {c with rel := f c.rel,facts,locals,entry := some (facts,locals)}
        let schema := mapSchema f schema
        let k' ← mapKont f k
        for (step,c',point,_) in ← introPoints step c0 schema varyCount do
          let (step,c') ← decodePointRows step c'
          step.withContext do
            let current := (← step.getType).getAppArgs[5]!
            let expanded ← Core.betaReduce current
            let step ← changeModel step current expanded
              (mkExpectedPropHint (← ClassFacts.refl current) (← mkEq current expanded))
            walk step c' point (f body) expanded k' path index
      joins.modify (·.insert j {schema,resume})
      pending.modify (·.push j)
    let some point := ((← joins.get).find? j) | throwError "missing recursive join point"
    let some ih := (rec.hypotheses.find? j) | throwError "recursive join has no induction hypothesis"
    let applied ← applyPoint c state point.schema (mkAppN ih rec.entryPrefix) op.getAppArgs
    unless ← isDefEq (← inferType applied) (← goal.getType) do
      throwError "recursive join state or continuation differs"
    goal.assign applied

  private partial def walk (goal : MVarId) (c : Context) (state body model : Expr)
      (k : Kont) (path : String) (index : Nat) (merge : Bool := false) : TacticM Unit := goal.withContext do
    let body ← reduce body
    let goal ← goal.change (← target c (← exec c state body k) model)
    if ← atScalarJoin goal c state body model (merge && body.isAppOfArity ``List.cons 3) (fun point => exec c point body k)
        (fun next c' point expanded => walk next c' point body expanded k path index merge) then return
    let (goal,model) ← advanceReads goal (evalFacts c) model false
    -- An expression's divisions precede the statement that contains it.
    let (goal,c,model) ← bindDivisions goal c model
    let (goal,model) ← goal.withContext (selectTag goal model)
    goal.withContext do
    -- A join helper is entered where a nested statement list ends: its
    -- point is the merge, after every branch statement it follows.
    -- An empty list passes the merge on, so that every arrival meets the
    -- join at the same first statement after it.
    if merge && body.isAppOfArity ``List.cons 3 then
      if let some (loopId,edge,j) ← joinAt k c.backward model then
        return ← joinEdge goal c state body model k path index loopId edge j
    -- Forward, a join helper of the recursive block the method is in is
    -- unfolded by its equation where the model reaches it.
    if let some rec := c.facts.recursion then
      if rec.forward then
        let op ← exposeOp model
        if let some name := op.getAppFn.constName? then
          if (rec.indices.find? name).isSome && name.getString!.startsWith "join" then
            let eq ← PreparedFixedPoint.unfold c.doc op.getAppFn op.getAppArgs
            let next := (← inferType eq).getAppArgs[2]!
            let goal ← changeModel goal model next (mkExpectedPropHint eq (← mkEq model next))
            return ← walk goal c state body next k path index merge
      -- Backward, its approximant has its own point, met where the merge is.
      else if merge && body.isAppOfArity ``List.cons 3 then
        let head ← exposeOp model
        let op ← if head.isAppOfArity ``Bind.bind 6 then exposeOp head.getAppArgs[4]! else pure head
        if let some j := rec.approxs.toArray.findSome? (fun (j, approx) => if approx.consumeMData == op.getAppFn.consumeMData then some j else none) then
          if rec.names[j]!.getString!.startsWith "join" then
            return ← recursionJoin goal c state body model k path index j
    if body.isAppOf ``List.nil then
      let next ← refine goal (← app c "nil" (args c state ++ #[kontExpr k,model,c.rel]))
      return ← continuation next c state (mkConst ``Sem.Compl.normal) model k true
    unless body.isAppOfArity ``List.cons 3 do throwError "invalid statement list"
    let stmt ← reduce body.getAppArgs[1]!
    let rest := body.getAppArgs[2]!
    let point := s!"{path}/{index}"
    let nextK := Kont.seq rest path (index+1) k
      (← mkAppM ``Sem.Tv.WithCalls.next #[c.doc,c.calls,c.method,rest,kontExpr k])
    let goal ← refine goal (← app c "cons" (args c state ++ #[stmt,rest,kontExpr k,model,c.rel]))
    tryCatchRuntimeEx (node goal c state stmt model nextK point) fun err => do
      if err.isRuntime || NodeDiagnostic.marked err then
        return ← NodeDiagnostic.rethrow (← getRef)
          s!"stuck at statement {point} ({kind stmt}), {if c.backward then "backward" else "forward"}" err
      if (← err.toMessageData.toString).startsWith "stuck at statement " then throw err
      throwError "stuck at statement {point} ({kind stmt}), {if c.backward then "backward" else "forward"}\n{err.toMessageData}"

  private partial def nullableField (goal : MVarId) (c : Context)
      (state stmt model : Expr) (k : Kont) (path : String) (slot row : Expr) : TacticM Unit := goal.withContext do
    let f := (← inferType slot).getAppArgs
    let r := (← inferType row).getAppArgs
    let a := r[1]!.getAppArgs
    let ty ← mkAppM ``Sem.Ir.Field.ty #[f[5]!]
    let reference ← mkAppM ``Sem.Ty.isRef #[ty]
    let accepted ← mkAppM ``Sem.Tv.FieldFacts.accepted #[slot]
    let (goal,fields) ← unpack goal (← mkAppM ``Sem.Tv.accepts_reference
      #[c.doc,a[3]!,ty,f[6]!,mkExpectedPropHint (← ClassFacts.refl (mkConst ``Bool.true))
        (← mkEq reference (mkConst ``Bool.true)),accepted])
    let branches ← goal.cases fields[0]!.fvarId!
    for branch in branches do
      branch.mvarId.withContext do
        let identity := branch.subst.apply fields[1]!
        let raw := (← inferType identity).getAppArgs[2]!
        let read ← mkAppM ``Sem.Tv.field_read_reference #[f[6]!,raw.appArg!,identity]
        let mut facts := {c.facts with equations :=
          ((c.facts.equations.insert (key f[6]!) identity).insert
            (key (mkApp (mkConst ``Sem.fieldRead) f[6]!)) read)}
        let modelValue := r[2]!.appArg!
        let (goal,c) ← if branch.ctorName == some ``Option.none then do
            let modelTy ← reduce (← inferType modelValue)
            unless modelTy.isAppOfArity ``Option 1 do throwError "nullable field has no optional model"
            let nul ← mkAppOptM ``Sem.Abs.nul #[some modelTy,some a[1]!]
            let none ← mkAppOptM ``Option.none #[some modelTy.appArg!]
            let empty ← mkAppM ``Option.some #[none]
            let eq ← mkAppM ``Sem.Tv.nullable_null_at #[c.doc,a[3]!,f[6]!,a[6]!,modelValue,
              identity,mkExpectedPropHint (← ClassFacts.refl empty) (← mkEq nul empty),row]
            facts := {facts with equations := facts.equations.insert (key modelValue) eq}
            pure (branch.mvarId,{c with facts})
          else do
            let strict ← mkAppM ``Sem.Tv.nullable_nonnull_at
              #[c.doc,a[3]!,f[6]!,branch.fields[0]!,a[6]!,modelValue,identity,row]
            decodeRows branch.mvarId {c with facts := {facts with pointRows := #[strict]}}
        node goal c state stmt model k path

  private partial def scalarWriteContinuation (next : MVarId) (c : Context) (state : Expr)
      (update : ReferenceStore.Update) (stepLength : Expr) (k : Kont) : TacticM Unit := next.withContext do
    let (viewId,next) ← defineProof next `tv_stored_array update.arrayView.get!
    next.withContext do
      let view := mkFVar viewId
      let t := (← inferType view).getAppArgs
      let oldView := update.originalView.get!
      let old := (← inferType oldView).getAppArgs
      let original := old[4]!
      let mut forest := c.facts.entryForest
      let mut slots := c.facts.slotBack
      if let some previous := forest then
        let f := (← inferType previous).getAppArgs
        let scope ← storeScope c.facts c.doc previous original old[6]!
          (← mkAppM ``Sem.Tv.ArrayFacts.raw #[oldView])
        forest ← mkAppM (Name.str `Sem.Tv ("array_forest_update_" ++ t[7]!.getAppFn.constName!.getString!))
          #[c.doc,f[1]!,f[2]!,f[3]!,f[4]!,f[5]!,f[6]!,old[4]!,old[5]!,old[6]!,old[7]!,old[8]!,
            old[9]!,update.after.get!,previous,oldView,update.tag.get!,scope]
        if let some back := slots then
          slots ← mkAppM ``Sem.Tv.slotBack_step #[c.doc,f[1]!,f[2]!,f[4]!,
            ← mkAppM ``Sem.St.heap #[update.post],f[5]!,back,update.edges.get!]
      let (next,retained) ← ReferenceFrame.build next c.doc update c.facts.viewSeeds c.locals
        c.facts.rootOccurrences c.facts.rootPaths c.facts.entryForest c.facts.arrays c.facts.objects
        (fun proposition => return c.facts.propositions[← propositionKey proposition]?) c.facts.equations (siblingsOf c.facts)
      let arrays := (retained.arrays.insert (key original) view).insert (key t[4]!) view
      let raw ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
      let mut arrays := arrays.insert (key (← inferType raw).getAppArgs[2]!) view
      -- Every spelling that named the stored array names its new view.
      for (rawKey,other) in c.facts.arrays.toArray do
        if arrays.contains rawKey then continue
        unless ← isDefEq (← inferType other).getAppArgs[6]! t[6]! do continue
        arrays := arrays.insert rawKey
          (← mkAppM ``Sem.Tv.ArrayFacts.reraw #[view,← mkAppM ``Sem.Tv.ArrayFacts.raw #[other]])
      let shape ← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ty.arrayShape #[← mkAppM ``Sem.Ty.arr #[t[7]!]]]
      let shapeEq := mkExpectedPropHint (← ClassFacts.refl shape) (← mkEq shape (mkConst ``Bool.true))
      let fields ← next.withContext do
        ReferenceFields.transport c.doc (← mkAppM ``Sem.St.heap #[update.post])
          update.tags retained.objects c.facts.fields
      -- The stored content keeps the length of the content it replaced.
      let (_,anchored) ← ReferenceEval.lengthAnchor (evalFacts c) old[9]!
      let after := update.after.get!

      let facts := {c.facts with
        lengths := c.facts.lengths.insert (key after) (← mkEqTrans stepLength anchored)
        equations := c.facts.equations.insert (key shape) shapeEq
        arrays := arrays
        objects := retained.objects
        fields
        entryForest := forest
        heapState := ← storedHeapState c.facts update forest
        cells := ← cellsStored c update.equation
        heapTyped := update.heapTyped
        slotBack := slots
        rootPaths := ← ReferenceOrigin.sameGraph (ReferenceOrigin.live c.facts.rootPaths c.facts.viewSeeds c.locals)
          (← mkAppM ``Sem.St.heap #[update.post]) update.edges.get!
        resultOrigins := ← storeOrigins c.facts update
        readSafe := ← storeReadSafe c.facts c.locals update
        heapChanged := true}
      let locals ← ReferenceEval.after c.doc state update.post c.locals
      let (next,facts,locals) ← shareContinuation next facts locals update.post
      next.withContext do
        let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[update.target]]
        let (next,model,equality,views) ← ReferencePath.ascend next c.doc update raw c.facts.parents
          {arrays := facts.arrays,objects := facts.objects,rows := facts.rows,scalarRows := facts.scalarRows,
              fields := facts.fields,equations := facts.equations}
          c.facts.arrays c.facts.rootPaths c.facts.entryForest c.facts.heapTyped c.facts.equations
        next.withContext do
          let lengths ← parentLengths facts.lengths views.arrays
          let facts := {facts with arrays := views.arrays,objects := views.objects,rows := views.rows,fields := views.fields,lengths,equations := views.equations}
          let next ← changeModel next update.model model equality
          continuation next {c with facts,locals} update.post (mkConst ``Sem.Compl.normal) model k

  private partial def node (goal : MVarId) (c : Context) (state stmt model : Expr)
      (k : Kont) (path : String) : TacticM Unit := goal.withContext do
    let c ← if let some forest := c.facts.entryForest then do
        let needed ← if c.facts.statics.anchor.isSome then StaticContext.keys stmt c.locals else pure #[]
        let (statics,refreshed) ← StaticContext.refresh c.facts.statics needed forest state (evalFacts c)
        pure {c with facts := {c.facts with statics,arrays := refreshed.arrays,equations := refreshed.equations}}
      else pure c
    let a := stmt.getAppArgs
    let callNode ← mkAppM ``Sem.callNode #[stmt]
    if (← reduce callNode).isAppOf ``Option.some then
      -- An argument read through its path is the call's own read.
      let (goal,model) ← advancePathReads goal (evalFacts c) model (atCall := true)
      return ← goal.withContext do
      let pair ← reduce (← reduce (← reduce callNode).appArg!).getAppArgs[3]!
      let .lit (.strVal id) ← reduce pair.getAppArgs[2]! | throwError "nonliteral callee id"
      let table ← match c.facts.scalarCalls.methods with
        | some table => pure table
        | none => ReferenceScalarCall.methodTable c.doc
      let callee ← ReferenceScalarCall.method? table id
      if callee.isNone then
        if (JdkCopyCall.tag? id).isSome then
          let (next,c,post,tail) ← copyNode goal c state stmt callNode model k
          return ← next.withContext do
            continuation next c post (mkConst ``Sem.Compl.normal) tail k
        if id == JdkArraycopyCall.targetId then
          let (next,update,lengths) ← arraycopyNode goal c state stmt callNode model k
          return ← scalarWriteContinuation next c state update lengths k
        if (JdkFillCall.tag? id).isSome then
          let some typed := c.facts.heapTyped | throwError "fill has no typed heap"
          let (goal,call) ← JdkFillCall.build goal c.doc state stmt model c.locals (evalFacts c) typed
          let (goal,update) ← shareUpdate goal call.update
          return ← goal.withContext do
            let goal ← changeModel goal model update.model update.modelEquation
            let name := if c.backward then ``Sem.Tv.Reference.jdk_write_backward else ``Sem.Tv.Reference.jdk_write_forward
            let locals ← mkAppM ``Sem.St.locals #[update.post]
            let next ← refine goal (mkAppN (mkConst name)
              #[c.output,c.result,c.doc,c.calls,c.method,state,update.post,stmt,call.target,call.args,call.values,
                kontExpr k,update.model,c.rel,← ClassFacts.refl callNode,call.evaluated,call.absent,update.equation,← ClassFacts.refl locals])
            scalarWriteContinuation next c state update call.lengths k
        let call ← JdkScalarCall.build c.doc state stmt model c.locals (evalFacts c)
        let goal ← changeModel goal model call.model call.equality
        let carrier ← reduce (← inferType call.op)
        let name := if c.backward then ``Sem.Tv.Reference.jdk_scalar_backward else ``Sem.Tv.Reference.jdk_scalar_forward
        let next ← refine goal (mkAppN (mkConst name)
          #[carrier.appArg!,c.output,c.result,c.doc,c.calls,c.method,state,stmt,call.destination,
            call.target,call.args,call.values,call.encode,call.op,kontExpr k,call.next,c.rel,
            ← ClassFacts.refl callNode,call.evaluated,call.absent,call.row])
        let (result,next) ← next.intro `tv_jdk_result
        return ← next.withContext do
          let result := mkFVar result
          let value ← reduce (mkApp call.encode result)
          let tail := (mkApp call.next result).headBeta
          let c := {c with facts := {c.facts with scalarCalls := {c.facts.scalarCalls with methods := some table}}}
          let destination ← reduce call.destination
          if destination.isAppOf ``Option.none then
            continuation next c state (mkConst ``Sem.Compl.normal) tail k
          else
            unless value.isAppOfArity ``Option.some 2 do throwError "assigned JDK call has no return value"
            let value ← reduce (← mkAppM ``Sem.widen #[value.appArg!])
            let locals ← ReferenceEval.bind c.doc state destination.appArg! value c.locals
            let post ← mkAppM ``Sem.St.bind #[state,destination.appArg!,value]
            continuation next {c with locals} post (mkConst ``Sem.Compl.normal) tail k
      let some callee := callee | throwError "callee is not a lifted method"
      let reference ← match c.facts.referenceCalls.referenceMethods[id]? with
        | some reference => pure reference
        | none => ReferenceCall.needsHeap c.doc callee
      let c := {c with facts := {c.facts with
        scalarCalls := {c.facts.scalarCalls with methods := some table}
        referenceCalls := {c.facts.referenceCalls with
          referenceMethods := c.facts.referenceCalls.referenceMethods.insert id reference}}}
      if reference then
        let some forest := c.facts.entryForest | throwError "reference call needs its current heap forest"
        let some typed := c.facts.heapTyped | throwError "reference call needs its current heap typing"
        -- Under a recursive block's induction, a member is called through its
        -- hypothesis; at an approximant, any other callee through its own
        -- certificate, transported below the approximant.
        let route ← recursionRoute c model
        let approximant := (c.facts.recursion.map (·.forward)).getD false
        let (goal,call,cache) ← ReferenceCall.build
          (proveCallee table)
          goal c.doc c.calls c.method state stmt model callee c.locals (evalFacts c)
          (← boundaryViews c.facts)
          forest typed c.facts.rootOccurrences c.facts.rootPaths c.facts.referenceCalls
          (approximant := approximant) (hypothesis := route.isSome) (decodeOp := route.bind (·.2))
          (statics := c.facts.statics)
          (restrictions := c.facts.nodeRestrictions)
        return ← goal.withContext do
          let strong ← recursionCertificate c route call state
          let (name,certificate) ← match strong with
            | some hc => pure (if c.backward then ``Sem.Tv.Reference.call_frame_backward_heap
                else ``Sem.Tv.Reference.call_frame_forward_heap,hc)
            | none => do
              let certificate ← mkAppM (if c.backward then ``And.right else ``And.left) #[call.certificate]
              pure (if c.backward then ``Sem.Tv.Reference.call_frame_backward
                else ``Sem.Tv.Reference.call_frame_forward,certificate)
          let f := (← inferType certificate).getAppArgs[3]!.getAppArgs
          let next ← refine goal (mkAppN (mkConst name)
            #[f[0]!,c.output,c.result,f[1]!,c.doc,c.calls,c.method,call.callee,state,call.input.entry,
              stmt,call.destination,call.target,call.args,call.values,call.metadata.writes,call.op,
              kontExpr k,call.next,c.rel,← ClassFacts.refl callNode,call.evaluated,call.selected,call.input.bound,certificate])
          let (ids,next) ← next.introN (if strong.isSome then 7 else 6)
            [`tv_call_heap,`tv_call_statics,`tv_call_value,`tv_call_model,`tv_call_execution,`tv_call_related,
              `tv_call_heap_facts]
          next.withContext do
            let heap := mkFVar ids[0]!
            let statics := mkFVar ids[1]!
            let value := mkFVar ids[2]!
            let model := mkFVar ids[3]!
            -- An approximant's successful run is the interpreter's.
            let execution ← if approximant then do
                let some below := (c.facts.recursion.bind (·.below)) | throwError "approximant call needs its interpreter bound"
                let out ← mkAppM ``Sem.Out.fine #[← mkAppM ``Prod.mk #[heap,← mkAppM ``Prod.mk #[statics,value]]]
                mkAppM ``Sem.Tv.Reference.below_ok
                  #[mkApp2 c.calls call.input.entry call.callee,← mkAppM ``Sem.runMethod #[c.doc,call.input.entry,call.callee],
                    out,← mkAppM ``Sem.Tv.Reference.call_below #[c.doc,c.calls,below,call.input.entry,call.callee],
                    mkFVar ids[4]!]
              else pure (mkFVar ids[4]!)
            let related := mkFVar ids[5]!
            let heapFacts := if strong.isSome then mkFVar ids[6]! else mkAppN call.heap #[heap,statics,value,execution]
            let typed := mkProj ``And 0 heapFacts
            let domain := mkProj ``And 1 heapFacts
            let selected ← mkAppM ``Sem.Tv.method_of_findMethod #[call.selected]
            let output ← ReferenceCallOutput.build related call.callee selected
            let components := output.rows.size
            let output ← ReferenceCallOutput.nonwritten call.input.rows output
            setGoals [next]
            let decoded ← ReferenceCallOutput.views output typed (some components)
            let next ← getMainGoal
            next.withContext do
              let output ← ReferenceCallOutput.canonical output decoded
              let immutableRows ← callImmutableRows c.doc heap typed output.rows decoded.objects c.facts.immutableRows
              let returnAccepted ← ReferenceCallOutput.returnAccepted
                c.doc call.callee call.input.entry heap statics value execution output
              let run ← mkAppM ``Sem.Tv.call_run_bound
                #[c.doc,call.target,call.callee,state,call.input.entry,call.values,call.selected,call.input.bound]
              let run ← mkEqTrans run execution
              let frameValues ← mkListLit (mkConst ``Sem.Val) (call.input.arguments.toList.map (·.value))
              let beforeHeap ← withTransparency .reducible <| whnf (← mkAppM ``Sem.St.heap #[state])
              let beforeStatics ← withTransparency .reducible <| whnf (← mkAppM ``Sem.St.statics #[state])
              let frameInput ← mkAppM ``Sem.Entry.mk #[frameValues,beforeHeap,beforeStatics]
              unless ← isDefEq frameInput call.input.input do throwError "call frame has different descriptor arguments"
              let framed := mkAppN call.frame #[frameInput,heap,statics,value,run]
              let frame := mkProj ``And 0 framed
              let access := mkProj ``And 1 framed
              let region := mkProj ``And 0 frame
              let rest := mkProj ``And 1 frame
              let staticsEq := mkProj ``And 0 rest
              let rest := mkProj ``And 1 rest
              let origin := mkProj ``And 0 rest
              let returned := mkProj ``And 1 rest
              -- Invert only the actual callee rows, with its independently
              -- checked post-heap typing. Retained caller roots receive
              -- independently proved full-reach frames below.
              let mut equations := c.facts.equations
              let mut propositions := c.facts.propositions
              let mut scalarRows := c.facts.scalarRows
              let mut rows := c.facts.rows
              equations ← ReferenceCallInput.preserveAccepted c.doc beforeHeap heap domain
                call.input.arguments equations
              for row in output.rows ++ decoded.equations do
                let type ← inferType row
                equations := equations.insert (key type.getAppArgs[1]!) row
                propositions := propositions.insert (← propositionKey type) row
                if let some index ← BoundaryRows.scalarKey? type.getAppArgs[1]! then
                  scalarRows := scalarRows.insert index row
                if let some index ← BoundaryRows.rowKey? type.getAppArgs[1]! then
                  rows := rows.insert index row
              let mut nodeTags := c.facts.tags
              for view in decoded.tags do
                nodeTags := nodeTags.insert (key (← inferType view).getAppArgs[1]!) view
              let nodeRestrictions ← callRestrictions c beforeHeap heap domain decoded.tags rows
              -- A written array keeps the element descriptor read before the
              -- call: the callee's checked walk exports a tag-preserving
              -- extension. The view at the same identity selects the tag.
              for view in decoded.arrays do
                let t := (← inferType view).getAppArgs
                let some prior := c.facts.arrays[key t[4]!]? | continue
                let prior ← if ← isDefEq (← inferType prior).getAppArgs[4]! t[4]! then pure prior
                  else mkAppM ``Sem.Tv.ArrayFacts.at_identity #[prior]
                let p := (← inferType prior).getAppArgs
                unless ← isDefEq p[4]! t[4]! do continue
                let tag ← mkAppM ``Sem.Tv.ArrayFacts.tag_after #[prior,view,domain]
                let tag ← if let some known := c.facts.equations[key p[7]!]? then mkEqTrans tag known
                  else pure tag
                equations := equations.insert (key t[7]!) tag
              if let some accepted := returnAccepted then
                let a := (← inferType accepted).getAppArgs[1]!.getAppArgs
                equations := equations.insert (key (← inferType accepted).getAppArgs[1]!) accepted
                let ty ← reduce a[2]!
                let term ← mkAppM ``Sem.accepts #[a[0]!,a[1]!,ty,← reduce a[3]!]
                equations := equations.insert (key term)
                  (mkExpectedPropHint accepted (← mkEq term (mkConst ``Bool.true)))
                if ty.isAppOfArity ``Sem.Ty.arr 1 then
                  for view in decoded.arrays do
                    let canonical ← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view]
                    let t := (← inferType canonical).getAppArgs
                    if ← isDefEq a[3]! t[4]! then
                      let element ← mkAppM ``Sem.Tv.accepted_array_element
                        #[c.doc,heap,ty.appArg!,t[7]!,t[4]!,t[6]!,t[8]!,
                          ← mkAppM ``Sem.Tv.ArrayFacts.raw #[canonical],
                          ← mkAppM ``Sem.Tv.ArrayFacts.stored #[canonical],accepted]
                      equations := equations.insert (key t[7]!) element
              for proof in #[region,staticsEq,origin,returned,output.unchanged,output.shape,output.keeps,typed,domain] do
                propositions := propositions.insert (← propositionKey (← inferType proof)) proof
              let mut arrays := {}
              let mut objects := {}
              let mut fields := {}
              for view in decoded.arrays do
                let a := (← inferType view).getAppArgs
                let raw ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
                arrays := (arrays.insert (key a[4]!) view).insert (key (← inferType raw).getAppArgs[2]!)
                  (← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view])
              for view in decoded.objects do
                let a := (← inferType view).getAppArgs
                let raw ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
                objects := (objects.insert (key a[1]!) view).insert (key (← inferType raw).getAppArgs[2]!)
                  (← mkAppM ``Sem.Tv.ObjectFacts.at_identity #[view])
              for view in decoded.fields do
                let a := (← inferType view).getAppArgs
                let .lit (.strVal cls) ← reduce a[3]! | throwError "nonliteral output field class"
                let .lit (.strVal name) ← reduce a[4]! | throwError "nonliteral output field name"
                fields := fields.insert (a[2]!,cls,name) view
              let restored ← c.facts.heapState.mapM fun prior => do
                try
                  ReferenceCallTransport.build c.doc c.method prior call output decoded typed domain staticsEq region access returned run
                    c.facts.receiverOrigins c.facts.rootPaths c.facts.parents
                    {arrays := c.facts.arrays,objects := c.facts.objects,fields := c.facts.fields,
                     equations := c.facts.equations}
                    c.facts.callReadiness c.facts.allocatedRoots c.facts.referenceCalls.memo
                    c.facts.statics.anchor c.facts.statics.staticsEq c.facts.statics
                    (returnAccepted := returnAccepted)
                catch err => throwError "caller heap transport: {err.toMessageData}"
              let currentState := restored.map (·.state)
              if let some transport := restored then
                let kept ← ReferenceCallTransport.views heap transport c.facts.rootPaths
                  {arrays := c.facts.arrays,objects := c.facts.objects,fields := c.facts.fields,rows := c.facts.rows}
                for (raw,view) in kept.arrays.toArray do arrays := arrays.insert raw view
                for (raw,view) in kept.objects.toArray do objects := objects.insert raw view
                for (index,view) in kept.fields.toArray do fields := fields.insert index view
                for (index,row) in kept.rows.toArray do rows := rows.insert index row
                for (raw,tag) in kept.tags.toArray do nodeTags := nodeTags.insert raw tag
                -- A value-class object other than the callee's receiver is kept by
                -- the callee: the caller's view of it and its field facts hold
                -- after the call (in place of a decoded view of the same object).
                if let some prior := c.facts.heapState then
                  let forest ← mkAppM ``Sem.Tv.HeapState.forest #[prior]
                  let receiver ← reduce transport.receiver
                  -- The callee's receiver root occurrence, for a constructor.
                  let receiverRoot ← if receiver.isAppOfArity ``Option.some 2 && call.input.arguments.size > 0 then do
                      let arg := call.input.arguments[0]!.value
                      match c.facts.rootPaths[key arg]? <|> c.facts.rootPaths[key (← reduce arg)]?, call.input.receiver with
                      | some path, some identity => pure (some (path,identity))
                      | _, _ => pure none
                    else pure none
                  let tags := mkExpectedPropHint domain
                    (← mkAppM ``Sem.Tv.TagsPreserved #[← mkAppM ``Sem.Entry.heap #[call.input.input],heap])
                  let mut restated : Std.HashMap Expr Expr := {}
                  for (k,pv) in c.facts.objects.toArray do
                    let view? ← if let some done := restated[pv]? then pure (some done) else observing? do
                      let o := (← inferType pv).getAppArgs
                      let owned ← mkAppM ``Sem.valueClass #[c.doc,o[2]!]
                      let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
                      unless ownedValue.isConstOf ``Bool.true do throwError "not a value object"
                      let notReceiver ← if receiver.isAppOf ``Option.none then
                          mkAppM ``Sem.Tv.call_none_ne_some #[o[3]!]
                        else do
                          let some (source,identity) := receiverRoot | throwError "no receiver occurrence"
                          let some path ← ReferenceOrigin.atRaw c.facts.rootPaths o[1]!
                            (← mkAppM ``Sem.Tv.ObjectFacts.raw #[pv]) | throwError "no object path"
                          let p := (← inferType path).getAppArgs
                          let q := (← inferType source).getAppArgs
                          let building ← mkAppM ``Sem.Tv.LiveRoot.building #[q[4]!]
                          unless (← reduce building).isConstOf ``Bool.true do throwError "receiver not building"
                          let some different ← ReferenceEval.decideTrue? (← mkAppM ``Ne #[p[3]!,q[3]!])
                            | throwError "object below the callee's receiver"
                          let apart ← mkAppM ``Sem.Tv.call_retained_not_receiver
                            #[forest,p[3]!,q[3]!,p[4]!,q[4]!,receiver.appArg!,
                              ← mkAppM ``Sem.Tv.RootPath.occurrence #[path],← mkAppM ``Sem.Tv.RootPath.occurrence #[source],
                              different,mkExpectedPropHint (← ClassFacts.refl building) (← mkEq building (mkConst ``Bool.true)),
                              identity]
                          mkAppM ``id #[mkApp2 apart o[3]! (← mkAppM ``Sem.Tv.RootPath.reaches_object #[path,pv])]
                      mkAppM ``Sem.Tv.ObjectFacts.call_keeps
                        #[output.keeps,pv,mkExpectedPropHint ownedEq (← mkEq owned (mkConst ``Bool.true)),
                          transport.receiver,transport.receiverSound,notReceiver]
                    let some view := view? | continue
                    restated := restated.insert pv view
                    objects := objects.insert k view
                  -- Their field facts, carried by the call's tag preservation.
                  for (_,view) in restated.toArray do
                    let record := (← inferType view).getAppArgs[4]!
                    for ((list,cls,name),fv) in c.facts.fields.toArray do
                      unless list.consumeMData == record.consumeMData do continue
                      let f := (← inferType fv).getAppArgs
                      if let some moved ← observing? (mkAppM ``Sem.Tv.FieldFacts.tags
                          #[c.doc,f[1]!,heap,f[2]!,f[3]!,f[4]!,f[5]!,f[6]!,fv,tags]) then
                        fields := fields.insert (list,cls,name) moved
              let currentForest ← currentState.mapM fun state => mkAppM ``Sem.Tv.HeapState.forest #[state]
              let mut paths ← ReferenceOrigin.initial currentForest
              for view in decoded.objects ++ decoded.arrays do
                let isObject := (← inferType view).isAppOfArity ``Sem.Tv.ObjectFacts 5
                let identity ← mkAppM (if isObject then ``Sem.Tv.ObjectFacts.raw else ``Sem.Tv.ArrayFacts.raw) #[view]
                let eq := (← inferType identity).getAppArgs
                if let some path ← ReferenceOrigin.atRaw paths eq[1]! identity then
                  paths ← ReferenceOrigin.insert paths (← mkAppM ``Sem.Tv.RootPath.raw_eq #[path,identity])
              paths ← ReferenceOrigin.fields paths objects fields
              let live := c.facts.viewSeeds ++ (c.locals.map (·.bindings.map Prod.snd)).getD #[]
              let nodeAliases ← callNodeAliases c heap rows live
              let (next,keptArrays,keptObjects,parents,keptEquations,keptLengths,keptCells,stepCells) ← keptRows c call.callee frameInput heap statics value run
                next arrays objects equations fields live (!nodeAliases.isEmpty)
              next.withContext do
              let (rows,nodeTags,keptEquations,aliasTags,parents) ← keptNodeRows c heap stepCells nodeAliases parents keptObjects fields rows nodeTags keptEquations
              let nodeRestrictions ← callRestrictions {c with facts := {c.facts with nodeRestrictions}}
                beforeHeap heap domain aliasTags rows
              let (parents,rebased) ← ReferencePath.rebase parents paths keptArrays keptObjects (evalFacts c) live
              let occurrences ← ReferenceFrame.occurrences currentForest
              let mut resultOrigins := {}
              if let some transport := restored then
                for (raw,origin) in c.facts.resultOrigins.toArray do
                  if let some path := c.facts.rootPaths[key raw]? then
                    let root := (← inferType path).getAppArgs[4]!
                    let rootRaw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
                    if let some frame := transport.frames[key rootRaw]? then
                      let frame ← mkAppM ``Sem.Tv.RootPath.call_frame #[path,frame]
                      let origin ← mkAppM ``Sem.Tv.ResultOrigin.call_frame #[origin,frame]
                      resultOrigins := resultOrigins.insert (key raw) origin
              if let (some transport,some prior,some args,some eq) :=
                  (restored,c.facts.heapState,c.facts.originalArgsLocated,output.returned) then
                if let some fresh := transport.resultFresh then
                  let raw := (← inferType eq).getAppArgs[2]!.appArg!
                  -- The method is explicit: its literal id does not determine it.
                  let origin ← mkAppOptM ``Sem.Tv.HeapState.call_resultOrigin
                    #[none,some c.method,none,none,none,none,none,none,some prior,some raw,some fresh,some args]
                  resultOrigins := resultOrigins.insert (key raw) origin
                  for view in decoded.objects ++ decoded.arrays do
                    let isObject := (← inferType view).isAppOfArity ``Sem.Tv.ObjectFacts 5
                    let identity ← mkAppM (if isObject then ``Sem.Tv.ObjectFacts.raw else ``Sem.Tv.ArrayFacts.raw) #[view]
                    if ← isDefEq (← inferType identity).getAppArgs[1]! raw then
                      let origin ← mkAppM ``Sem.Tv.ResultOrigin.raw_eq #[origin,identity]
                      resultOrigins := resultOrigins.insert (key (← inferType identity).getAppArgs[2]!) origin
              -- A constructed receiver keeps its provenance through the constructor.
              if let (some _,some prior,some args) := (restored,c.facts.heapState,c.facts.originalArgsLocated) then
                let ctor ← mkAppM ``Sem.isCtor #[call.callee]
                if (← reduce ctor).isConstOf ``Bool.true && call.input.arguments.size > 0 then
                  let raw := call.input.arguments[0]!.value
                  if let some origin := c.facts.resultOrigins[key raw]? <|> c.facts.resultOrigins[key (← reduce raw)]? then
                    let input := call.input.input
                    let heapEq ← ClassFacts.refl (← mkAppM ``Sem.Entry.heap #[input])
                    let received ← ClassFacts.refl (← mkAppM ``getElem? #[← mkAppM ``Sem.Entry.args #[input],mkNatLit 0])
                    -- The method is explicit: its literal id does not determine it.
                    let origin ← mkAppOptM ``Sem.Tv.HeapState.ctor_resultOrigin
                      #[none,some c.method,none,none,none,none,none,some prior,some call.callee,some call.target,
                        some input,some heap,some statics,some raw,some value,some heapEq,some received,
                        some (← ClassFacts.refl ctor),some (← ClassFacts.refl (← mkAppM ``Sem.Ir.Method.id #[call.callee])),
                        some output.shape,some access,some domain,some origin,some args]
                    resultOrigins := (resultOrigins.insert (key raw) origin).insert (key (← reduce raw)) origin
              -- A caller value passed to the callee keeps its provenance when
              -- every argument has one and the callee reads no static slot.
              if let (some _,some prior,some args) := (restored,c.facts.heapState,c.facts.originalArgsLocated) then
                resultOrigins ← argumentOrigins c call.target call.input.input (call.input.arguments.map (·.value))
                  prior args heap access domain resultOrigins
              resultOrigins ← callImmutableOrigins c.doc c.method heap typed c.facts.entryForest.get!
                decoded.objects immutableRows resultOrigins
              let (slots,readSafe) ← callReadState c currentState restored heap statics staticsEq rebased
              -- Every array keeps its length across the call: a post-call
              -- content is anchored at the pre-call view of its identity.
              let mut lengths := keptLengths
              for (_,post) in keptArrays.toArray do
                let p := (← inferType post).getAppArgs
                if lengths.contains (key p[9]!) then continue
                for (_,pre) in c.facts.arrays.toArray do
                  let q := (← inferType pre).getAppArgs
                  if q[9]!.consumeMData == p[9]!.consumeMData then break
                  let lemma ← if ← withReducible <| isDefEq q[6]! p[6]! then pure ``Sem.Tv.ArrayFacts.length_of_domain
                    else if ← withReducible <| isDefEq q[4]! p[4]! then pure ``Sem.Tv.ArrayFacts.length_of_domain_raw
                    else continue
                  let some kept ← observing? (mkAppM lemma #[domain,pre,post]) | continue
                  let (_,anchored) ← ReferenceEval.lengthAnchor (evalFacts c) q[9]!
                  lengths := lengths.insert (key p[9]!) (← mkEqTrans kept anchored)
                  break
              let facts : Facts := {c.facts with
                statics := {c.facts.statics with staticsEq := ← c.facts.statics.staticsEq.mapM fun eq => do mkEqTrans staticsEq eq}
                equations := keptEquations,propositions,referenceCalls := cache,callResult := some related
                callFrame := some frame,callExecution := some execution
                heapChanged := true,lengths,cells := keptCells
                arrays := keptArrays,objects := keptObjects,tags := nodeTags,fields,scalarRows,rows,nodeRestrictions
                entryForest := currentForest,heapState := currentState,heapTyped := some typed
                callReadiness := restored.map (·.readiness) |>.getD c.facts.callReadiness
                allocatedRoots := restored.map (·.allocated) |>.getD c.facts.allocatedRoots
                slotBack := slots <|> c.facts.slotBack
                resultOrigins,immutableRows
                heapDomain := ← if let some before := c.facts.heapState then do
                    let beforeDomain ← mkAppM ``Sem.Tv.HeapState.domain #[before]
                    mkAppM ``Sem.Tv.domainExtends_trans #[← mkAppM ``Sem.Entry.heap #[(← inferType before).getAppArgs[2]!],
                      beforeHeap,heap,beforeDomain,domain]
                      >>= fun proof => pure (some proof)
                  else pure (some domain)
                rootOccurrences := occurrences,rootPaths := rebased,parents,readSafe}
              let after ← mkAppM ``Sem.St.mk #[← mkAppM ``Sem.St.locals #[state],heap,statics]
              let destination ← reduce call.destination
              let (next,after,locals) ← if destination.isAppOf ``Option.none then
                  pure (next,after,← ReferenceEval.after c.doc state after c.locals)
                else do
                  let some eq := output.returned | throwError "assigned reference call has no successful raw return"
                  let raw := (← inferType eq).getAppArgs[2]!.appArg!
                  let (wide,widened) ← ReferenceCallOutput.widened output returnAccepted
                  let finish ← mkAppM ``Sem.Tv.call_finish_assigned
                    #[state,heap,statics,destination.appArg!,value,raw,wide,eq,widened]
                  let rewritten ← next.rewrite (← next.getType) finish
                  let next ← next.replaceTargetEq rewritten.eNew rewritten.eqProof
                  let locals ← ReferenceEval.after c.doc state after c.locals
                  let locals ← ReferenceEval.bind c.doc after destination.appArg! wide locals
                  pure (next,← mkAppM ``Sem.St.bind #[after,destination.appArg!,wide],locals)
              let tuple ← ReferenceCallOutput.tuple model
              let tail := (mkApp call.next tuple).headBeta
              let next ← next.change (← target c (mkApp2 (kontExpr k) after (mkConst ``Sem.Compl.normal)) tail)
              let (next,tail) ← if let some transport := restored then do
                  if transport.writebacks.isEmpty then pure (next,tail) else do
                    let (updated,equality) ← ReferenceCallTransport.writeBack c.doc beforeHeap heap
                      {arrays := c.facts.arrays,objects := c.facts.objects,fields := c.facts.fields,
                       scalarRows := c.facts.scalarRows,rows := c.facts.rows,equations := c.facts.equations}
                      {arrays := keptArrays,objects := keptObjects,fields,scalarRows,rows,equations := keptEquations} tail transport c.facts.equations
                    pure (← changeModel next tail updated equality,updated)
                else pure (next,tail)
              let next ← next.change (← target c (mkApp2 (kontExpr k) after (mkConst ``Sem.Compl.normal)) tail)
              -- A written-back parent keeps its length.
              let facts := {facts with lengths := ← parentLengths facts.lengths facts.arrays}
              let facts ← pruneAllocationRoots facts locals
              let (next,facts,locals) ← shareContinuation next facts locals after
              next.withContext do
                continuation next {c with facts,locals} after (mkConst ``Sem.Compl.normal) tail k
      let (goal,call,cache) ← tryCatchRuntimeEx
        (ReferenceScalarCall.build goal c.doc c.calls state stmt model c.locals (evalFacts c) c.facts.scalarCalls)
        (fun err => throwError "scalar callee certificate: {err.toMessageData}")
      return ← goal.withContext do
        let c := {c with facts := {c.facts with scalarCalls := cache}}
        let known ← reduce call.op
        let (goal,value,tail) ← if known.isAppOfArity ``JResult.ok 2 then do
            let value ← reduce (mkApp call.encode known.appArg!)
            let tail := (mkApp call.next known.appArg!).headBeta
            let name := if c.backward then ``Sem.Tv.Reference.known_call_backward else ``Sem.Tv.Reference.known_call_forward
            let next ← refine goal (mkAppN (mkConst name)
              #[c.output,c.result,c.doc,c.calls,c.method,call.callee,state,call.entry,stmt,call.destination,
                call.target,call.args,call.values,value,kontExpr k,tail,c.rel,
                ← ClassFacts.refl callNode,call.evaluated,call.selected,call.bound,call.certificate])
            pure (next,value,tail)
          else do
            let name := if c.backward then ``Sem.Tv.Reference.scalar_call_backward else ``Sem.Tv.Reference.scalar_call_forward
            let carrier ← reduce (← inferType call.op)
            let next ← refine goal (mkAppN (mkConst name)
              #[carrier.appArg!,c.output,c.result,c.doc,c.calls,c.method,call.callee,state,call.entry,stmt,call.destination,
                call.target,call.args,call.values,call.encode,call.op,kontExpr k,call.next,c.rel,
                ← ClassFacts.refl callNode,call.evaluated,call.selected,call.bound,call.certificate])
            let (result,next) ← next.intro `tv_call_result
            next.withContext do
              let result := mkFVar result
              pure (next,← reduce (mkApp call.encode result),(mkApp call.next result).headBeta)
        goal.withContext do
          let destination ← reduce call.destination
          if destination.isAppOf ``Option.none then
            continuation goal c state (mkConst ``Sem.Compl.normal) tail k
          else
            unless value.isAppOfArity ``Option.some 2 do throwError "assigned scalar call has no return value"
            let value ← reduce (← mkAppM ``Sem.widen #[value.appArg!])
            let locals ← ReferenceEval.bind c.doc state destination.appArg! value c.locals
            let post ← mkAppM ``Sem.St.bind #[state,destination.appArg!,value]
            continuation goal {c with locals} post (mkConst ``Sem.Compl.normal) tail k
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let call := callNode
      let expr ← reduce a[1]!
      if expr.isAppOfArity ``Sem.Ir.Expr.newarray 2 || expr.isAppOfArity ``Sem.Ir.Expr.multianewarray 2 ||
          expr.isAppOfArity ``Sem.Ir.Expr.new 1 then
        if c.facts.heapState.isSome then
          let .lit (.strVal destination) ← reduce a[0]! | throwError "allocation destination is not a local name"
          -- The old destination is replaced by this assignment. Keep every
          -- fixed input and every other alias, but do not frame a dead value.
          -- Expression evaluation still uses the complete original locals.
          let inventory := c.locals.map fun env =>
            {env with bindings := env.bindings.filter (fun binding => binding.1 != destination)}
          let facts ← pruneAllocationRoots c.facts inventory
          let c := {c with facts}
          let heapState := facts.heapState.get!
          let (goal,update,nextAllocationFacts) ← if expr.isAppOfArity ``Sem.Ir.Expr.newarray 2 then do
              let (goal,update) ← ReferenceAllocation.build goal c.doc state expr model c.locals (evalFacts c) heapState
              pure (goal,update,c.facts)
            else if expr.isAppOfArity ``Sem.Ir.Expr.multianewarray 2 then do
              let (goal,update,nestedAllocations) ← ReferenceNestedAllocation.build goal c.doc state expr model c.locals (evalFacts c) heapState c.facts.nestedAllocations
              pure (goal,update,{c.facts with nestedAllocations})
            else do
              let (goal,update,objectAllocations) ← ReferenceObjectAllocation.build goal c.doc state expr model heapState c.facts.objectAllocations
              pure (goal,update,{c.facts with objectAllocations})
          let c := {c with facts := nextAllocationFacts}
          let (goal,facts) ← allocationFacts goal {c with locals := inventory} update
          return ← goal.withContext do
            let goal ← changeModel goal model update.model update.equality
            let next ← refine goal (← app c "assign" (args c state ++
              #[update.post,a[0]!,a[1]!,a[2]!,update.raw,kontExpr k,update.model,c.rel,← ClassFacts.refl call,update.evaluation]))
            let locals ← ReferenceEval.after c.doc state update.post c.locals
            let locals ← ReferenceEval.bind c.doc update.post a[0]! update.raw locals
            let facts ← pruneAllocationRoots facts locals
            let (next,facts,locals) ← shareContinuation next facts locals update.post
            continuation next {c with facts,locals} (← mkAppM ``Sem.St.bind #[update.post,a[0]!,update.raw])
              (mkConst ``Sem.Compl.normal) update.model k
      -- Nullable children are decoded at this read, so fields never read do
      -- not multiply entry cases. Each branch keeps the actual raw spelling.
      if !c.facts.objects.isEmpty && expr.isAppOfArity ``Sem.Ir.Expr.load 1 &&
          (← reduce expr.appArg!).isAppOf ``Sem.Ir.Place.field then
        let (_,slot,_) ← ReferenceEval.fieldAt c.doc state expr.appArg! c.locals (evalFacts c)
        let f := (← inferType slot).getAppArgs
        let read := mkApp (mkConst ``Sem.fieldRead) f[6]!
        unless c.facts.equations.contains (key read) do
          let head ← ReferenceEval.modelHead model
          let op := if head.isAppOfArity ``Bind.bind 6 then head.getAppArgs[4]! else head
          let resultTy ← reduce (← inferType op)
          if resultTy.isAppOfArity ``JResult 1 then
            if let some row := c.facts.rows[(key (← reduce resultTy.appArg!),key f[6]!)]? then
              let r := (← inferType row).getAppArgs[1]!.getAppArgs
              if (← BoundaryRows.flagValue r[4]!) == some true then
                return ← nullableField goal c state stmt model k path slot row
      let (goal,model) ← if expr.isAppOfArity ``Sem.Ir.Expr.load 1 &&
          ((← reduce expr.appArg!).isAppOf ``Sem.Ir.Place.elem ||
            (← reduce expr.appArg!).isAppOf ``Sem.Ir.Place.field) then
          advancePathReads goal (evalFacts c) model
        else pure (goal,model)
      let (goal,c,value,evaluation) ← if expr.isAppOfArity ``Sem.Ir.Expr.load 1 &&
          (← reduce expr.appArg!).isAppOf ``Sem.Ir.Place.elem then do
        let (goal,c,v,read,term) ← elementRead goal c state expr.appArg!
        -- The model may spell this read's index differently; index the read
        -- under the model's own operation once the two are definitionally equal.
        let c ← goal.withContext do
          let head ← ReferenceEval.modelHead model
          unless head.isAppOfArity ``Bind.bind 6 do return c
          let mut op ← ReferenceEval.modelKey head.getAppArgs[4]!
          let original := op
          -- Refresh this spelling from the current read certificate; a previous
          -- read may name an older, equal child-model witness.
          let mut changed ← ClassFacts.refl original
          let mut c := c
          -- The model's array operand is read through its indexed equation.
          let o := op.getAppArgs
          if o.size ≥ 2 then
            -- A static model handle can be a literal or a named constant
            -- definitionally equal to this raw identity's decoded model.
            -- Select the view by the IR place first, then check that one
            -- handle; equal contents never select a heap identity.
            let handle := o[o.size-2]!
            unless c.facts.equations.contains (key handle) do
              let place ← reduce expr.appArg!
              let (view,_) ← ReferenceEval.arrayAt c.doc state place.getAppArgs[0]! c.locals (evalFacts c)
              let t := (← inferType view).getAppArgs
              if ← isDefEq handle t[5]! then
                let contents ← mkAppM ``Option.some #[t[9]!]
                let same := mkExpectedPropHint (← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[view])
                  (← mkEq handle contents)
                c := {c with facts := {c.facts with equations := c.facts.equations.insert (key handle) same}}
            if let some known := c.facts.equations[o[o.size-2]!.consumeMData]? then
              let value := (← inferType known).getAppArgs[2]!
              if (← whnfR value).isAppOf ``Option.some then
                let operand ← withLocalDeclD `handle (← inferType handle) fun value =>
                  mkLambdaFVars #[value] (mkAppN op.getAppFn (o.set! (o.size-2) value))
                changed ← mkCongrArg operand known
                op ← ReferenceEval.modelKey (mkAppN op.getAppFn (o.set! (o.size-2) value))
          let some proof := c.facts.equations[key op]? <|> c.facts.equations[key term]? | return c
          unless ← isDefEq op (← inferType proof).getAppArgs[1]! do return c
          let proof := mkExpectedPropHint proof (← mkEq op (← inferType proof).getAppArgs[2]!)
          let operandChange := mkExpectedPropHint changed (← mkEq original op)
          let complete ← mkEqTrans operandChange proof
          return {c with facts := {c.facts with equations := c.facts.equations.insert (key original) complete}}
        goal.withContext do
          return (goal,c,← mkAppM ``Prod.mk #[state,v],
            mkAppN (mkConst ``Sem.Tv.read_assign) #[c.doc,state,expr.appArg!,v,read])
      else do
        let (value,evaluation) ← ReferenceEval.assignment c.doc state a[1]! c.locals (evalFacts c)
        pure (goal,c,value,evaluation)
      goal.withContext do
        let value ← reduce value
        unless value.isAppOfArity ``Prod.mk 4 do throwError "invalid assignment evaluator result"
        let post := value.getAppArgs[2]!
        let v := value.getAppArgs[3]!
        let expr ← reduce a[1]!
        let facts ← if expr.isAppOfArity ``Sem.Ir.Expr.load 1 &&
            (← reduce expr.appArg!).isAppOf ``Sem.Ir.Place.field then
            fieldReadSafe c state expr.appArg! v
          else pure c.facts
        let c := {c with facts}
        let (model,goal) ← if expr.isAppOfArity ``Sem.Ir.Expr.load 1 &&
            ((← reduce expr.appArg!).isAppOf ``Sem.Ir.Place.field ||
            (← reduce expr.appArg!).isAppOf ``Sem.Ir.Place.elem) then do
          let (next,equality) ← ReferenceEval.advanceRead (evalFacts c) model v
          pure (next,← changeModel goal model next equality)
        else pure (model,goal)
        let next ← refine goal (← app c "assign"
          (args c state ++ #[post,a[0]!,a[1]!,a[2]!,v,kontExpr k,model,c.rel,← ClassFacts.refl call,evaluation]))
        let locals ← ReferenceEval.after c.doc state post c.locals
        let locals ← ReferenceEval.bind c.doc post a[0]! v locals
        let facts := {c.facts with
          readSafe := liveReadSafe c.facts locals
          rootPaths := ReferenceOrigin.live c.facts.rootPaths c.facts.viewSeeds locals}
        let facts ← pruneAllocationRoots facts locals
        let (next,facts,locals) ← if c.facts.allocatedRoots.isEmpty then pure (next,facts,locals)
          else shareContinuation next facts locals post
        continuation next {c with facts,locals} (← mkAppM ``Sem.St.bind #[post,a[0]!,v]) (mkConst ``Sem.Compl.normal) model k
    | ``Sem.Ir.Stmt.store =>
      let place ← reduce a[0]!
      -- A division the stored value computes is bound once the model's path
      -- read before it is advanced.
      let (goal,c,model) ← if c.facts.heapTyped.isSome &&
          (place.isAppOf ``Sem.Ir.Place.elem || place.isAppOf ``Sem.Ir.Place.field) then do
          let (goal,model) ← advancePathReads goal (evalFacts c) model
          goal.withContext (bindDivisions goal c model)
        else pure (goal,c,model)
      goal.withContext do
      let (v,hv) ← expression c state a[1]!
      let term ← mkAppM ``Sem.storePlace #[c.doc,state,a[0]!,v]
      if c.facts.equations.contains (key term) || c.facts.heapTyped.isNone ||
          !(place.isAppOf ``Sem.Ir.Place.elem || place.isAppOf ``Sem.Ir.Place.field) then
        let (post,hs) ← someEquation c.facts term
        let next ← refine goal (← app c "store"
          (args c state ++ #[post,a[0]!,a[1]!,v,kontExpr k,model,c.rel,hv,hs]))
        let locals ← ReferenceEval.after c.doc state post c.locals
        return ← continuation next {c with locals} post (mkConst ``Sem.Compl.normal) model k
      let some typed := c.facts.heapTyped | throwError "array store has no typed heap"
      let (goal,model) ← advancePathReads goal (evalFacts c) model
      if place.isAppOf ``Sem.Ir.Place.elem then
        let reference ← do
          let (view,_) ← ReferenceEval.arrayAt c.doc state place.getAppArgs[0]! c.locals (evalFacts c)
          let elem := (← inferType view).getAppArgs[7]!
          let elem ← match c.facts.equations[key elem]? with
            | some eq => reduce (← inferType eq).getAppArgs[2]!
            | none => reduce elem
          pure (elem.isAppOf ``Sem.Ty.arr || elem.isAppOf ``Sem.Ty.cls)
        if reference then return ← moveStore goal c state place a[1]! v hv model k
      if place.isAppOf ``Sem.Ir.Place.field then
        let reference ← do
          let (_,slot,_) ← ReferenceEval.fieldAt c.doc state place c.locals (evalFacts c)
          let field := (← inferType slot).getAppArgs[5]!
          let isRef ← reduce (← mkAppM ``Sem.Ty.isRef #[← mkAppM ``Sem.Ir.Field.ty #[field]])
          pure (isRef.isConstOf ``Bool.true)
        if reference then return ← moveField goal c state place a[1]! v hv model k
        let (goal,update) ← ReferenceStore.field goal c.doc state place v model c.locals (evalFacts c) typed
        let (goal,update) ← shareUpdate goal update
        return ← goal.withContext do
          let goal ← changeModel goal model update.model update.modelEquation
          let next ← refine goal (← app c "store"
            (args c state ++ #[update.post,a[0]!,a[1]!,v,kontExpr k,update.model,c.rel,hv,update.equation]))
          let (objId,next) ← defineProof next `tv_stored_object update.objectView.get!
          let (slotId,next) ← defineProof next `tv_stored_field update.fieldView.get!
          return ← next.withContext do
            let obj := mkFVar objId
            let slot := mkFVar slotId
            let o := (← inferType obj).getAppArgs
            let f := (← inferType slot).getAppArgs
            let oldObj := update.originalView.get!
            let old := (← inferType oldObj).getAppArgs
            let oldSlot := update.originalSlot.get!
            let sf := (← inferType oldSlot).getAppArgs
            let mut forest := c.facts.entryForest
            let mut slots := c.facts.slotBack
            if let some previous := forest then
              let ft := (← inferType previous).getAppArgs
              let scope ← storeScope c.facts c.doc previous old[1]! old[3]!
                (← mkAppM ``Sem.Tv.ObjectFacts.raw #[oldObj])
              let isValue ← mkAppM ``Sem.valueClass #[c.doc,old[2]!]
              let (isValueValue,isValueEq) ← ValueGraph.classEquation isValue
              let owned := isValueEq
              let receiver ← mkAppM ``Option.some #[old[3]!]
              let guard ← if isValueValue.isConstOf ``Bool.false then
                  mkAppOptM ``Or.inl #[some (← mkEq isValue (mkConst ``Bool.false)),
                    some (← mkEq ft[3]! receiver),some owned]
                else if ← isDefEq ft[3]! receiver then
                  mkAppOptM ``Or.inr #[some (← mkEq isValue (mkConst ``Bool.false)),
                    some (← mkEq ft[3]! receiver),some (← ClassFacts.refl ft[3]!)]
                else if let some same ← receiverIdentity c.facts previous old[1]! old[3]!
                    (← mkAppM ``Sem.Tv.ObjectFacts.raw #[oldObj]) then
                  mkAppOptM ``Or.inr #[some (← mkEq isValue (mkConst ``Bool.false)),
                    some (← mkEq ft[3]! receiver),some same]
                else throwError "field store targets an immutable entry object outside its constructor receiver"
              let keyPair ← mkAppM ``Prod.mk #[f[3]!,f[4]!]
              forest ← pure <| mkAppN (mkConst ``Sem.Tv.Forest.scalarFieldStore)
                #[c.doc,ft[1]!,ft[2]!,ft[3]!,ft[4]!,ft[5]!,ft[6]!,previous,old[3]!,old[2]!,old[4]!,
                  keyPair,sf[6]!,f[6]!,← mkAppM ``Sem.Tv.ObjectFacts.stored #[oldObj],
                  ← mkAppM ``Sem.Tv.FieldFacts.stored #[oldSlot],update.scalarOld.get!,update.scalarNew.get!,guard,scope]
              if let some back := slots then
                slots ← mkAppM ``Sem.Tv.slotBack_step #[c.doc,ft[1]!,ft[2]!,ft[4]!,
                  ← mkAppM ``Sem.St.heap #[update.post],ft[5]!,back,update.edges.get!]
            let (next,retained) ← ReferenceFrame.build next c.doc update c.facts.viewSeeds c.locals
              c.facts.rootOccurrences c.facts.rootPaths c.facts.entryForest c.facts.arrays c.facts.objects
              (fun proposition => return c.facts.propositions[← propositionKey proposition]?) c.facts.equations (siblingsOf c.facts)
            let raw ← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj]
            let mut objects := (retained.objects.insert (key o[1]!) obj).insert (key (← inferType raw).getAppArgs[2]!) obj
            objects ← restateObjects c.facts.objects old[3]! obj objects
            let (next,fields) ← ReferenceStore.frameFields next c.doc oldObj obj slot c.facts.fields
            let mut retainedFields ← next.withContext do
              ReferenceFields.transport c.doc (← mkAppM ``Sem.St.heap #[update.post])
                update.tags objects c.facts.fields
            for (index,view) in fields.toArray do retainedFields := retainedFields.insert index view
            let read := update.read.get!
            let rows ← rowsAfterFieldStore c update
            let facts := {c.facts with
              arrays := retained.arrays
              objects := objects
              fields := retainedFields
              rows
              equations := c.facts.equations.insert (key (← inferType read).getAppArgs[1]!) read
              entryForest := forest
              heapState := ← storedHeapState c.facts update forest
              cells := ← cellsStored c update.equation
              heapTyped := update.heapTyped
              slotBack := slots
              rootPaths := ← ReferenceOrigin.sameGraph (ReferenceOrigin.live c.facts.rootPaths c.facts.viewSeeds c.locals)
                (← mkAppM ``Sem.St.heap #[update.post]) update.edges.get!
              resultOrigins := ← storeOrigins c.facts update
              readSafe := ← storeReadSafe c.facts c.locals update
              heapChanged := true}
            let locals ← ReferenceEval.after c.doc state update.post c.locals
            let (next,facts,locals) ← shareContinuation next facts locals update.post
            next.withContext do
              let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[update.target]]
              let (next,model,equality,views) ← ReferencePath.ascend next c.doc update raw c.facts.parents
                {arrays := facts.arrays,objects := facts.objects,rows := facts.rows,scalarRows := facts.scalarRows,
                  fields := facts.fields,equations := facts.equations}
                c.facts.arrays c.facts.rootPaths c.facts.entryForest c.facts.heapTyped c.facts.equations
              next.withContext do
                let lengths ← parentLengths facts.lengths views.arrays
                let facts := {facts with arrays := views.arrays,objects := views.objects,rows := views.rows,fields := views.fields,lengths,equations := views.equations}
                let next ← changeModel next update.model model equality
                continuation next {c with facts,locals} update.post (mkConst ``Sem.Compl.normal) model k
      let (goal,update) ← ReferenceStore.array goal c.doc state place v model c.locals (evalFacts c) typed
      let (goal,update) ← shareUpdate goal update
      goal.withContext do
        let goal ← changeModel goal model update.model update.modelEquation
        let next ← refine goal (← app c "store"
          (args c state ++ #[update.post,a[0]!,a[1]!,v,kontExpr k,update.model,c.rel,hv,update.equation]))
        let old := (← inferType update.originalView.get!).getAppArgs
        let after := update.after.get!
        let some written := (← after.fvarId!.getDecl).value? | throwError "stored content is not shared"
        unless written.isAppOfArity ``JArray.withElem 4 do throwError "stored content is not one element write"
        let w := written.getAppArgs
        let stepLength ← mkAppM ``Sem.Tv.withElem_length #[w[1]!,w[2]!,w[3]!]
        let stepLength := mkExpectedPropHint stepLength (← mkEq
          (← mkAppM ``List.length #[← mkAppM ``Subtype.val #[after]])
          (← mkAppM ``List.length #[← mkAppM ``Subtype.val #[old[9]!]]))
        scalarWriteContinuation next c state update stepLength k
    | ``Sem.Ir.Stmt.checkNonnull | ``Sem.Ir.Stmt.checkIndex | ``Sem.Ir.Stmt.checkNewsize
        | ``Sem.Ir.Stmt.checkDivisor =>
      let (goal,c) ← if stmt.isAppOf ``Sem.Ir.Stmt.checkNonnull then
          decodeNarrowedCheck goal c state a[0]! model else pure (goal,c)
      goal.withContext do
        let (goal,model) ← checkOperand goal c.facts model
        let model ← ReferenceEval.modelHead model
        unless model.isAppOfArity ``Bind.bind 6 do throwError "expected the model's checked bind"
        let ma := model.getAppArgs
        let op := ma[4]!
        let (op,checked,change) ← if stmt.isAppOf ``Sem.Ir.Stmt.checkNonnull then do
          let p ← reduce a[0]!
          unless p.isAppOfArity ``Sem.Ir.Place.local 1 do throwError "nonnull check base is not a local"
          let (v,hv) ← expression c state (mkApp (mkConst ``Sem.Ir.Expr.load) p)
          let (raw,he) ← ReferenceEval.rawReference (evalFacts c) v
          let hv ← mkEqTrans hv (← mkAppM ``congrArg #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],he])
          unless op.isAppOfArity ``Java.checkNonnull 2 do throwError "model is not a nonnull check"
          let same ← nonnullModelEq c.facts v raw he op.appArg!
          pure (op,← mkAppM ``Sem.Tv.WithCalls.nonnull_model_eq
            #[c.doc,c.calls,c.method,state,p.appArg!,raw.appArg!,op.appArg!,hv,same],none)
        else if stmt.isAppOf ``Sem.Ir.Stmt.checkIndex then do
          let (view,array) ← ReferenceEval.arrayAt c.doc state a[0]! c.locals (evalFacts c)
          let t := (← inferType view).getAppArgs
          let (i,hi) ← expression c state a[1]!
          let i ← reduce i
          unless i.isAppOfArity ``Sem.Val.int 1 do throwError "array index is not an int"
          let exactOp ← mkAppM ``Java.checkIndex #[← mkAppM ``Option.some #[t[9]!],i.appArg!]
          -- An earlier model handle of this array checks its length through
          -- the stores' length chain; its index is the evaluated one. The two
          -- contents are compared without unfolding their writes.
          let change ← indexChange c view op exactOp i
          let proof ← mkAppM ``Sem.Tv.WithCalls.index_abs_eq
            #[c.doc,c.calls,c.method,state,a[0]!,a[1]!,t[6]!,t[7]!,t[8]!,t[9]!,i.appArg!,array,hi,
              ← mkAppM ``Sem.Tv.ArrayFacts.pairwise #[view]]
          pure (exactOp,proof,change)
        else if stmt.isAppOf ``Sem.Ir.Stmt.checkDivisor then do
          let (d,hd) ← expression c state a[0]!
          let d ← reduce d
          let lemma ← if d.isAppOfArity ``Sem.Val.int 1 then pure ``Sem.Tv.WithCalls.divisor_int_eq
            else if d.isAppOfArity ``Sem.Val.long 1 then pure ``Sem.Tv.WithCalls.divisor_long_eq
            else throwError "divisor is not an int or a long"
          let exactOp ← mkAppM ``Java.checkDivisor #[d.appArg!]
          unless ← isDefEq op exactOp do throwError "model checks a different divisor"
          pure (exactOp,← mkAppM lemma #[c.doc,c.calls,c.method,state,a[0]!,d.appArg!,hd],none)
        else do
          let (n,hn) ← expression c state a[0]!
          let n ← reduce n
          unless n.isAppOfArity ``Sem.Val.int 1 do throwError "array size is not an int"
          let exactOp ← mkAppM ``Java.checkNewsize #[n.appArg!]
          unless ← isDefEq op exactOp do throwError "model checks a different array size"
          pure (exactOp,← mkAppM ``Sem.Tv.WithCalls.newsize_eq
            #[c.doc,c.calls,c.method,state,a[0]!,n.appArg!,hn],none)
        let (goal,ma) ← match change with
          | none => pure (goal,ma)
          | some equality => do
            let next := mkAppN model.getAppFn (ma.set! 4 op)
            let context ← withLocalDeclD `checkOp (← inferType ma[4]!) fun x =>
              mkLambdaFVars #[x] (mkAppN model.getAppFn (ma.set! 4 x))
            pure (← changeModel goal model next (← mkCongrArg context equality),next.getAppArgs)
        if let some known := c.facts.equations[key op]? then
          let value ← reduce (← inferType known).getAppArgs[2]!
          if value.isAppOfArity ``JResult.ok 2 then
            let next ← refine goal (← app c "check_known"
              (args c state ++ #[stmt,op,kontExpr k,ma[5]!,c.rel,checked,known]))
            return ← continuation next c state (mkConst ``Sem.Compl.normal)
              (mkApp ma[5]! (mkConst ``Unit.unit)).headBeta k
        let run ← mkAppM ``Sem.Tv.WithCalls.runStmt #[c.doc,c.calls,c.method,state,stmt]
        let fn := mkAppN (mkConst (if c.backward then ``Sem.Tv.Reference.checked_backward
            else ``Sem.Tv.Reference.checked_forward))
          #[c.output,c.result,run,state,op,kontExpr k,ma[5]!,c.rel,checked]
        let next ← refine goal fn
        let (id,next) ← next.intro `tv_checked
        next.withContext do
          -- A check that fails at this point ends the path: its success is impossible.
          -- An index check is decided at its contents' length anchor, which has
          -- the same length: the stores' contents are never evaluated here.
          let decided ← if op.isAppOfArity ``Java.checkIndex 3 then do
              let handle ← whnfR op.getAppArgs[1]!
              if handle.isAppOfArity ``Option.some 2 then do
                let (anchor,_) ← ReferenceEval.lengthAnchor (evalFacts c) handle.appArg!
                pure (mkAppN op.getAppFn (op.getAppArgs.set! 1 (← mkAppM ``Option.some #[anchor])))
              else pure op
            else pure op
          let throws ← if decided == op then pure true else pure (← checkThrows decided).isSome
          let fails? ← if throws then checkThrows op else pure none
          if let some fails := fails? then
            let impossible ← mkEqTrans (← mkEqSymm fails) (mkFVar id)
            let (hid,next) ← next.note `tv_impossible impossible
            let branches ← next.cases hid
            unless branches.isEmpty do throwError "a failing check remained reachable"
            return
          -- Index the check by the evaluator's operand, which later nodes build,
          -- and by the model's spelling of the same operation.
          let (next,c) ← afterChecked next c state stmt op ma[4]! (mkFVar id)
          continuation next c state (mkConst ``Sem.Compl.normal)
            (mkApp ma[5]! (mkConst ``Unit.unit)).headBeta k
    | ``Sem.Ir.Stmt.ret =>
      let ret ← reduce a[0]!
      if ret.isAppOf ``Option.none then
        let next ← refine goal (← app c "return_void" (args c state ++ #[kontExpr k,model,c.rel]))
        continuation next c state (← mkAppM ``Sem.Compl.ret #[← mkAppOptM ``Option.none #[some (mkConst ``Sem.Val)]]) model k
      else
        unless ret.isAppOfArity ``Option.some 2 do throwError "invalid return expression"
        let (v,hv) ← expression c state ret.appArg!
        let next ← refine goal (← app c "return"
          (args c state ++ #[ret.appArg!,v,kontExpr k,model,c.rel,hv]))
        continuation next c state (← mkAppM ``Sem.Compl.ret #[← mkAppM ``Option.some #[v]]) model k
    | ``Sem.Ir.Stmt.ite =>
      let (b,hb) ← ReferenceEval.condition c.doc state a[0]! c.locals (evalFacts c)
      -- A model read bound before its branch (a length, an element, a field)
      -- is advanced by its own equation; the branches are not opened.
      let (goal,model) ← do
        let head ← ReferenceEval.modelHead model
        if head.isAppOfArity ``Bind.bind 6 then
          let (next,equality) ← ReferenceEval.modelEquation (evalFacts c) model
          if next == head then pure (goal,model) else
            let goal ← changeModel goal model next equality
            pushBind goal next (evalFacts c)
        else pure (goal,model)
      let guard ← ReferenceEval.modelHead model
      let aligned ← if guard.isAppOfArity ``ite 5 then
          nullConditionEq? c state a[0]! guard.getAppArgs[1]! b
        else pure none
      let (next,equality) ← if let some same := aligned then do
          let a := guard.getAppArgs
          let replace ← withLocalDeclD `nullTest (mkConst ``Bool) fun selected => do
            let condition ← mkEq selected (mkConst ``Bool.true)
            let decision ← synthInstance (← mkAppM ``Decidable #[condition])
            mkLambdaFVars #[selected] (mkAppN guard.getAppFn (a.set! 1 condition |>.set! 2 decision))
          let next := (mkApp replace b).headBeta
          pure (next,mkExpectedPropHint (← mkCongrArg replace (← mkEqSymm same)) (← mkEq model next))
        else ReferenceEval.nullBranch model
      let goal ← changeModel goal model next equality
      let model ← ReferenceEval.modelHead next
      unless model.isAppOfArity ``ite 5 do throwError "expected the model's branch at this if"
      let branches := model.getAppArgs
      let observed := b
      let observedEq := hb
      let (b,hb) ← alignNodeCondition c state a[0]! branches[1]! b hb
      let aligned ← mkAppM ``Option.some.inj #[← mkEqTrans (← mkEqSymm observedEq) hb]
      let fn ← app c "if"
        (args c state ++ #[a[0]!,a[1]!,a[2]!,b,kontExpr k,branches[3]!,branches[4]!,c.rel,hb])
      let type ← whnf (← inferType fn)
      let yes ← mkFreshExprMVar type.bindingDomain!
      let fn := mkApp fn yes
      let type ← whnf (← inferType fn)
      let no ← mkFreshExprMVar type.bindingDomain!
      assignChecked goal (mkApp fn no)
      let (yh,yg) ← yes.mvarId!.intro `branch
      if b.isConstOf ``Bool.false then
        let branches ← yg.cases yh
        unless branches.isEmpty do throwError "impossible null branch remained reachable"
      else
        let (c,impossible) ← yg.withContext do
          restrictNodeBranch c state a[0]! observed (← mkEqTrans aligned (mkFVar yh))
        if let some contradiction := impossible then
          yg.withContext do yg.assign (← mkFalseElim (← yg.getType) contradiction)
        else walk yg c state a[1]! branches[3]! k (path ++ "/then") 0
      let (nh,ng) ← no.mvarId!.intro `branch
      if b.isConstOf ``Bool.true then
        let branches ← ng.cases nh
        unless branches.isEmpty do throwError "impossible null branch remained reachable"
      else
        let (c,impossible) ← ng.withContext do
          restrictNodeBranch c state a[0]! observed (← mkEqTrans aligned (mkFVar nh))
        if let some contradiction := impossible then
          ng.withContext do ng.assign (← mkFalseElim (← ng.getType) contradiction)
        else walk ng c state a[2]! branches[4]! k (path ++ "/else") 0
    | ``Sem.Ir.Stmt.switch =>
      let (v,he) ← expression c state a[0]!
      let value ← reduce v
      unless value.isAppOfArity ``Sem.Val.int 1 do throwError "switch selector is not an int"
      let selector := value.appArg!
      let evaluated ← mkAppM ``Sem.evalE #[c.doc,state,a[0]!]
      let he := mkExpectedPropHint he (← mkEq evaluated (← mkAppM ``Option.some #[value]))
      let next ← refine goal (← app c "switch"
        (args c state ++ #[a[0]!,selector,a[1]!,a[2]!,kontExpr k,model,c.rel,he]))
      switchCases next c state selector a[1]! a[2]! model k path 0
    | ``Sem.Ir.Stmt.outlined =>
      let (outline,index) ← outlineOf c.method a[0]!
      let pred ← withLocalDeclD `outline (mkConst ``Sem.Ir.Outline) fun o => do
        mkLambdaFVars #[o] (← mkAppM ``BEq.beq #[← mkAppM ``Sem.Ir.Outline.id #[o],a[0]!])
      let selected ← mkAppM ``List.find? #[pred,← mkAppM ``Sem.Ir.Method.outlines #[c.method]]
      let found := mkExpectedPropHint (← ClassFacts.refl selected) (← mkEq selected (← mkAppM ``Option.some #[outline]))
      let next ← refine goal (← app c "outlined" (args c state ++ #[a[0]!,outline,kontExpr k,model,c.rel,found]))
      -- The model calls the outline's own function: its body is pushed
      -- into the bind that consumes its result.
      let (next,model) ← next.withContext do
        let head ← ReferenceEval.modelHead model
        unless head.isAppOfArity ``Bind.bind 6 do return (next,model)
        let b := head.getAppArgs
        let some unfolded ← unfoldDefinition? b[4]!.consumeMData | return (next,model)
        let opened := mkAppN head.getAppFn (b.set! 4 unfolded.headBeta)
        let next ← changeModel next model opened (mkExpectedPropHint (← ClassFacts.refl model) (← mkEq model opened))
        pushBind next opened (evalFacts c)
      next.withContext do
      walk next c state (← mkAppM ``Sem.Ir.Outline.body #[outline]) model k s!"/outlines/{index}/body" 0
    | ``Sem.Ir.Stmt.throw =>
      let (exn,hx) ← someEquation c.facts (← mkAppM ``Sem.exnOf #[c.doc,a[0]!])
      assignChecked goal (← app c "throw" (args c state ++ #[a[0]!,exn,kontExpr k,c.rel,hx]))
    | ``Sem.Ir.Stmt.block =>
      let expr ← mkAppM ``Sem.Tv.blockNext #[a[0]!,kontExpr k]
      let next ← refine goal (← app c "block" (args c state ++ #[a[0]!,a[1]!,kontExpr k,model,c.rel]))
      walk next c state a[1]! model (.block a[0]! k expr) (path ++ "/body") 0
    | ``Sem.Ir.Stmt.brk | ``Sem.Ir.Stmt.cont =>
      let isBreak := stmt.isAppOf ``Sem.Ir.Stmt.brk
      let next ← refine goal (← app c (if isBreak then "break" else "continue")
        (args c state ++ #[a[0]!,kontExpr k,model,c.rel]))
      continuation next c state (← mkAppM (if isBreak then ``Sem.Compl.brk else ``Sem.Compl.cont) #[a[0]!]) model k
    | ``Sem.Ir.Stmt.loop => repeatingLoop goal c state a[0]! a[1]! model k path
    | _ => throwError "node needs its relational heap boundary rule"
  /-- A switch's cases in order: each tests its keys against the model's
ordered test of the same keys; the default closes the chain. -/
  private partial def switchCases (goal : MVarId) (c : Context) (state selector cs default model : Expr)
      (k : Kont) (path : String) (index : Nat) : TacticM Unit := goal.withContext do
    let list ← reduce cs
    if list.isAppOf ``List.nil then
      let next ← refine goal (← app c "cases_nil" (args c state ++ #[selector,default,kontExpr k,model,c.rel]))
      return ← walk next c state default model k (path ++ "/default") 0
    unless list.isAppOfArity ``List.cons 3 do throwError "invalid switch cases"
    let pair ← reduce list.getAppArgs[1]!
    let keys := pair.getAppArgs[2]!
    let body := pair.getAppArgs[3]!
    let rest := list.getAppArgs[2]!
    let parse ← mkAppM ``Sem.Tv.caseKeys #[keys]
    let parsed ← reduce parse
    unless parsed.isAppOfArity ``Option.some 2 do throwError "invalid switch key"
    let ks := parsed.appArg!
    -- In a loop body the tests are under the loop continuation's bind.
    let (goal,model) ← pushBind goal model (evalFacts c)
    goal.withContext do
    let head ← ReferenceEval.modelHead model
    unless head.isAppOfArity ``ite 5 do throwError "model has no ordered switch test"
    let goal ← if head == model then pure goal else
      changeModel goal model head (mkExpectedPropHint (← ClassFacts.refl model) (← mkEq model head))
    let branches := head.getAppArgs
    let pred ← mkAppM ``Sem.Tv.keyTest #[selector,ks]
    unless ← isDefEq branches[1]! (← mkEq pred (mkConst ``Bool.true)) do throwError "model switch keys differ"
    let fn ← app c "cases" (args c state ++ #[selector,keys,body,rest,default,ks,kontExpr k,
      branches[3]!,branches[4]!,c.rel,← ClassFacts.refl parse])
    let type ← whnf (← inferType fn)
    let yes ← mkFreshExprMVar type.bindingDomain!
    let fn := mkApp fn yes
    let type ← whnf (← inferType fn)
    let no ← mkFreshExprMVar type.bindingDomain!
    assignChecked goal (mkApp fn no)
    let (_,yg) ← yes.mvarId!.intro `key
    walk yg c state body branches[3]! k s!"{path}/cases/{index}/body" 0
    let (_,ng) ← no.mvarId!.intro `key
    switchCases ng c state selector rest default branches[4]! k path (index+1)

  /-- The prover shared by relational calls and helper commands. -/
  partial def proveCallee (table : ReferenceScalarCall.MethodTable) : ReferenceCall.Prove :=
    fun goal doc id callee fn words selected cache => do
      if let some name := fn.getAppFn.constName? then
        if (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name).isSome then
          return ← recursiveCertificate goal doc id callee fn words selected cache table
      EntryGraph.buildSimulations goal doc id callee fn words selected
      let bodies ← getGoals
      for body in bodies do
        setGoals [body]
        body.withContext do
          let facts := { (← localFacts) with
            referenceCalls := cache
            scalarCalls := {methods := some table}}
          buildBody body facts
      setGoals []

  /-- The certificate of a method of a recursive model block. Backward, by
  the block's fixed-point induction at the entry's decoded fixed arguments: a
  member's motive is fixed when the walk first calls it. Forward, by the
  interpreter's method induction over the members reached, at approximants
  below the interpreter. Each step decodes its entry from explicit argument
  rows and walks the member's body once. -/
  private partial def recursiveCertificate (goal : MVarId) (doc id method fn words selected : Expr)
      (cache : ReferenceCall.Cache) (table : ReferenceScalarCall.MethodTable) : TacticM Unit := goal.withContext do
    let type := (← instantiateMVars (← goal.getType)).consumeMData
    unless type.isAppOfArity ``Sem.Tv.Reference.EntryHeapSimulations 7 do
      throwError "expected reference entry simulations"
    let writes := type.getAppArgs[5]!
    let fnConst := fn.getAppFn
    let some name := fnConst.constName? | throwError "recursive model is not a constant"
    let some info := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name |
      throwError "recursive model has no fixed-point metadata"
    let levels := fnConst.constLevels!
    let rootIndex ← PreparedComponent.memberIndex doc fnConst info
    let perms := info.fixedParamPerms.perms
    let layout ← PreparedComponentLayout.get doc fnConst info
    let fns := layout.model
    let modelCount := fun (f : Expr) => do pure (← PreparedComponent.modelParameterNames doc f).size
    -- Backward: the block's fixed-point induction, over arbitrary fixed
    -- arguments, in this context only (no entry's decoded facts).
    let members ← IO.mkRef ({} : PersistentHashMap Nat RecursionMember)
    let pending ← IO.mkRef (#[] : Array Nat)
    let rootMember : RecursionMember := {id,method,writes,words,selected}
    let backwardAll ← forallTelescope (← inferType (fns rootIndex)) fun xs _ => do
      let fixedBinders := perms[rootIndex]!.pickFixed xs
      let fixed := fixedBinders
      let types := layout.typeAt fixed
      let fixedAt := fun (j count : Nat) (i : Nat) =>
        ((perms[j]!.pickFixed (Array.range count)).idxOf? i).map (fixed[·]!)
      let obligations ← ContextualComponent.create doc layout fixed
      let lctx ← getLCtx
      let instances ← getLocalInstances
      let initMember : Nat → RecursionMember → MetaM Unit := fun j m => withLCtx lctx instances do
        if let some prior := ((← members.get).find? j) then
          unless ← isDefEq prior.method m.method do
            throwError "recursive model member denotes a different method"
          return
        let count ← modelCount (fns j)
        let motive ← withLocalDeclD `approx (types j) fun g => do
          let body ← memberEntry doc (fns j) m.toMemberEntry (fixedAt j count)
            (fun e models _ => do
              let margs ← modelArgs (fns j) models
              let rel ← memberRel doc (fns j) m.toMemberEntry e
              let sem ← mkAppM ``Sem.run #[doc,m.id,← mkAppM ``Sem.Entry.args #[e],
                ← mkAppM ``Sem.Entry.heap #[e],← mkAppM ``Sem.Entry.statics #[e]]
              mkAppM ``Sem.Tv.Reference.Simulates
                #[mkConst ``Sem.Tv.Direction.backward,rel,sem,mkAppN g (perms[j]!.pickVarying margs)])
            (fun _ _ k => k #[])
          mkLambdaFVars #[g] body
        obligations.assignMotive j motive
        members.modify (·.insert j m)
        pending.modify (·.push j)
      initMember rootIndex rootMember
      let joins ← IO.mkRef ({} : PersistentHashMap Nat RecursionJoin)
      -- Each reached member's step, from an arbitrary entry of that member.
      let mut cursor := 0
      while cursor < (← pending.get).size do
        let j := (← pending.get)[cursor]!
        cursor := cursor + 1
        let step ← obligations.step j
        let some member := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) info.declNames[j]! |
          throwError "missing recursive member metadata"
        let used ← PreparedComponent.usedMembers doc (fns j) member
        let usedCount := used.size
        let (approxIds,step) ← step.mvarId!.introNP usedCount
        let (ihIds,step) ← step.introNP usedCount
        let mut approxs : PersistentHashMap Nat Expr := {}
        let mut ihs := approxs
        for pos in [:used.size] do
          let k := used[pos]!
          approxs := approxs.insert k (mkFVar approxIds[pos]!)
          ihs := ihs.insert k (mkFVar ihIds[pos]!)
        -- A join helper resumes the walk at its point.
        if let some point := ((← joins.get).find? j) then
          point.resume step approxs ihs
          continue
        let some m := ((← members.get).find? j) | throwError "missing recursive member"
        let frame : Recursion := {
          forward := false,names := info.declNames,indices := layout.indices,levels,hypotheses := ihs,approxs,fixed,perms,reach := initMember
          base := some lctx,obligations := some obligations,types,joins := some joins,pending := some pending}
        let count ← modelCount (fns j)
        recursionStep step doc (fns j) m (fixedAt j count) frame .run cache table
      let proof ← instantiateMVars (← if ← PreparedFixedPoint.isPrepared doc fnConst then
          obligations.assemblePacked rootIndex
        else do
          let principle ← realizeGlobalConstNoOverloadCore (name ++ `fixpoint_induct)
          obligations.assemble (mkConst principle levels))
      if proof.hasExprMVar then throwError "unfinished recursive method induction"
      mkLambdaFVars fixedBinders proof
    -- Forward: the interpreter's method induction over the reached methods
    -- (a join helper is unfolded where the walk meets it).
    let reached ← members.get
    let order := (← pending.get).filter fun j => (reached.find? j).isSome
    let (motive,tree,adm) ← withLocalDeclD `calls (mkConst ``Sem.Tv.WithCalls.Calls) fun calls => do
      let points ← order.mapM fun j => do
        let some m := (reached.find? j) | throwError "missing recursive member"
        let id ← reduce m.id
        if let some fact ← PreparedForward.find? .reference doc id (fns j) then
          return (mkApp fact.motive calls, some fact.admissible)
        return (← forwardTarget doc (fns j) m.toMemberEntry calls, none)
      let tree ← ProofConjunction.build (points.map Prod.fst)
      let adm ← tree.admissible calls (fun i => (points[i]!).2)
      pure (← mkLambdaFVars #[calls] tree.type,tree,adm)
    let partialInduct ← mkAppM ``Sem.Tv.Reference.method_induct_below #[doc,motive,adm]
    let stepType := (← whnf (← inferType partialInduct)).bindingDomain!
    let step ← mkFreshExprMVar stepType
    let (stepIds,stepGoal) ← step.mvarId!.introN 3 [`calls,`tv_below,`tv_method_ih]
    stepGoal.withContext do
      let calls := mkFVar stepIds[0]!
      let below := mkFVar stepIds[1]!
      let ihType := (← instantiateMVars (mkApp motive calls)).headBeta
      let ih := mkExpectedPropHint (mkFVar stepIds[2]!) ihType
      let target := (← instantiateMVars (← stepGoal.getType)).headBeta
      let goal ← stepGoal.replaceTargetDefEq target
      let parts := tree.projections ih
      let mut hypotheses : PersistentHashMap Nat Expr := {}
      for k in [:order.size] do hypotheses := hypotheses.insert order[k]! parts[k]!
      let frame : Recursion := {forward := true,names := info.declNames,indices := layout.indices,levels,hypotheses,below := some below}
      let goals ← tree.split goal
      for k in [:order.size] do
        let j := order[k]!
        let some m := (reached.find? j) | throwError "missing recursive member"
        recursionStep goals[k]! doc (fns j) m (fun _ => none) frame
          (.method calls (mkConst ``Unit.unit) (mkConst ``Unit.unit)) cache table
    let forwardAll ← instantiateMVars (mkApp partialInduct step)
    if forwardAll.hasExprMVar then throwError "unfinished recursive method induction"
    -- The entry: both certificates at its decoded arguments.
    let (ids,body) ← goal.introN 6 [`tv_entry,`tv_assumes,`tv_constructor,`tv_heap_typed,`tv_result,`tv_application]
    setGoals [body]
    let (e,ha,hc,ht,result) := (mkFVar ids[0]!,mkFVar ids[1]!,mkFVar ids[2]!,mkFVar ids[3]!,mkFVar ids[4]!)
    let (rows,length,hmodel) ← body.withContext do
      let hApply ← EntryGraph.selectedApplication doc id method fn e result selected (mkFVar ids[5]!)
      EntryGraph.decodeApplication doc method e fn hApply
    let main ← getMainGoal
    main.withContext do
    let models ← modelArgs fn (rows.map (·.model))
    let fixed := perms[rootIndex]!.pickFixed models
    let rootFixed := fun (i : Nat) => (perms[rootIndex]!.pickFixed (Array.range models.size)).contains i
    let mut backwardArgs := #[e,ha,hc,ht]
    for i in [:rows.size] do
      let r := rows[i]!
      backwardArgs := backwardArgs ++ #[r.value] ++ (if rootFixed i then #[] else #[r.model]) ++
        #[r.atEntry,r.accepted,r.row]
    let backwardRaw := mkAppN (mkAppN backwardAll fixed) (backwardArgs.push length)
    let backward ← do
      let raw ← inferType backwardRaw
      let leaf := raw.getAppArgs[5]!
      let hm := mkExpectedPropHint hmodel (← mkEq leaf result)
      mkAppM ``Sem.Tv.Reference.simulates_model_eq #[mkConst ``Sem.Tv.Direction.backward,raw.getAppArgs[3]!,
        raw.getAppArgs[4]!,leaf,result,backwardRaw,hm]
    let forward ← do
      let full := mkExpectedPropHint forwardAll
        (← instantiateMVars (mkApp motive (← mkAppM ``Sem.runMethod #[doc]))).headBeta
      let rootCert ← tree.project full 0
      let (locals,binding,hargs) ← EntryGraph.bindRows doc id method e rows length
      let hb ← mkAppM ``Sem.Tv.Reference.bindParams_args
        #[doc,e,← mkAppM ``Sem.Ir.Method.params #[method],(← inferType hargs).getAppArgs[2]!,locals,hargs,binding]
      let mut forwardArgs := #[e,ha,hc,ht]
      for r in rows do forwardArgs := forwardArgs ++ #[r.value,r.model,r.atEntry,r.accepted,r.row]
      let applied := mkAppN rootCert (forwardArgs ++ #[length,locals,hb])
      let appliedType ← instantiateMVars (← inferType applied)
      let leaf := appliedType.getAppArgs[5]!
      let rel := appliedType.getAppArgs[3]!.getAppArgs
      let hm := mkExpectedPropHint hmodel (← mkEq leaf result)
      mkAppOptM ``Sem.Tv.Reference.forward_of_bound
        #[some rel[0]!,some rel[1]!,some doc,some id,some method,some writes,some e,some locals,some leaf,some result,
          some selected,some hb,some hm,some applied]
    main.assign (← mkAppM ``And.intro #[forward,backward])
    setGoals []

  /-- One induction step of a recursive block's member: introduce its entry
  and argument rows, prepare the entry, expose the model's body and walk it. -/
  private partial def recursionStep (step : MVarId) (doc fn : Expr) (m : RecursionMember)
      (fixedAt : Nat → Option Expr) (frame : Recursion) (sem : EntryGraph.EntrySem)
      (cache : ReferenceCall.Cache) (table : ReferenceScalarCall.MethodTable) : TacticM Unit := step.withContext do
    let target := (← instantiateMVars (← step.getType)).headBeta
    let step ← step.replaceTargetDefEq target
    let count := (← parameterTypes (← inferType fn)).size
    let modelBinders := (Array.range count).filter fun i => (fixedAt i).isNone
    let forward := frame.forward
    let binderCount := 4 + 4*count + modelBinders.size + 1 + (if forward then 2 else 0)
    let (xs,step) ← step.introNP binderCount
    step.withContext do
      let xs := xs.map mkFVar
      let (e,ha,hc,ht) := (xs[0]!,xs[1]!,xs[2]!,xs[3]!)
      let mut rows := #[]
      let mut pos := 4
      for i in [:count] do
        let value := xs[pos]!
        pos := pos + 1
        let model ← match fixedAt i with
          | some t => pure t
          | none => do pos := pos + 1; pure xs[pos-1]!
        let row : EntryGraph.RowArgument := {value,model,atEntry := xs[pos]!,accepted := xs[pos+1]!,row := xs[pos+2]!}
        rows := rows.push row
        pos := pos + 3
      let length := xs[pos]!
      let sem := if forward then
          match sem with
          | .method calls _ _ => EntryGraph.EntrySem.method calls xs[pos+1]! xs[pos+2]!
          | other => other
        else sem
      let goalType ← step.getType
      let args := goalType.getAppArgs
      let model := args[5]!.headBeta
      let run := args[4]!
      -- The closed target can use another spelling of the writer's record.
      -- Use the checked member's expression for the entry walk's rewrite.
      let run := if forward && run.isAppOfArity ``Sem.Tv.WithCalls.method 4 then
        mkAppN run.getAppFn (run.getAppArgs.set! 3 m.method) else run
      let step ← step.replaceTargetDefEq (mkAppN goalType.getAppFn ((args.set! 4 run).set! 5 model))
      -- The member's lookup, in this step's own context.
      let lookup ← mkAppM ``Sem.findMethod #[doc,m.id]
      let lookupProof := mkExpectedPropHint (← MethodLookup.proof doc m.id)
        (← mkEq lookup (← mkAppM ``Option.some #[← mkAppM ``Sem.Ir.MethodRecord.lifted #[m.method]]))
      EntryGraph.buildFromRows step doc m.id m.method model m.words lookupProof e ha hc ht rows length sem
      let walkGoal ← getMainGoal
      walkGoal.withContext do
        -- Forward, the member's model is its unfolding equation's body.
        let walkGoal ← if forward then do
            let goalType ← walkGoal.getType
            let model := goalType.getAppArgs[5]!
            let eq ← PreparedFixedPoint.unfold doc model.getAppFn model.getAppArgs
            changeModel walkGoal model (← inferType eq).getAppArgs[2]! eq
          else pure walkGoal
        walkGoal.withContext do
          -- Backward, the step's entry: every binding after the induction's
          -- own, but the approximants and their hypotheses.
          let frame ← if forward then pure frame else do
            let some base := frame.base | pure frame
            let excluded := frame.approxs.toArray.map (·.2) ++ frame.hypotheses.toArray.map (·.2)
            let mut entryPrefix := #[]
            for decl in ← getLCtx do
              if decl.isImplementationDetail || base.contains decl.fvarId then continue
              if excluded.any (·.consumeMData == mkFVar decl.fvarId) then continue
              entryPrefix := entryPrefix.push (mkFVar decl.fvarId)
            pure {frame with entryPrefix,walkBase := some (← getLCtx)}
          let facts := {(← localFacts) with
            referenceCalls := cache
            scalarCalls := {methods := some table}
            recursion := some frame}
          buildBody walkGoal facts
/-- Build a relational body certificate at an already established entry
point. This is the node component of the generated method/loop certificates;
it does not establish entry forests or assume any method simulation. -/
partial def buildBody (goal : MVarId) (facts : Facts) (path : String := "/body") : TacticM Unit := goal.withContext do
  let type := (← instantiateMVars (← goal.getType)).consumeMData
  unless type.isAppOfArity ``Sem.Tv.Reference.Simulates 6 do throwError "expected a relational simulation"
  let a := type.getAppArgs
  let d ← reduce a[2]!
  unless d.isConstOf ``Sem.Tv.Direction.forward || d.isConstOf ``Sem.Tv.Direction.backward do
    throwError "expected a fixed simulation direction"
  let sem := a[4]!
  unless sem.isAppOfArity ``Sem.Tv.WithCalls.exec 7 do throwError "expected a relational body execution"
  let s := sem.getAppArgs
  let (goal,views) ← if let some typed := facts.heapTyped then
      ReferenceFields.build goal s[1]! typed {objects := facts.objects,fields := facts.fields}
    else pure (goal,({objects := facts.objects,fields := facts.fields} : ReferenceFields.Views))
  goal.withContext do
    let mut origins := facts.resultOrigins
    let mut facts := facts
    if let some typed := facts.heapTyped then
      let heap := (← inferType typed).getAppArgs[1]!
      for (_,row) in facts.equations.toArray do
        let equation := (← inferType row).getAppArgs
        unless equation[1]!.isAppOfArity ``Sem.abstract 7 do continue
        if let some immutable ← ImmutableGraph.ofRow? s[1]! heap typed row then
          let raw := (← inferType immutable).getAppArgs[2]!
          facts := {facts with immutableRows := facts.immutableRows.insert (key (← reduce raw)) immutable}

    if let some forest := facts.entryForest then
      let f := (← inferType forest).getAppArgs
      if ← isDefEq f[4]! (← mkAppM ``Sem.Entry.heap #[f[2]!]) then
        for (raw,member) in facts.entryMembers.toArray do
          let value ← reduce raw
          unless value.isAppOf ``Sem.Val.int || value.isAppOf ``Sem.Val.long ||
              value.isAppOf ``Sem.Val.byte || value.isAppOf ``Sem.Val.short ||
              value.isAppOf ``Sem.Val.char || value.isAppOf ``Sem.Val.bool do
            let proof ← mkAppM ``Sem.Tv.readSafe_argument #[s[1]!,f[1]!,f[2]!,raw,member]
            facts ← insertReadSafe facts proof
    if let (some ctorEntry,some forest,some args) := (facts.ctorEntry,facts.entryForest,facts.entryArgs) then
      let f := (← inferType forest).getAppArgs
      let ctor ← mkAppM ``Sem.isCtor #[s[3]!]
      if (← reduce ctor).isConstOf ``Bool.true &&
          (← isDefEq f[4]! (← mkAppM ``Sem.Entry.heap #[f[2]!])) then
        let original := (← inferType args).getAppArgs[2]!
        let selected ← mkAppM ``getElem? #[original,mkNatLit 0]
        let value ← reduce selected
        unless value.isAppOfArity ``Option.some 2 do throwError "constructor entry has no receiver"
        let raw := value.appArg!
        let hm ← match facts.methodSelected with
          | some proof => pure proof
          | none => do
            let id ← reduce (← mkAppM ``Sem.Ir.Method.id #[s[3]!])
            let lookup ← ReferenceCall.selection s[1]! id s[3]! facts.referenceCalls.memo
            mkAppM ``Sem.Tv.method_of_findMethod #[lookup]
        let arg ← mkAppM ``Sem.Tv.entry_argument_at #[f[2]!,original,mkNatLit 0,raw,args,← ClassFacts.refl selected]
        let origin ← mkAppM ``Sem.Tv.resultOrigin_ctor
          #[s[1]!,s[3]!,f[2]!,raw,hm,← ClassFacts.refl ctor,ctorEntry,arg]
        origins := origins.insert (key (← reduce raw)) origin
    facts := {facts with
      objects := views.objects
      fields := views.fields
      fixedViewSeeds := facts.arrays.toArray.map Prod.fst ++ views.objects.toArray.map Prod.fst ++
        facts.entryMembers.toArray.map Prod.fst ++ facts.statics.views.toArray.map Prod.fst
      viewSeeds := facts.arrays.toArray.map Prod.fst ++ views.objects.toArray.map Prod.fst
      rootOccurrences := ← ReferenceFrame.occurrences facts.entryForest
      rootPaths := ← ReferenceOrigin.fields (← ReferenceOrigin.initial facts.entryForest) views.objects views.fields
      heapChanged := ← if let some forest := facts.entryForest then do
          let f := (← inferType forest).getAppArgs
          let original ← mkAppM ``Sem.Entry.heap #[f[2]!]
          pure (!(← isDefEq f[4]! original))
        else pure false
      entryArrays := facts.arrays
      entryRows := facts.rows
      entryEquations := facts.equations
      resultOrigins := origins
      entryObjects := views.objects
      entryFields := views.fields}
    let c : Context := {
      doc := s[1]!
      calls := s[2]!
      method := s[3]!
      rel := a[3]!
      backward := d.isConstOf ``Sem.Tv.Direction.backward
      facts := facts
      output := s[0]!
      result := a[1]!
      locals := ← ReferenceEval.locals s[1]! s[4]!}
    let initialFacts := {c.facts with fixedViewSeeds := c.facts.fixedViewSeeds ++
      (c.locals.map (·.bindings.map Prod.snd)).getD #[]}
    let c := {c with facts := ← currentInventory initialFacts c.locals}
    let c := {c with entry := some (c.facts,c.locals)}
    walk goal c s[4]! s[5]! a[5]! (.terminal s[6]!) path 0
end

elab "achates_tv_reference_callee" : tactic => withoutRecover <| Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let type := (← goal.getType).consumeMData
    unless type.isAppOfArity ``Sem.Tv.Reference.EntrySimulations 7 ||
        type.isAppOfArity ``Sem.Tv.Reference.EntryHeapSimulations 7 do
      throwError "expected universal reference entry simulations"
    let a := type.getAppArgs
    let selected ← MethodLookup.value a[2]! a[3]!
    unless selected.isAppOfArity ``Option.some 2 do throwError "callee method not found"
    let record ← reduce selected.appArg!
    unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "callee method refused"
    EntryGraph.buildSimulations goal a[2]! a[3]! record.appArg! a[4]! a[6]! (← MethodLookup.proof a[2]! a[3]!)
    let bodies ← getGoals
    for body in bodies do
      setGoals [body]
      body.withContext do buildBody body (← localFacts)
    replaceMainGoal []

/-- Check one ordinary body direction. The backward command publishes the
original paired interface using the already checked forward certificate. -/
elab "achates_tv_reference_direction " doc:term:max id:str model:term:max dir:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let model ← Elab.Term.elabTerm model none
    let dir ← Elab.Term.elabTermEnsuringType dir (mkConst ``Sem.Tv.Direction)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let model ← instantiateMVars model
    let dir := (← instantiateMVars dir).consumeMData
    let some name := model.getAppFn.constName? | throwError "tv.reference.direction.model"
    if (Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name).isSome then return
    let forward := mkConst ``Sem.Tv.Direction.forward
    let backward := mkConst ``Sem.Tv.Direction.backward
    unless dir == forward || dir == backward do throwError "tv.reference.direction"
    let idText := id.getString
    let id := mkStrLit idText
    let method ← Walk.preparedCallee doc idText
    unless ← ReferenceCall.needsHeap doc method do return
    let row ← PreparedMetadata.get doc idText
    let lookup ← MethodLookup.proof doc id
    let args := #[doc, id, model, row.writes, row.words]
    let type ← mkAppM ``Sem.Tv.Reference.EntryHeapSimulation (#[dir] ++ args)
    let goal ← mkFreshExprMVar type
    discard <| Tactic.run goal.mvarId! <| withoutRecover do
      let proof ← ReferenceCall.certificate type do
        EntryGraph.buildSimulations goal.mvarId! doc id method model row.words lookup true
        let bodies ← getGoals
        let memo ← IO.mkRef {}
        for body in bodies do
          setGoals [body]
          body.withContext do
            let facts ← localFacts
            buildBody body {facts with referenceCalls := {facts.referenceCalls with memo := some memo}}
        let proof ← instantiateMVars goal
        if proof.hasFVar || proof.hasMVar || proof.hasLooseBVars then
          throwError "tv.reference.direction.open"
        return proof
      unless ← goal.mvarId!.isAssigned do goal.mvarId!.assign proof
      setGoals []
      if dir == backward then
        let forwardType ← mkAppM ``Sem.Tv.Reference.EntryHeapSimulation (#[forward] ++ args)
        let forwardProof ← ReferenceCall.certificate forwardType (throwError "tv.reference.forward.unprepared")
        let pairType ← mkAppM ``Sem.Tv.Reference.EntryHeapSimulations args
        discard <| ReferenceCall.certificate pairType
          (mkAppM ``Sem.Tv.Reference.entryHeapSimulations_of_directions (args ++ #[forwardProof, proof]))

/-- The same strong pair that callers require, proved by the ordinary walks. -/
def heapSimulations (goal : MVarId) (doc id method fn writes words selected : Expr) : TacticM Unit := do
  let type ← mkAppM ``Sem.Tv.Reference.EntryHeapSimulations #[doc,id,fn,writes,words]
  let saved ← getGoals
  let proof ← try
      ReferenceCall.certificate type do
        let proof ← mkFreshExprMVar type
        EntryGraph.buildSimulations proof.mvarId! doc id method fn words selected
        let bodies ← getGoals
        let memo ← IO.mkRef {}
        for body in bodies do
          setGoals [body]
          body.withContext do
            let facts ← localFacts
            buildBody body {facts with referenceCalls := {facts.referenceCalls with memo := some memo}}
        unless ← proof.mvarId!.isAssigned do throwError "universal heap simulations did not close"
        instantiateMVars proof
    finally setGoals saved
  goal.assign (← mkAppM ``Sem.Tv.Reference.entrySimulations_of_heap #[doc,id,fn,writes,words,proof])
  setGoals []

/-- The public simulations of a method of a recursive model block, from its
strong certificate. -/
def recursiveSimulations (goal : MVarId) (doc id method fn writes words selected : Expr) : TacticM Unit := do
  let type ← mkAppM ``Sem.Tv.Reference.EntryHeapSimulations #[doc,id,fn,writes,words]
  let certificate ← mkFreshExprMVar type
  let table ← ReferenceScalarCall.methodTable doc
  let memo ← IO.mkRef {}
  recursiveCertificate certificate.mvarId! doc id method fn words selected {memo := some memo} table
  goal.assign (← mkAppM ``Sem.Tv.Reference.entrySimulations_of_heap
    #[doc,id,fn,writes,words,← instantiateMVars certificate])

elab "achates_tv_reference_body" : tactic => withoutRecover <| Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let facts ← localFacts
    buildBody goal facts
    replaceMainGoal []

elab "achates_tv_call_input" : tactic => withoutRecover <| Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let type := (← goal.getType).consumeMData
    unless type.isAppOfArity ``Sem.Tv.CallInputValid 9 do throwError "expected CallInputValid"
    let a := type.getAppArgs
    let facts ← localFacts
    let some forest := facts.entryForest | throwError "call input needs the caller's heap forest"
    let roots ← ReferenceFrame.occurrences (some forest)
    let reads ← ReferenceCallInput.prepareReads a[2]! (← mkAppM ``Sem.Ir.Method.id #[a[4]!])
      (← inferType forest).getAppArgs[1]!
    let id ← reduce (← mkAppM ``Sem.Ir.Method.id #[a[4]!])
    let selected ← mkAppM ``Sem.Tv.method_of_findMethod #[← ReferenceCall.selection a[2]! id a[4]!]
    let views ← boundaryViews facts
    let input ← ReferenceCallInput.build a[2]! a[3]! a[4]! a[5]! a[6]! a[7]!
      views
      forest roots reads selected
    let mut paths ← ReferenceOrigin.fields (← ReferenceOrigin.initial (some forest)) facts.objects facts.fields
    for (_,path) in facts.rootPaths.toArray do paths ← ReferenceOrigin.insert paths path
    let assumes ← ReferenceCallInput.assumptions a[2]! a[4]! a[8]! input forest roots views paths facts.heapTyped
      (← ValueGraph.layout? a[2]!)
    let proof ← mkAppM ``And.intro
      #[input.bound,← mkAppM ``And.intro #[input.ctor,← mkAppM ``And.intro #[assumes,input.applied]]]
    let expected ← reduce type
    let proof ← mkAppOptM ``Exists.intro #[some (mkConst ``Sem.St),some expected.getAppArgs[1]!,some input.entry,some proof]
    unless ← isDefEq (← inferType proof) type do throwError "call input certificate has a different boundary"
    goal.assign proof
    replaceMainGoal []

end AchatesProof.Tv.ReferenceWalk
