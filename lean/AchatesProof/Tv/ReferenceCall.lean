import AchatesProof.Tv.EntryGraph
import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.ReadsNil
import AchatesProof.Tv.ReferenceScalarCall
import AchatesProof.Tv.ReferenceCallInput
import AchatesProof.Tv.AccessGraph
import AchatesProof.Tv.CallHeap
import AchatesProof.Tv.StaticContext
import AchatesProof.Tv.PreparedMetadata
import AchatesProof.Tv.PreparedRoutes

/-! Reference callees have universal directional certificates, independent of
the caller's remaining computation. Manifest metadata and method selections
are indexed once; the actual call still proves its narrowed input, words,
constructor entry and model application. -/
namespace AchatesProof.Tv.ReferenceCall
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private structure Certificates where
  proofs : Std.HashMap Expr Expr := {}
  recent : List Expr := []
  count : Nat := 0
  deriving Inhabited

private def Certificates.insert (cache : Certificates) (type proof : Expr) : Certificates :=
  if cache.proofs.contains type then cache else
    {proofs := cache.proofs.insert type proof,recent := type :: cache.recent,count := cache.count + 1}

/-- The complete closed certificate type includes the document, method,
model function, writes and words. Replay only newly proved entries, after
Lean checks their declaration branch; no caller state or continuation enters
this cache. The imported environment starts with an empty cache. -/
private initialize certificateCache : EnvExtension Certificates ←
  registerEnvExtension (pure {}) (asyncMode := .sync)
    (replay? := some fun oldState newState _ cache =>
      (newState.recent.take (newState.count - oldState.count)).foldl
        (fun cache type => cache.insert type newState.proofs[type]!) cache)

def certificate (type : Expr) (build : TacticM Expr) : TacticM Expr := do
  let type ← instantiateMVars type
  let closed := !type.hasFVar && !type.hasMVar && !type.hasLooseBVars
  if closed then
    if let some proof := (certificateCache.getState (← getEnv)).proofs[type]? then
      return proof
  let proof ← instantiateMVars (← build)
  let proof ← if closed then DocumentFacts.proof proof else pure proof
  unless ← isDefEq (← inferType proof) type do throwError "universal certificate has a different type"
  if closed && !proof.hasFVar && !proof.hasMVar && !proof.hasLooseBVars then
    modifyEnv fun env => certificateCache.modifyState env (·.insert type proof)
  return proof

abbrev Metadata := PreparedMetadata.Metadata

structure Cache where
  entries : Option (Std.HashMap String Metadata) := none
  referenceMethods : Std.HashMap String Bool := {}
  bodies : Std.HashMap (String × Expr) Expr := {}
  frames : Std.HashMap String Expr := {}
  selections : Std.HashMap String Expr := {}
  reads : Std.HashMap (String × Expr) Expr := {}
  layout : Option Expr := none
  active : Std.HashSet String := {}
  /-- Closed certificates shared by both directions of one theorem and by
  nested callers: callee simulations, frames and read-slot subsets. -/
  memo : Option (IO.Ref (Std.HashMap (String × String × String) Expr)) := none

private initialize entryTables : EnvExtension (ClosedMetadata.Cache (Std.HashMap String Metadata)) ←
  ClosedMetadata.register (Std.HashMap String Metadata)

/-- Read the generated tables with one parser. Both are untrusted data: the
signature check and the two independent walks verify each selected row.
Helpers supply call proof data only; they have no public entry or theorem. -/
private def entries (doc : Expr) : MetaM (Std.HashMap String Metadata) := do
  let some name := doc.getAppFn.constName? | throwError "reference callee needs its entries table"
  let docNamespace := name.getPrefix
  -- Helpers are an optional declaration outside Ir.doc. Its later presence
  -- must not reuse a parse made before it existed in a handwritten package.
  let helperName := docNamespace ++ `helpers
  let helperKey := if (← getEnv).contains helperName then mkConst helperName else mkConst ``Unit.unit
  let key := mkAppN doc #[mkConst (docNamespace ++ `entries),helperKey]
  if let some table ← ClosedMetadata.find? entryTables key then return table
  let mut table := {}
  for suffix in [`entries, `helpers] do
    let name := docNamespace ++ suffix
    unless (← getEnv).contains name do
      if suffix == `helpers then continue
      throwError "reference callee needs its entries table {name}"
    let mut rest ← reduce (mkConst name)
    repeat
      if rest.isAppOf ``List.nil then break
      unless rest.isAppOfArity ``List.cons 3 do throwError "invalid reference callee entries table"
      let item ← reduce rest.getAppArgs[1]!
      unless item.isAppOfArity ``Prod.mk 4 do throwError "invalid reference callee metadata"
      let .lit (.strVal id) ← reduce item.getAppArgs[2]! | throwError "nonliteral metadata method id"
      let pair ← reduce item.getAppArgs[3]!
      unless pair.isAppOfArity ``Prod.mk 4 do throwError "invalid reference callee metadata rows"
      if table.contains id then throwError "duplicate reference callee metadata for {id}"
      table := table.insert id {writes := pair.getAppArgs[2]!,words := pair.getAppArgs[3]!,helper := suffix == `helpers}
      rest ← reduce rest.getAppArgs[2]!
  ClosedMetadata.remember entryTables key table
  return table

/-- Prepared production documents use a point query and complete-table
markers. The compatibility parser is confined to unscheduled documents. -/
private def metadata (doc : Expr) (id : String)
    (cached : Option (Std.HashMap String Metadata) := none) (missing : Option String := none) :
    MetaM (Metadata × Option (Std.HashMap String Metadata)) := do
  if (← PreparedMetadata.registered doc) ||
      (← Source.find? (← mkAppM ``Sem.Ir.Doc.methods #[doc])).isSome then
    let some row ← PreparedMetadata.find? doc id
      | throwError "{missing.getD s!"missing reference callee metadata for {id}"}"
    return (row, none)
  let table ← match cached with | some table => pure table | none => entries doc
  let some row := table[id]?
    | throwError "{missing.getD s!"missing reference callee metadata for {id}"}"
  return (row, some table)

def isReference (callee : Expr) : MetaM Bool := do
  if (← reduce (← mkAppM ``Sem.isCtor #[callee])).isConstOf ``Bool.true then return true
  let ret ← mkAppM ``Sem.Ir.Method.ret #[callee]
  if (← reduce (← mkAppM ``Sem.Ty.isRef #[← mkAppM ``Sem.Ir.Ret.ty #[ret]])).isConstOf ``Bool.true then return true
  for (field,type) in [(``Sem.Ir.Method.params,``Sem.Ir.Param.ty),(``Sem.Ir.Method.locals,``Sem.Ir.Local.ty)] do
    let mut rest ← mkAppM field #[callee]
    repeat
      rest ← reduce rest
      if rest.isAppOf ``List.nil then break
      unless rest.isAppOfArity ``List.cons 3 do throwError "invalid callee declaration list"
      let declaration := rest.getAppArgs[1]!
      if field == ``Sem.Ir.Method.params then
        if (← reduce (← mkAppM ``Sem.Ir.Param.kind #[declaration])).isConstOf ``Sem.Ir.ParamKind.marker then
          rest := rest.getAppArgs[2]!
          continue
      if (← reduce (← mkAppM ``Sem.Ty.isRef #[← mkAppM type #[declaration]])).isConstOf ``Bool.true then return true
      rest := rest.getAppArgs[2]!
  return false

private partial def collectCallTargets (e : Expr) (acc : Array String := #[]) : Array String :=
  match e with
  | .app f a =>
    let acc := collectCallTargets a (collectCallTargets f acc)
    if (e.isAppOfArity ``Sem.Ir.Stmt.call 3 || e.isAppOfArity ``Sem.Ir.Expr.call 3) then
      match e.getAppArgs[0]! with
      | .lit (.strVal id) => acc.push id
      | _ => acc
    else acc
  | .mdata _ b => collectCallTargets b acc
  | _ => acc

private initialize targetCache : EnvExtension (ClosedMetadata.Cache (Array String)) ←
  ClosedMetadata.register (Array String)

private def callTargets (doc callee : Expr) : MetaM (Array String) := do
  let key := mkApp doc callee
  if let some targets ← ClosedMetadata.find? targetCache key then return targets
  let targets := collectCallTargets (← reduce callee)
  ClosedMetadata.remember targetCache key targets
  return targets

private initialize heapCache : EnvExtension (ClosedMetadata.Cache Bool) ←
  ClosedMetadata.register Bool

def needsHeapHere (callee : Expr) : MetaM Bool := do
  if ← isReference callee then return true
  let term ← reduce callee
  return (term.find? (fun e => e.isConstOf ``Sem.Ir.Cond.nullcmp ||
    e.isConstOf ``Sem.Ir.Place.static)).isSome

mutual
/-- A method takes the relational walk when it is a constructor, returns or
declares a reference, tests a reference, or uses a scalar JDK row, including
through a lifted callee. Static reads already use this same relational walk. Its callers then use that method's relational certificate. -/
private partial def needsHeapAt (doc callee : Expr) (visited : Std.HashSet String := {}) : MetaM Bool := do
  if ← needsHeapHere callee then return true
  let .lit (.strVal own) ← reduce (← mkAppM ``Sem.Ir.Method.id #[callee]) | return false
  let visited := visited.insert own
  for target in ← callTargets doc callee do
    if visited.contains target then continue
    if ← calleeNeedsHeap doc target visited then return true
  return false

private partial def calleeNeedsHeap (doc : Expr) (target : String) (visited : Std.HashSet String) : MetaM Bool := do
  let selected ← MethodLookup.value doc (mkStrLit target)
  unless selected.isAppOfArity ``Option.some 2 do
    -- The row node has its own exact runJdk certificate in the relational
    -- walk, even when this method's boundary contains only scalars.
    let scalar ← reduce (← mkAppM ``Sem.Tv.scalarJdk #[mkStrLit target])
    return scalar.isConstOf ``Bool.true
  let record ← reduce selected.appArg!
  unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do return false
  needsHeapAt doc record.appArg! visited
end


/-- Cache only the complete reachability query. An intermediate negative
answer depends on the recursion stack and must never be shared. -/
def needsHeap (doc callee : Expr) : MetaM Bool := do
  if ← PreparedRoutes.enabled doc then return (← PreparedRoutes.forMethod doc callee).heap
  let key := mkApp doc callee
  if let some result ← ClosedMetadata.find? heapCache key then return result
  let result ← needsHeapAt doc callee
  ClosedMetadata.remember heapCache key result
  return result


/-- The supplied builder must prove the universal pair, without a hypothesis
about this callee's semantics. Its type does not mention the caller state. -/
abbrev Prove := MVarId → Expr → Expr → Expr → Expr → Expr → Expr → Cache → TacticM Unit

/-- Follow only dependencies of the universal type and its prepared lookup.
Caller heap/view hypotheses must not enter a callee decoder through a reused
user name. Existing declarations are copied in dependency order; no scan of
the caller's accumulating proof context is needed. -/
private def certificateContext {α : Type} (type selected : Expr) (action : TacticM α) : TacticM α := do
  let mut required := collectFVars (collectFVars {} type) selected
  let mut declarations : Array LocalDecl := #[]
  let mut index := 0
  while index < required.fvarIds.size do
    let decl ← required.fvarIds[index]!.getDecl
    declarations := declarations.push decl
    required := collectFVars required decl.type
    if let some value := decl.value? then required := collectFVars required value
    index := index + 1
  let context := (declarations.qsort (fun a b => a.index < b.index)).foldl
    (fun context decl => context.addDecl decl) ({} : LocalContext)
  let instances := (← getLocalInstances).filter fun localInstance => required.fvarSet.contains localInstance.fvar.fvarId!
  withLCtx context instances action

/-- Reuse or record a closed certificate. `build` runs only when no closed
term is recorded under this kind, callee and model; a term that still names a
local hypothesis is used here and not recorded. -/
private def shared (memo : Option (IO.Ref (Std.HashMap (String × String × String) Expr)))
    (kind id : String) (fn : Expr) (build : TacticM Expr) : TacticM Expr := do
  let k := (kind,id,toString fn)
  if let some memo := memo then
    if let some proof := (← memo.get)[k]? then return proof
  let proof ← instantiateMVars (← build)
  if let some memo := memo then
    unless proof.hasMVar || proof.hasFVar do memo.modify (·.insert k proof)
  return proof

/-- The single universal certificate path used by calls and helper commands.
The selected method is abstracted exactly as at a call. -/
def universal (prove : Prove) (doc target callee fn writes words selected : Expr)
    (cache : Cache) : TacticM (Expr × Expr) := do
  let .lit (.strVal id) ← reduce target | throwError "nonliteral callee id"
  let type ← mkAppM ``Sem.Tv.Reference.EntryHeapSimulations #[doc,target,fn,writes,words]
  let saved ← getGoals
  let proof ← try
      certificate type <| shared cache.memo "callee" id fn do
        certificateContext type selected do
          let proof ← mkFreshExprMVar type
          tryCatchRuntimeEx
            (prove proof.mvarId! doc target callee fn words selected
              {cache with active := cache.active.insert id
                          bodies := {},frames := {},selections := {},reads := {}})
            (fun err => throwError "reference callee {id}: {err.toMessageData}")
          unless ← proof.mvarId!.isAssigned do throwError "reference callee simulations did not close"
          mkLetFVars #[selected] (← instantiateMVars proof)
    finally setGoals saved
  if proof.hasMVar then throwError "reference callee certificate has unresolved obligations"
  return (type,proof)

/-- A closed-type query used by the helper command and module tests. -/
def recorded (type : Expr) : MetaM Bool := do
  let type ← instantiateMVars type
  return !type.hasFVar && !type.hasMVar && !type.hasLooseBVars &&
    (certificateCache.getState (← getEnv)).proofs.contains type

/-- Require the helper table specifically, using the call parser's duplicate
checks and row representation. -/
def helperMetadata (doc : Expr) (id : String) : MetaM Metadata := do
  let (metadata, _) ← metadata doc id (missing := some "no Ir.helpers row")
  unless metadata.helper do throwError "method has an Ir.entries row"
  return metadata

/-- Both walks may reuse the same closed data lookup. Every request still
checks the complete document/id/method equation, including on a memo hit. -/
def selection (doc target callee : Expr)
    (memo : Option (IO.Ref (Std.HashMap (String × String × String) Expr)) := none) : TacticM Expr := do
  let .lit (.strVal id) ← reduce target | throwError "nonliteral callee selection id"
  let lookup ← mkAppM ``Sem.findMethod #[doc,target]
  let value ← mkAppM ``Option.some #[← mkAppM ``Sem.Ir.MethodRecord.lifted #[callee]]
  let type ← mkEq lookup value
  let proof ← shared memo "selection" id doc do
    let some proof ← MethodLookup.checked? doc target value
      | throwError "reference callee selection disagrees with its method"
    pure proof
  unless ← isDefEq (← inferType proof) type do
    throwError "reference callee selection has a different method"
  return proof

structure Call where
  destination : Expr
  target : Expr
  args : Expr
  values : Expr
  evaluated : Expr
  callee : Expr
  selected : Expr
  input : ReferenceCallInput.Input
  metadata : Metadata
  op : Expr
  next : Expr
  certificate : Expr
  frame : Expr
  heap : Expr
  /-- The callee's universal certificate, its listed words at the call's
  entry and the caller's heap typing there. -/
  body : Option Expr := none
  assumed : Expr
  typed : Expr

/-- Prepare a reference call and its callee certificate. Under a recursive
method's induction, `approximant` admits a method approximant in place of the
interpreter (its certificate is then transported by the caller), and a call
of the recursive group (`hypothesis`) builds no callee certificate: its
induction hypothesis is applied by the caller to this input, which `decodeOp`
(the member's model at its fixed arguments) decodes. -/
def build (prove : Prove) (goal : MVarId) (doc calls caller state stmt model callee : Expr)
    (locals : Option ReferenceEval.Locals) (facts : ReferenceEval.Facts)
    (views : BoundaryRows.Views) (forest typed : Expr) (roots : ReferenceFrame.Occurrences)
    (paths : ReferenceOrigin.Paths) (cache : Cache) (approximant hypothesis : Bool := false)
    (decodeOp : Option Expr := none) (statics : StaticContext.Cache := {})
    (restrictions : Std.HashMap Expr NodeReader.Restriction := {}) :
    TacticM (MVarId × Call × Cache) := goal.withContext do
  let node ← reduce (← mkAppM ``Sem.callNode #[stmt])
  unless node.isAppOfArity ``Option.some 2 do throwError "expected a reference call node"
  let node ← reduce node.appArg!
  let destination := node.getAppArgs[2]!
  let pair ← reduce node.getAppArgs[3]!
  let target ← reduce pair.getAppArgs[2]!
  let args := pair.getAppArgs[3]!
  let .lit (.strVal id) := target | throwError "nonliteral callee id"
  if cache.active.contains id && !hypothesis then
    throwError "reference recursion needs its method fixed-point certificate"
  let (metadata, table) ← metadata doc id cache.entries
  let (values,evaluated) ← ReferenceScalarCall.arguments doc state args locals facts
  let head ← ReferenceEval.modelHead model
  unless head.isAppOfArity ``Bind.bind 6 do throwError "model has no reference call binding"
  let op := head.getAppArgs[4]!
  let next := head.getAppArgs[5]!
  let inputOp := decodeOp.getD op
  let fn := inputOp.getAppFn
  let (goal,selected) ← match cache.selections[id]? with
    | some selected => pure (goal,selected)
    | none => do
      let proof ← selection doc target callee cache.memo
      let (selected,goal) ← (← goal.define `tv_reference_lookup (← inferType proof) proof).intro `tv_reference_lookup
      pure (goal,mkFVar selected)
  goal.withContext do
    let selectedMethod ← mkAppM ``Sem.Tv.method_of_findMethod #[selected]
    let callerId ← reduce (← mkAppM ``Sem.Ir.Method.id #[caller])
    -- The package's exact, named read-set equation is shared by every call.
    let (readSet,readSetEq) ← if let some empty ← ReadsNil.proof? doc target then
        pure (← mkListLit (mkConst ``Sem.FieldKey) [],empty)
      else ReadIndex.equation doc target
    let reads ← match cache.reads[(id,callerId)]? with
      | some reads => pure reads
      | none => do
        let build : TacticM Expr := ReferenceCallInput.prepareReads doc target callerId (some readSet)
        shared cache.memo "reads" id callerId build
    let input ← ReferenceCallInput.build doc state callee values fn inputOp views forest roots reads selectedMethod paths restrictions
    let layout ← match cache.layout with
      | some layout => pure (some layout)
      | none => ValueGraph.cached? doc
    let constants ← match statics.anchor,statics.agrees,statics.staticsEq with
      | some anchor,some agrees,some same =>
        some <$> mkAppM ``Sem.Tv.SlotAnchor.callee_constants
          #[anchor,forest,agrees,same,target,input.input,
            ← mkEqRefl (← mkAppM ``Sem.Entry.heap #[input.input]),
            ← mkEqRefl (← mkAppM ``Sem.Entry.statics #[input.input]),reads]
      | _,_,_ => pure none
    let emptyReads := if readSet.isAppOf ``List.nil then some readSetEq else none
    let assumed ← ReferenceCallInput.assumptions doc callee metadata.words input forest roots views paths
      (some typed) layout constants statics emptyReads (some readSet)
    let cache := {cache with layout := layout}
    unless approximant do
      unless ← isDefEq (mkApp2 calls input.entry callee) (← mkAppM ``Sem.runMethod #[doc,input.entry,callee]) do
        throwError "reference call needs its directional method induction hypothesis"
    let prepared : Cache := {cache with
      entries := table
      selections := cache.selections.insert id selected
      reads := cache.reads.insert (id,callerId) reads}
    let (goal,body) ← if hypothesis then pure (goal,none) else match cache.bodies[(id,fn)]? with
      | some body => pure (goal,some body)
      | none => do
        let (type,proof) ← universal prove doc target callee fn metadata.writes metadata.words selected prepared
        let (body,goal) ← (← goal.define `tv_reference_callee type proof).intro `tv_reference_callee
        pure (goal,some (mkFVar body))
    goal.withContext do
      let (goal,frame) ← match cache.frames[id]? with
        | some frame => pure (goal,frame)
        | none => do
          let proof ← shared cache.memo "frame" id callee do
            certificateContext (← inferType selected) selected do
              withLocalDeclD `tv_frame_entry (mkConst ``Sem.Entry) fun entry => do
                mkLambdaFVars #[entry] (← AccessGraph.buildFrame doc callee entry true true (some readSet))
          let proof ← instantiateMVars proof
          if proof.hasMVar then throwError "reference callee frame has unresolved obligations"
          let (frame,goal) ← (← goal.define `tv_reference_frame (← inferType proof) proof).intro `tv_reference_frame
          pure (goal,mkFVar frame)
      goal.withContext do
        let some body := body | return (goal,{
          destination,target,args,values,evaluated,callee,selected,input,metadata,op,next,frame,
          certificate := default,heap := default,assumed,typed},prepared)
        let (certificate,heap) ← if approximant then pure (default,default) else do
          -- The universal certificate already fixes the function type and
          -- instance. Reuse them; the kernel checks the complete application.
          let bodyType := (← inferType body).consumeMData
          unless bodyType.isAppOfArity ``Sem.Tv.Reference.EntryHeapSimulations 7 do
            throwError "reference callee certificate has a different interface"
          let t := bodyType.getAppArgs
          let checked := mkAppN (mkConst ``Sem.Tv.Reference.entryHeapSimulations_call)
            #[t[0]!,t[1]!,doc,target,fn,metadata.writes,metadata.words,callee,state,input.entry,values,op,
              body,selected,input.bound,assumed,input.ctor,typed,input.applied]
          pure (mkProj ``And 0 checked,mkProj ``And 1 checked)
        return (goal,{
          destination,target,args,values,evaluated,callee,selected,input,metadata,op,next,frame,
          certificate,heap,body := some body,assumed,typed},
          {prepared with
            bodies := prepared.bodies.insert (id,fn) body
            frames := prepared.frames.insert id frame})

end AchatesProof.Tv.ReferenceCall
