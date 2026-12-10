import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.CallBorrowed
import AchatesProof.Tv.ReadsNil
import AchatesProof.Tv.ReferenceFrame
import AchatesProof.Tv.BoundaryRows
import AchatesProof.Tv.StaticFrame
import AchatesProof.Tv.StaticContext
import AchatesProof.Tv.CallSlotInput
import AchatesProof.Tv.NodeReader
import AchatesProof.Tv.ImmutableGraph

/-! Construct a reference callee's actual descriptor entry from indexed
caller views. Every argument is narrowed and accepted before it is decoded;
model equality never supplies a heap identity or a forest occurrence. -/
namespace AchatesProof.Tv.ReferenceCallInput
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e
private def key (e : Expr) : Expr := e.consumeMData

private def reflAs (term value : Expr) : MetaM Expr := do
  ClassFacts.eq term value

private def truth (term : Expr) : MetaM Expr := reflAs term (mkConst ``Bool.true)

private def referenceIdentity (views : BoundaryRows.Views) (raw : Expr) : MetaM Expr := do
  let canonical ← reduce raw
  if canonical.isAppOfArity ``Sem.Val.ref 1 then
    let address ← reduce canonical.appArg!
    let canonical ← mkAppM ``Sem.Val.ref #[address]
    return mkExpectedPropHint (← ClassFacts.refl canonical) (← mkEq raw canonical)
  if let some view := views.objects[key raw]? then return ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
  if let some view := views.arrays[key raw]? then return ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
  if let some same := views.equations[key raw]? then
    let t := (← inferType same).getAppArgs
    let value ← reduce t[2]!
    if value.isAppOfArity ``Sem.Val.ref 1 then
      unless ← isDefEq t[1]! raw do throwError "call identity equation has a different raw value"
      return same
  throwError "call receiver has no actual nonnull identity"

private def identity (views : BoundaryRows.Views) (raw : Expr) : MetaM Expr := do
  let same ← referenceIdentity views raw
  let value ← reduce (← inferType same).getAppArgs[2]!
  unless (← reduce value.appArg!).isAppOfArity ``Option.some 2 do
    throwError "call receiver identity is not proved nonnull"
  return same

private def address (identity : Expr) : MetaM Expr := do
  let type ← inferType identity
  unless type.isAppOfArity ``Eq 3 do throwError "call receiver has no raw identity equation"
  let raw ← reduce type.getAppArgs[2]!
  unless raw.isAppOfArity ``Sem.Val.ref 1 do throwError "call receiver identity is not a reference"
  let address ← reduce raw.appArg!
  unless address.isAppOfArity ``Option.some 2 do throwError "call receiver identity is null"
  return address.appArg!

private def atRaw (value view : Expr) (array : Bool) : MetaM Expr := do
  let a := (← inferType view).getAppArgs
  if ← isDefEq value a[if array then 4 else 1]! then return view
  let canonical ← mkAppM (if array then ``Sem.Tv.ArrayFacts.at_identity else ``Sem.Tv.ObjectFacts.at_identity) #[view]
  let raw := (← inferType canonical).getAppArgs[if array then 4 else 1]!
  unless ← isDefEq value raw do throwError "call input view has a different raw identity"
  return canonical

private def tagAtHeap (view heap : Expr) (views : BoundaryRows.Views) : MetaM Expr := do
  let ownHeap := (← inferType view).getAppArgs[0]!
  if ← isDefEq ownHeap heap then return view
  for domain in views.heapDomains do
    let t ← inferType domain
    if t.isAppOfArity ``Sem.Tv.DomainExtends 2 then
      if ← isDefEq t.getAppArgs[0]! ownHeap then
        if ← isDefEq t.getAppArgs[1]! heap then
          return ← mkAppM ``Sem.Tv.Tagged.domain #[view,domain]
  throwError "node call argument needs its current heap-domain certificate"

/-- Check descriptor acceptance at the actual argument identity, including
canonical aliases introduced by an earlier field or array-element read. -/
def accepted (doc heap ty value : Expr) (views : BoundaryRows.Views)
    (restrictions : Std.HashMap Expr NodeReader.Restriction := {}) : MetaM Expr := do
  let heap ← reduce heap
  let ty ← reduce ty
  let term ← mkAppM ``Sem.accepts #[doc,heap,ty,value]
  if let some proof := views.equations[key term]? then
    if ← isDefEq (← inferType proof) (← mkEq term (mkConst ``Bool.true)) then return proof
  if ty.isAppOfArity ``Sem.Ty.cls 1 then
    if let some view := views.objects[key value]? then
      let view ← atRaw value view false
      let t := (← inferType view).getAppArgs
      let declared ← mkAppM ``Option.isNone #[← mkAppM ``Sem.findClass #[doc,ty.appArg!]]
      let sub ← mkAppM ``Option.getD #[← mkAppM ``Sem.subclass #[doc,t[2]!,ty.appArg!],mkConst ``Bool.false]
      return ← mkAppM ``Sem.Tv.ObjectFacts.return_accepts
        #[view,doc,ty.appArg!,← reflAs declared (mkConst ``Bool.false),← truth sub]
    if let some view := views.tags[key value]? then
      let view ← tagAtHeap view heap views
      let restriction ← if restrictions.isEmpty then pure none
        else pure restrictions[(← NodeReader.modelKey view)]?
      return ← NodeReader.accepted view doc ty.appArg! restriction
  if ty.isAppOfArity ``Sem.Ty.arr 1 then
    if let some view := views.arrays[key value]? then
      let view ← atRaw value view true
      let t := (← inferType view).getAppArgs
      let shape ← mkAppM ``Option.isNone #[← mkAppM ``Sem.Ty.arrayShape #[ty]]
      let element ← if let some proof := views.equations[key t[7]!]?
          then do
            unless ← isDefEq (← inferType proof) (← mkEq t[7]! ty.appArg!) do
              throwError "call array has a different stored element tag"
            pure proof
          else reflAs t[7]! ty.appArg!
      return ← mkAppM ``Sem.Tv.ArrayFacts.return_accepts
        #[view,ty.appArg!,element,← reflAs shape (mkConst ``Bool.false)]
  truth term

structure Argument where
  param : Expr
  raw : Expr
  value : Expr
  narrowed : Expr
  accepted : Expr
  deriving Inhabited

/-- Carry each actual reference argument's descriptor check across the
callee's checked heap extension, retaining its canonical semantic spelling.
No fact-map scan or model-value comparison is needed. -/
def preserveAccepted (doc before after domain : Expr) (arguments : Array Argument)
    (equations : Std.HashMap Expr Expr) : MetaM (Std.HashMap Expr Expr) := do
  let mut equations := equations
  for argument in arguments do
    let ty ← reduce (← mkAppM ``Sem.Ir.Param.ty #[argument.param])
    unless (← reduce (← mkAppM ``Sem.Ty.isRef #[ty])).isConstOf ``Bool.true do continue
    let accepted ← mkAppM ``Sem.Tv.accepts_of_tags
      #[doc,before,after,ty,argument.value,domain,argument.accepted]
    let term ← mkAppM ``Sem.accepts #[doc,after,ty,← reduce argument.value]
    equations := equations.insert (key term)
      (mkExpectedPropHint accepted (← mkEq term (mkConst ``Bool.true)))
  return equations

private def arguments (doc state callee values : Expr) (views : BoundaryRows.Views)
    (restrictions : Std.HashMap Expr NodeReader.Restriction) :
    MetaM (Array Expr × Array Argument) := do
  let heap ← withTransparency .reducible <| whnf (← mkAppM ``Sem.St.heap #[state])
  let mut params ← mkAppM ``Sem.Ir.Method.params #[callee]
  let mut values := values
  let mut all := #[]
  let mut args := #[]
  repeat
    params ← reduce params
    if params.isAppOf ``List.nil then break
    unless params.isAppOfArity ``List.cons 3 do throwError "invalid callee parameters"
    let param := params.getAppArgs[1]!
    all := all.push param
    let kind ← reduce (← mkAppM ``Sem.Ir.Param.kind #[param])
    if kind.isConstOf ``Sem.Ir.ParamKind.ordinary then
      values ← reduce values
      unless values.isAppOfArity ``List.cons 3 do throwError "too few call arguments"
      let raw := values.getAppArgs[1]!
      let ty ← mkAppM ``Sem.Ir.Param.ty #[param]
      let term ← mkAppM ``Sem.narrow #[ty,raw]
      let narrowed ← reduce term
      let (value,hn) ← if narrowed.isAppOfArity ``Option.some 2 then
          pure (← reduce narrowed.appArg!,← ClassFacts.refl term)
        else do
          let ht ← truth (← mkAppM ``Sem.Ty.isRef #[ty])
          let checked ← accepted doc heap ty raw views restrictions
          pure (raw,← mkAppM ``Sem.Tv.call_narrow_accepted_reference #[doc,heap,ty,raw,ht,checked])
      args := args.push {param,raw,value,narrowed := hn,accepted := ← accepted doc heap ty value views restrictions}
      values := values.getAppArgs[2]!
    else unless kind.isConstOf ``Sem.Ir.ParamKind.marker do throwError "unsupported callee parameter kind"
    params := params.getAppArgs[2]!
  unless (← reduce values).isAppOf ``List.nil do throwError "too many call arguments"
  return (all,args)

private def binding (doc heap : Expr) (params : Array Expr) (args : Array Argument) :
    MetaM (Expr × Expr) := do
  let mut ps ← mkListLit (mkConst ``Sem.Ir.Param) []
  let mut vs ← mkListLit (mkConst ``Sem.Val) []
  let pairType ← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]
  let mut locals ← mkListLit pairType []
  let mut proof ← mkAppM ``Sem.Tv.call_bind_nil #[doc,heap]
  let mut index := args.size
  for p in params.reverse do
    let kind ← mkAppM ``Sem.Ir.Param.kind #[p]
    if (← reduce kind).isConstOf ``Sem.Ir.ParamKind.marker then
      proof ← mkAppM ``Sem.Tv.call_bind_marker
        #[doc,heap,p,ps,vs,locals,← reflAs kind (mkConst ``Sem.Ir.ParamKind.marker),proof]
    else
      index := index-1
      let a := args[index]!
      proof ← mkAppM ``Sem.Tv.call_bind_cons
        #[doc,heap,p,ps,a.raw,a.value,vs,locals,
          ← reflAs kind (mkConst ``Sem.Ir.ParamKind.ordinary),a.narrowed,a.accepted,proof]
      vs ← mkAppM ``List.cons #[a.raw,vs]
      locals ← mkAppM ``List.cons #[← mkAppM ``Prod.mk #[← mkAppM ``Sem.Ir.Param.name #[p],a.value],locals]
    ps ← mkAppM ``List.cons #[p,ps]
  return (locals,proof)

private partial def listAll (values predicate : Expr) (item : Expr → MetaM Expr) : MetaM Expr := do
  let values ← reduce values
  if values.isAppOf ``List.nil then return ← mkAppM ``Sem.Tv.call_all_nil #[predicate]
  unless values.isAppOfArity ``List.cons 3 do throwError "call arguments are not a finite list"
  let value ← reduce values.getAppArgs[1]!
  let rest := values.getAppArgs[2]!
  return ← mkAppM ``Sem.Tv.call_all_cons #[predicate,value,rest,← item value,← listAll rest predicate item]

private partial def readMember (slot slots : Expr) : MetaM Expr := do
  let slots ← reduce slots
  unless slots.isAppOfArity ``List.cons 3 do
    throwError "callee read slot is absent from its caller's read set"
  let a := slots.getAppArgs
  if ← isDefEq slot a[1]! then
    return mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Sem.FieldKey,slot,a[2]!]
  return ← mkAppM ``List.mem_cons_of_mem #[a[1]!,← readMember slot a[2]!]

/-- Prepare once for a callee/caller pair, before walking their call sites.
The node builders consume this checked certificate without scanning bodies. -/
def prepareReads (doc id caller : Expr) (readSet : Option Expr := none) : MetaM Expr := do
  let id ← reduce id
  let caller ← reduce caller
  if id == caller then
    return ← mkAppM ``Sem.Tv.read_subset_self #[doc,id]
  if let some empty ← ReadsNil.proof? doc id then
    if let some supplied := readSet then
      unless ← isDefEq supplied (← mkListLit (mkConst ``Sem.FieldKey) []) do
        throwError "callee read-set hint disagrees"
    -- The document equation is already named. This generic implication
    -- performs no document reduction and needs no new auxiliary theorem.
    return ← mkAppM ``Sem.Tv.read_subset_of_nil #[doc,id,caller,empty]
  let (keys,indexed) ← ReadIndex.equation doc id
  if let some supplied := readSet then
    unless ← isDefEq supplied keys do throwError "callee read-set hint disagrees"
  let (callerKeys,callerIndexed) ← ReadIndex.equation doc caller
  let member ← withLocalDeclD `key (mkConst ``Sem.FieldKey) fun slot => do
    mkLambdaFVars #[slot] (← mkAppM ``List.Mem #[slot,callerKeys])
  let subset ← listAll keys member fun slot => readMember slot callerKeys
  DocumentFacts.proof (← mkAppM ``Sem.Tv.read_subset_index
    #[doc,id,caller,keys,callerKeys,indexed,callerIndexed,subset])

private def constructor (doc callee entry : Expr) (args : Array Argument)
    (views : BoundaryRows.Views) (forest : Expr) (roots : ReferenceFrame.Occurrences)
    (readSubset selected : Expr) (paths : ReferenceOrigin.Paths := {}) : MetaM Expr := do
  let id ← mkAppM ``Sem.Ir.Method.id #[callee]
  let ctor ← mkAppM ``Sem.isCtor #[callee]
  if (← reduce ctor).isConstOf ``Bool.false then
    return ← mkAppM ``Sem.Tv.callee_ordinary_entry
      #[doc,id,callee,entry,selected,← reflAs ctor (mkConst ``Bool.false)]
  unless args.size > 0 do throwError "constructor has no receiver argument"
  let raw := args[0]!.value
  let some (i,root) := roots[key raw]? | throwError "constructor receiver has no live root occurrence"
  let building ← mkAppM ``Sem.Tv.LiveRoot.building #[root]
  unless (← reduce building).isConstOf ``Bool.true do throwError "constructor receiver is not a building root"
  let some view := views.objects[key raw]? | throwError "constructor receiver has no object view"
  let v := (← inferType view).getAppArgs
  let f := (← inferType forest).getAppArgs
  let received ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
  let atIndex ← mkAppM ``getElem? #[f[6]!,mkNatLit i]
  let member ← mkAppM ``List.mem_of_getElem? #[← reflAs atIndex (← mkAppM ``Option.some #[root])]
  let others ← mkAppM ``List.drop #[mkNatLit 1,← mkAppM ``Sem.Entry.args #[entry]]
  let rootValue ← mkAppM ``Sem.Tv.LiveRoot.value #[root]
  let predicate := mkAppN (mkConst ``Sem.Tv.CtorArgSafe) #[doc,f[4]!,rootValue,v[3]!]
  let otherProof ← listAll others predicate fun value => do
    let scalar ← mkAppM ``Sem.Tv.scalarValue #[value]
    if (← reduce scalar).isConstOf ``Bool.true then
      return ← mkAppM ``Sem.Tv.ctorArg_scalar #[doc,f[4]!,rootValue,v[3]!,value,← truth scalar]
    let rootSafe := fun (j : Nat) (q : Expr) => do
      if i == j then throwError "constructor receiver occurs again in its arguments"
      let otherAt ← mkAppM ``getElem? #[f[6]!,mkNatLit j]
      mkAppM ``Sem.Tv.ctorArg_root
        #[forest,mkNatLit i,mkNatLit j,root,q,v[3]!,← ClassFacts.refl atIndex,← ClassFacts.refl otherAt,
          ← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,mkNatLit j]),← truth building,received]
    if let some (j,q) := roots[key value]? then return ← rootSafe j q
    -- A value below another root's occurrence, by its actual path.
    let some path := paths[key value]? <|> paths[key (← reduce value)]? |
      throwError "constructor argument has no live root occurrence"
    let p := (← inferType path).getAppArgs
    let some j ← getNatValue? (← reduce p[3]!) | throwError "constructor argument path has no literal occurrence"
    let safe ← rootSafe j p[4]!
    return ← mkAppM ``Sem.Tv.ctorArg_reached #[safe,← mkAppM ``Sem.Tv.RootPath.reached #[path]]
  let sub ← mkAppM ``Sem.subclass #[doc,v[2]!,← mkAppM ``Sem.methodClass #[callee]]
  let atReceiver ← mkAppM ``getElem? #[← mkAppM ``Sem.Entry.args #[entry],mkNatLit 0]
  mkAppM ``Sem.Tv.callee_ctorEntry_at
    #[forest,id,callee,entry,root,v[3]!,v[2]!,v[4]!,selected,← truth ctor,
      ← ClassFacts.refl (← mkAppM ``Sem.Entry.heap #[entry]),← ClassFacts.refl (← mkAppM ``Sem.Entry.statics #[entry]),
      member,← ClassFacts.refl atReceiver,← truth building,received,← mkAppM ``Sem.Tv.ObjectFacts.stored #[view],
      ← reflAs sub (← mkAppM ``Option.some #[mkConst ``Bool.true]),otherProof,readSubset]

structure Input where
  entry : Expr
  bound : Expr
  input : Expr
  applied : Expr
  ctor : Expr
  reads : Expr
  selected : Expr
  arguments : Array Argument
  rows : Array Expr := #[]
  receiver : Option Expr := none
  deriving Inhabited

/-- The listed words are proved on the narrowed, ordered entry. Owned
reference arguments still select their actual caller root occurrences. -/
def assumptions (doc callee words : Expr) (input : Input) (forest : Expr)
    (roots : ReferenceFrame.Occurrences) (views : BoundaryRows.Views)
    (paths : ReferenceOrigin.Paths) (typed : Option Expr) (layout : Option Expr)
    (constants : Option Expr := none) (slots : StaticContext.Cache := {})
    (emptyReads : Option Expr := none) (readSet : Option Expr := none) : TacticM Expr := do
  -- Keep read-set comparisons at the selected id. Leaving its record
  -- projection here can unfold the activation before the ids are compared.
  let id ← reduce (← mkAppM ``Sem.Ir.Method.id #[callee])
  let selected := input.selected
  let f := (← inferType forest).getAppArgs
  let entry := input.input
  let atArg := fun i => do mkAppM ``getElem? #[← mkAppM ``Sem.Entry.args #[entry],mkNatLit i]
  let atParam := fun i => do mkAppM ``getElem? #[← mkAppM ``Sem.ordinaryParams #[callee],mkNatLit i]
  let atRoot := fun i => mkAppM ``getElem? #[f[6]!,mkNatLit i]
  let heap ← ClassFacts.refl (← mkAppM ``Sem.Entry.heap #[entry])
  let statics ← ClassFacts.refl (← mkAppM ``Sem.Entry.statics #[entry])
  let predicate ← withLocalDeclD `word (mkConst ``Sem.Word) fun word => do
    mkLambdaFVars #[word] (← mkAppM ``Sem.read #[doc,id,word,entry])
  let slotAt := fun (i : Nat) => do
    let raw := input.arguments[i]!.value
    StaticContext.currentOrigin? slots forest raw
  let slotView := fun (i : Nat) => do
    let arg := input.arguments[i]!
    let some view := views.arrays[key arg.value]? <|> views.arrays[key (← reduce arg.value)]?
      | throwError "slot argument needs its actual array storage"
    let view ← atRaw arg.value view true
    let a := (← inferType view).getAppArgs
    let ty ← reduce (← mkAppM ``Sem.Ir.Param.ty #[arg.param])
    unless ty.isAppOfArity ``Sem.Ty.arr 1 do throwError "slot argument is not an array parameter"
    let tag := ty.appArg!
    let same ← if let some proof := views.equations[key a[7]!]?
        then do
          unless ← isDefEq (← inferType proof) (← mkEq a[7]! tag) do
            throwError "slot argument has a different element type"
          pure proof
        else reflAs a[7]! tag
    let scalar ← reflAs (← mkAppM ``Sem.Ty.isRef #[tag]) (mkConst ``Bool.false)
    return (view,← mkAppM ``Sem.Tv.ArrayFacts.scalarArray #[view,same,scalar])
  let mut immutableRows : Std.HashMap Expr Expr := {}
  if layout.isNone then
    if let some typed := typed then
      for row in input.rows do
        if let some proof ← ImmutableGraph.ofRow? doc f[4]! typed row then
          let a := (← inferType proof).getAppArgs
          immutableRows := immutableRows.insert (key (← reduce a[2]!)) proof
  -- Prefer the original sufficient layout route; otherwise use the actual reader.
  let immutableArg := fun (value : Expr) => do
    let some typed := typed | return none
    if layout.isNone then
      return immutableRows[key (← reduce value)]?
    let layout := layout.get!
    let some view := views.objects[key value]? | return none
    let view ← if ← isDefEq (← inferType view).getAppArgs[1]! value then pure view
      else mkAppM ``Sem.Tv.ObjectFacts.at_identity #[view]
    let o := (← inferType view).getAppArgs
    let valueClass ← mkAppM ``Sem.valueClass #[doc,o[2]!]
    let (valueClassValue,valueClassEq) ← ValueGraph.classEquation valueClass
    unless valueClassValue.isConstOf ``Bool.true do return none
    let immutable ← mkAppM ``Sem.Tv.ObjectFacts.immutableReach #[view,typed,layout,valueClassEq]
    unless ← isDefEq (← inferType immutable).getAppArgs[2]! value do return none
    return some immutable
  let disjointImmutable := fun (i j : Nat) (a b : Expr) => do
    let immutable ← match ← immutableArg a, ← immutableArg b with
      | some left, _ => some <$> mkAppOptM ``Or.inl #[none,some (← mkAppM ``Sem.Tv.ImmutableReach
          #[doc,f[4]!,b]),some left]
      | none, some right => some <$> mkAppOptM ``Or.inr #[some (← mkAppM ``Sem.Tv.ImmutableReach
          #[doc,f[4]!,a]),none,some right]
      | none, none => pure none
    immutable.mapM fun immutable => do
      mkAppM ``Sem.Tv.callee_disjoint_immutable
        #[id,entry,mkNatLit i,mkNatLit j,a,b,heap,← ClassFacts.refl (← atArg i),← ClassFacts.refl (← atArg j),immutable]
  listAll words predicate fun word => do
    let target ← mkAppM ``Sem.read #[doc,id,word,entry]
    if (← reduce target).isConstOf ``True then return mkConst ``True.intro
    if word.isConstOf ``Sem.Word.extractedConstants then
      let some proof := constants | throwError "callee constants need their current caller value agreement"
      return proof
    let a := word.getAppArgs
    unless a.size > 0 do throwError "callee word needs its boundary certificate"
    let some i ← getNatValue? (← reduce a[0]!) | throwError "callee word has no literal parameter"
    unless i < input.arguments.size do throwError "callee word names a missing parameter"
    let arg := input.arguments[i]!
    let raw ← reduce arg.value
    -- A monadic RHS of && is evaluated before the Boolean test in do
    -- notation. Inspect a reference argument before projecting its payload.
    let isNull ← if raw.isAppOfArity ``Sem.Val.ref 1 then
        pure ((← reduce raw.appArg!).isAppOf ``Option.none)
      else pure false
    if isNull then
      if word.isAppOf ``Sem.Word.nonnull then
        return ← mkAppM ``Sem.Tv.callee_null_nonnull
          #[doc,id,callee,entry,mkNatLit i,arg.param,selected,← ClassFacts.refl (← atParam i),
            ← ClassFacts.refl (← atArg i),← truth (← mkAppM ``Sem.Ir.Param.nullable #[arg.param])]
      if word.isAppOf ``Sem.Word.unshared then
        return ← mkAppM ``Sem.Tv.callee_null_unshared #[doc,id,entry,mkNatLit i,← ClassFacts.refl (← atArg i)]
      if word.isAppOf ``Sem.Word.disjoint then
        let some j ← getNatValue? (← reduce a[1]!) | throwError "callee disjoint word has no literal parameter"
        unless j < input.arguments.size do throwError "callee disjoint word names a missing parameter"
        return ← mkAppM ``Sem.Tv.callee_null_disjoint
          #[doc,id,entry,mkNatLit i,mkNatLit j,input.arguments[j]!.value,
            ← ClassFacts.refl (← atArg i),← ClassFacts.refl (← atArg j)]
    if word.isAppOf ``Sem.Word.inRange then
      return ← mkAppM ``Sem.Tv.callee_inRange
        #[doc,id,callee,entry,mkNatLit i,arg.param,arg.value,selected,
          ← ClassFacts.refl (← atParam i),mkConst ``True.intro,← ClassFacts.refl (← atArg i)]
    if let some origin ← slotAt i then
      let (view,scalar) ← slotView i
      if word.isAppOf ``Sem.Word.nonnull then
        return ← mkAppM ``Sem.Tv.callee_scalar_nonnull
          #[view,scalar,id,callee,entry,mkNatLit i,arg.param,selected,
            ← ClassFacts.refl (← atParam i),heap,← ClassFacts.refl (← atArg i)]
      if word.isAppOf ``Sem.Word.unshared then
        if let some empty := emptyReads then
          return ← mkAppM ``Sem.Tv.callee_scalar_unshared
            #[view,scalar,id,entry,mkNatLit i,heap,← ClassFacts.refl (← atArg i),empty]
        let some keys := readSet | throwError "scalar slot argument needs the callee's read-slot separation"
        let pred ← withLocalDeclD `key (mkConst ``Sem.FieldKey) fun key => do
          mkLambdaFVars #[key] (← mkAppM ``Sem.Tv.SlotNoReach #[f[4]!,f[5]!,key])
        let all ← listAll keys pred fun slotKey => do
          let slotKey ← reduce slotKey
          let some cert := slots.index[key slotKey]? | throwError "callee scalar read lost its slot certificate"
          let some anchor := slots.anchor | throwError "callee scalar read lost its entry anchor"
          let some same := slots.staticsEq | throwError "callee scalar read lost its statics frame"
          let current ← mkAppM ``Sem.Tv.StaticValue.current #[cert,anchor,forest,same]
          let v := (← inferType cert).getAppArgs
          let scalar ← reflAs (← mkAppM ``Sem.Ty.isRef #[← mkAppM ``Sem.FieldKey.ty #[slotKey]]) (mkConst ``Bool.false)
          mkAppM ``Sem.Tv.slot_no_reach
            #[doc,f[4]!,f[5]!,slotKey,v[4]!,← mkAppM ``And.left #[current],← mkAppM ``And.right #[current],scalar]
        let empty ← mkAppM ``Sem.Tv.callee_no_slots
          #[doc,id,entry,keys,(← ReadIndex.equation doc id).2,all]
        return ← mkAppM ``Sem.Tv.callee_scalar_unshared_no_slots
          #[view,scalar,id,entry,mkNatLit i,heap,← ClassFacts.refl (← atArg i),empty]
      if word.isAppOf ``Sem.Word.disjoint then
        let some j ← getNatValue? (← reduce a[1]!) | throwError "callee disjoint word has no literal parameter"
        unless j < input.arguments.size do throwError "callee disjoint word names a missing parameter"
        let other := input.arguments[j]!.value
        let some path := paths[key other]? <|> paths[key (← reduce other)]?
          | throwError "slot argument needs its other argument's actual root path"
        return ← mkAppM ``Sem.Tv.callee_slot_origin_disjoint
          #[forest,path,arg.value,origin,id,entry,mkNatLit i,mkNatLit j,heap,
            ← ClassFacts.refl (← atArg i),← ClassFacts.refl (← atArg j)]
      throwError "slot argument needs its checked boundary word"
    if word.isAppOf ``Sem.Word.disjoint then
      let some j ← getNatValue? (← reduce a[1]!) | throwError "callee disjoint word has no literal parameter"
      unless j < input.arguments.size do throwError "callee disjoint word names a missing parameter"
      if let some origin ← slotAt j then
        let _ ← slotView j
        let some path := paths[key arg.value]? <|> paths[key (← reduce arg.value)]?
          | throwError "slot argument needs its other argument's actual root path"
        let apart ← mkAppM ``Sem.Tv.callee_slot_origin_disjoint
          #[forest,path,input.arguments[j]!.value,origin,id,entry,mkNatLit j,mkNatLit i,heap,
            ← ClassFacts.refl (← atArg j),← ClassFacts.refl (← atArg i)]
        return ← mkAppM ``Sem.Tv.callee_disjoint_symm #[doc,id,entry,mkNatLit j,mkNatLit i,apart]
    if !roots.contains (key arg.value) then
      let some path := paths[key arg.value]? | throwError "callee word needs its argument's containing root path"
      let p := (← inferType path).getAppArgs
      if word.isAppOf ``Sem.Word.nonnull then
        let hr ← identity views arg.value
        let nonnull ← mkAppM ``Sem.Tv.call_reference_nonnull #[arg.value,← address hr,hr]
        return ← mkAppM ``Sem.Tv.callee_path_nonnull
          #[forest,path,id,callee,entry,mkNatLit i,arg.param,selected,← ClassFacts.refl (← atParam i),
            heap,← ClassFacts.refl (← atArg i),nonnull,
            ← reflAs (← mkAppM ``Sem.Tv.LiveRoot.building #[p[4]!]) (mkConst ``Bool.false)]
      if word.isAppOf ``Sem.Word.unshared then
        let some typed := typed | throwError "borrowed callee argument needs its typed caller heap"
        return ← mkAppM ``Sem.Tv.callee_path_unshared
          #[forest,path,id,entry,mkNatLit i,heap,statics,← ClassFacts.refl (← atArg i),typed,← (match layout with | some proof => pure proof | none => ValueGraph.buildLayout doc),input.reads]
      if word.isAppOf ``Sem.Word.disjoint then
        let some j ← getNatValue? (← reduce a[1]!) | throwError "callee disjoint word has no literal parameter"
        unless j < input.arguments.size do throwError "callee disjoint word names a missing parameter"
        let some other := paths[key input.arguments[j]!.value]?
          | throwError "callee disjoint word needs its other containing root path"
        let q := (← inferType other).getAppArgs
        if let some proof ← disjointImmutable i j arg.value input.arguments[j]!.value then return proof
        if ← isDefEq p[3]! q[3]! then throwError "callee disjoint arguments resolve to the same root occurrence"
        return ← mkAppM ``Sem.Tv.callee_path_disjoint
          #[forest,path,other,id,entry,mkNatLit i,mkNatLit j,heap,
            ← ClassFacts.refl (← atArg i),← ClassFacts.refl (← atArg j),
            ← mkDecideProof (← mkAppM ``Ne #[p[3]!,q[3]!])]
      throwError "callee word needs its borrowed-argument boundary certificate"
    let some (rindex,r) := roots[key arg.value]? | throwError "callee word needs its argument's root occurrence"
    let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl (← atRoot rindex)]
    if word.isAppOf ``Sem.Word.nonnull then
      -- A building receiver, once its own non-nullable reference fields hold references.
      if (← reduce (← mkAppM ``Sem.Tv.LiveRoot.building #[r])).isConstOf ``Bool.true then
        let some view := views.objects[key arg.value]? | throwError "building receiver argument needs its object view"
        let o := (← inferType view).getAppArgs
        let check ← mkAppM ``Sem.Tv.fieldsNonnull #[doc,o[2]!,o[4]!]
        let value ← withConfig (fun cfg => {cfg with zetaDelta := true}) <| reduce check
        unless value.isConstOf ``Bool.true do
          throwError "building receiver argument has an unassigned non-nullable field"
        return ← mkAppM ``Sem.Tv.callee_nonnull_building
          #[forest,id,callee,entry,mkNatLit i,arg.param,r,selected,
            ← ClassFacts.refl (← atParam i),heap,← ClassFacts.refl (← atArg i),member,o[3]!,o[2]!,o[4]!,
            ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view],← mkAppM ``Sem.Tv.ObjectFacts.stored #[view],
            mkExpectedPropHint (← ClassFacts.refl (mkConst ``Bool.true)) (← mkEq check (mkConst ``Bool.true))]
      let nullable ← mkAppM ``Sem.Tv.LiveRoot.nullable #[r]
      let paramNullable ← mkAppM ``Sem.Ir.Param.nullable #[arg.param]
      let compatible ← mkArrow (← mkEq nullable (mkConst ``Bool.true)) (← mkEq paramNullable (mkConst ``Bool.true))
      return ← mkAppM ``Sem.Tv.callee_nonnull
        #[forest,id,callee,entry,mkNatLit i,arg.param,r,selected,
          ← ClassFacts.refl (← atParam i),heap,← ClassFacts.refl (← atArg i),member,← mkDecideProof compatible,
          ← reflAs (← mkAppM ``Sem.Tv.LiveRoot.building #[r]) (mkConst ``Bool.false)]
    if word.isAppOf ``Sem.Word.unshared then
      return ← mkAppM ``Sem.Tv.callee_unshared
        #[forest,id,entry,mkNatLit i,r,heap,statics,← ClassFacts.refl (← atArg i),member,input.reads]
    if word.isAppOf ``Sem.Word.disjoint then
      let some j ← getNatValue? (← reduce a[1]!) | throwError "callee disjoint word has no literal parameter"
      unless j < input.arguments.size do throwError "callee disjoint word names a missing parameter"
      -- Arguments reaching only immutable objects are disjoint, even one occurrence.
      if let some proof ← disjointImmutable i j arg.value input.arguments[j]!.value then return proof
      if !roots.contains (key input.arguments[j]!.value) then
        let some left := paths[key arg.value]? | throwError "callee disjoint word needs its first root path"
        let some right := paths[key input.arguments[j]!.value]?
          | throwError "callee disjoint word needs its other containing root path"
        let q := (← inferType right).getAppArgs
        if ← isDefEq (mkNatLit rindex) q[3]! then
          throwError "callee disjoint arguments resolve to the same root occurrence"
        return ← mkAppM ``Sem.Tv.callee_path_disjoint
          #[forest,left,right,id,entry,mkNatLit i,mkNatLit j,heap,
            ← ClassFacts.refl (← atArg i),← ClassFacts.refl (← atArg j),
            ← mkDecideProof (← mkAppM ``Ne #[mkNatLit rindex,q[3]!])]
      let some (qindex,q) := roots[key input.arguments[j]!.value]?
        | throwError "callee disjoint word needs its other root occurrence"
      if rindex == qindex then throwError "callee disjoint arguments resolve to the same root occurrence"
      return ← mkAppM ``Sem.Tv.callee_disjoint
        #[forest,id,entry,mkNatLit i,mkNatLit j,mkNatLit rindex,mkNatLit qindex,r,q,
          heap,← ClassFacts.refl (← atArg i),← ClassFacts.refl (← atArg j),← ClassFacts.refl (← atRoot rindex),
          ← ClassFacts.refl (← atRoot qindex),← mkDecideProof (← mkAppM ``Ne #[mkNatLit rindex,mkNatLit qindex])]
    throwError "callee word needs its boundary certificate"

/-- A restricted node argument uses its successful current source row.
The projection is checked by the finite reader law; the caller still checks
its equality to the actual model argument with `BoundaryRows.atModel`. -/
private def narrowedRow? (heap row model : Expr) (views : BoundaryRows.Views)
    (restrictions : Std.HashMap Expr NodeReader.Restriction) : MetaM (Option (Expr × Expr)) := do
  if restrictions.isEmpty then return none
  let r := row.getAppArgs
  unless (← BoundaryRows.flagValue r[6]!) == some false do return none
  let some before := views.tags[key r[5]!]? | return none
  let carrier ← NodeReader.sourceCarrier before
  if ← isDefEq carrier r[0]! then return none
  let some restriction := restrictions[(← NodeReader.modelKey before)]? | return none
  let some source := views.rows[(carrier,key (← reduce r[5]!))]? | return none
  let a := (← inferType source).getAppArgs[1]!.getAppArgs
  unless ← isDefEq a[3]! heap do return none
  unless ← isDefEq a[5]! r[5]! do return none
  let some reader ← NodeReader.inspect? a[0]! a[1]! | return none
  let current ← NodeReader.tagged reader source
  let atHeap ← tagAtHeap before heap views
  let restriction ← NodeReader.restrictionAt atHeap current restriction
  let projected ← NodeReader.projectionAt current current model
  let projected ← match projected with
    | some term => pure (some term)
    | none => NodeReader.projectionAt before current model
  let some requested := projected | return none
  let proof ← NodeReader.narrow current source requested restriction
  let proof ← mkAppM ``Sem.Tv.abstract_nullable_of_strict
    #[a[2]!,heap,r[5]!,r[4]!,requested,proof]
  return some (requested,proof)

/-- `op` is the model's actual call. Decode each descriptor row and check
the complete application; a wrong receiver, argument or narrowing is refused. -/
partial def build (doc state callee values fn op : Expr) (views : BoundaryRows.Views)
    (forest : Expr) (roots : ReferenceFrame.Occurrences) (readSubset selected : Expr)
    (paths : ReferenceOrigin.Paths := {})
    (restrictions : Std.HashMap Expr NodeReader.Restriction := {}) : MetaM Input := do
  let heap ← withTransparency .reducible <| whnf (← mkAppM ``Sem.St.heap #[state])
  let (params,args) ← arguments doc state callee values views restrictions
  let (locals,binding) ← binding doc heap params args
  let entry ← mkAppM ``Sem.St.mk #[locals,heap,← mkAppM ``Sem.St.statics #[state]]
  let instanceTerm ← mkAppM ``Sem.isInstance #[callee]
  let instanceResult ← reduce instanceTerm
  unless instanceResult.isAppOfArity ``Option.some 2 do throwError "invalid callee descriptor arity"
  let isInstance ← reduce instanceResult.appArg!
  let receiverType ← mkEq isInstance (mkConst ``Bool.true)
  let receiver ← withLocalDeclD `instance_call receiverType fun premise => do
    let target ← withLocalDeclD `n (mkConst ``Nat) fun n => do
      mkLambdaFVars #[n] (← mkEq (← mkAppM ``List.head? #[values])
        (← mkAppM ``Option.some #[← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]]]))
    let proof ← if isInstance.isConstOf ``Bool.true then do
        unless args.size > 0 do throwError "instance call has no receiver"
        let hr ← identity views args[0]!.raw
        let n ← address hr
        let hr ← mkAppM ``congrArg #[mkApp (mkConst ``Option.some [Level.zero]) (mkConst ``Sem.Val),hr]
        mkAppOptM ``Exists.intro #[some (mkConst ``Nat),some target,some n,some hr]
      else mkNoConfusion (← mkAppM ``Exists #[target]) premise
    mkLambdaFVars #[premise] proof
  let bound ← mkAppM ``Sem.Tv.call_entry_bound
    #[doc,state,callee,values,locals,isInstance,← ClassFacts.refl instanceTerm,receiver,binding]
  let input ← mkAppM ``Sem.Tv.callInput #[entry]
  let rec applyAt (current : Expr) (index : Nat) : MetaM (Expr × Array Expr) := do
    let type ← reduce (← inferType current)
    if type.isForall && type.bindingDomain!.isConstOf ``Unit then
      return ← applyAt (mkApp current (mkConst ``Unit.unit)) index
    if index == args.size then
      unless ← isDefEq current op do throwError "callee arguments differ from the model call"
      let length ← mkAppM ``List.length #[← mkAppM ``Sem.Entry.args #[input]]
      let count ← mkAppM ``List.length #[← mkAppM ``Sem.ordinaryParams #[callee]]
      return (← mkAppM ``Sem.Tv.call_apply_result
        #[op,doc,callee,input,mkNatLit index,← reflAs length (mkNatLit index),← reflAs count (mkNatLit index)],#[])
    unless type.isForall do throwError "callee model has too few descriptor parameters"
    let a := args[index]!
    let abstraction ← synthInstance (mkApp (mkConst ``Sem.Abs) type.bindingDomain!)
    let ctorFlag ← mkAppM ``Bool.and #[← mkAppM ``Sem.isCtor #[callee],← mkAppM ``BEq.beq #[mkNatLit index,mkNatLit 0]]
    let row ← mkAppOptM ``Sem.abstract
      #[some type.bindingDomain!,some abstraction,some doc,some heap,
        some (← mkAppM ``Sem.Ir.Param.nullable #[a.param]),some a.value,some ctorFlag]
    let (model,abstracted) ← try
        if index < op.getAppArgs.size then BoundaryRows.readAt views row op.getAppArgs[index]!
        else BoundaryRows.read views row
      catch err => do
      if err.isRuntime then throw err
      let result ← if index < op.getAppArgs.size then
          narrowedRow? heap row op.getAppArgs[index]! views restrictions
        else pure none
      match result with
      | some result => pure result
      | none => throw err
    let (model,abstracted) ← if index < op.getAppArgs.size then
        BoundaryRows.atModel views row model abstracted op.getAppArgs[index]!
      else pure (model,abstracted)
    let (tail,rows) ← applyAt (mkApp current model) (index+1)
    let paramAt ← mkAppM ``getElem? #[← mkAppM ``Sem.ordinaryParams #[callee],mkNatLit index]
    let argAt ← mkAppM ``getElem? #[← mkAppM ``Sem.Entry.args #[input],mkNatLit index]
    let proof ← mkAppM ``Sem.Tv.call_apply_parameter
      #[current,doc,callee,input,mkNatLit index,a.param,a.value,model,op,
        ← ClassFacts.refl paramAt,← ClassFacts.refl argAt,a.accepted,abstracted,tail]
    return (proof,#[abstracted] ++ rows)
  let (applied,rows) ← applyAt fn 0
  let id ← mkAppM ``Sem.Ir.Method.id #[callee]
  let applied ← mkAppM ``Sem.Tv.call_apply_bound #[fn,doc,id,callee,input,op,selected,applied]
  return {
    entry,bound,input,applied,selected
    reads := readSubset
    ctor := ← constructor doc callee input args views forest roots readSubset selected paths
    arguments := args,rows
    receiver := ← if isInstance.isConstOf ``Bool.true then
      pure (some (← identity views args[0]!.value)) else pure none}

end AchatesProof.Tv.ReferenceCallInput
