import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.KnownReads
import AchatesProof.Tv.CallSubtree
import AchatesProof.Tv.ReferencePath
import AchatesProof.Tv.CallRetained
import AchatesProof.Tv.ReferenceCall
import AchatesProof.Tv.ReferenceCallOutput
import AchatesProof.Tv.ReadinessGraph
import AchatesProof.Tv.CallSlots
import AchatesProof.Tv.ReadPreservation
import AchatesProof.Tv.ReferenceSlotCall
import AchatesProof.Tv.FrameReader

/-! Rebuild the caller's heap boundary at a checked call. Inventories are
finite root occurrences and ordered rows; neither the remaining model nor
an accumulated proof context is inspected. Retained roots outside the callee
shape use full execution frames, including shared immutable descendants. -/
namespace AchatesProof.Tv.ReferenceCallTransport
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e
private def key (e : Expr) : Expr := e.consumeMData
private def list (xs : Array Expr) : MetaM Expr := mkListLit (mkConst ``Sem.Val) xs.toList

/-- The saved outer slot names the parent's actual raw address. Keep that
address when the reader introduced a separate, provably equal witness. -/
private def atAddress (view : Expr) (array : Bool) : MetaM Expr := do
  let raw ← reduce (← inferType view).getAppArgs[if array then 4 else 1]!
  unless raw.isAppOfArity ``Sem.Val.ref 1 do return view
  unless (← reduce raw.appArg!).isAppOfArity ``Option.some 2 do return view
  mkAppM (if array then ``Sem.Tv.ArrayFacts.at_address else ``Sem.Tv.ObjectFacts.at_address) #[view]

private partial def values (xs : Expr) : MetaM (Array Expr) := do
  let xs ← reduce xs
  if xs.isAppOf ``List.nil then return #[]
  unless xs.isAppOfArity ``List.cons 3 do throwError "call shape roots are not a finite list"
  return #[← reduce xs.getAppArgs[1]!] ++ (← values xs.getAppArgs[2]!)

/-- Consume one actual occurrence for each requested raw value. Equal model
values and membership-only subsets cannot duplicate mutable occurrences. -/
private partial def select (available wanted : Array Expr) : MetaM (Array Expr × Expr) := do
  if wanted.isEmpty then return (available,← mkAppM ``List.Perm.refl #[← list available])
  let raw := wanted[0]!
  let mut hit := none
  for i in [:available.size] do
    if ← isDefEq available[i]! raw then
      hit := some i
      break
  let some i := hit | throwError "callee shape has no remaining occurrence for a changed caller root"
  let before := available.extract 0 i
  let after := available.extract (i+1) available.size
  let (tail,permutation) ← select (before ++ after) (wanted.extract 1 wanted.size)
  let move ← mkAppOptM ``List.perm_middle
    #[some (mkConst ``Sem.Val),some raw,some (← list before),some (← list after)]
  return (#[raw] ++ tail,← mkAppM ``List.Perm.trans #[move,← mkAppM ``List.Perm.cons #[raw,permutation]])

private partial def all (xs predicate : Expr) (item : Expr → MetaM Expr) : MetaM Expr := do
  let xs ← reduce xs
  if xs.isAppOf ``List.nil then return ← mkAppM ``Sem.Tv.call_all_nil #[predicate]
  unless xs.isAppOfArity ``List.cons 3 do throwError "call root inventory is not finite"
  let x := xs.getAppArgs[1]!
  let rest := xs.getAppArgs[2]!
  return ← mkAppM ``Sem.Tv.call_all_cons #[predicate,x,rest,← item x,← all rest predicate item]

private def predicate (ty : Expr) (body : Expr → MetaM Expr) : MetaM Expr :=
  withLocalDeclD `root ty fun root => do mkLambdaFVars #[root] (← body root)

private partial def allIndexed (xs predicate : Expr) (first : Nat)
    (item : Nat → Expr → MetaM Expr) : MetaM Expr := do
  let xs ← reduce xs
  if xs.isAppOf ``List.nil then return ← mkAppM ``Sem.Tv.call_all_nil #[predicate]
  unless xs.isAppOfArity ``List.cons 3 do throwError "call root inventory is not finite"
  let x := xs.getAppArgs[1]!
  let rest := xs.getAppArgs[2]!
  return ← mkAppM ``Sem.Tv.call_all_cons
    #[predicate,x,rest,← item first x,← allIndexed rest predicate (first+1) item]

private structure Graft where
  original : Expr
  root : Expr
  index : Nat
  argument : Nat
  childRoot : Expr
  rootAddress : Expr
  identity : Expr
  child : Expr
  cut : Expr
  tree : Expr
  toChild : Expr
  notBack : Expr
  scope : Expr

inductive WriteBack where
  | array (canonical original : Expr)
  | field (parent child : Expr) (building : Bool)
  deriving Inhabited

structure Transport where
  state : Expr
  readiness : ReadinessGraph.Cache
  frames : Std.HashMap Expr Expr := {}
  resultFresh : Option Expr := none
  allocated : Std.HashSet Nat := {}
  rebuilt : BoundaryRows.Views := {}
  writebacks : Array WriteBack := #[]
  interiorFrames : Std.HashMap Expr Expr := {}
  /-- The callee's constructor receiver (`none` for an ordinary method) and
  its soundness: the callee's first argument is that receiver. -/
  receiver : Expr := default
  receiverSound : Expr := default
  slotFrame : Option Expr := none
  deriving Inhabited

/-- One closed finite read-scope certificate per callee, shared across
call nodes and both directions. Its demand for a returned reference is checked
through actual assignments/returns, without a model-decoding hypothesis. -/
private def readAccess (doc callee : Expr) (demandReturn : Bool)
    (memo : Option (IO.Ref (Std.HashMap (String × String × String) Expr))) : MetaM Expr := do
  let .lit (.strVal id) ← reduce (← mkAppM ``Sem.Ir.Method.id #[callee])
    | throwError "nonliteral callee id for read-scope certificate"
  let k := ("readAccess",id,toString demandReturn)
  if let some memo := memo then
    if let some proof := (← memo.get)[k]? then return proof
  let proof ← withLocalDeclD `tv_read_entry (mkConst ``Sem.Entry) fun entry => do
    mkLambdaFVars #[entry] (← ReadPreservation.buildFrame doc callee entry true demandReturn)
  let proof ← instantiateMVars proof
  if proof.hasMVar then throwError "call read-scope certificate has unresolved obligations"
  if let some memo := memo then
    unless proof.hasFVar do memo.modify (·.insert k proof)
  return proof

/-- Changed roots consume actual callee-shape occurrences. Other roots use
the old forest, callee preservation and the actual executor frame/transport;
none of these obligations becomes a premise of the public theorem. -/
def build (doc _caller prior : Expr) (call : ReferenceCall.Call) (output : ReferenceCallOutput.Output)
    (decoded : EntryViews.Decoded) (typed domain staticsEq region access returned run : Expr) (origins : Std.HashMap Expr Expr)
    (paths : ReferenceOrigin.Paths) (parents : ReferencePath.Parents) (views : BoundaryRows.Views)
    (cache : ReadinessGraph.Cache := {}) (allocated : Std.HashSet Nat := {})
    (memo : Option (IO.Ref (Std.HashMap (String × String × String) Expr)) := none)
    (slotAnchor : Option Expr := none) (entryStatics : Option Expr := none)
    (staticSlots : StaticContext.Cache := {}) (returnAccepted : Option Expr := none) : TacticM Transport := do
  let p := (← inferType prior).getAppArgs
  let kt := (← inferType output.keeps).getAppArgs
  let result := (← reduce kt[3]!).appArg!.appArg!
  let heap ← reduce (← mkAppM ``Prod.fst #[result])
  let tail ← reduce (← mkAppM ``Prod.snd #[result])
  let statics ← reduce (← mkAppM ``Prod.fst #[tail])
  let value ← reduce (← mkAppM ``Prod.snd #[tail])
  let before := p[5]!
  let id := call.target
  let input := call.input.input
  let selected ← mkAppM ``Sem.Tv.method_of_findMethod #[call.selected]
  let ctor ← mkAppM ``Sem.isCtor #[call.callee]
  let isCtor := (← reduce ctor).isConstOf ``Bool.true
  let returnRef := !isCtor && (← reduce (← mkAppM ``Sem.Ty.isRef
    #[← mkAppM ``Sem.Ir.Ret.ty #[← mkAppM ``Sem.Ir.Method.ret #[call.callee]]])).isConstOf ``Bool.true
  let (receiver,receiverSound,freshOrOwn) ← if isCtor then do
      unless call.input.arguments.size > 0 do throwError "call transport lost its constructor receiver"
      let raw := call.input.arguments[0]!.value
      let some origin := origins[key raw]? <|> origins[key (← reduce raw)]?
        | throwError "constructor call needs its actual receiver's fresh-or-own identity"
      let some identity := call.input.receiver | throwError "constructor call lost its actual receiver equality"
      let actual ← reduce (← inferType identity).getAppArgs[2]!
      unless actual.isAppOfArity ``Sem.Val.ref 1 do throwError "constructor receiver is not a reference"
      let address ← reduce actual.appArg!
      unless address.isAppOfArity ``Option.some 2 do throwError "constructor receiver is not nonnull"
      let n := address.appArg!
      let atReceiver ← mkAppM ``getElem? #[← mkAppM ``Sem.Entry.args #[input],mkNatLit 0]
      let argument ← mkCongrArg (mkApp (mkConst ``Option.some [Level.zero]) (mkConst ``Sem.Val)) identity
      let argument := mkExpectedPropHint argument
        (← mkEq atReceiver (← mkAppM ``Option.some #[actual]))
      let received ← mkAppM ``Sem.Tv.call_ctor_receiver
        #[doc,id,call.callee,input,n,selected,argument]
      let proof ← mkAppM ``Sem.Tv.receiverOrigin_at #[p[2]!,p[3]!,raw,n,origin,identity]
      pure (← mkAppM ``Option.some #[n],received,proof)
    else do
      pure (← mkAppOptM ``Option.none #[some (mkConst ``Nat)],
        ← mkAppM ``Sem.Tv.call_ordinary_receiver #[doc,id,call.callee,input,selected,← ClassFacts.refl ctor],
        ← mkAppM ``Sem.Tv.receiverOrigin_none #[p[2]!,p[3]!])
  let keeps ← mkAppM ``Sem.Tv.call_keeps_statics #[doc,id,input,heap,statics,before,value,staticsEq,output.keeps]
  let effective := (← inferType output.shape).getAppArgs[5]!
  let shaped ← mkAppM ``Sem.Tv.call_shape_statics
    #[doc,call.callee,input,heap,statics,before,effective,staticsEq,output.shape]
  let forest ← mkAppM ``Sem.Tv.HeapState.forest #[prior]
  let source ← mkAppM ``Sem.declaredArgs #[call.callee,input]
  let fullPair := mkProj ``And 0 (mkProj ``And 1 shaped)
  let sourcePair ← if isCtor || returnRef then pure fullPair else
    mkAppM ``List.Pairwise.sublist
      #[← mkAppM ``List.sublist_append_left #[source,← mkAppM ``Option.toList #[effective]],fullPair]
  let source ← if isCtor || returnRef then mkAppM ``List.append #[source,← mkAppM ``Option.toList #[effective]] else pure source
  let args ← mkAppM ``Sem.Entry.args #[input]
  let oldTyped ← mkAppM ``Sem.Tv.HeapState.typed #[prior]
  let slotFrames ← ReferenceSlotCall.frames call decoded views staticSlots domain
  let layout? ← ValueGraph.cached? doc
  let layout : Unit → MetaM Expr := fun _ => do
    match layout? with
    | some proof => pure proof
    | none => ValueGraph.buildLayout doc
  let mut immutableRows : Std.HashMap Expr Expr := {}
  for row in call.input.rows do
    let a := (← inferType row).getAppArgs[1]!.getAppArgs
    let descriptor ← mkAppOptM ``Sem.Abs.descr #[some a[0]!,some a[1]!]
    let reference ← mkAppM ``Sem.Ty.isRef #[← mkAppM ``Sem.Descr.ty #[descriptor]]
    unless (← reduce reference).isConstOf ``Bool.true do continue
    let raw := a[5]!
    let knownValueView ← if let some view := views.objects[key raw]? <|> views.objects[key (← reduce raw)]? then do
        let owned ← mkAppM ``Sem.valueClass #[doc,(← inferType view).getAppArgs[2]!]
        let (ownedValue,_) ← ValueGraph.classEquation owned
        pure (ownedValue.isConstOf ``Bool.true)
      else pure false
    if layout?.isNone || !knownValueView then
      let probe ← ImmutableGraph.ofRow? doc p[4]! oldTyped row
      if let some proof := probe then
        let a := (← inferType proof).getAppArgs
        immutableRows := immutableRows.insert (key (← reduce a[2]!)) proof
  let makeGraft (i : Nat) (root raw childRaw : Expr) : TacticM Graft := do
    let some path := paths[key childRaw]? <|> paths[key (← reduce childRaw)]?
      | throwError "borrowed call lost its actual child occurrence"
    let some parent := parents[key childRaw]? <|> parents[key (← reduce childRaw)]?
      | throwError "borrowed call needs its saved proper parent"
    let childRaw ← reduce childRaw
    unless childRaw.isAppOfArity ``Sem.Val.ref 1 && childRaw.appArg!.isAppOfArity ``Option.some 2 do
      throwError "borrowed call child has no canonical nonnull identity"
    let child := childRaw.appArg!.appArg!
    let identity ← if let some view := views.arrays[key raw]? then
        mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
      else if let some view := views.objects[key raw]? then
        mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
      else throwError "borrowed call parent lost its actual root identity"
    let actual := (← inferType identity).getAppArgs[2]!
    let address := actual.appArg!.appArg!
    let atRoot ← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit i])
    let member ← mkAppM ``List.mem_of_getElem? #[atRoot]
    let tree ← mkAppM ``Sem.Tv.Forest.trees #[forest,root,member]
    let tree ← mkAppM ``Sem.Tv.call_tree_identity #[doc,p[4]!,raw,actual,identity,tree]
    let (parentAddress,parentIdentity,slot,edge) ← if let some parentIndex := parent.arrayIndex then do
        let some parentView := views.arrays[key parent.raw]?
          | throwError "borrowed call parent needs its current array view"
        let some slot := parent.arraySlot | throwError "borrowed call lost its saved array slot"
        let v := (← inferType parentView).getAppArgs
        let edge ← mkAppM ``Sem.Tv.array_value_edge
          #[p[4]!,v[6]!,v[7]!,v[8]!,← mkAppM ``BitVec.toNat #[parentIndex],child,
            ← mkAppM ``Sem.Tv.ArrayFacts.stored #[parentView],slot]
        pure (v[6]!,← mkAppM ``Sem.Tv.ArrayFacts.raw #[parentView],
          ← mkAppM ``Sem.Slot.elem #[← mkAppM ``BitVec.toNat #[parentIndex]],edge)
      else do
        let some parentView := views.objects[key parent.raw]?
          | throwError "borrowed call parent needs its current object view"
        let some fieldKey := parent.fieldKey | throwError "borrowed call lost its saved field key"
        let some slot := parent.fieldSlot | throwError "borrowed call lost its saved field slot"
        let v := (← inferType parentView).getAppArgs
        let edge ← mkAppM ``Sem.Tv.object_value_edge
          #[p[4]!,v[3]!,v[2]!,v[4]!,fieldKey,child,
            ← mkAppM ``Sem.Tv.ObjectFacts.stored #[parentView],slot]
        pure (v[3]!,← mkAppM ``Sem.Tv.ObjectFacts.raw #[parentView],
          ← mkAppM ``Sem.Slot.field #[fieldKey],edge)
    let some parentPath ← ReferenceOrigin.atRaw paths parent.raw parentIdentity
      | throwError "borrowed call parent lost its containing occurrence"
    let toParent ← mkAppM ``Sem.Tv.RootPath.to_identity
      #[parentPath,parentAddress,parentIdentity]
    let toParent ← mkAppM ``Sem.Tv.call_reach_identity #[p[4]!,raw,actual,parentAddress,identity,toParent]
    let rootMutable ← if let some view := views.arrays[key raw]? then do
        let a := (← inferType view).getAppArgs
        mkAppM ``Sem.Tv.mutable_at_array #[doc,p[4]!,address,a[7]!,a[8]!,← mkAppM ``Sem.Tv.ArrayFacts.stored #[view]]
      else if let some view := views.objects[key raw]? then do
        let a := (← inferType view).getAppArgs
        let owned ← mkAppM ``Sem.valueClass #[doc,a[2]!]
        let (_,ownedEq) ← ValueGraph.classEquation owned
        mkAppM ``Sem.Tv.mutable_at_object #[doc,p[4]!,address,a[2]!,a[4]!,← mkAppM ``Sem.Tv.ObjectFacts.stored #[view],ownedEq]
      else throwError "borrowed call containing root lost its mutable view"
    let notBack ← mkAppM ``Sem.Tv.Tree.child_no_back
      #[doc,p[4]!,address,parentAddress,child,slot,
        oldTyped,← layout (),tree,rootMutable,toParent,edge]
    let toChild ← mkAppM ``Sem.Tv.RootPath.to_identity #[path,child,← ClassFacts.refl childRaw]
    let toChild ← mkAppM ``Sem.Tv.call_reach_identity #[p[4]!,raw,actual,child,identity,toChild]
    let apartType ← predicate (mkConst ``Sem.Val) fun arg => do
      let same ← mkEq arg childRaw
      let apart ← withLocalDeclD `n (mkConst ``Nat) fun n => do
        mkForallFVars #[n] (← mkArrow (← mkAppM ``Sem.fp #[doc,p[4]!,raw,n])
          (← mkAppM ``Not #[← mkAppM ``Sem.fp #[doc,p[4]!,arg,n]]))
      mkAppM ``Or #[same,apart]
    let arguments ← all args apartType fun arg => do
      let type ← reduce (mkApp apartType arg)
      if ← isDefEq arg childRaw then
        return mkApp3 (mkConst ``Or.inl) type.getAppArgs[0]! type.getAppArgs[1]! (← ClassFacts.refl arg)
      let scalar ← mkAppM ``Sem.Tv.scalarValue #[arg]
      let apart ← if (← reduce scalar).isConstOf ``Bool.true then
          mkAppM ``Sem.Tv.call_scalar_apart #[doc,p[4]!,raw,arg,← ClassFacts.refl scalar]
        else if let some apart ← ReferenceSlotCall.apart? staticSlots forest root member arg then pure apart
        else do
          let some path := paths[key arg]? <|> paths[key (← reduce arg)]?
            | throwError "borrowed call needs each argument's actual occurrence"
          let t := (← inferType path).getAppArgs
          mkAppM ``Sem.Tv.call_path_apart #[forest,mkNatLit i,t[3]!,root,t[4]!,arg,atRoot,path,
            ← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,t[3]!])]
      return mkApp3 (mkConst ``Or.inr) type.getAppArgs[0]! type.getAppArgs[1]! apart
    let notReceiver ← if isCtor then do
        let arg := call.input.arguments[0]!.value
        let some path := paths[key arg]? <|> paths[key (← reduce arg)]?
          | throwError "borrowed call lost its constructor receiver occurrence"
        let t := (← inferType path).getAppArgs
        mkAppM ``Sem.Tv.call_retained_not_receiver
          #[forest,mkNatLit i,t[3]!,root,t[4]!,receiver.appArg!,atRoot,
            ← mkAppM ``Sem.Tv.RootPath.occurrence #[path],
            ← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,t[3]!]),
            ← ClassFacts.refl (← mkAppM ``Sem.Tv.LiveRoot.building #[t[4]!]),call.input.receiver.get!]
      else mkAppM ``Sem.Tv.call_no_receiver #[p[4]!,raw]
    let mut actual := none
    for j in [:call.input.arguments.size] do
      if ← isDefEq call.input.arguments[j]!.value childRaw then
        actual := some j
        break
    let some j := actual | throwError "borrowed child is not an actual call argument"
    let memberArg ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl (← mkAppM ``getElem? #[args,mkNatLit j])]
    let scope := mkAppN (mkConst ``Sem.Tv.call_subtree_protected)
      #[doc,p[1]!,p[2]!,input,p[3]!,p[6]!,prior,id,root,address,child,member,identity,arguments,call.input.reads]
    let cut := mkAppN (mkConst ``Sem.Tv.CallSubtree.of_call)
      #[doc,p[1]!,p[2]!,input,p[3]!,p[6]!,prior,id,heap,statics,value,receiver,
        root,address,child,member,identity,memberArg,arguments,
        call.input.reads,output.keeps,receiverSound,region,access,notReceiver]
    let post ← mkAppM ``Sem.Tv.LiveRoot.mk #[raw,mkConst ``Bool.false,mkConst ``Bool.false]
    let childRoot ← mkAppM ``Sem.Tv.LiveRoot.mk #[childRaw,mkConst ``Bool.false,mkConst ``Bool.false]
    return {original := root,root := post,index := i,argument := j,childRoot,rootAddress := address,identity,child,cut,tree,toChild,notBack,scope}
  -- An argument reaching only immutable value objects: it has no mutable
  -- footprint, so it is apart from every root and needs no occurrence.
  let immutableArg : Expr → MetaM (Option Expr) := fun arg => do
    if let some proof := immutableRows[key (← reduce arg)]? then return some proof
    if layout?.isNone then return none
    let some view := views.objects[key arg]? <|> views.objects[key (← reduce arg)]? | return none
    let o := (← inferType view).getAppArgs
    let owned ← mkAppM ``Sem.valueClass #[doc,o[2]!]
    let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
    unless ownedValue.isConstOf ``Bool.true do return none
    let view ← if ← isDefEq o[1]! arg then pure view else do
      let identity ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[o[3]!]]
      unless ← isDefEq arg identity do return none
      mkAppM ``Sem.Tv.ObjectFacts.at_identity #[view]
    return some (← mkAppM ``Sem.Tv.ObjectFacts.immutableReach #[view,oldTyped,← layout (),ownedEq])
  let mut grafts : Array (Nat × Graft) := #[]
  let mut available ← values source
  let mut refs := #[]
  let mut disposable : Array Bool := #[]
  let mut retained : Array (Nat × Expr) := #[]
  let mut inventory : Array (Expr × Bool) := #[]
  let mut scalars := #[]
  let mut old : Std.HashMap Expr Expr := {}
  let mut originalReady : Std.HashMap Expr Expr := {}
  let mut roots ← reduce p[6]!
  let mut index := 0
  repeat
    if roots.isAppOf ``List.nil then break
    unless roots.isAppOfArity ``List.cons 3 do throwError "caller root inventory is not finite"
    let root := roots.getAppArgs[1]!
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    let nullable ← reduce (← mkAppM ``Sem.Tv.LiveRoot.nullable #[root])
    let post ← mkAppM ``Sem.Tv.LiveRoot.mk #[raw,nullable,mkConst ``Bool.false]
    let atRoot ← mkAppM ``getElem? #[p[6]!,mkNatLit index]
    let previous ← mkAppM ``Sem.Tv.call_old_root #[mkNatLit index,root,← ClassFacts.refl atRoot]
    old := old.insert (key raw) previous
    let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl atRoot]
    originalReady := originalReady.insert (key raw) (← mkAppM ``Sem.Tv.Forest.ready #[forest,root,member])
    let scalar ← mkAppM ``Sem.Tv.scalarValue #[raw]
    if (← reduce scalar).isConstOf ``Bool.true then scalars := scalars.push raw
    else
      let mut hit := none
      for i in [:available.size] do
        if ← isDefEq available[i]! raw then
          hit := some i
          break
      if let some i := hit then
        refs := refs.push post
        disposable := disposable.push (allocated.contains index)
        available := available.extract 0 i ++ available.extract (i+1) available.size
      else
        let buildingRoot := !(← reduce (← mkAppM ``Sem.Tv.LiveRoot.building #[root])).isConstOf ``Bool.false
        let mut borrowed := none
        for j in [:available.size] do
          let arg := available[j]!
          if let some path := paths[key arg]? <|> paths[key (← reduce arg)]? then
            if ← isDefEq (← inferType path).getAppArgs[3]! (mkNatLit index) then
              -- An immutable child is shared, not borrowed: its root is retained.
              if (← immutableArg arg).isSome then continue
              borrowed := some j
              break
        if let some j := borrowed then
          if buildingRoot then
            throwError "retained building caller root needs its unfinished-receiver transport"
          let graft ← makeGraft index root raw available[j]!
          grafts := grafts.push (refs.size,graft)
          refs := refs.push graft.childRoot
          disposable := disposable.push (allocated.contains index)
          available := available.extract 0 j ++ available.extract (j+1) available.size
        else
          retained := retained.push (index,root)
    inventory := inventory.push (root,retained.back?.map (·.1) == some index)
    roots ← reduce roots.getAppArgs[2]!
    index := index+1
  let resultRaw ← if returnRef then do
      let some eq := output.returned | throwError "reference result lost its successful raw-return equation"
      let raw := (← inferType eq).getAppArgs[2]!.appArg!
      let nullable ← mkAppM ``Sem.Ir.Ret.nullable #[← mkAppM ``Sem.Ir.Method.ret #[call.callee]]
      refs := refs.push (← mkAppM ``Sem.Tv.LiveRoot.mk #[raw,nullable,mkConst ``Bool.false])
      disposable := disposable.push true
      pure (some raw)
    else pure none
  let post ← mkListLit (mkConst ``Sem.Tv.LiveRoot) refs.toList
  let rawRefs ← refs.mapM fun root => do reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
  let (ordered,permutation) ← select (← values source) rawRefs
  let rest ← list (ordered.extract rawRefs.size ordered.size)
  let builtType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
    mkEq (← mkAppM ``Sem.Tv.LiveRoot.building #[root]) (mkConst ``Bool.false)
  let built ← all post builtType fun root => do ClassFacts.refl (← mkAppM ``Sem.Tv.LiveRoot.building #[root])
  let shapeRoots ← mkAppM (if isCtor || returnRef then ``Sem.Tv.call_shape_roots else ``Sem.Tv.call_argument_roots)
    #[doc,call.callee,input,heap,before,effective,post,rest,shaped,permutation,built]
  let callRoots := post
  let callRefs := refs
  let dropped := ordered.extract rawRefs.size ordered.size
  let mut frameRows : Std.HashMap Expr Expr := {}
  let mut protectedRows : Std.HashMap Expr Expr := {}
  let mut readyRows : Std.HashMap Expr Expr := {}
  -- A callee may read an immutable argument through a narrower node type.
  -- Keep a full-reach frame for the caller's original reader, without
  -- adding a duplicate live root to the post-call forest.
  if !isCtor then
    for (raw,immutable) in immutableRows.toArray do
      let apartType ← predicate (mkConst ``Sem.Val) fun arg => do
        withLocalDeclD `n (mkConst ``Nat) fun n => do
          let footprint ← mkAppM ``Sem.fp #[doc,p[4]!,raw,n]
          let other ← mkAppM ``Not #[← mkAppM ``Sem.fp #[doc,p[4]!,arg,n]]
          mkForallFVars #[n] (← mkArrow footprint other)
      let apart ← all args apartType fun arg => do
        withLocalDeclD `n (mkConst ``Nat) fun n => do
          withLocalDeclD `footprint (← mkAppM ``Sem.fp #[doc,p[4]!,raw,n]) fun footprint => do
            let impossible ← mkAppM ``Sem.Tv.ImmutableReach.no_fp #[immutable,n,footprint]
            let target ← mkAppM ``Not #[← mkAppM ``Sem.fp #[doc,p[4]!,arg,n]]
            mkLambdaFVars #[n,footprint] (← mkFalseElim target impossible)
      let frame ← mkAppM ``Sem.Tv.call_root_frame
        #[doc,id,input,heap,statics,value,receiver,raw,output.keeps,receiverSound,region,
          ← mkAppM ``Sem.Tv.ImmutableReach.located #[immutable],apart,
          ← mkAppM ``Sem.Tv.call_no_receiver #[p[4]!,raw]]
      frameRows := frameRows.insert (key raw) frame
  let mut keptScopeRows : Std.HashMap Expr Expr := {}
  let kept ← mkListLit (mkConst ``Sem.Tv.LiveRoot) (retained.toList.map (·.2))
  let mut sublist ← mkAppOptM ``List.Sublist.slnil #[some (mkConst ``Sem.Tv.LiveRoot)]
  for (root,keep) in inventory.reverse do
    sublist ← mkAppM (if keep then ``List.Sublist.cons_cons else ``List.Sublist.cons) #[root,sublist]
  for (i,root) in retained do
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    let atRoot ← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit i])
    let member ← mkAppM ``List.mem_of_getElem? #[atRoot]
    let apartType ← predicate (mkConst ``Sem.Val) fun arg => do
      withLocalDeclD `n (mkConst ``Nat) fun n => do
        let footprint ← mkAppM ``Sem.fp #[doc,p[4]!,raw,n]
        let other ← mkAppM ``Not #[← mkAppM ``Sem.fp #[doc,p[4]!,arg,n]]
        mkForallFVars #[n] (← mkArrow footprint other)
    let apart ← all (← mkAppM ``Sem.Entry.args #[input]) apartType fun arg => do
      let scalar ← mkAppM ``Sem.Tv.scalarValue #[arg]
      if (← reduce scalar).isConstOf ``Bool.true then
        return ← mkAppM ``Sem.Tv.call_scalar_apart #[doc,p[4]!,raw,arg,← ClassFacts.refl scalar]
      if let some hi ← immutableArg arg then
        return ← withLocalDeclD `n (mkConst ``Nat) fun n => do
          withLocalDeclD `inRoot (← mkAppM ``Sem.fp #[doc,p[4]!,raw,n]) fun inRoot => do
            mkLambdaFVars #[n,inRoot] (← mkAppM ``Sem.Tv.ImmutableReach.no_fp #[hi,n])
      if let some apart ← ReferenceSlotCall.apart? staticSlots forest root member arg then return apart
      let some path := paths[key arg]? <|> paths[key (← reduce arg)]?
        | throwError "retained root needs the argument's actual occurrence path"
      let t := (← inferType path).getAppArgs
      if ← isDefEq (mkNatLit i) t[3]! then
        throwError "caller root containing a borrowed argument needs its post-call subtree transport"
      return ← mkAppM ``Sem.Tv.call_path_apart
        #[forest,mkNatLit i,t[3]!,root,t[4]!,arg,atRoot,path,
          ← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,t[3]!])]
    let notReceiver ← if isCtor then do
        let arg := call.input.arguments[0]!.value
        let some path := paths[key arg]? <|> paths[key (← reduce arg)]?
          | throwError "retained root needs the constructor receiver's occurrence"
        let t := (← inferType path).getAppArgs
        unless ← isDefEq (← mkAppM ``Sem.Tv.LiveRoot.value #[t[4]!]) arg do
          throwError "constructor receiver is not its building occurrence"
        let n := receiver.appArg!
        let identity := call.input.receiver.get!
        mkAppM ``Sem.Tv.call_retained_not_receiver
          #[forest,mkNatLit i,t[3]!,root,t[4]!,n,atRoot,
            ← mkAppM ``Sem.Tv.RootPath.occurrence #[path],
            ← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,t[3]!]),
            ← ClassFacts.refl (← mkAppM ``Sem.Tv.LiveRoot.building #[t[4]!]),identity]
      else mkAppM ``Sem.Tv.call_no_receiver #[p[4]!,raw]
    let frame ← mkAppM ``Sem.Tv.call_root_frame
      #[doc,id,input,heap,statics,value,receiver,raw,output.keeps,receiverSound,region,
        ← mkAppM ``Sem.Tv.HeapState.rootsLocated #[prior,root,member],apart,notReceiver]
    frameRows := frameRows.insert (key raw) frame
    let scope ← mkAppM ``Sem.Tv.call_retained_protected
      #[prior,id,input,root,member,← ClassFacts.refl (← mkAppM ``Sem.Entry.heap #[input]),
        ← ClassFacts.refl (← mkAppM ``Sem.Entry.statics #[input]),call.input.reads,apart]
    protectedRows := protectedRows.insert (key raw) scope
    -- A retained building receiver: no argument reaches it, so it is protected.
    let buildingEq ← mkEq (← mkAppM ``Sem.Tv.LiveRoot.building #[root]) (mkConst ``Bool.true)
    let keptScopeRow ← if (← reduce (← mkAppM ``Sem.Tv.LiveRoot.building #[root])).isConstOf ``Bool.true then
        withLocalDeclD `hb buildingEq fun hb => withLocalDeclD `n (mkConst ``Nat) fun n => do
          let actualType ← mkEq raw (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]])
          withLocalDeclD `actual (← mkEq (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
              (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]])) fun actual => do
            let _ := actualType
            let argsType ← predicate (mkConst ``Sem.Val) fun arg => do
              mkAppM ``Not #[← mkAppM ``Sem.reach #[p[4]!,arg,n]]
            let argsProof ← all (← mkAppM ``Sem.Entry.args #[input]) argsType fun arg => do
              let scalar ← mkAppM ``Sem.Tv.scalarValue #[arg]
              if (← reduce scalar).isConstOf ``Bool.true then
                return ← mkAppM ``Sem.Tv.call_scalar_not_building #[p[4]!,arg,← ClassFacts.refl scalar,n]
              if let some apart ← ReferenceSlotCall.notBuilding? staticSlots forest root member arg hb n actual then return apart
              let some path := paths[key arg]? <|> paths[key (← reduce arg)]?
                | throwError "retained building receiver needs the argument's actual occurrence path"
              let a := (← inferType path).getAppArgs
              mkAppM ``Sem.Tv.call_path_not_building
                #[forest,mkNatLit i,a[3]!,root,a[4]!,arg,atRoot,path,
                  ← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,a[3]!]),hb,n,actual]
            let protected_ ← mkAppM ``Sem.Tv.call_building_protected
              #[prior,id,input,root,member,← ClassFacts.refl (← mkAppM ``Sem.Entry.heap #[input]),
                ← ClassFacts.refl (← mkAppM ``Sem.Entry.statics #[input]),call.input.reads,hb,n,actual,argsProof]
            mkLambdaFVars #[hb,n,actual] protected_
      else
        withLocalDeclD `impossible buildingEq fun impossible => do
          let body ← withLocalDeclD `n (mkConst ``Nat) fun n => do
            mkForallFVars #[n] (← mkArrow (← mkEq (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
              (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]]))
              (← mkAppM ``Sem.Tv.ProtectedScope #[doc,id,input,n]))
          mkLambdaFVars #[impossible] (← mkNoConfusion body impossible)
    keptScopeRows := keptScopeRows.insert (key raw) keptScopeRow
    readyRows := readyRows.insert (key raw) (← mkAppM ``Sem.Tv.rootReady_frame
      #[doc,p[4]!,heap,root,frame,← mkAppM ``Sem.Tv.Forest.ready #[forest,root,member]])
  let frameType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
    mkAppM ``Sem.Tv.HeapFrame #[p[4]!,heap,← mkAppM ``Sem.reach #[p[4]!,← mkAppM ``Sem.Tv.LiveRoot.value #[root]]]
  let frames ← all kept frameType fun root => do
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    let some proof := frameRows[key raw]? | throwError "missing retained execution frame"
    pure proof
  let scopeType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
    withLocalDeclD `n (mkConst ``Nat) fun n => do
      mkForallFVars #[n] (← mkArrow (← mkAppM ``Sem.fp #[doc,p[4]!,← mkAppM ``Sem.Tv.LiveRoot.value #[root],n])
        (← mkAppM ``Sem.Tv.ProtectedScope #[doc,id,input,n]))
  let scopes ← all kept scopeType fun root => do
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    let some proof := protectedRows[key raw]? | throwError "missing retained protected footprint"
    pure proof
  let safeType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
    mkAppM ``Sem.Tv.Avoids #[heap,← mkAppM ``Sem.Tv.ProtectedScope #[doc,id,input],
      ← mkAppM ``Sem.Tv.LiveRoot.value #[root]]
  let args ← mkAppM ``Sem.Entry.args #[input]
  let safe ← all post safeType fun root => do
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    let mut found := none
    for i in [:call.input.arguments.size] do
      if ← isDefEq call.input.arguments[i]!.value raw then
        found := some i
        break
    if let (some raw,some eq) := (resultRaw,output.returned) then
      if ← isDefEq raw (← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])) then
        return mkApp2 returned raw eq
    let some i := found | throwError "changed root needs its actual argument identity"
    let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl (← mkAppM ``getElem? #[args,mkNatLit i])]
    let before ← mkAppM ``Sem.Tv.protectedScope_args #[doc,id,input,raw,member]
    pure (mkAppN access #[raw,before])
  let keptScopeType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
    let b ← mkEq (← mkAppM ``Sem.Tv.LiveRoot.building #[root]) (mkConst ``Bool.true)
    withLocalDeclD `n (mkConst ``Nat) fun n => do
      let eq ← mkEq (← mkAppM ``Sem.Tv.LiveRoot.value #[root]) (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]])
      mkArrow b (← mkForallFVars #[n] (← mkArrow eq (← mkAppM ``Sem.Tv.ProtectedScope #[doc,id,input,n])))
  let keptScope ← all kept keptScopeType fun root => do
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    let some proof := keptScopeRows[key raw]? | throwError "missing retained building scope"
    pure proof
  let shapeRoots ← mkAppM ``Sem.Tv.call_merge_roots_building
    #[forest,id,input,post,kept,sublist,shapeRoots,frames,scopes,safe,built,keptScope]
  let post ← mkAppM ``List.append #[post,kept]

  let mut cache := cache
  for row in output.rows do
    let (proof,next) ← try ReadinessGraph.ofRow doc heap typed row cache
      catch err => throwError "completed call readiness: {err.toMessageData}"
    cache := next
    let root := (← inferType proof).getAppArgs[2]!
    readyRows := readyRows.insert (key (← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root]))) proof
  let finalRefs := refs ++ (retained.map (·.2))
  let mut shapeRoots := shapeRoots
  let mut post := post
  if !grafts.isEmpty then
    let baseShape := shapeRoots
    let baseRoots := post
    let atBase (i : Nat) : MetaM Expr := do ClassFacts.refl (← mkAppM ``getElem? #[baseRoots,mkNatLit i])
    let baseApart (i j : Nat) : MetaM Expr := do
      mkAppM ``Sem.Tv.call_shape_apart #[baseShape,mkNatLit i,mkNatLit j,finalRefs[i]!,finalRefs[j]!,
        ← atBase i,← atBase j,← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,mkNatLit j])]
    let baseTree (i : Nat) : MetaM Expr := do
      mkAppM ``Sem.Tv.call_shape_tree #[baseShape,mkNatLit i,finalRefs[i]!,← atBase i]
    let safeAt (i : Nat) : MetaM Expr := do
      let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl
        (← mkAppM ``getElem? #[← mkListLit (mkConst ``Sem.Tv.LiveRoot) refs.toList,mkNatLit i])]
      return mkApp2 safe refs[i]! member
    let mut graftAt : Std.HashMap Nat Graft := {}
    let mut trees : Std.HashMap Nat Expr := {}
    for (i,graft) in grafts do
      let tree ← mkAppM ``Sem.Tv.CallSubtree.tree
        #[graft.cut,oldTyped,typed,← layout (),graft.tree,graft.toChild,graft.notBack,← baseTree i]
      let tree ← mkAppM ``Sem.Tv.call_tree_identity
        #[doc,heap,(← inferType graft.identity).getAppArgs[2]!,
          ← mkAppM ``Sem.Tv.LiveRoot.value #[graft.root],← mkEqSymm graft.identity,tree]
      let oldReady ← mkAppM ``Sem.Tv.Forest.ready
        #[forest,graft.original,← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl
          (← mkAppM ``getElem? #[p[6]!,mkNatLit graft.index])]]
      let oldReady ← mkAppM ``Sem.Tv.call_ready_identity
        #[doc,p[4]!,graft.original,graft.rootAddress,graft.identity,
          ← ClassFacts.refl (← mkAppM ``Sem.Tv.LiveRoot.building #[graft.original]),oldReady]
      let childRaw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[graft.childRoot])
      let some childReady := readyRows[key childRaw]? | throwError "borrowed child lost its completed readiness"
      let ready ← mkAppM ``Sem.Tv.CallSubtree.ready
        #[graft.cut,oldTyped,← layout (),graft.tree,graft.toChild,graft.notBack,oldReady,childReady]
      let ready ← mkAppM ``Sem.Tv.call_ready_raw
        #[doc,heap,(← inferType graft.identity).getAppArgs[2]!,
          ← mkAppM ``Sem.Tv.LiveRoot.value #[graft.root],← mkEqSymm graft.identity,ready]
      readyRows := readyRows.insert (key (← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[graft.root]))) ready
      graftAt := graftAt.insert i graft
      trees := trees.insert i tree
    -- Base indices still select the original callee/retained occurrences.
    let expanded := finalRefs.mapIdx fun i root => (graftAt[i]?).map (·.root) |>.getD root
    let graftApart (i j : Nat) (left : Graft) : MetaM Expr := do
      let childApart ← mkAppM ``And.left #[← baseApart i j]
      let separated ← if let some right := graftAt[j]? then do
          let oldApart ← mkAppM ``Sem.Tv.Forest.apart_at
            #[forest,mkNatLit left.index,mkNatLit right.index,left.original,right.original,
              ← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit left.index]),
              ← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit right.index]),
              ← mkDecideProof (← mkAppM ``Ne #[mkNatLit left.index,mkNatLit right.index])]
          let oldApart ← mkAppM ``Sem.Tv.call_apart_identity
            #[doc,p[4]!,← mkAppM ``Sem.Tv.LiveRoot.value #[left.original],
              ← mkAppM ``Sem.Tv.LiveRoot.value #[right.original],
              (← inferType left.identity).getAppArgs[2]!,
              (← inferType right.identity).getAppArgs[2]!,left.identity,right.identity,
              ← mkAppM ``And.left #[oldApart]]
          mkAppM ``Sem.Tv.CallSubtree.apart_graft
            #[left.cut,right.cut,oldTyped,← layout (),left.tree,right.tree,left.toChild,right.toChild,
              left.notBack,right.notBack,← mkAppM ``Sem.Tv.ProtectedScope #[doc,id,input],
              left.scope,right.scope,← safeAt i,← safeAt j,oldApart,childApart]
        else if j < refs.size then do
          mkAppM ``Sem.Tv.CallSubtree.apart_changed
            #[left.cut,oldTyped,← layout (),left.tree,left.toChild,left.notBack,
              ← mkAppM ``Sem.Tv.ProtectedScope #[doc,id,input],
              ← mkAppM ``Sem.Tv.LiveRoot.value #[finalRefs[j]!],left.scope,← safeAt j,childApart]
        else do
          let (oldIndex,other) := retained[j-refs.size]!
          let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[other])
          let some frame := frameRows[key raw]? | throwError "graft lost its retained-root frame"
          let oldApart ← mkAppM ``Sem.Tv.Forest.apart_at
            #[forest,mkNatLit left.index,mkNatLit oldIndex,left.original,other,
              ← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit left.index]),
              ← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit oldIndex]),
              ← mkDecideProof (← mkAppM ``Ne #[mkNatLit left.index,mkNatLit oldIndex])]
          let oldApart ← mkAppM ``Sem.Tv.call_apart_identity
            #[doc,p[4]!,← mkAppM ``Sem.Tv.LiveRoot.value #[left.original],raw,
              (← inferType left.identity).getAppArgs[2]!,raw,left.identity,← ClassFacts.refl raw,
              ← mkAppM ``And.left #[oldApart]]
          mkAppM ``Sem.Tv.CallSubtree.apart_retained
            #[left.cut,oldTyped,← layout (),left.tree,left.toChild,left.notBack,raw,frame,
              oldApart,childApart]
      let rawLeft ← mkAppM ``Sem.Tv.LiveRoot.value #[expanded[i]!]
      let rawRight ← mkAppM ``Sem.Tv.LiveRoot.value #[expanded[j]!]
      let rightIdentity ← if let some right := graftAt[j]? then mkEqSymm right.identity
        else ClassFacts.refl rawRight
      let separated ← mkAppM ``Sem.Tv.call_apart_identity
        #[doc,heap,(← inferType left.identity).getAppArgs[2]!,
          (← inferType rightIdentity).getAppArgs[1]!,rawLeft,rawRight,
          ← mkEqSymm left.identity,rightIdentity,separated]
      mkAppM ``Sem.Tv.rootsApart_built #[expanded[i]!,expanded[j]!,
        ← ClassFacts.refl (← mkAppM ``Sem.Tv.LiveRoot.building #[expanded[i]!]),
        ← ClassFacts.refl (← mkAppM ``Sem.Tv.LiveRoot.building #[expanded[j]!]),separated]
    let apart (i j : Nat) : MetaM Expr := do
      if let some graft := graftAt[i]? then return ← graftApart i j graft
      if let some graft := graftAt[j]? then
        return ← mkAppM ``Sem.Tv.rootsApart_symm #[doc,heap,expanded[j]!,expanded[i]!,← graftApart j i graft]
      baseApart i j
    let mut result ← mkAppM ``Sem.Tv.call_shape_nil #[doc,heap]
    for i in (List.range expanded.size).reverse do
      let rest ← mkListLit (mkConst ``Sem.Tv.LiveRoot) (expanded.extract (i+1) expanded.size).toList
      let apartType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun other =>
        mkAppM ``Sem.Tv.RootsApart #[doc,heap,expanded[i]!,other]
      let row ← allIndexed rest apartType (i+1) fun j _ => apart i j
      result ← mkAppM ``Sem.Tv.call_shape_cons
        #[expanded[i]!,rest,← (trees[i]?).map pure |>.getD (baseTree i),row,result]
    shapeRoots := result
    post ← mkListLit (mkConst ``Sem.Tv.LiveRoot) expanded.toList
  let readyType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => mkAppM ``Sem.Tv.RootReady #[doc,heap,root]
  let ready ← all post readyType fun root => do
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    let some proof := readyRows[key raw]? | throwError "call root needs its completed post-heap readiness row"
    let wanted ← mkAppM ``Sem.Tv.RootReady #[doc,heap,root]
    if ← isDefEq (← inferType proof) wanted then return proof
    let source := (← inferType proof).getAppArgs[2]!
    let sourceRaw ← mkAppM ``Sem.Tv.LiveRoot.value #[source]
    let building ← mkAppM ``Sem.Tv.LiveRoot.building #[source]
    unless (← isDefEq sourceRaw raw) && (← isDefEq building (← mkAppM ``Sem.Tv.LiveRoot.building #[root])) do
      throwError "call root readiness has different flags or raw identity"
    let nullable ← mkAppM ``Sem.Tv.LiveRoot.nullable #[root]
    let left ← mkEq nullable (mkConst ``Bool.true)
    let right := mkNot (← mkEq raw (← mkAppM ``Sem.Val.ref #[← mkAppOptM ``Option.none #[some (mkConst ``Nat)]]))
    let nonnull ← if (← reduce nullable).isConstOf ``Bool.true then
        mkAppOptM ``Or.inl #[some left,some right,some (← ClassFacts.refl nullable)]
      else do
        let some prior := originalReady[key raw]? | throwError "call root needs its original root-nullness clause"
        let nonnull ← mkAppM ``And.left #[prior]
        unless ← isDefEq (← inferType nonnull) (mkApp2 (mkConst ``Or) left right) do
          throwError "call root has a different original root-nullness clause"
        pure nonnull
    let proof ← mkAppM ``Sem.Tv.rootReady_nullability
      #[doc,heap,sourceRaw,← mkAppM ``Sem.Tv.LiveRoot.nullable #[source],nullable,building,proof,nonnull]
    unless ← isDefEq (← inferType proof) wanted do
      throwError "call root readiness has different flags or raw identity"
    return proof
  -- The caller's read slots are evaluated once per theorem.
  let memoKey := ("noreads",toString (← reduce p[1]!),"")
  let nonemptyKey := ("caller-has-reads",memoKey.2.1,"")
  let known ← match memo with
    | some memo => pure ((← memo.get)[memoKey]?)
    | none => pure none
  let noReads ← match known with
    | some proof => pure (some proof)
    | none => do
      let buildEmpty : MetaM (Option Expr) := do
        if let some memo := memo then
          if (← memo.get).contains nonemptyKey then return none
        if let some proof ← ReadsNil.proof? doc p[1]! then return some proof
        unless (← ReadIndex.equation doc p[1]!).1.isAppOf ``List.nil do
          if let some memo := memo then memo.modify (·.insert nonemptyKey (mkConst ``True.intro))
          return none
        return some (← ReadIndex.equation doc p[1]!).2
      let proof ← buildEmpty
      if let (some memo,some proof) := (memo,proof) then
        unless proof.hasFVar do memo.modify (·.insert memoKey proof)
      pure proof
  let slotAvoid : Expr → MetaM Expr := fun raw => do
    let scalar ← mkAppM ``Sem.Tv.scalarValue #[raw]
    if (← reduce scalar).isConstOf ``Bool.true then
      return ← mkAppM ``Sem.Tv.call_scalar_slots #[doc,p[1]!,p[4]!,before,raw,← ClassFacts.refl scalar]
    if let some immutable ← immutableArg raw then
      return ← withLocalDeclD `n (mkConst ``Nat) fun n => do
        withLocalDeclD `footprint (← mkAppM ``Sem.fp #[doc,p[4]!,raw,n]) fun footprint => do
          mkLambdaFVars #[n,footprint] (← mkAppM ``Sem.Tv.ImmutableReach.no_fp #[immutable,n,footprint])
    let some path := paths[key raw]? <|> paths[key (← reduce raw)]?
      | throwError "caller slots need the argument's actual occurrence path"
    mkAppM ``Sem.Tv.RootPath.call_slots #[forest,path]
  let slotInputs ← if noReads.isSome then pure none else do
    let inputType ← predicate (mkConst ``Sem.Val) fun raw =>
      mkAppM ``Sem.Tv.CallSlotArg #[doc,p[1]!,input,heap,raw]
    some <$> all args inputType fun raw => do
      if let some frame := slotFrames[key raw]? <|> slotFrames[key (← reduce raw)]? then
        return ← mkAppM ``Sem.Tv.call_slot_arg_frame #[doc,p[1]!,input,heap,raw,frame]
      mkAppM ``Sem.Tv.call_slot_arg_apart #[doc,p[1]!,input,heap,raw,← slotAvoid raw]
  let slotFrame ← if noReads.isSome then pure none else do
    let receiverApart ← if isCtor then do
        let raw := call.input.arguments[0]!.value
        let some path := paths[key raw]? <|> paths[key (← reduce raw)]?
          | throwError "caller slots lost their constructor receiver occurrence"
        let root := (← inferType path).getAppArgs[4]!
        let member ← mkAppM ``List.mem_of_getElem? #[← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]
        mkAppM ``Sem.Tv.Forest.call_receiver_slots
          #[forest,root,member,← ClassFacts.refl (← mkAppM ``Sem.Tv.LiveRoot.building #[root]),
            receiver.appArg!,call.input.receiver.get!]
      else
        withLocalDeclD `n (mkConst ``Nat) fun n => do
          let impossibleType ← mkEq receiver (← mkAppM ``Option.some #[n])
          withLocalDeclD `impossible impossibleType fun impossible => do
            let target ← mkAppM ``Not #[← mkAppM ``Sem.slotReach #[doc,p[1]!,p[4]!,before,n]]
            mkLambdaFVars #[n,impossible] (← mkNoConfusion target impossible)
    some <$> mkAppM ``Sem.Tv.call_caller_slots_frame_framed
      #[doc,p[1]!,id,input,heap,statics,value,receiver,output.keeps,receiverSound,region,
        ← mkAppM ``Sem.Tv.HeapState.slotsLocated #[prior],slotInputs.get!,receiverApart]
  let readFrame ← if let some empty := noReads then
      mkAppM ``Sem.Tv.call_no_read_frame #[doc,p[1]!,p[2]!,p[4]!,heap,empty]
    else do
      let some anchor := slotAnchor | throwError "caller slots need their entry anchor"
      let some same := entryStatics | throwError "caller slots need their entry statics frame"
      mkAppM ``Sem.Tv.SlotAnchor.call_read_frame #[anchor,forest,same,slotFrame.get!]
  let buildingType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
    let b ← mkEq (← mkAppM ``Sem.Tv.LiveRoot.building #[root]) (mkConst ``Bool.true)
    withLocalDeclD `n (mkConst ``Nat) fun n => do
      let eq ← mkEq (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
        (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]])
      mkArrow b (← mkAppM ``Exists #[← mkLambdaFVars #[n] eq])
  -- Retained building receivers keep their old identities; every other root is settled.
  let retainedIndex := fun (root : Expr) => do
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    for (i,old) in retained do
      if ← isDefEq (← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[old])) raw then return some i
    return none
  let slots ← if let some empty := noReads then
      mkAppM ``Sem.Tv.call_no_slots #[doc,p[1]!,heap,before,post,empty]
    else do
      let slotType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
        withLocalDeclD `n (mkConst ``Nat) fun n => do
          mkForallFVars #[n] (← mkArrow (← mkAppM ``Sem.fp
            #[doc,heap,← mkAppM ``Sem.Tv.LiveRoot.value #[root],n])
            (← mkAppM ``Not #[← mkAppM ``Sem.slotReach #[doc,p[1]!,heap,before,n]]))
      let certificate ← IO.mkRef (none : Option Expr)
      let changedSlots (raw : Expr) : MetaM Expr := do
        let proof ← match ← certificate.get with
          | some proof => pure proof
          | none => do
            let universal ← readAccess doc call.callee returnRef memo
            let proof := mkAppN universal #[input,heap,statics,value,run]
            certificate.set (some proof)
            pure proof
        let facts := mkProj ``And 1 proof
        let argumentSafe : MetaM Expr := do
          let mut found := none
          for i in [:call.input.arguments.size] do
            if ← isDefEq call.input.arguments[i]!.value raw then
              found := some i
              break
          let some i := found | throwError "changed root needs read-scope provenance for its actual occurrence"
          let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl (← mkAppM ``getElem? #[args,mkNatLit i])]
          pure (mkApp2 (mkProj ``And 0 facts) raw
            (← mkAppM ``Sem.Tv.readScope_argument #[input,raw,member]))
        let safe ← if let (some result,some eq) := (resultRaw,output.returned) then do
            if ← isDefEq raw result then
              pure (mkAppN (mkProj ``And 1 facts) #[← ClassFacts.refl (mkConst ``Bool.true),raw,eq])
            else argumentSafe
          else argumentSafe
        let inputType ← predicate (mkConst ``Sem.Val) fun arg =>
          mkAppM ``Sem.Tv.CallChangedSlotArg #[doc,p[1]!,input,heap,raw,arg]
        let arguments ← all args inputType fun arg => do
          if let some frame := slotFrames[key arg]? <|> slotFrames[key (← reduce arg)]? then
            let mut rootIndex := none
            for i in [:rawRefs.size] do
              if ← isDefEq rawRefs[i]! raw then rootIndex := some i; break
            let some i := rootIndex | throwError "changed slot separation needs its callee root occurrence"
            let mut dropIndex := none
            for j in [:dropped.size] do
              if ← isDefEq dropped[j]! arg then dropIndex := some j; break
            let some j := dropIndex | throwError "scalar slot argument must remain outside the caller forest"
            let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl (← mkAppM ``getElem? #[callRoots,mkNatLit i])]
            let dropMember ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl (← mkAppM ``getElem? #[rest,mkNatLit j])]
            let apart ← mkAppM ``Sem.Tv.call_shape_rest_apart
              #[doc,heap,source,callRoots,rest,sourcePair,permutation,callRefs[i]!,arg,member,dropMember]
            return ← mkAppM ``Sem.Tv.call_changed_slot_frame #[doc,p[1]!,input,heap,raw,arg,frame,apart]
          mkAppM ``Sem.Tv.call_changed_slot_apart #[doc,p[1]!,input,heap,raw,arg,← slotAvoid arg]
        mkAppM ``Sem.Tv.call_changed_slots_framed
          #[doc,p[1]!,input,heap,raw,← mkAppM ``Sem.Tv.HeapState.slotsLocated #[prior],
            slotFrame.get!,arguments,safe]
      all post slotType fun root => do
        let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
        for (_,graft) in grafts do
          if ← isDefEq (← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[graft.root])) raw then
            let atRoot ← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit graft.index])
            let old ← mkAppM ``Sem.Tv.Forest.slots
              #[forest,graft.original,← mkAppM ``List.mem_of_getElem? #[atRoot]]
            let old ← mkAppM ``Sem.Tv.call_slots_identity
              #[doc,p[1]!,p[4]!,before,← mkAppM ``Sem.Tv.LiveRoot.value #[graft.original],
                (← inferType graft.identity).getAppArgs[2]!,graft.identity,old]
            let child ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[graft.child]]
            let apart ← mkAppM ``Sem.Tv.CallSubtree.call_slots
              #[graft.cut,p[1]!,before,oldTyped,← layout (),graft.tree,graft.toChild,graft.notBack,
                slotFrame.get!,old,← changedSlots child]
            return ← mkAppM ``Sem.Tv.call_slots_identity
              #[doc,p[1]!,heap,before,(← inferType graft.identity).getAppArgs[2]!,raw,
                ← mkEqSymm graft.identity,apart]
        let index ← retainedIndex root
        if index.isNone then return ← changedSlots raw
        let i := index.get!
        let some frame := frameRows[key raw]? | throwError "caller slots lost their retained-root frame"
        let old ← reduce (← mkAppM ``getElem? #[p[6]!,mkNatLit i])
        unless old.isAppOfArity ``Option.some 2 do throwError "caller slots lost their retained occurrence"
        let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit i])]
        mkAppM ``Sem.Tv.Forest.call_retained_slots #[forest,slotFrame.get!,old.appArg!,member,frame]
  let building ← all post buildingType fun root => do
    let type ← reduce (mkApp buildingType root)
    if (← reduce (← mkAppM ``Sem.Tv.LiveRoot.building #[root])).isConstOf ``Bool.true then
      let some i ← retainedIndex root | throwError "building call root is not a retained occurrence"
      let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl (← mkAppM ``getElem? #[p[6]!,mkNatLit i])]
      return ← mkAppM ``Sem.Tv.Forest.building #[forest,root,member]
    withLocalDeclD `impossible type.bindingDomain! fun impossible => do
      mkLambdaFVars #[impossible] (← mkNoConfusion type.bindingBody! impossible)
  let buildingSlotsType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
    let b ← mkEq (← mkAppM ``Sem.Tv.LiveRoot.building #[root]) (mkConst ``Bool.true)
    withLocalDeclD `n (mkConst ``Nat) fun n => do
      let eq ← mkEq (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
        (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]])
      let slot ← mkAppM ``Not #[← mkAppM ``Sem.slotReach #[doc,p[1]!,heap,before,n]]
      mkArrow b (← mkForallFVars #[n] (← mkArrow eq slot))
  let buildingSlots ← all post buildingSlotsType fun root => do
    let type ← reduce (mkApp buildingSlotsType root)
    if (← reduce (← mkAppM ``Sem.Tv.LiveRoot.building #[root])).isConstOf ``Bool.true then
      return ← withLocalDeclD `hb type.bindingDomain! fun hb => withLocalDeclD `n (mkConst ``Nat) fun n => do
        let eqType ← mkEq (← mkAppM ``Sem.Tv.LiveRoot.value #[root]) (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]])
        withLocalDeclD `eq eqType fun eq =>
          do
            let proof ← if let some empty := noReads then
                mkAppM ``Sem.Tv.call_no_slot_at #[doc,p[1]!,heap,before,empty,n]
              else do
                let member ← mkAppM ``List.mem_of_getElem? #[← ClassFacts.refl
                  (← mkAppM ``getElem? #[p[6]!,mkNatLit (← retainedIndex root).get!])]
                mkAppM ``Sem.Tv.Forest.call_building_slots #[forest,slotFrame.get!,root,member,hb,n,eq]
            mkLambdaFVars #[hb,n,eq] proof
    withLocalDeclD `impossible type.bindingDomain! fun impossible => do
      mkLambdaFVars #[impossible] (← mkNoConfusion type.bindingBody! impossible)
  let forest ← mkAppM ``Sem.Tv.Forest.call_rebuild
    #[forest,id,input,value,receiver,← ClassFacts.refl (← mkAppM ``Sem.Entry.heap #[input]),keeps,receiverSound,
      freshOrOwn,readFrame,post,← mkAppM ``And.left #[shapeRoots],← mkAppM ``And.right #[shapeRoots],
      slots,ready,building,buildingSlots]
  let mut forest := forest
  for raw in scalars.reverse do
    forest ← mkAppM ``Sem.Tv.Forest.scalar_cons #[forest,raw,← ClassFacts.refl (← mkAppM ``Sem.Tv.scalarValue #[raw])]
  let locatedPost := (← inferType forest).getAppArgs[6]!
  let mut locatedRows : Std.HashMap Expr Expr := {}
  for view in decoded.objects do
    let raw := (← inferType view).getAppArgs[1]!
    locatedRows := locatedRows.insert (key raw) (← mkAppM ``Sem.Tv.ObjectFacts.located #[view,doc,typed])
    let canonical ← mkAppM ``Sem.Tv.ObjectFacts.at_identity #[view]
    let raw := (← inferType canonical).getAppArgs[1]!
    locatedRows := locatedRows.insert (key raw) (← mkAppM ``Sem.Tv.ObjectFacts.located #[canonical,doc,typed])
  for view in decoded.arrays do
    let raw := (← inferType view).getAppArgs[4]!
    locatedRows := locatedRows.insert (key raw) (← mkAppM ``Sem.Tv.ArrayFacts.located #[view,typed])
    let canonical ← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view]
    let raw := (← inferType canonical).getAppArgs[4]!
    locatedRows := locatedRows.insert (key raw) (← mkAppM ``Sem.Tv.ArrayFacts.located #[canonical,typed])
  for view in decoded.tags do
    let raw := (← inferType view).getAppArgs[1]!
    locatedRows := locatedRows.insert (key raw) (← mkAppM ``Sem.Tv.Tagged.located #[view,doc,typed])
  -- Nullable result rows need not expose a nonnull storage view. Their
  -- actual semantic descriptor check still locates the returned root.
  if returnRef then
    if let some accepted := returnAccepted then
      let a := (← inferType accepted).getAppArgs[1]!.getAppArgs
      let raw ← reduce a[3]!
      unless locatedRows.contains (key raw) do
        let located ← mkAppM ``Sem.Tv.located_of_accepts #[doc,heap,a[2]!,a[3]!,typed,accepted]
        locatedRows := (locatedRows.insert (key a[3]!) located).insert (key raw) located
  let locatedType ← predicate (mkConst ``Sem.Tv.LiveRoot) fun root => do
    mkAppM ``Sem.Tv.Located #[heap,← mkAppM ``Sem.Tv.LiveRoot.value #[root]]
  let located ← all locatedPost locatedType fun root => do
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    if let some proof := locatedRows[key raw]? then return proof
    -- Old roots retain their actual stored location by domain extension.
    let some proof := old[key raw]? | throwError "call root has no actual post-heap location"
    return ← mkAppM ``Sem.Tv.call_old_located #[prior,heap,typed,domain,raw,proof]
  let state ← mkAppM ``Sem.Tv.HeapState.call_rebuild_located #[prior,typed,domain,forest,located]
  let state ← mkAppM ``Sem.Tv.HeapState.statics_eq #[state,statics,staticsEq]
  let resultFresh ← resultRaw.mapM fun raw => do
    let some eq := output.returned | throwError "reference result lost its return equation"
    mkAppM ``Sem.Tv.call_result_fresh #[doc,id,call.callee,input,heap,statics,raw,
      ← ClassFacts.refl ctor,← ClassFacts.refl (← mkAppM ``Sem.Ir.Method.id #[call.callee]),
      output.shape,mkApp2 returned raw eq]
  let mut nextAllocated : Std.HashSet Nat := {}
  for i in [:disposable.size] do
    if disposable[i]! then nextAllocated := nextAllocated.insert (scalars.size+i)
  for i in [:retained.size] do
    if allocated.contains retained[i]!.1 then
      nextAllocated := nextAllocated.insert (scalars.size+disposable.size+i)
  let mut rebuilt : BoundaryRows.Views := {}
  let mut postArrays : Std.HashMap Expr Expr := {}
  for view in decoded.arrays do
    let a := (← inferType view).getAppArgs
    let canonical ← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view]
    let raw ← reduce (← inferType canonical).getAppArgs[4]!
    postArrays := (postArrays.insert (key a[4]!) view).insert (key raw) canonical
  for (raw,view) in views.arrays.toArray do
    let identity ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
    let some completed := postArrays[key (← inferType identity).getAppArgs[2]!]?
      | continue
    let oldIdentity := (← inferType identity).getAppArgs
    let fromRaw ← if ← isDefEq raw oldIdentity[1]! then pure identity
      else if ← isDefEq raw oldIdentity[2]! then ClassFacts.refl raw
      else throwError "call array alias has a different raw identity"
    let same ← mkEqTrans fromRaw (← mkAppM ``Sem.Tv.ArrayFacts.raw #[completed])
    let row ← mkAppM ``Sem.Tv.ArrayFacts.with_identity #[completed,raw,same]
    rebuilt := {rebuilt with arrays := rebuilt.arrays.insert raw row}
  let mut postObjects : Std.HashMap Expr Expr := {}
  for view in decoded.objects do
    let canonical ← mkAppM ``Sem.Tv.ObjectFacts.at_identity #[view]
    postObjects := (postObjects.insert (key (← inferType view).getAppArgs[1]!) view).insert
      (key (← inferType canonical).getAppArgs[1]!) canonical
  for (raw,view) in views.objects.toArray do
    let identity ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
    let some completed := postObjects[key (← inferType identity).getAppArgs[2]!]?
      | continue
    let oldIdentity := (← inferType identity).getAppArgs
    let fromRaw ← if ← isDefEq raw oldIdentity[1]! then pure identity
      else if ← isDefEq raw oldIdentity[2]! then ClassFacts.refl raw
      else throwError "call object alias has a different raw identity"
    let same ← mkEqTrans fromRaw (← mkAppM ``Sem.Tv.ObjectFacts.raw #[completed])
    let row ← mkAppM ``Sem.Tv.ObjectFacts.with_identity #[completed,raw,same]
    rebuilt := {rebuilt with objects := rebuilt.objects.insert raw row}
  let written ← (← values call.metadata.writes).mapM fun n => do
    let some n ← getNatValue? n | throwError "call write-back index is not a literal"
    return n
  let mut writebacks := #[]
  let mut interiorFrames := {}
  for (_,graft) in grafts.qsort (fun a b => a.2.argument < b.2.argument) do
    let mut childRaw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[graft.childRoot])
    unless parents.contains (key childRaw) do throwError "call write-back lost its saved parent"
    let mut childAddress := graft.child
    let mut below := mkApp2 (mkConst ``Sem.Reach.refl) p[4]! childAddress
    let mut visited : Std.HashSet Expr := {}
    repeat
      let some parent := parents[key childRaw]? | break
      if visited.contains (key childRaw) then throwError "call write-back has a cyclic saved parent path"
      visited := visited.insert (key childRaw)
      if parent.arrayIndex.isNone then
        let some fieldKey := parent.fieldKey | throwError "call write-back lost its saved field key"
        let some slot := parent.fieldSlot | throwError "call write-back lost its saved field slot"
        let some view := views.objects[key parent.raw]? | throwError "call write-back lost its pre-heap object view"
        let view ← atAddress view false
        let v := (← inferType view).getAppArgs
        let identity ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
        let some path ← ReferenceOrigin.atRaw paths v[1]! identity
          | throwError "call write-back parent lost its actual occurrence"
        let toParent ← mkAppM ``Sem.Tv.RootPath.to_identity #[path,v[3]!,identity]
        let toParent ← mkAppM ``Sem.Tv.call_reach_identity
          #[p[4]!,← mkAppM ``Sem.Tv.LiveRoot.value #[graft.original],
            (← inferType graft.identity).getAppArgs[2]!,v[3]!,graft.identity,toParent]
        let stored ← mkAppM ``Sem.Tv.ObjectFacts.stored #[view]
        let edge ← mkAppM ``Sem.Tv.object_value_edge #[p[4]!,v[3]!,v[2]!,v[4]!,fieldKey,childAddress,stored,slot]
        let frame ← mkAppM ``Sem.Tv.CallSubtree.ancestor_frame
          #[graft.cut,oldTyped,← layout (),graft.tree,v[3]!,childAddress,← mkAppM ``Sem.Slot.field #[fieldKey],toParent,edge,below]
        let row ← mkAppM ``Sem.Tv.ObjectFacts.frame #[p[4]!,heap,v[1]!,v[2]!,v[3]!,v[4]!,view,frame]
        let canonical ← mkAppM ``Sem.Tv.ObjectFacts.at_identity #[row]
        let canonicalRaw := (← inferType canonical).getAppArgs[1]!
        rebuilt := {rebuilt with objects := (rebuilt.objects.insert (key v[1]!) row).insert (key canonicalRaw) canonical}
        for ((fields,cls,name),oldField) in views.fields.toArray do
          if fields == v[4]! then
            let field ← ReferenceEval.typedSlot doc {heapTyped := some typed} row (mkStrLit cls) (mkStrLit name)
              (some (← mkAppM ``Sem.Tv.FieldFacts.stored #[oldField]))
            let same ← mkAppM ``Option.some.inj
              #[← mkEqTrans (← mkEqSymm (← mkAppM ``Sem.Tv.FieldFacts.stored #[field]))
                (← mkAppM ``Sem.Tv.FieldFacts.stored #[oldField])]
            let field ← mkAppM ``Sem.Tv.FieldFacts.value_eq
              #[field,(← inferType oldField).getAppArgs[6]!,same]
            rebuilt := {rebuilt with fields := rebuilt.fields.insert (fields,cls,name) field}
        -- The sibling fields: the record's own spine, or, for a record known
        -- only by its field facts, its class's declarations.
        let mut rest ← reduce v[4]!
        unless rest.isAppOf ``List.nil || rest.isAppOfArity ``List.cons 3 do
          let decls ← reduce (← mkAppM ``Sem.fieldsOf #[doc,v[2]!])
          unless decls.isAppOfArity ``Option.some 2 do throwError "call parent has no finite field spine"
          rest := decls.appArg!
        repeat
          rest ← reduce rest
          if rest.isAppOf ``List.nil then break
          unless rest.isAppOfArity ``List.cons 3 do throwError "call parent has no finite field spine"
          let pair ← reduce rest.getAppArgs[1]!
          let a := pair.getAppArgs
          unless ← isDefEq a[2]! fieldKey do
            let k := (← reduce a[2]!).getAppArgs
            let .lit (.strVal cls) ← reduce k[2]! | throwError "nonliteral sibling field class"
            let .lit (.strVal name) ← reduce k[3]! | throwError "nonliteral sibling field name"
            let (raw,rawSlot) ← if let some field := views.fields[(v[4]!,cls,name)]? then
                pure ((← inferType field).getAppArgs[6]!,← mkAppM ``Sem.Tv.FieldFacts.stored #[field])
              else if (← reduce v[4]!).isAppOf ``List.cons || (← reduce v[4]!).isAppOf ``List.nil then
                pure (a[3]!,← ClassFacts.refl (← mkAppM ``Sem.lookup #[v[4]!,a[2]!]))
              else throwError "call parent sibling has no field fact"
            let frame ← mkAppM ``Sem.Tv.CallSubtree.field_ancestor_sibling
              #[graft.cut,oldTyped,← layout (),graft.tree,v[3]!,childAddress,v[2]!,v[4]!,fieldKey,a[2]!,raw,toParent,
                stored,slot,rawSlot,
                ← mkDecideProof (← mkAppM ``Ne #[a[2]!,fieldKey]),below]
            interiorFrames := interiorFrames.insert (key raw) frame
            -- Current rows can name this same sibling by its physical
            -- address. Index its frame through the actual raw equality.
            if let some same := views.equations[key raw]? then
              let equality ← inferType same
              if equality.isAppOfArity ``Eq 3 && equality.getAppArgs[0]!.isConstOf ``Sem.Val &&
                  (← isDefEq equality.getAppArgs[1]! raw) then
                let canonical ← reduce equality.getAppArgs[2]!
                let atAddress ← mkAppM ``Sem.Tv.heapFrame_raw
                  #[(← inferType frame).getAppArgs[0]!,heap,canonical,raw,← mkEqSymm same,frame]
                interiorFrames := interiorFrames.insert (key canonical) atAddress
          rest := rest.getAppArgs[2]!
        if written.contains graft.argument then
          writebacks := writebacks.push (.field parent.raw childRaw parent.ctor)
        let step := mkAppN (mkConst ``Sem.Reach.step)
          #[p[4]!,v[3]!,v[3]!,childAddress,mkApp2 (mkConst ``Sem.Reach.refl) p[4]! v[3]!,
            ← mkAppM ``Sem.Slot.field #[fieldKey],edge]
        below ← mkAppM ``Sem.Tv.reach_trans #[p[4]!,v[3]!,childAddress,graft.child,step,below]
        childAddress := v[3]!
        childRaw := parent.raw
        continue
      let some savedIndex := parent.arrayIndex | throwError "call write-back needs its field-parent abstraction"
      let some slot := parent.arraySlot | throwError "call write-back lost its saved array slot"
      let some view := views.arrays[key parent.raw]? | throwError "call write-back lost its pre-heap array view"
      let view ← atAddress view true
      let v := (← inferType view).getAppArgs
      let some child := postArrays[key childRaw]? | throwError "call write-back needs its completed child array"
      let a := (← inferType child).getAppArgs
      let some law ← ReferenceFrame.arrayLaw v[0]! | throwError "call write-back needs its parent's abstraction law"
      let changed := a[5]!
      let some parentPath ← ReferenceOrigin.atRaw paths v[4]! (← mkAppM ``Sem.Tv.ArrayFacts.raw #[view])
        | throwError "call write-back parent lost its actual occurrence"
      let toParent ← mkAppM ``Sem.Tv.RootPath.to_identity
        #[parentPath,v[6]!,← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]]
      let toParent ← mkAppM ``Sem.Tv.call_reach_identity
        #[p[4]!,← mkAppM ``Sem.Tv.LiveRoot.value #[graft.original],
          (← inferType graft.identity).getAppArgs[2]!,v[6]!,graft.identity,toParent]
      let i ← mkAppM ``BitVec.toNat #[savedIndex]
      let (_,rawIdentity) ← ReferenceEval.rawReference {arrays := views.arrays,objects := views.objects} childRaw
      let abstracted ← mkAppM ``Sem.Tv.ArrayFacts.abs_model #[child]
      let reader := (← inferType abstracted).getAppArgs[1]!.appFn!
      let childAbs ← mkEqTrans (← mkEqSymm (← mkCongrArg reader rawIdentity))
        abstracted
      let row ← mkAppM ``Sem.Tv.CallSubtree.array_ancestor
        #[law,graft.cut,oldTyped,← layout (),graft.tree,v[4]!,v[5]!,v[6]!,childAddress,v[7]!,v[8]!,v[9]!,
          i,changed,toParent,view,slot,below,childAbs]
      let canonical ← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[row]
      let canonicalRaw := (← inferType canonical).getAppArgs[4]!
      rebuilt := {rebuilt with arrays := (rebuilt.arrays.insert (key v[4]!) row).insert (key canonicalRaw) canonical}
      postArrays := (postArrays.insert (key v[4]!) row).insert (key canonicalRaw) canonical
      if written.contains graft.argument then
        let bound := mkAppN (mkConst ``Sem.Tv.array_slot_bound)
          (v ++ #[i,← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[childAddress]],view,slot])
        writebacks := writebacks.push (.array
          (← mkAppM ``AchatesProof.Array.aastore_ok #[v[9]!,savedIndex,changed,bound])
          (← mkAppM ``Sem.Tv.ArrayFacts.call_writeback #[view,savedIndex,changed,bound]))
      let edge ← mkAppM ``Sem.Tv.array_value_edge
        #[p[4]!,v[6]!,v[7]!,v[8]!,i,childAddress,← mkAppM ``Sem.Tv.ArrayFacts.stored #[view],slot]
      let step := mkAppN (mkConst ``Sem.Reach.step)
        #[p[4]!,v[6]!,v[6]!,childAddress,mkApp2 (mkConst ``Sem.Reach.refl) p[4]! v[6]!,
          ← mkAppM ``Sem.Slot.elem #[i],edge]
      below ← mkAppM ``Sem.Tv.reach_trans #[p[4]!,v[6]!,childAddress,graft.child,step,below]
      childAddress := v[6]!
      childRaw := parent.raw
  let result : Transport := {state,readiness := cache,frames := frameRows,resultFresh,allocated := nextAllocated,rebuilt,writebacks,interiorFrames}
  return {result with receiver,receiverSound,slotFrame}

/-- Check the model operations in callee argument order against their saved
raw paths. The continuation is visited only after these finite write-backs. -/
def writeBack (doc before after : Expr) (oldViews newViews : BoundaryRows.Views)
    (model : Expr) (transport : Transport) (equations : Std.HashMap Expr Expr := {}) :
    MetaM (Expr × Expr) := do
  let mut current := model
  let mut equality ← ClassFacts.refl model
  for writeback in transport.writebacks do
    -- A nested write-back block is reassociated first.
    let (normalized,reassociated) ← ReferenceEval.normalizeBind current
    if normalized != current then
      equality ← mkEqTrans equality reassociated
      current := normalized
    let (advanced,readEquality) ← KnownReads.advance current equations
    equality ← mkEqTrans equality readEquality
    current := advanced
    let head ← ReferenceEval.modelHead current
    unless head.isAppOfArity ``Bind.bind 6 do throwError "call needs its saved parent write-back bind"
    let a := head.getAppArgs
    let proof ← match writeback with
      | .array canonical original =>
        if ← isDefEq a[4]! (← inferType canonical).getAppArgs[1]! then pure canonical
        else if ← isDefEq a[4]! (← inferType original).getAppArgs[1]! then pure original
        else
          -- A root a loop varies names its contents by its indexed equation.
          let op := a[4]!
          let o := op.getAppArgs
          let some known := equations[o[1]!.consumeMData]? |
            throwError "call parent write-back has a different array, index or child"
          let rewritten := mkAppN op.getAppFn (o.set! 1 (← inferType known).getAppArgs[2]!)
          let operand ← withLocalDeclD `parentArray (← inferType o[1]!) fun x =>
            mkLambdaFVars #[x] (mkAppN op.getAppFn (o.set! 1 x))
          let change ← mkCongrArg operand known
          if ← isDefEq rewritten (← inferType canonical).getAppArgs[1]! then mkEqTrans change canonical
          else if ← isDefEq rewritten (← inferType original).getAppArgs[1]! then mkEqTrans change original
          else throwError "call parent write-back has a different array, index or child"
      | .field parent child building => do
        let op := a[4]!
        unless op.isAppOfArity ``Java.putfield 5 do throwError "call parent path needs its field write-back"
        let args := op.getAppArgs
        let carrier ← mkAppM ``Option #[args[0]!]
        let row (ty heap raw : Expr) (building : Bool := false) := mkAppOptM ``Sem.abstract
          #[some ty,none,some doc,some heap,some (mkConst ``Bool.false),some raw,
            some (mkConst (if building then ``Bool.true else ``Bool.false))]
        let read (label : String) (views : BoundaryRows.Views) (row : Expr) := do
          try BoundaryRows.read views row
          catch err => throwError "call field {label}: {err.toMessageData}"
        let oldRow ← row carrier before parent building
        let (oldRead,oldProof) ← read "entry parent" oldViews oldRow
        let (old,_) ← BoundaryRows.atModel oldViews oldRow oldRead oldProof args[2]!
        let childRow ← row args[1]! after child
        let (changed,changedProof) ← read "updated child" newViews childRow
        let (changed,_) ← BoundaryRows.atModel newViews childRow changed changedProof args[4]!
        unless ← isDefEq args[2]! old do
          throwError "call field write-back has a different parent"
        unless ← isDefEq args[4]! changed do
          throwError "call field write-back has a different child"
        let mut proof ← mkAppM ``Java.putfield_def #[args[2]!,args[3]!,args[4]!]
        let mut result ← reduce (← inferType proof).getAppArgs[2]!
        -- A parent the model names by a variable: the write-back of the record
        -- read for it, equal through both sides' equations.
        unless result.isAppOfArity ``JResult.ok 2 do
          let (left,leftEq) ← BoundaryRows.modelFormDeep oldViews args[2]!
          let (right,_) ← BoundaryRows.modelFormDeep oldViews oldRead
          unless ← isDefEq left right do throwError "call field write-back is not successful"
          let operand ← withLocalDeclD `parentObject (← inferType args[2]!) fun x =>
            mkLambdaFVars #[x] (mkAppN op.getAppFn (args.set! 2 x))
          proof ← mkEqTrans (← mkCongrArg operand leftEq) (← mkAppM ``Java.putfield_def #[left,args[3]!,args[4]!])
          result ← reduce (← inferType proof).getAppArgs[2]!
          unless result.isAppOfArity ``JResult.ok 2 do throwError "call field write-back is not successful"
        let postRow ← row carrier after parent building
        let (post,postProof) ← read "updated parent" newViews postRow
        let wanted ← mkAppM ``Option.some #[result.appArg!]
        let (post,_) ← BoundaryRows.atModel newViews postRow post postProof wanted
        unless ← isDefEq wanted post do
          throwError "call field write-back updates a different field"
        pure proof
    let eq := (← inferType proof).getAppArgs
    let result ← reduce eq[2]!
    unless result.isAppOfArity ``JResult.ok 2 do throwError "call parent write-back is not successful"
    let binder := mkLambda `parentResult .default (← inferType a[4]!)
      (mkAppN head.getAppFn (a.set! 4 (mkBVar 0)))
    equality ← mkEqTrans equality (← mkCongrArg binder proof)
    current := (mkApp a[5]! result.appArg!).headBeta
  return (current,equality)

/-- Restore only views whose actual occurrence has a full retained-root frame.
The maps contain the current input/live views, not a history of old nodes. -/
def views (heap : Expr) (transport : Transport) (paths : ReferenceOrigin.Paths)
    (prior : BoundaryRows.Views) : MetaM BoundaryRows.Views := do
  let mut retainedPaths := {}
  for (raw,path) in paths.toArray do
    let root := (← inferType path).getAppArgs[4]!
    let rootRaw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    if transport.frames.contains (key rootRaw) then retainedPaths := retainedPaths.insert raw path
  let paths ← ReferenceOrigin.fields retainedPaths prior.objects prior.fields
  let frameFor (raw identity : Expr) : MetaM (Option Expr) := do
    if let some frame := transport.interiorFrames[key raw]? then return some frame
    if let some frame := transport.interiorFrames[key (← reduce (← inferType identity).getAppArgs[2]!)]? then
      return some (← mkAppM ``Sem.Tv.heapFrame_raw
        #[(← inferType frame).getAppArgs[0]!,heap,raw,(← inferType identity).getAppArgs[2]!,identity,frame])
    let some path ← ReferenceOrigin.atRaw paths raw identity | return none
    let root := (← inferType path).getAppArgs[4]!
    let rootRaw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    let some frame := transport.frames[key rootRaw]? | return none
    return some (← mkAppM ``Sem.Tv.RootPath.call_frame #[path,frame])
  let mut result : BoundaryRows.Views := transport.rebuilt
  let mut seen : Std.HashMap Expr (Option Expr) := {}
  let mut parents : Std.HashMap Expr (Expr × Expr) := {}
  for (raw,view) in prior.objects.toArray do
    let proof ← if let some cached := seen[view]? then pure cached else do
      let identity ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
      let some frame ← frameFor (← inferType view).getAppArgs[1]! identity | pure none
      let a := (← inferType view).getAppArgs
      let next ← mkAppM ``Sem.Tv.ObjectFacts.reach_frame
        #[a[0]!,heap,a[1]!,a[2]!,a[3]!,a[4]!,view,frame]
      let rootFrame ← mkAppM ``Sem.Tv.heapFrame_raw
        #[a[0]!,heap,← reduce (← inferType identity).getAppArgs[2]!,a[1]!,← mkEqSymm identity,frame]
      parents := parents.insert a[4]! (view,rootFrame)
      pure (some next)
    seen := seen.insert view proof
    if let some proof := proof then result := {result with objects := result.objects.insert raw proof}
  for (raw,view) in prior.arrays.toArray do
    let proof ← if let some cached := seen[view]? then pure cached else do
      let a := (← inferType view).getAppArgs
      let some law ← ReferenceFrame.arrayLaw a[0]! | pure none
      let identity ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
      let some frame ← frameFor a[4]! identity | pure none
      pure (some (← mkAppM ``Sem.Tv.ArrayFacts.frame
        #[law,a[2]!,a[3]!,heap,a[4]!,a[5]!,a[6]!,a[7]!,a[8]!,a[9]!,view,frame]))
    seen := seen.insert view proof
    if let some proof := proof then result := {result with arrays := result.arrays.insert raw proof}
  for (index,view) in prior.fields.toArray do
    let a := (← inferType view).getAppArgs
    if let some (parent,frame) := parents[a[2]!]? then
      let p := (← inferType parent).getAppArgs
      let next ← mkAppM ``Sem.Tv.FieldFacts.call_frame
        #[a[0]!,a[1]!,heap,p[3]!,p[2]!,a[2]!,a[3]!,a[4]!,a[5]!,a[6]!,view,
          ← mkAppM ``Sem.Tv.ObjectFacts.stored #[parent],frame]
      result := {result with fields := result.fields.insert index next}
  let mut laws : Std.HashMap Expr Expr := {}
  for (index,row) in prior.rows.toArray do
    let equation := (← inferType row).getAppArgs
    let a := equation[1]!.getAppArgs
    let some frame ← frameFor a[5]! (← ClassFacts.refl a[5]!) | continue
    -- A stale row is never advanced with a frame from a later heap.
    unless ← isDefEq a[3]! (← inferType frame).getAppArgs[0]! do continue
    let law ← if let some law := laws[a[1]!]? then pure law
      else FrameReader.build a[0]! a[1]!
    laws := laws.insert a[1]! law
    let same ← mkAppM ``Sem.Tv.abstract_of_frame #[law,a[2]!,a[3]!,heap,a[5]!,a[4]!,a[6]!,frame]
    let next ← mkEqTrans same row
    result := {result with rows := result.rows.insert index next}
    if let some reader ← NodeReader.inspect? a[0]! a[1]! then
      let tag ← NodeReader.tagged reader next
      result := {result with tags := result.tags.insert (key a[5]!) tag}
  return result

end AchatesProof.Tv.ReferenceCallTransport
