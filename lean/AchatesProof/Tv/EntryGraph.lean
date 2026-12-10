import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.Entry
import AchatesProof.Tv.TotalEntry
import AchatesProof.Tv.ReadsNil
import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.EntryViews
import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.EntryState
import AchatesProof.Tv.StaticFacts
import AchatesProof.Tv.PreparedReadInventory
import AchatesProof.Tv.PreparedRoutes
import AchatesProof.Tv.StaticViews
import AchatesProof.Tv.StaticFrame
import AchatesProof.Tv.Nullable
import AchatesProof.Tv.EntryScalars
import AchatesProof.Tv.ReadinessGraph
import AchatesProof.Tv.ResultBoundary
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.ScalarFrame
import AchatesProof.Tv.RecursiveCall
import Lean

/-! Public reference-entry construction. The same decoder is used for both
directions. Each descriptor is selected once, and each raw argument remains
beside its model abstraction. No method simulation is an input to this code.
Preservation is an independent goal, even if model decoding is undefined. -/
namespace AchatesProof.Tv.EntryGraph
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e

/-- Registered scalar statics have only IR-spec 2.7's primitive kinds.
Check before evaluation: a malformed class-null scalar could otherwise
unfold zero/findClass and later accepts over the whole document. -/
def scalarConstant (doc ty text : Expr) : MetaM (Expr × Expr) := do
  if (← Source.find? (← mkAppM ``Sem.Ir.Doc.methods #[doc])).isSome ||
      (← Source.find? (← mkAppM ``Sem.Ir.Doc.constants #[doc])).isSome ||
      (← Source.find? (← mkAppM ``Sem.Ir.Doc.classes #[doc])).isSome then
    let kind ← withTransparency .all <| whnf ty
    unless [``Sem.Ty.I, ``Sem.Ty.J, ``Sem.Ty.Z, ``Sem.Ty.B, ``Sem.Ty.S, ``Sem.Ty.C].any
        kind.isConstOf do
      throwError "tv.constant.scalar.kind"
  let query ← mkAppM ``Sem.evalConst #[doc, ty, text]
  let value ← reduce query
  unless value.isAppOfArity ``Option.some 2 do throwError "undefined scalar constant"
  return (value.appArg!, ← DocumentFacts.equation query value)

private def readInventoryReady (doc id : Expr) : MetaM Bool := do
  if ← PreparedReadInventory.ready doc id then return true
  return (← Source.find? (← mkAppM ``Sem.Ir.Doc.methods #[doc])).isSome

/-- Public entries use the prepared inventory. A helper uses its shared
component's exact read equation and enumerates only its own read keys. -/
def readMemberships (doc id : Expr) : MetaM (Std.HashMap Expr Expr) := do
  if (← readInventoryReady doc id) && !(← PreparedReads.hasCallee doc id) then
    return ← PreparedReadInventory.members doc id
  let (readKeys, readKeysEq) ← ReadIndex.equation doc id
  let mut proofs : Std.HashMap Expr Expr := {}
  let mut rest := readKeys
  let mut earlierKeys : Array Expr := #[]
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid read keys"
    let key ← reduce rest.getAppArgs[1]!
    let tail := rest.getAppArgs[2]!
    let mut member := mkAppN (mkConst ``List.mem_cons_self [Level.zero])
      #[mkConst ``Sem.FieldKey, key, tail]
    for earlier in earlierKeys.reverse do
      member ← mkAppM ``List.mem_cons_of_mem #[earlier, member]
    member ← DocumentFacts.proof (← mkAppM ``Sem.Tv.read_mem_index
      #[doc, id, readKeys, key, readKeysEq, member])
    proofs := proofs.insert key member
    earlierKeys := earlierKeys.push key
    rest := tail
  return proofs

/-- Registered documents select only constants for this method's read keys.
The old literal path remains for packages without an explicit preparation
schedule. Neither path changes the static agreement premise. -/
def readConstants (doc id : Expr) (reads : Std.HashMap Expr Expr) :
    MetaM (Array (Expr × Expr × Expr)) := do
  let source ← mkAppM ``Sem.Ir.Doc.constants #[doc]
  let mut rows := #[]
  if ← readInventoryReady doc id then
    for (key, read) in reads.toList do
      let selected ← PreparedConstants.get source key
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.constant.absent"
      let some member := selected.member | throwError "tv.constant.member"
      let some same := selected.keyEquation | throwError "tv.constant.key"
      let c := selected.value.appArg!
      let read ← mkAppM ``Sem.Tv.selected_constant_read #[doc, id, key, c, same, read]
      rows := rows.push (c, member, read)
  else
    let mut rest := source
    let mut prior : Array Expr := #[]
    repeat
      rest ← reduce rest
      if rest.isAppOf ``List.nil then break
      unless rest.isAppOfArity ``List.cons 3 do throwError "invalid constants list"
      let c ← reduce rest.getAppArgs[1]!
      let tail := rest.getAppArgs[2]!
      let key ← reduce (← mkAppM ``Sem.Tv.constantKey #[c])
      if let some read := reads[key]? then
        let mut member := mkAppN (mkConst ``List.mem_cons_self [Level.zero])
          #[mkConst ``Sem.Ir.Constant, c, tail]
        for earlier in prior.reverse do
          member ← mkAppM ``List.mem_cons_of_mem #[earlier, member]
        rows := rows.push (c, ← DocumentFacts.proof member, read)
      prior := prior.push c
      rest := tail
  return rows

private def note (name : Name) (proof : Expr) : TacticM Expr := do
  let goal ← getMainGoal
  goal.withContext do
    let (id,next) ← goal.note name proof
    setGoals [next]
    return mkFVar id

/-- The supplied fact is independent of the goal. Eliminate it directly
without asking the general cases tactic to abstract a motive by conversion. -/
def unpack (proof : Expr) : TacticM (Array Expr) := withMainContext do
  let type ← whnf (← inferType proof)
  if type.isAppOfArity ``And 2 then
    let left ← note `tv_decoded_left (← mkAppM ``And.left #[proof])
    let right ← withMainContext do note `tv_decoded_right (← mkAppM ``And.right #[proof])
    return #[left,right]
  unless type.isAppOfArity ``Exists 2 do throwError "entry decoder expected a witness or a conjunction"
  let goal ← getMainGoal
  let target ← goal.getType
  let alternative ← withLocalDeclD `tv_decoded_value type.getAppArgs[0]! fun value => do
    let facts := (mkApp type.appArg! value).headBeta
    mkForallFVars #[value] (← mkArrow facts target)
  let branch ← mkFreshExprSyntheticOpaqueMVar alternative
  goal.assign (← mkAppM ``Exists.elim #[proof,branch])
  let (fields,next) ← branch.mvarId!.introN 2 [`tv_decoded_value,`tv_decoded_facts]
  setGoals [next]
  return fields.map mkFVar

/-- The entry builder returns actual argument facts; later path updates may
replace local bindings but must keep these original values for write-backs. -/
structure Argument where
  index : Nat
  param : Expr
  value : Expr
  model : Expr
  selected : Expr
  atEntry : Expr
  accepted : Expr
  abstraction : Option Expr := none
  deriving Inhabited

structure Context where
  doc : Expr
  id : Expr
  method : Expr
  words : Expr
  model : Expr
  entry : Expr
  result : Expr
  lookup : Expr
  assumptions : Expr
  constructor : Expr
  typed : Expr
  singleDirection : Bool := false

private def mapArgument (f : Expr → Expr) (a : Argument) : Argument :=
  { a with
    param := f a.param
    value := f a.value
    model := f a.model
    selected := f a.selected
    atEntry := f a.atEntry
    accepted := f a.accepted
    abstraction := a.abstraction.map f }

private def mapContext (f : Expr → Expr) (c : Context) : Context :=
  { c with
    doc := f c.doc
    id := f c.id
    method := f c.method
    words := f c.words
    model := f c.model
    entry := f c.entry
    result := f c.result
    lookup := f c.lookup
    assumptions := f c.assumptions
    constructor := f c.constructor
    typed := f c.typed }

private def checked (proof type : Expr) : MetaM Expr := do
  unless ← isDefEq (← inferType proof) type do throwError "entry certificate does not match its descriptor"
  return mkExpectedPropHint proof type

/-- The successful application already names the library's function
instance. Reuse its tail instead of repeating instance search on every
remaining suffix of a wide signature. The decoder still checks the actual
application equation; this routing adds no class-instance assumption. -/
private def functionInstance (application : Expr) : MetaM (Array Expr) := do
  let eq ← inferType application
  let applied := eq.getAppArgs[1]!
  unless applied.isAppOfArity ``Sem.Fn.applyAt 7 do throwError "entry application has no function instance"
  let mut inst := applied.getAppArgs[1]!
  repeat
    if inst.isAppOfArity ``Sem.instFnForallOfAbs 4 then return inst.getAppArgs
    if inst.isLet then
      inst := inst.letBody!.instantiate1 inst.letValue!
    else if let some next ← unfoldDefinition? inst then
      inst := next.headBeta
    else
      throwError "entry application does not use the library function instance"

private def reflAs (term value : Expr) : MetaM Expr := do
  checked (← ClassFacts.refl term) (← mkEq term value)

private def bind (c : Context) (arguments : Array Argument) : MetaM (Expr × Expr) := do
  let heap ← mkAppM ``Sem.Entry.heap #[c.entry]
  let mut rest ← mkAppM ``Sem.Ir.Method.params #[c.method]
  let mut params : Array Expr := #[]
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid parameter list"
    params := params.push rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
  let mut ps ← mkListLit (mkConst ``Sem.Ir.Param) []
  let mut vs ← mkListLit (mkConst ``Sem.Val) []
  let pairTy ← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]
  let mut locals ← mkListLit pairTy []
  let mut proof ← mkAppM ``Sem.Tv.entry_bind_nil #[c.doc,heap]
  let mut index := arguments.size
  for p in params.reverse do
    let kind ← mkAppM ``Sem.Ir.Param.kind #[p]
    if (← reduce kind).isConstOf ``Sem.Ir.ParamKind.marker then
      proof ← mkAppM ``Sem.Tv.entry_bind_marker #[c.doc,heap,p,ps,vs,locals,
        ← reflAs kind (mkConst ``Sem.Ir.ParamKind.marker),proof]
    else
      unless index > 0 do throwError "too few decoded entry arguments"
      index := index-1
      let a := arguments[index]!
      let name ← mkAppM ``Sem.Ir.Param.name #[p]
      proof ← mkAppM ``Sem.Tv.entry_bind_cons #[c.doc,heap,p,ps,a.value,vs,locals,
        ← reflAs kind (mkConst ``Sem.Ir.ParamKind.ordinary),a.accepted,proof]
      vs ← mkAppM ``List.cons #[a.value,vs]
      locals ← mkAppM ``List.cons #[← mkAppM ``Prod.mk #[name,a.value],locals]
    ps ← mkAppM ``List.cons #[p,ps]
  unless index == 0 do throwError "too many decoded entry arguments"
  return (locals,proof)

private def children (goal : MVarId) (fn : Expr) (count : Nat) : MetaM (Array MVarId) := do
  let mut proof := fn
  let mut goals := #[]
  for _ in [:count] do
    let type ← whnf (← inferType proof)
    unless type.isForall do throwError "missing entry certificate premise"
    let premise ← mkFreshExprMVar type.bindingDomain!
    proof := mkApp proof premise
    goals := goals.push premise.mvarId!
  unless ← isDefEq (← inferType proof) (← goal.getType) do throwError "entry certificate has the wrong conclusion"
  goal.assign proof
  return goals

private partial def listProof (goal : MVarId) (predicate list : Expr)
    (proofs : Array Expr) (index : Nat := 0) : MetaM Unit := do
  let list ← reduce list
  if list.isAppOf ``List.nil then
    return ← goal.assign (← mkAppM ``Sem.Tv.certificate_nil #[predicate])
  unless list.isAppOfArity ``List.cons 3 do throwError "invalid entry seed list"
  let gs ← children goal (← mkAppM ``Sem.Tv.certificate_cons
    #[predicate,list.getAppArgs[1]!,list.getAppArgs[2]!]) 2
  gs[0]!.assign proofs[index]!
  listProof gs[1]! predicate list.getAppArgs[2]! proofs (index+1)

private def membershipPredicate (type : Expr) : MetaM Expr := do
  let type ← whnf type
  withLocalDeclD `element type.bindingDomain! fun element => do
    let body ← whnf (type.bindingBody!.instantiate1 element)
    mkLambdaFVars #[element] body.bindingBody!

private def wordFacts (words : Expr) : MetaM (Std.HashMap Expr Expr) := do
  let mut rest := words
  let mut earlier : Array Expr := #[]
  let mut facts := {}
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid manifest word list"
    let word := rest.getAppArgs[1]!
    let tail := rest.getAppArgs[2]!
    let mut proof := mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Sem.Word,word,tail]
    for prior in earlier.reverse do
      proof ← mkAppM ``List.mem_cons_of_mem #[prior,proof]
    facts := facts.insert (← reduce word) proof
    earlier := earlier.push word
    rest := tail
  return facts

private def wordFact (facts : Std.HashMap Expr Expr) (word : Expr) : MetaM Expr := do
  let some proof := facts[← reduce word]? | throwError "missing manifest word {word}"
  return proof

/-- Locate the read slots before decoding any model input. Preservation
must also cover entries on which that decoder has no result. -/
def buildSlotsLocated (doc id words entry assumed typed : Expr) : MetaM Expr := do
  let (keys,keysEq) ← ReadIndex.equation doc id
  if keys.isAppOf ``List.nil then
    return ← mkAppM ``Sem.Tv.slotsLocated_empty
      #[doc,id,← mkAppM ``Sem.Entry.heap #[entry],← mkAppM ``Sem.Entry.statics #[entry],keysEq]
  let present ← wordFact (← wordFacts words) (mkConst ``Sem.Word.extractedConstants)
  let agrees ← mkAppM ``Sem.Tv.entry_constants #[doc,id,words,entry,present,assumed]
  mkAppM ``Sem.Tv.slotsLocated_constants
    #[doc,id,entry,typed,agrees,← StaticFacts.coverage doc id]

private partial def disjoint (goal : MVarId) (words list : Expr)
    (indices : Array Nat) (facts : Std.HashMap Expr Expr) (index : Nat := 0) : MetaM Unit := do
  let list ← reduce list
  if list.isAppOf ``List.nil then
    return ← goal.assign (← mkAppM ``Sem.Tv.entry_disjoint_nil #[words])
  let head := list.getAppArgs[1]!
  let tail := list.getAppArgs[2]!
  let gs ← children goal (← mkAppM ``Sem.Tv.entry_disjoint_cons #[words,head,tail]) 2
  let mut proofs := #[]
  for j in [index+1:indices.size] do
    proofs := proofs.push (← wordFact facts (← mkAppM ``Sem.Word.disjoint
      #[mkNatLit indices[index]!,mkNatLit indices[j]!]))
  listProof gs[0]! (← membershipPredicate (← gs[0]!.getType)) tail proofs
  disjoint gs[1]! words tail indices facts (index+1)

private def forest (c : Context) (arguments : Array Argument) (receiver : Expr) : MetaM Expr := do
  let ctor ← reduce (← mkAppM ``Sem.isCtor #[c.method])
  let mut seeds : Array Expr := #[]
  let mut facts : Array Expr := #[]
  let mut indices : Array Nat := #[]
  let words ← wordFacts c.words
  for a in arguments do
    let ty ← mkAppM ``Sem.Ir.Param.ty #[a.param]
    if (← reduce (← mkAppM ``Sem.Ty.isRef #[ty])).isConstOf ``Bool.true &&
        !(ctor.isConstOf ``Bool.true && a.index == 0) then
      let i := mkNatLit a.index
      let nullable ← mkAppM ``Sem.Ir.Param.nullable #[a.param]
      let root ← mkAppM ``Sem.Tv.LiveRoot.mk #[a.value,nullable,mkConst ``Bool.false]
      seeds := seeds.push (← mkAppM ``Prod.mk #[i,root])
      indices := indices.push a.index
      let hn ← wordFact words (← mkAppM ``Sem.Word.nonnull #[i])
      let hu ← wordFact words (← mkAppM ``Sem.Word.unshared #[i])
      facts := facts.push (← mkAppM ``Sem.Tv.entry_seed #[c.method,c.words,c.entry,i,a.param,a.value,
        a.selected,a.atEntry,hn,hu])
  let seedTy ← mkAppM ``Prod #[mkConst ``Nat,mkConst ``Sem.Tv.LiveRoot]
  let list ← mkListLit seedTy seeds.toList
  let methodProof ← DocumentFacts.proof (← mkAppM ``Sem.Tv.method_of_findMethod #[c.lookup])
  let partialProof ← mkAppM ``Sem.Tv.forest_entry
    #[c.doc,c.id,c.method,c.words,c.entry,receiver,list,methodProof,c.assumptions]
  let premises ← whnf (← inferType partialProof)
  let hp ← mkFreshExprMVar premises.bindingDomain!
  let hdType ← whnf (← inferType (mkApp partialProof hp))
  let hd ← mkFreshExprMVar hdType.bindingDomain!
  let predicate ← membershipPredicate (← inferType hp)
  listProof hp.mvarId! predicate list facts
  disjoint hd.mvarId! c.words list indices words
  let mut proof ← instantiateMVars (mkApp2 partialProof hp hd)
  let mut roots ← mkListLit (mkConst ``Sem.Tv.LiveRoot) []
  let mut expanded := roots
  let mut inserted := mkConst ``Sem.Tv.RootInterleave.nil
  for a in arguments.reverse do
    if ctor.isConstOf ``Bool.true && a.index == 0 then continue
    let nullable ← mkAppM ``Sem.Ir.Param.nullable #[a.param]
    let root ← mkAppM ``Sem.Tv.LiveRoot.mk #[a.value,nullable,mkConst ``Bool.false]
    if a.abstraction.isNone then
      let scalar ← mkAppM ``Sem.Tv.scalarValue #[a.value]
      inserted := mkAppN (mkConst ``Sem.Tv.RootInterleave.scalar)
        #[a.value,nullable,roots,expanded,← ClassFacts.refl scalar,inserted]
    else
      inserted := mkAppN (mkConst ``Sem.Tv.RootInterleave.root) #[root,roots,expanded,inserted]
      roots ← mkAppM ``List.cons #[root,roots]
    expanded ← mkAppM ``List.cons #[root,expanded]
  return mkAppN (mkConst ``Sem.Tv.Forest.interleave)
    #[c.doc,c.id,c.entry,receiver,← mkAppM ``Sem.Entry.heap #[c.entry],
      ← mkAppM ``Sem.Entry.statics #[c.entry],roots,expanded,inserted,proof]

private def views (c : Context) (arguments : Array Argument) : TacticM Unit := do
  for a in arguments do
    (← getMainGoal).withContext do
      if let some abstraction := a.abstraction then
        EntryViews.build c.doc (← mkAppM ``Sem.Entry.heap #[c.entry])
          (← mkAppM ``Sem.Ir.Param.ty #[a.param]) a.value a.model a.accepted abstraction

private def insertReceiver (c : Context) (arguments : Array Argument) (n received ready forest : Expr) : MetaM Expr := do
  let roots := (← inferType forest).getAppArgs[6]!
  let mut proofs := #[]
  for a in arguments[1:] do
    let different ← mkAppM ``Ne #[mkNatLit a.index,mkNatLit 0]
    proofs := proofs.push (← mkAppM ``Sem.Tv.ctor_position
      #[c.entry,mkNatLit a.index,a.value,← mkAppM ``Sem.Ir.Param.nullable #[a.param],
        ← mkDecideProof different,a.atEntry])
  let hc ← mkAppM ``Sem.isCtor #[c.method]
  let partialProof ← mkAppM ``Sem.Tv.forest_entry_ctor
    #[c.doc,c.id,c.method,c.entry,n,roots,← DocumentFacts.proof (← mkAppM ``Sem.Tv.method_of_findMethod #[c.lookup]),
      ← reflAs hc (mkConst ``Bool.true),c.constructor,received,forest]
  let type ← whnf (← inferType partialProof)
  let positions ← mkFreshExprMVar type.bindingDomain!
  listProof positions.mvarId! (← membershipPredicate type.bindingDomain!) roots proofs
  let inserted ← instantiateMVars (mkApp2 partialProof positions ready)
  mkAppM ``Sem.Tv.forest_ctor_argument #[c.doc,c.id,c.entry,n,roots,arguments[0]!.value,
    arguments[0]!.atEntry,received,inserted]

private def heapState (c : Context) (arguments : Array Argument) (front hargs forest : Expr)
    (constructorData : Option (Expr × Expr × Expr)) : TacticM Unit := do
  let heap ← mkAppM ``Sem.Entry.heap #[c.entry]
  let mut locations : Std.HashMap Expr Expr := {}
  let mut proofs := #[]
  for a in arguments do
    let proof ← mkAppM ``Sem.Tv.located_of_accepts
      #[c.doc,heap,← mkAppM ``Sem.Ir.Param.ty #[a.param],a.value,c.typed,a.accepted]
    locations := locations.insert a.value proof
    proofs := proofs.push proof
  let predicate ← withLocalDeclD `argument (mkConst ``Sem.Val) fun value => do
    mkLambdaFVars #[value] (← mkAppM ``Sem.Tv.Located #[heap,value])
  -- Give the finite-list builder the actual decoded argument list.
  let allType ← withLocalDeclD `argument (mkConst ``Sem.Val) fun value => do
    let member ← mkAppM ``List.Mem #[value,front]
    mkForallFVars #[value] (← mkArrow member (← mkAppM ``Sem.Tv.Located #[heap,value]))
  let all ← mkFreshExprMVar allType
  listProof all.mvarId! predicate front proofs
  let located ← mkAppM ``Sem.Tv.originalArgsLocated_of_args
    #[c.method,c.entry,front,hargs,← instantiateMVars all]
  let _ ← note `tv_original_args_located located
  (← getMainGoal).withContext do
    let f := (← inferType forest).getAppArgs
    let roots := f[6]!
    let mut rest := roots
    let mut rootProofs := #[]
    repeat
      rest ← reduce rest
      if rest.isAppOf ``List.nil then break
      unless rest.isAppOfArity ``List.cons 3 do throwError "invalid entry root list"
      let value ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[rest.getAppArgs[1]!])
      let some proof := locations[value]? | throwError "entry root lacks a decoded raw argument"
      rootProofs := rootProofs.push proof
      rest := rest.getAppArgs[2]!
    let partialState ← mkAppM ``Sem.Tv.heapState_decoded #[c.doc,c.id,c.entry,f[3]!,roots,forest,c.typed]
    let premise ← whnf (← inferType partialState)
    let rootLocations ← mkFreshExprMVar premise.bindingDomain!
    listProof rootLocations.mvarId! (← membershipPredicate premise.bindingDomain!) roots rootProofs
    let readsEmpty ← ReadsNil.proof? c.doc c.id
    let slots ← if let some readsEmpty := readsEmpty then
        mkAppM ``Sem.Tv.slotsLocated_empty
          #[c.doc,c.id,heap,← mkAppM ``Sem.Entry.statics #[c.entry],readsEmpty]
      else do
        let (readKeys,readKeysEq) ← ReadIndex.equation c.doc c.id
        if readKeys.isAppOf ``List.nil then
          mkAppM ``Sem.Tv.slotsLocated_empty
            #[c.doc,c.id,heap,← mkAppM ``Sem.Entry.statics #[c.entry],readKeysEq]
        else do
          let present ← wordFact (← wordFacts c.words) (mkConst ``Sem.Word.extractedConstants)
          let agrees ← mkAppM ``Sem.Tv.entry_constants
            #[c.doc,c.id,c.words,c.entry,present,c.assumptions]
          let _ ← note `tv_static_agreement agrees
          let located ← mkAppM ``Sem.Tv.slotsLocated_constants
            #[c.doc,c.id,c.entry,c.typed,agrees,← StaticFacts.coverage c.doc c.id]
          -- Decode read slots once. Each static node later uses an indexed
          -- lookup equation; no read scans the method or a growing context.
          let readProofs ← readMemberships c.doc c.id
          for (record, member, read) in ← readConstants c.doc c.id readProofs do
            let constant ← reduce record
            if constant.isAppOfArity ``Sem.Ir.Constant.scalar 4 then
              let a := constant.getAppArgs
              let key ← reduce (← mkAppM ``Sem.Tv.constantKey #[constant])
              let (value, evaluated) ← scalarConstant c.doc a[2]! a[3]!
              let slot ← mkAppM ``Sem.Tv.constant_scalar_value
                #[c.doc,c.id,c.entry,a[0]!,a[1]!,a[2]!,a[3]!,value,
                  agrees,member,read,evaluated]
              let _ ← note `tv_static_slot slot
              let accepted ← mkAppM ``Sem.accepts #[c.doc,heap,a[2]!,value]
              let _ ← note `tv_static_value (mkAppN (mkConst ``Sem.Tv.StaticValue.mk)
                #[c.doc,c.id,c.entry,key,value,read,slot,← reflAs accepted (mkConst ``Bool.true)])
            else if constant.isAppOfArity ``Sem.Ir.Constant.array 5 then
              let a := constant.getAppArgs
              let key ← reduce (← mkAppM ``Sem.Tv.constantKey #[constant])
              let extracted ← mkAppM ``Sem.Tv.constant_array_slot
                #[c.doc,c.id,c.entry,a[0]!,a[1]!,a[2]!,a[3]!,a[4]!,agrees,member,read]
              let fields ← unpack extracted
              let parts ← (← getMainGoal).withContext do unpack fields[1]!
              (← getMainGoal).withContext do
                let _ ← note `tv_static_slot parts[0]!
                let (model,certificate) ← StaticViews.build c.doc heap a[4]! a[2]! a[3]!
                let row := mkApp2 certificate fields[0]! parts[1]!
                let ty ← reduce a[2]!
                unless ty.isAppOfArity ``Sem.Ty.arr 1 do throwError "array constant has non-array type"
                let shape ← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ty.arrayShape #[ty]]
                let accepted ← mkAppM ``Sem.Tv.constant_array_accepts
                  #[c.doc,heap,a[4]!,← reduce (← mkAppM ``List.length #[a[4]!]),a[3]!,fields[0]!,ty.appArg!,
                    ← reflAs shape (mkConst ``Bool.true),parts[1]!]
                let _ ← note `tv_static_accepted accepted
                let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[fields[0]!]]
                let _ ← note `tv_static_value (mkAppN (mkConst ``Sem.Tv.StaticValue.mk)
                  #[c.doc,c.id,c.entry,key,raw,read,parts[0]!,accepted])
                unless model.isAppOfArity ``Option.some 2 do throwError "extracted array has no contents"
                let decoded ← unpack (← mkAppM ``Sem.Tv.constant_array_view
                  #[c.doc,heap,fields[0]!,model.appArg!,row])
                let data ← (← getMainGoal).withContext do unpack decoded[1]!
                (← getMainGoal).withContext do
                  let view := data[1]!
                  let _ ← note `tv_static_array view
                  let t := (← inferType view).getAppArgs
                  let element ← mkAppM ``Sem.Tv.accepted_array_element
                    #[c.doc,heap,ty.appArg!,t[7]!,raw,t[6]!,t[8]!,
                      ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view],
                      ← mkAppM ``Sem.Tv.ArrayFacts.stored #[view],accepted]
                  let _ ← note `tv_static_element element
                  let shape ← mkAppM ``Sem.Tv.accepted_array_shape
                    #[c.doc,heap,ty.appArg!,t[7]!,raw,t[6]!,t[8]!,
                      ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view],
                      ← mkAppM ``Sem.Tv.ArrayFacts.stored #[view],accepted]
                  let _ ← note `tv_static_shape shape
          pure located
    -- Nested monadic actions on both sides of `||` run before the Boolean
    -- test. Branch before reducing a method activation already known empty.
    let hasReads ← if readsEmpty.isSome then pure false
      else pure (!(← ReadIndex.equation c.doc c.id).1.isAppOf ``List.nil)
    if hasReads then
      let rootArgs ← mkAppM ``List.map #[mkConst ``Sem.Tv.LiveRoot.value,roots]
      let args ← mkEqTrans (← ClassFacts.refl rootArgs) (← mkEqSymm hargs)
      let anchor ← if let some (identity,received,_) := constructorData then do
          let rootList ← reduce roots
          let actual ← mkAppM ``Option.some.inj
            #[← mkEqTrans (← mkEqSymm arguments[0]!.atEntry) received]
          mkAppM ``Sem.Tv.slotAnchor_constructor
            #[c.doc,c.id,c.entry,identity,arguments[0]!.value,rootList.getAppArgs[2]!,forest,args,slots,actual]
        else mkAppM ``Sem.Tv.slotAnchor_ordinary #[c.doc,c.id,c.entry,roots,forest,args,slots]
      let _ ← note `tv_slot_anchor anchor
    let state ← instantiateMVars (mkApp2 partialState rootLocations slots)
    let _ ← note `tv_heap_state state
    pure ()

/-- The semantic side of an entry's goal. A public or callee certificate
states both directions at `run`; a recursive method's induction states one
direction at a time: backward at `run`, forward at the method step of an
approximant, at the entry's bound locals. -/
inductive EntrySem where
  | both
  | run
  | method (calls locals bound : Expr)
  deriving Inhabited

/-- A constructor with only its receiver as a reference and only scalar
receiver fields does not need an immutable-descendant layout certificate.
Its ordinary per-node heap proofs still check every store and return. -/
private def scalarConstructor (doc method : Expr) : MetaM Bool := do
  let params ← reduce (← mkAppM ``Sem.Ir.Method.params #[method])
  unless params.isAppOfArity ``List.cons 3 do return false
  let receiver := params.getAppArgs[1]!
  let ty ← reduce (← mkAppM ``Sem.Ir.Param.ty #[receiver])
  unless ty.isAppOfArity ``Sem.Ty.cls 1 do return false
  let scalarList (list : Expr) (field : Name) : MetaM Bool := do
    let mut rest := list
    repeat
      rest ← reduce rest
      if rest.isAppOf ``List.nil then return true
      unless rest.isAppOfArity ``List.cons 3 do return false
      let ty ← reduce (← mkAppM field #[rest.getAppArgs[1]!])
      unless ty.getAppFn.constName? ∈ [some ``Sem.Ty.I,some ``Sem.Ty.J,some ``Sem.Ty.Z,
          some ``Sem.Ty.B,some ``Sem.Ty.S,some ``Sem.Ty.C] do return false
      rest := rest.getAppArgs[2]!
  unless ← scalarList params.getAppArgs[2]! ``Sem.Ir.Param.ty do return false
  unless ← scalarList (← mkAppM ``Sem.Ir.Method.locals #[method]) ``Sem.Ir.Local.ty do return false
  let fields ← reduce (← mkAppM ``Sem.fieldsOf #[doc,ty.appArg!])
  unless fields.isAppOfArity ``Option.some 2 do return false
  let mut rest := fields.appArg!
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then return true
    unless rest.isAppOfArity ``List.cons 3 do return false
    let field ← reduce (← mkAppM ``Prod.snd #[rest.getAppArgs[1]!])
    let ty ← reduce (← mkAppM ``Sem.Ir.Field.ty #[field])
    unless ty.getAppFn.constName? ∈ [some ``Sem.Ty.I,some ``Sem.Ty.J,some ``Sem.Ty.Z,
        some ``Sem.Ty.B,some ``Sem.Ty.S,some ``Sem.Ty.C] do return false
    rest := rest.getAppArgs[2]!

private def finish (c : Context) (arguments : Array Argument) (current hApply front hFront : Expr) : TacticM Unit := do
  let goal ← getMainGoal
  goal.withContext do
    let done ← mkAppM ``Sem.Tv.input_result
      #[current,c.doc,c.method,c.entry,mkNatLit arguments.size,c.result,hApply]
    let hlength ← mkAppM ``And.left #[done]
    let hmodel ← mkAppM ``And.right #[done]
    finishWith c arguments front hFront hlength (some hmodel) .both
where
  finishWith (c : Context) (arguments : Array Argument) (front hFront hlength : Expr)
      (hmodel : Option Expr) (sem : EntrySem) : TacticM Unit := do (← getMainGoal).withContext do
    let eargs ← mkAppM ``Sem.Entry.args #[c.entry]
    let hargs ← mkAppM ``Sem.Tv.args_done #[eargs,front,mkNatLit arguments.size,hFront,hlength]
    let (locals,binding) ← bind c arguments
    let run ← match sem with
      | .method calls given bound =>
        mkAppM ``Sem.Tv.Reference.method_reference_bound
          #[c.doc,calls,c.method,c.entry,front,given,locals,hargs,bound,binding]
      | _ =>
        mkAppM ``Sem.Tv.run_reference_bound
          #[c.doc,c.id,c.method,c.entry,front,locals,c.lookup,hargs,binding]
    -- Reuse an already checked hint; a node that needs the global
    -- certificate builds it there and stops with its own line on failure.
    let ctor ← reduce (← mkAppM ``Sem.isCtor #[c.method])
    let scalarCtor ← if ctor.isConstOf ``Bool.true then scalarConstructor c.doc c.method else pure false
    let layout ← if scalarCtor then pure none else ValueGraph.cached? c.doc
    let mut receiver ← mkAppOptM ``Option.none #[some (mkConst ``Nat)]
    let mut constructorData : Option (Expr × Expr × Expr) := none
    if ctor.isConstOf ``Bool.true then
      let fact ← mkAppM ``Sem.Tv.ctor_receiver #[c.doc,c.id,c.entry,c.method,
        ← DocumentFacts.proof (← mkAppM ``Sem.Tv.method_of_findMethod #[c.lookup]),← ClassFacts.refl ctor,c.constructor]
      let fields ← unpack fact
      (receiver,constructorData) ← (← getMainGoal).withContext do
        let receiver ← mkAppM ``Option.some #[fields[0]!]
        let _ ← note `tv_ctor_fields fields[1]!
        let actual ← (← getMainGoal).withContext do unpack fields[1]!
        let payload ← (← getMainGoal).withContext do unpack actual[1]!
        (← getMainGoal).withContext do
          let received ← mkAppM ``And.left #[payload[1]!]
          let _ ← note `tv_receiver_sound (← mkAppM ``Sem.Tv.receiver_sound_some
            #[c.method,c.entry,fields[0]!,← ClassFacts.refl ctor,received])
          let a := arguments[0]!
          let some abstraction := a.abstraction | throwError "constructor receiver has no decoded row"
          let (ready,_) ← ReadinessGraph.constructor c.doc (← mkAppM ``Sem.Entry.heap #[c.entry])
            c.typed a.value a.model abstraction
          (← getMainGoal).withContext do
            let ready ← mkAppM ``Sem.Tv.ctor_ready_at #[c.doc,c.entry,a.value,fields[0]!,a.atEntry,received,ready]
            return (receiver,some (fields[0]!,received,ready))
    if let some hmodel := hmodel then
      let _ ← note `tv_entry_model hmodel
    let _ ← note `tv_entry_args hargs
    let _ ← note `tv_entry_run run
    let _ ← note `tv_entry_method (← mkAppM ``Sem.Tv.method_of_findMethod #[c.lookup])
    if let some layout := layout then
      let _ ← note `tv_value_layout layout
    (← getMainGoal).withContext do
      let ordinary ← forest c arguments receiver
      let complete ← if let some (n,received,ready) := constructorData then
          insertReceiver c arguments n received ready ordinary
        else pure ordinary
      let forest ← note `tv_entry_forest complete
      heapState c arguments front hargs forest constructorData
    if let .both := sem then
      -- Both directions are rewritten together, then the entry's views are
      -- decoded once for both.
      (← getMainGoal).withContext do
        evalTactic (← `(tactic| rw [$(mkIdent `tv_entry_run):ident, ← $(mkIdent `tv_entry_model):ident]))
      views c arguments
      unless c.singleDirection do
        let directions ← (← getMainGoal).apply (mkConst ``And.intro)
        setGoals directions
    else
      (← getMainGoal).withContext do
        evalTactic (← `(tactic| rw [$(mkIdent `tv_entry_run):ident]))
      views c arguments

private partial def decode (c : Context) (arguments : Array Argument)
    (current hApply front hFront : Expr) : TacticM Unit := do
  (← getMainGoal).withContext do
    let type ← whnf (← inferType current)
    if type.isForall && type.bindingDomain!.isConstOf ``Unit then
      return ← decode c arguments (mkApp current (mkConst ``Unit.unit)) hApply front hFront
    unless type.isForall do return ← finish c arguments current hApply front hFront
    let index := arguments.size
    let i := mkNatLit index
    let params ← mkAppM ``Sem.ordinaryParams #[c.method]
    let selection ← mkAppM ``getElem? #[params,i]
    let selected ← reduce selection
    unless selected.isAppOfArity ``Option.some 2 do throwError "missing descriptor at entry argument {index}"
    let param := selected.appArg!
    let hp ← reflAs selection (← mkAppM ``Option.some #[param])
    let ty ← mkAppM ``Sem.Ir.Param.ty #[param]
    let tyValue ← reduce ty
    let tag := tyValue.getAppFn.constName!.getString!
    let inst ← functionInstance hApply
    if tag ∈ ["I","J","Z","B","S","C"] then
      let decoder ← mkAppOptM (Name.str `Sem.Tv ("input_" ++ tag ++ "_at"))
        #[some inst[1]!,some inst[3]!,some current]
      let fields ← unpack (mkAppN decoder
        #[c.doc,c.method,c.entry,i,param,c.result,hp,← ClassFacts.refl ty,hApply])
      let model := fields[0]!
      let facts ← unpack fields[1]!
      (← getMainGoal).withContext do
        let value := (← inferType facts[0]!).getAppArgs[2]!.appArg!
        let accepted ← mkAppM ``Sem.accepts #[c.doc,← mkAppM ``Sem.Entry.heap #[c.entry],ty,value]
        let accepted ← reflAs accepted (mkConst ``Bool.true)
        advance c arguments current front hFront
          {index,param,value,model,selected := hp,atEntry := facts[0]!,accepted} facts[1]!
    else
      unless tag ∈ ["arr","cls"] do throwError "unsupported entry descriptor {tag}"
      let decoder ← mkAppOptM ``Sem.Tv.input_reference
        #[some inst[0]!,some inst[1]!,some inst[2]!,some inst[3]!,some current]
      let raw ← unpack (mkAppN decoder #[c.doc,c.method,c.entry,i,param,c.result,hp,hApply])
      let models ← unpack raw[1]!
      let gets ← unpack models[1]!
      let accepts ← unpack gets[1]!
      let abstracts ← unpack accepts[1]!
      let a : Argument :=
        {index,param,value := raw[0]!,model := models[0]!,selected := hp,atEntry := gets[0]!,
          accepted := accepts[0]!,abstraction := some abstracts[0]!}
      let nullable ← reduce (← mkAppM ``Sem.Ir.Param.nullable #[param])
      if nullable.isConstOf ``Bool.true then
        nullableAdvance c arguments current front hFront a abstracts[1]!
      else
        advance c arguments current front hFront a abstracts[1]!
where
  nullableAdvance (c : Context) (arguments : Array Argument) (current front hFront : Expr)
      (a : Argument) (next : Expr) : TacticM Unit := withMainContext do
    let heap ← mkAppM ``Sem.Entry.heap #[c.entry]
    let ty ← mkAppM ``Sem.Ir.Param.ty #[a.param]
    let reference ← mkAppM ``Sem.Ty.isRef #[ty]
    let fields ← unpack (← mkAppM ``Sem.Tv.accepts_reference
      #[c.doc,heap,ty,a.value,← reflAs reference (mkConst ``Bool.true),a.accepted])
    let (sub,goal) ← substEq (← getMainGoal) fields[1]!.fvarId!
    let branches ← goal.cases (sub.apply fields[0]!).fvarId!
    let mut pending : List MVarId := []
    for branch in branches do
      setGoals [branch.mvarId]
      branch.mvarId.withContext do
        let f := fun e => branch.subst.apply (sub.apply e)
        let c := mapContext f c
        let arguments := arguments.map (mapArgument f)
        let a := mapArgument f a
        let current := f current
        let front := f front
        let hFront := f hFront
        let next := f next
        let row := a.abstraction.get!
        let app := (← inferType row).getAppArgs[1]!.getAppArgs
        if branch.ctorName == some ``Option.none then
          let modelTy ← whnf (← inferType a.model)
          unless modelTy.isAppOfArity ``Option 1 do throwError "nullable reference has no optional model"
          let nul ← mkAppOptM ``Sem.Abs.nul #[some modelTy,some app[1]!]
          let none ← mkAppOptM ``Option.none #[some modelTy.appArg!]
          let empty ← mkAppM ``Option.some #[none]
          let nullEq ← note `tv_nullable_null (← mkAppM ``Sem.Tv.nullable_null
            #[c.doc,app[3]!,app[6]!,a.model,← reflAs nul empty,row])
          let (sub,goal) ← substEq (← getMainGoal) nullEq.fvarId!
          setGoals [goal]
          goal.withContext do
            advance (mapContext sub.apply c) (arguments.map (mapArgument sub.apply))
              (sub.apply current) (sub.apply front) (sub.apply hFront)
              (mapArgument sub.apply a) (sub.apply next)
        else
          let strict ← mkAppM ``Sem.Tv.nullable_nonnull
            #[c.doc,app[3]!,branch.fields[0]!,app[6]!,a.model,row]
          advance c arguments current front hFront {a with abstraction := some strict} next

      pending := pending ++ (← getGoals)
    setGoals pending

  advance (c : Context) (arguments : Array Argument) (current front hFront : Expr)
      (a : Argument) (next : Expr) : TacticM Unit := do
    (← getMainGoal).withContext do
      let values := (arguments.push a).toList.map (·.value)
      let newFront ← mkListLit (mkConst ``Sem.Val) values
      let args ← mkAppM ``Sem.Entry.args #[c.entry]
      let hp ← mkAppM ``Sem.Tv.args_next #[args,front,mkNatLit a.index,a.value,hFront,a.atEntry]
      decode c (arguments.push a) (mkApp current a.model) next newFront hp

/-- Both ordinary and recursive entries transport the original application
hypothesis with the same named method selection, instead of conversion. -/
def selectedApplication (doc id method model entry result lookup applied : Expr) : MetaM Expr := do
  let selected ← DocumentFacts.proof (← mkAppM ``Sem.Tv.method_of_findMethod #[lookup])
  mkAppM ``Sem.Tv.application_selected #[doc,id,method,model,entry,result,selected,applied]

/-- Decode a universally quantified pair of directional simulations. The
callee builder and the public theorem use the same descriptor/forest checks;
the caller continuation is never part of this certificate. -/
def buildSimulations (goal : MVarId) (doc id method model words lookupProof : Expr)
    (singleDirection := false) : TacticM Unit := goal.withContext do
  let (ids,body) ← goal.introN 6
    [`tv_entry,`tv_assumes,`tv_constructor,`tv_heap_typed,`tv_result,`tv_application]
  let fields := ids.map mkFVar
  setGoals [body]
  body.withContext do
    let c : Context := {
      doc,id,method,words,model
      entry := fields[0]!
      result := fields[4]!
      lookup := lookupProof
      assumptions := fields[1]!
      constructor := fields[2]!
      typed := fields[3]!
      singleDirection }
    let hApply ← selectedApplication doc id method model c.entry c.result lookupProof fields[5]!
    let args ← mkAppM ``Sem.Entry.args #[c.entry]
    let front ← mkListLit (mkConst ``Sem.Val) []
    let taken ← mkAppM ``List.take #[mkNatLit 0,args]
    decode c #[] model hApply front (← ClassFacts.refl taken)

/-- One ordinary argument of a recursive method's induction point: its raw
value and model, with the facts the decoder reads from a model application. -/
structure RowArgument where
  value : Expr
  model : Expr
  atEntry : Expr
  accepted : Expr
  row : Expr
  deriving Inhabited

/-- Prepare one direction of a recursive method's induction point from its
explicit argument facts, as `buildSimulations` prepares both directions from a
model application. A scalar's raw value is read from its accepted row. -/
def buildFromRows (goal : MVarId) (doc id method model words lookupProof entry assumptions constructor typed : Expr)
    (rows : Array RowArgument) (length : Expr) (sem : EntrySem) : TacticM Unit := goal.withContext do
  setGoals [goal]
  let c : Context := {
    doc,id,method,words,model,entry,result := model,lookup := lookupProof,assumptions,constructor,typed}
  let args ← mkAppM ``Sem.Entry.args #[entry]
  let heap ← mkAppM ``Sem.Entry.heap #[entry]
  let params ← mkAppM ``Sem.ordinaryParams #[method]
  let someFn := mkApp (mkConst ``Option.some [Level.zero]) (mkConst ``Sem.Val)
  let mut arguments : Array Argument := #[]
  let mut front ← mkListLit (mkConst ``Sem.Val) []
  let mut hFront ← ClassFacts.refl (← mkAppM ``List.take #[mkNatLit 0,args])
  for i in [:rows.size] do
    let r := rows[i]!
    let selection ← mkAppM ``getElem? #[params,mkNatLit i]
    let selected ← reduce selection
    unless selected.isAppOfArity ``Option.some 2 do throwError "missing descriptor at entry argument {i}"
    let param := selected.appArg!
    let hp ← reflAs selection (← mkAppM ``Option.some #[param])
    let ty ← mkAppM ``Sem.Ir.Param.ty #[param]
    let tag := (← reduce ty).getAppFn.constName!.getString!
    let a : Argument ← if tag ∈ ["I","J","Z","B","S","C"] then do
        let lhs := (← inferType r.row).getAppArgs[1]!.getAppArgs
        let hv ← mkAppM (Name.str `Sem.Tv.Reference ("entry_value_" ++ tag))
          #[doc,heap,lhs[4]!,lhs[6]!,r.value,r.model,r.accepted,r.row]
        let value := (← inferType hv).getAppArgs[2]!
        let atEntry ← mkEqTrans r.atEntry (← mkCongrArg someFn hv)
        let accepted ← reflAs (← mkAppM ``Sem.accepts #[doc,heap,ty,value]) (mkConst ``Bool.true)
        pure {index := i,param,value,model := r.model,selected := hp,atEntry,accepted}
      else
        unless tag ∈ ["arr","cls"] do throwError "unsupported entry descriptor {tag}"
        let row : Argument := {index := i,param,value := r.value,model := r.model,selected := hp,atEntry := r.atEntry,accepted := r.accepted}
        pure {row with abstraction := some r.row}
    hFront ← mkAppM ``Sem.Tv.args_next #[args,front,mkNatLit i,a.value,hFront,a.atEntry]
    arguments := arguments.push a
    front ← mkListLit (mkConst ``Sem.Val) (arguments.toList.map (·.value))
  finish.finishWith c arguments front hFront length none sem

/-- Decode a model application into one uniform row per ordinary argument
(raw value, model, position, acceptance and abstraction), its length and the
applied model's equation with the result. Scalars use the same row form. -/
partial def decodeApplication (doc method entry model hApply : Expr) :
    TacticM (Array RowArgument × Expr × Expr) := do
  let rec go (current hApply : Expr) (rows : Array RowArgument) : TacticM (Array RowArgument × Expr × Expr) := do
    (← getMainGoal).withContext do
      let type ← whnf (← inferType current)
      if type.isForall && type.bindingDomain!.isConstOf ``Unit then
        return ← go (mkApp current (mkConst ``Unit.unit)) hApply rows
      let i := rows.size
      unless type.isForall do
        let done ← mkAppM ``Sem.Tv.input_result #[current,doc,method,entry,mkNatLit i,
          (← inferType hApply).getAppArgs[2]!.appArg!,hApply]
        return (rows,← mkAppM ``And.left #[done],← mkAppM ``And.right #[done])
      let params ← mkAppM ``Sem.ordinaryParams #[method]
      let selection ← mkAppM ``getElem? #[params,mkNatLit i]
      let selected ← reduce selection
      unless selected.isAppOfArity ``Option.some 2 do throwError "missing descriptor at entry argument {i}"
      let param := selected.appArg!
      let hp ← reflAs selection (← mkAppM ``Option.some #[param])
      let inst ← functionInstance hApply
      let decoder ← mkAppOptM ``Sem.Tv.input_reference
        #[some inst[0]!,some inst[1]!,some inst[2]!,some inst[3]!,some current]
      let result := (← inferType hApply).getAppArgs[2]!.appArg!
      let raw ← unpack (mkAppN decoder #[doc,method,entry,mkNatLit i,param,result,hp,hApply])
      let models ← (← getMainGoal).withContext do unpack raw[1]!
      let gets ← (← getMainGoal).withContext do unpack models[1]!
      let accepts ← (← getMainGoal).withContext do unpack gets[1]!
      let abstracts ← (← getMainGoal).withContext do unpack accepts[1]!
      let row : RowArgument := {value := raw[0]!,model := models[0]!,atEntry := gets[0]!,accepted := accepts[0]!,row := abstracts[0]!}
      go (mkApp current models[0]!) abstracts[1]! (rows.push row)
  go model hApply #[]

/-- An entry's bound locals and their binding, from its argument rows, with
the entry's argument list equation. -/
def bindRows (doc id method entry : Expr) (rows : Array RowArgument) (length : Expr) :
    MetaM (Expr × Expr × Expr) := do
  let c : Context := {doc,id,method,words := default,model := default,entry,result := default,lookup := default,assumptions := default,constructor := default,typed := default}
  let params ← mkAppM ``Sem.ordinaryParams #[method]
  let mut arguments : Array Argument := #[]
  for i in [:rows.size] do
    let r := rows[i]!
    let selection ← mkAppM ``getElem? #[params,mkNatLit i]
    let selected ← reduce selection
    unless selected.isAppOfArity ``Option.some 2 do throwError "missing descriptor at entry argument {i}"
    let hp ← reflAs selection selected
    let a : Argument := {index := i,param := selected.appArg!,value := r.value,model := r.model,selected := hp,atEntry := r.atEntry,accepted := r.accepted}
    arguments := arguments.push a
  let args ← mkAppM ``Sem.Entry.args #[entry]
  let mut front ← mkListLit (mkConst ``Sem.Val) []
  let mut hFront ← ClassFacts.refl (← mkAppM ``List.take #[mkNatLit 0,args])
  for i in [:arguments.size] do
    let a := arguments[i]!
    hFront ← mkAppM ``Sem.Tv.args_next #[args,front,mkNatLit i,a.value,hFront,a.atEntry]
    front ← mkListLit (mkConst ``Sem.Val) ((arguments.extract 0 (i+1)).toList.map (·.value))
  let hargs ← mkAppM ``Sem.Tv.args_done #[args,front,mkNatLit arguments.size,hFront,length]
  let (locals,binding) ← bind c arguments
  return (locals,binding,hargs)

/-- Transport the unchanged signature body through the named method
selection. The conclusion is the original public check, without conversion
that would repeat the closed document lookup at each use. -/
theorem signature_selected (doc : Sem.Ir.Doc) (id : String) (method : Sem.Ir.Method)
    (writes : List Nat) (words : List Sem.Word) (sig : List Sem.Descr × List Sem.Descr)
    (selected : Sem.method doc id = some method)
    (checked : Sem.sigOkMethod doc method writes words sig = true) :
    Sem.sigOk doc id writes words sig = true := by
  unfold Sem.sigOk
  rw [selected]
  exact checked

def signatureEquation (query lookup method : Expr) : MetaM Expr := do
  unless query.isAppOfArity ``Sem.sigOk 5 do throwError "expected a signature check"
  let a := query.getAppArgs
  let selected ← DocumentFacts.proof (← mkAppM ``Sem.Tv.method_of_findMethod #[lookup])
  let check ← mkAppM ``Sem.sigOkMethod #[a[0]!,method,a[2]!,a[3]!,a[4]!]
  let checked ← ClassFacts.eq check (mkConst ``Bool.true)
  DocumentFacts.proof (← mkAppM ``signature_selected #[a[0]!,a[1]!,method,a[2]!,a[3]!,a[4]!,selected,checked])

/-- Prepare the public theorem's preservation and two simulation goals.
This is the entry component for the production walk, with no assumed body
certificate. Constructor readiness is checked through its complete reader. -/
def build (goal : MVarId)
    (simulations : Option (MVarId → Expr → Expr → Expr → Expr → Expr → Expr → Expr → TacticM Unit) := none) :
    TacticM Unit := goal.withContext do
  let target := (← goal.getType).consumeMData
  unless target.isAppOfArity ``Sem.tv 7 do throwError "expected Sem.tv"
  let a := target.getAppArgs
  let doc := a[1]!
  let id := a[2]!
  let model := a[4]!
  let writes := a[5]!
  let words := a[6]!
  let lookup ← mkAppM ``Sem.findMethod #[doc,id]
  let selected ← MethodLookup.value doc id
  unless selected.isAppOfArity ``Option.some 2 do throwError "method not found"
  let record ← reduce selected.appArg!
  unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "method refused"
  let method ← reduce record.appArg!
  let expected ← mkAppM ``Option.some #[← mkAppM ``Sem.Ir.MethodRecord.lifted #[method]]
  let some lookupProof ← MethodLookup.checked? doc id expected |
    throwError "reference entry selection disagrees with its method"
  unless ← isDefEq (← inferType lookupProof) (← mkEq lookup expected) do
    throwError "reference entry selection has a different method"
  let gs ← children goal (← mkAppM ``Sem.Tv.Reference.tv_of_entry_simulations #[doc,id,model,writes,words]) 4
  let signature ← gs[0]!.getType
  let check := signature.getAppArgs[1]!
  try
    gs[0]!.assign (← signatureEquation check lookupProof method)
  catch err =>
    if err.isMaxHeartbeat || err.isMaxRecDepth then throw err
    throwError "reference signature metadata mismatch"
  if ← PreparedRoutes.enabled doc then
    let total ← TotalEntry.get (← gs[1]!.getType) doc id model
    gs[1]!.assign total
  else
    TotalEntry.build gs[1]! doc id method model words lookupProof
  match simulations with
  | some prove =>
    prove gs[3]! doc id method model writes words lookupProof
    setGoals [gs[2]!]
  | none =>
    buildSimulations gs[3]! doc id method model words lookupProof
    setGoals (gs[2]! :: (← getGoals))

elab "achates_tv_reference_entry" : tactic => withoutRecover <| Lean.Elab.Term.withoutErrToSorry do
  build (← getMainGoal)

end AchatesProof.Tv.EntryGraph
