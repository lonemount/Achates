import AchatesProof.Tv.ReferenceStore
import AchatesProof.Tv.ReferenceOrigin
import AchatesProof.Tv.SiblingFrame
import AchatesProof.Tv.CallSubtree
import AchatesProof.Tv.ValueGraph
import Lean

/-! Frame the fixed input views and current live local values at a scalar
store. The inventory does not accumulate old witnesses or old bindings.
Every address or subtree separation is a kernel-checked proof. -/
namespace AchatesProof.Tv.ReferenceFrame
open Lean Meta

private def key (e : Expr) : Expr := e.consumeMData
private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e
private def fixed (name : Name) (args : Array Expr) : MetaM Expr := pure (mkAppN (mkConst name) args)

abbrev Occurrences := Std.HashMap Expr (Nat × Expr)

/-- Index positions once. Equal raw values do not merge the forest itself. -/
def occurrences (forest : Option Expr) : MetaM Occurrences := do
  let some forest := forest | return {}
  let mut rest := (← inferType forest).getAppArgs[6]!
  let mut roots := {}
  let mut index := 0
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "forest roots are not a finite list"
    let root := rest.getAppArgs[1]!
    let raw ← reduce (← fixed ``Sem.Tv.LiveRoot.value #[root])
    roots := roots.insert (key raw) (index,root)
    index := index + 1
    rest := rest.getAppArgs[2]!
  return roots

private def rawFor (value proof : Expr) : MetaM Expr := do
  let eq := (← inferType proof).getAppArgs
  if ← isDefEq value eq[1]! then return proof
  if ← isDefEq value eq[2]! then return ← mkEqRefl value
  throwError "frame root has a different actual identity"

private def findRoot (roots : Occurrences) (raw : Expr) (proof : Expr) : MetaM (Option (Nat × Expr)) := do
  if let some root := roots[key raw]? then return some root
  return roots[key (← inferType proof).getAppArgs[2]!]?

/-- The five scalar instances and recursively their array instances have the
proved frame law. An arbitrary Abs instance has no assumed law. -/
partial def arrayLaw (ty : Expr) : MetaM (Option Expr) := do
  for (scalar,law) in [( ``JInt, ``Sem.Tv.absFrame_int),( ``JLong, ``Sem.Tv.absFrame_long),
      ( ``Bool, ``Sem.Tv.absFrame_bool),( ``JByte, ``Sem.Tv.absFrame_byte),( ``JShort, ``Sem.Tv.absFrame_short)] do
    if ← isDefEq ty (mkConst scalar) then return some (mkConst law)
  let ty ← reduce ty
  unless ty.isAppOfArity ``Option 1 do return none
  let array ← reduce ty.appArg!
  unless array.isAppOfArity ``Subtype 2 do return none
  let list ← reduce array.getAppArgs[0]!
  unless list.isAppOfArity ``List 1 do return none
  let some child ← arrayLaw list.appArg! | return none
  return some (← mkAppM ``Sem.Tv.absFrame_array #[child])

private def forestFrame (doc : Expr) (update : ReferenceStore.Update) (roots : Occurrences)
    (paths : ReferenceOrigin.Paths)
    (forest : Option Expr) (raw rawProof : Expr) : MetaM (Option Expr) := do
  let some forest := forest | return none
  let old := update.originalView.get!
  let t := (← inferType old).getAppArgs
  let isArray := (← inferType old).isAppOf ``Sem.Tv.ArrayFacts
  let oldRaw := t[if isArray then 4 else 1]!
  let oldProof ← mkAppM (if isArray then ``Sem.Tv.ArrayFacts.raw else ``Sem.Tv.ObjectFacts.raw) #[old]
  if let (some source,some other) := (← ReferenceOrigin.atRaw paths oldRaw oldProof,
      ← ReferenceOrigin.atRaw paths raw rawProof) then
    let a := (← instantiateMVars (← inferType source)).getAppArgs
    let b := (← instantiateMVars (← inferType other)).getAppArgs
    let some i ← getNatValue? (← reduce a[3]!) | throwError "root occurrence has no literal index: {a[3]!}"
    let some j ← getNatValue? (← reduce b[3]!) | throwError "root occurrence has no literal index: {b[3]!}"
    if i != j then
      let stored := (← inferType update.stored).getAppArgs[2]!.appArg!
      let mutable ← if stored.isAppOf ``Sem.Obj.arr then
          pure (some (mkAppN (mkConst ``Sem.Tv.mutable_at_array)
            (#[doc,t[if isArray then 3 else 0]!,update.target] ++ stored.getAppArgs ++ #[update.stored])))
        else if stored.isAppOf ``Sem.Obj.obj then do
          let owned ← mkAppM ``Sem.valueClass #[doc,stored.getAppArgs[0]!]
          let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
          if ownedValue.isConstOf ``Bool.false then
            pure (some (mkAppN (mkConst ``Sem.Tv.mutable_at_object)
              (#[doc,t[if isArray then 3 else 0]!,update.target] ++ stored.getAppArgs ++ #[update.stored,ownedEq])))
          else pure none
        else pure none
      if let some mutable := mutable then
        let f := (← inferType forest).getAppArgs
        let apart := mkAppN (mkConst ``Sem.Tv.Forest.apart_at)
          (f ++ #[forest,a[3]!,b[3]!,a[4]!,b[4]!,
            ← mkAppM ``Sem.Tv.RootPath.occurrence #[source],← mkAppM ``Sem.Tv.RootPath.occurrence #[other],
            ← mkDecideProof (← mkAppM ``Ne #[a[3]!,b[3]!])])
        let proof := mkAppN (mkConst ``Sem.Tv.RootPath.store_frame)
          #[doc,f[4]!,f[6]!,a[3]!,b[3]!,a[4]!,b[4]!,oldRaw,raw,
            source,other,update.target,update.replacement,apart,oldProof,mutable]
        return some (mkExpectedPropHint proof (← mkAppM ``Sem.Tv.HeapFrame
          #[f[4]!,← mkAppM ``Sem.St.heap #[update.post],← mkAppM ``Sem.reach #[f[4]!,raw]]))
  let some (i,a) ← findRoot roots oldRaw oldProof | return none
  -- A building receiver is reached from no other root: what another root's
  -- path reaches is framed by the receiver's isolation.
  if (← reduce (← fixed ``Sem.Tv.LiveRoot.building #[a])).isConstOf ``Bool.true then
    if let some other ← ReferenceOrigin.atRaw paths raw rawProof then
      let b := (← instantiateMVars (← inferType other)).getAppArgs
      if let some j ← getNatValue? (← reduce b[3]!) then
        if i != j then
          let f := (← inferType forest).getAppArgs
          let atIndex ← mkAppM ``getElem? #[f[6]!,mkNatLit i]
          let apart := mkAppN (mkConst ``Sem.Tv.Forest.apart_at)
            (f ++ #[forest,mkNatLit i,b[3]!,a,b[4]!,← mkEqRefl atIndex,
              ← mkAppM ``Sem.Tv.RootPath.occurrence #[other],← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,b[3]!])])
          let rootRaw ← reduce (← fixed ``Sem.Tv.LiveRoot.value #[a])
          let rootProof ← rawFor rootRaw oldProof
          let hv := mkExpectedPropHint rootProof (← mkEq (← mkAppM ``Sem.Tv.LiveRoot.value #[a])
            (← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[update.target]]))
          let building ← mkAppM ``Sem.Tv.LiveRoot.building #[a]
          let proof ← mkAppM ``Sem.Tv.RootPath.building_frame
            #[other,apart,update.target,mkExpectedPropHint (← mkEqRefl building) (← mkEq building (mkConst ``Bool.true)),
              hv,update.replacement]
          return some (mkExpectedPropHint proof (← mkAppM ``Sem.Tv.HeapFrame
            #[f[4]!,← mkAppM ``Sem.St.heap #[update.post],← mkAppM ``Sem.reach #[f[4]!,raw]]))
  let some (j,b) ← findRoot roots raw rawProof | return none
  if i == j then return none
  let f := (← inferType forest).getAppArgs
  let atIndex := fun (n : Nat) => mkAppM ``getElem? #[f[6]!,mkNatLit n]
  let apart ← fixed ``Sem.Tv.Forest.apart_at
    (f ++ #[forest,mkNatLit i,mkNatLit j,a,b,← mkEqRefl (← atIndex i),← mkEqRefl (← atIndex j),
      ← mkDecideProof (← mkAppM ``Ne #[mkNatLit i,mkNatLit j])])
  let rootRaw ← reduce (← fixed ``Sem.Tv.LiveRoot.value #[a])
  let rootProof ← rawFor rootRaw oldProof
  let frame ← if isArray then
      fixed ``Sem.Tv.RootsApart.array_store_frame
        #[doc,f[4]!,a,b,update.target,t[7]!,t[8]!,update.replacement,apart,rootProof,update.stored]
    else do
      let owned ← fixed ``Sem.valueClass #[doc,t[2]!]
      let (ownedValue,ownedProof) ← ValueGraph.classEquation owned
      let building ← fixed ``Sem.Tv.LiveRoot.building #[a]
      let ownedEq ← mkEq owned (mkConst ``Bool.false)
      let buildingEq ← mkEq building (mkConst ``Bool.true)
      let guard ← if ownedValue.isConstOf ``Bool.false then
          mkAppOptM ``Or.inl #[some ownedEq,some buildingEq,some ownedProof]
        else if (← reduce building).isConstOf ``Bool.true then
          mkAppOptM ``Or.inr #[some ownedEq,some buildingEq,some (← mkEqRefl building)]
        else return none
      fixed ``Sem.Tv.RootsApart.object_store_frame
        #[doc,f[4]!,a,b,update.target,t[2]!,t[4]!,update.replacement,apart,rootProof,update.stored,guard]
  let rootRaw ← reduce (← fixed ``Sem.Tv.LiveRoot.value #[b])
  let same ← if ← isDefEq raw rootRaw then mkEqRefl raw
    else pure (mkExpectedPropHint rawProof (← mkEq raw rootRaw))
  return some (← fixed ``Sem.Tv.heapFrame_raw
    #[f[4]!,← fixed ``Sem.St.heap #[update.post],raw,rootRaw,same,frame])

/-- A successful row without an object/array storage view may still have
an actual root path. Retain its complete reach through the same checked
forest separation used for storage views. -/
def retainedFrame? (doc : Expr) (update : ReferenceStore.Update) (roots : Occurrences)
    (paths : ReferenceOrigin.Paths) (forest : Option Expr) (raw : Expr) : MetaM (Option Expr) := do
  unless update.originalView.isSome do return none
  forestFrame doc update roots paths forest raw (← mkEqRefl raw)

/-- Lookup an address inequality directly, or derive one from incompatible
storage tags. Equal scalar fields or equal model arrays are never inspected. -/
private def different (update : ReferenceStore.Update) (view : Expr)
    (lookupProp : Expr → MetaM (Option Expr)) (equations : Std.HashMap Expr Expr := {}) :
    MetaM (Option Expr) := do
  let ty ← inferType view
  let t := ty.getAppArgs
  let isArray := ty.isAppOf ``Sem.Tv.ArrayFacts
  let n := t[if isArray then 6 else 3]!
  if ← isDefEq n update.target then return none
  let proposition ← mkAppM ``Ne #[n,update.target]
  if let some proof ← lookupProp proposition then return some proof
  if let some proof ← lookupProp (← mkAppM ``Ne #[update.target,n]) then
    return some (← mkAppM ``Ne.symm #[proof])
  let stored ← mkAppM (if isArray then ``Sem.Tv.ArrayFacts.stored else ``Sem.Tv.ObjectFacts.stored) #[view]
  let before := (← inferType stored).getAppArgs[2]!.appArg!
  let target := (← inferType update.stored).getAppArgs[2]!.appArg!
  let a := before.getAppArgs
  let b := target.getAppArgs
  let mismatch ← if before.isAppOf ``Sem.Obj.arr && target.isAppOf ``Sem.Obj.obj then
      fixed ``Sem.Tv.array_object_ne (a ++ b)
    else if before.isAppOf ``Sem.Obj.obj && target.isAppOf ``Sem.Obj.arr then do
      let proof ← fixed ``Sem.Tv.array_object_ne (b ++ a)
      mkAppM ``Ne.symm #[proof]
    else if before.isAppOf ``Sem.Obj.obj && target.isAppOf ``Sem.Obj.obj then do
      let .lit (.strVal left) ← reduce a[0]! | return none
      let .lit (.strVal right) ← reduce b[0]! | return none
      if left == right then return none
      fixed ``Sem.Tv.objects_class_ne
        #[a[0]!,b[0]!,a[1]!,b[1]!,← mkDecideProof (← mkAppM ``Ne #[a[0]!,b[0]!])]
    else if before.isAppOf ``Sem.Obj.arr && target.isAppOf ``Sem.Obj.arr then do
      -- Distinct element tags, decided on their literal descriptors (a row
      -- `I` beside its parent's `arr I`).
      -- A decoded tag is read through its indexed equation.
      let resolve := fun (tag : Expr) => do
        match equations[tag.consumeMData]? with
        | some eq => pure ((← inferType eq).getAppArgs[2]!,some eq)
        | none => pure (← instantiateMVars tag,none)
      let (left,leftEq) ← resolve a[0]!
      let (right,rightEq) ← resolve b[0]!
      let some different ← ReferenceEval.decideTrue? (← mkAppM ``Ne #[left,right]) | return none
      let leftEq ← match leftEq with | some eq => pure eq | none => mkEqRefl a[0]!
      let rightEq ← match rightEq with | some eq => pure eq | none => mkEqRefl b[0]!
      let different ← mkAppM ``Sem.Tv.ty_ne_resolve #[leftEq,rightEq,different]
      fixed ``Sem.Tv.arrays_elem_ne #[a[0]!,b[0]!,a[1]!,b[1]!,different]
    else return none
  return some (← fixed ``Sem.Tv.stored_ne
    #[t[if isArray then 3 else 0]!,n,update.target,before,target,stored,update.stored,mismatch])

/-- A captured parent record can outlive a later reader's field witness.
Frame only that exact record, at this store's actual pre-heap and a proved
distinct address. No claim about its reachable child values is made. -/
def recordAfter? (update : ReferenceStore.Update) (view heap : Expr) : MetaM (Option Expr) := do
  let type ← inferType view
  unless type.isAppOfArity ``Sem.Tv.ObjectFacts 5 do return none
  let some original := update.originalView | return none
  let originalType ← inferType original
  unless originalType.isAppOfArity ``Sem.Tv.ObjectFacts 5 ||
      originalType.isAppOfArity ``Sem.Tv.ArrayFacts 10 do return none
  let a := originalType.getAppArgs
  let before := a[if originalType.isAppOf ``Sem.Tv.ArrayFacts then 3 else 0]!
  let o := type.getAppArgs
  unless ← isDefEq o[0]! before do return none
  let some apart ← different update view (fun _ => pure none) | return none
  let framed ← fixed ``Sem.Tv.ObjectFacts.set_frame
    #[o[0]!,o[1]!,o[2]!,o[3]!,update.target,o[4]!,update.replacement,view,apart]
  let target := (← inferType framed).getAppArgs.set! 0 heap
  return some (mkExpectedPropHint framed (mkAppN type.getAppFn target))

structure Views where
  arrays : Std.HashMap Expr Expr := {}
  objects : Std.HashMap Expr Expr := {}

/-- A saved field edge: the parent's raw spelling, the field key and the
slot equation `lookup fields key = some child`. -/
structure SiblingParent where
  raw : Expr
  key : Expr
  slot : Expr

/-- A saved element edge: the parent array's raw spelling, the index and the
slot equation `parent.values[index.toNat]? = some child`. -/
structure ElemParent where
  raw : Expr
  index : Expr
  slot : Expr

/-- What separates two field children of one object, or two element
children of one array: their saved or decoded slots, the current typed heap
and the forest's trees. -/
structure Siblings where
  parents : Std.HashMap Expr SiblingParent := {}
  fields : Std.HashMap (Expr × String × String) Expr := {}
  elems : Std.HashMap Expr ElemParent := {}
  typed : Expr

/-- A slot equation restated at the child's address through a view's raw
equation, when the stored spelling is that view's raw value. -/
private def slotAt (slot raw rawProof : Expr) : MetaM (Option Expr) := do
  let rhs := (← inferType slot).getAppArgs[2]!
  let target := (← inferType rawProof).getAppArgs[2]!
  if ← isDefEq rhs (← mkAppM ``Option.some #[target]) then return some slot
  unless ← isDefEq rhs (← mkAppM ``Option.some #[raw]) do return none
  let someFn ← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)]
  return some (← mkEqTrans slot (← mkCongrArg someFn rawProof))

/-- Frame a view beside the written node when both are field children of
one object of a root's tree, at different keys. -/
private def siblingFrame (doc : Expr) (update : ReferenceStore.Update) (paths : ReferenceOrigin.Paths)
    (forest : Option Expr) (objects : Std.HashMap Expr Expr) (siblings : Siblings)
    (raw rawProof : Expr) : MetaM (Option Expr) := do
  let some forest := forest | return none
  let some old := update.originalView | return none
  let oldType ← inferType old
  let isArray := oldType.isAppOf ``Sem.Tv.ArrayFacts
  let t := oldType.getAppArgs
  let targetRaw := t[if isArray then 4 else 1]!
  let targetProof ← mkAppM (if isArray then ``Sem.Tv.ArrayFacts.raw else ``Sem.Tv.ObjectFacts.raw) #[old]
  let canonical := (← inferType targetProof).getAppArgs[2]!
  let some parent := siblings.parents[key targetRaw]? <|> siblings.parents[key canonical]? | return none
  let some parentView := objects[key parent.raw]? | return none
  let pv := (← inferType parentView).getAppArgs
  let some slotY ← slotAt parent.slot targetRaw targetProof | return none
  unless ← isDefEq (← inferType slotY).getAppArgs[1]! (← mkAppM ``Sem.lookup #[pv[4]!,parent.key]) do return none
  -- The framed view's own slot in the same parent.
  let xAddress := (← inferType rawProof).getAppArgs[2]!
  let mut found : Option (Expr × Expr) := none
  if let some saved := siblings.parents[key raw]? <|> siblings.parents[key xAddress]? then
    if ← isDefEq saved.raw parent.raw then
      if let some slot ← slotAt saved.slot raw rawProof then found := some (saved.key,slot)
  if found.isNone then
    for ((fields,cls,name),view) in siblings.fields.toArray do
      unless fields.consumeMData == pv[4]!.consumeMData do continue
      let f := (← inferType view).getAppArgs
      unless (← isDefEq f[6]! raw) || (← isDefEq f[6]! xAddress) do continue
      let stored ← mkAppM ``Sem.Tv.FieldFacts.stored #[view]
      let some slot ← slotAt stored raw rawProof | continue
      found := some (← mkAppM ``Prod.mk #[mkStrLit cls,mkStrLit name],slot)
      break
  let some (keyX,slotX) := found | return none
  unless ← isDefEq (← inferType slotX).getAppArgs[1]! (← mkAppM ``Sem.lookup #[pv[4]!,keyX]) do return none
  let some different ← ReferenceEval.decideTrue? (← mkAppM ``Ne #[keyX,parent.key]) | return none
  let some path ← ReferenceOrigin.atRaw paths pv[1]! (← mkAppM ``Sem.Tv.ObjectFacts.raw #[parentView]) | return none
  let p := (← inferType path).getAppArgs
  let f := (← inferType forest).getAppArgs
  let member ← mkAppM ``List.mem_of_getElem? #[← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]
  let tree := mkAppN (mkConst ``Sem.Tv.Forest.trees) (f ++ #[forest,p[4]!,member])
  let toParent ← mkAppM ``Sem.Tv.RootPath.reaches_object #[path,parentView]
  let stored := (← inferType update.stored).getAppArgs[2]!.appArg!
  let heap := t[if isArray then 3 else 0]!
  let mutable ← if stored.isAppOf ``Sem.Obj.arr then
      pure (mkAppN (mkConst ``Sem.Tv.mutable_at_array) (#[doc,heap,update.target] ++ stored.getAppArgs ++ #[update.stored]))
    else do
      let owned ← mkAppM ``Sem.valueClass #[doc,stored.getAppArgs[0]!]
      let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
      unless ownedValue.isConstOf ``Bool.false do return none
      pure (mkAppN (mkConst ``Sem.Tv.mutable_at_object)
        (#[doc,heap,update.target] ++ stored.getAppArgs ++ #[update.stored,ownedEq]))
  let x := (← reduce xAddress).appArg!.appArg!
  let some layout ← ValueGraph.layout? doc | return none
  let frame ← mkAppM ``Sem.Tv.sibling_field_frame
    #[doc,heap,← mkAppM ``Sem.Tv.LiveRoot.value #[p[4]!],pv[3]!,pv[2]!,pv[4]!,x,update.target,keyX,parent.key,
      update.replacement,siblings.typed,layout,tree,toParent,
      ← mkAppM ``Sem.Tv.ObjectFacts.stored #[parentView],slotX,slotY,different,mutable]
  let frame ← mkAppM ``Sem.Tv.heapFrame_raw #[heap,← fixed ``Sem.St.heap #[update.post],raw,xAddress,rawProof,
    mkExpectedPropHint frame (← mkAppM ``Sem.Tv.HeapFrame #[heap,← fixed ``Sem.St.heap #[update.post],
      ← mkAppM ``Sem.reach #[heap,xAddress]])]
  return some frame

/-- Frame a view beside the written node when both are element children of
one array of a root's tree, at different indices: their saved slots are
stated at the parent's current view. -/
private def elemSiblingFrame (doc : Expr) (update : ReferenceStore.Update) (paths : ReferenceOrigin.Paths)
    (forest : Option Expr) (arrays : Std.HashMap Expr Expr) (siblings : Siblings)
    (raw rawProof : Expr) : MetaM (Option Expr) := do
  let some forest := forest | return none
  let some old := update.originalView | return none
  let oldType ← inferType old
  let isArray := oldType.isAppOf ``Sem.Tv.ArrayFacts
  let t := oldType.getAppArgs
  let targetRaw := t[if isArray then 4 else 1]!
  let targetProof ← mkAppM (if isArray then ``Sem.Tv.ArrayFacts.raw else ``Sem.Tv.ObjectFacts.raw) #[old]
  let canonical := (← inferType targetProof).getAppArgs[2]!
  let some parent := siblings.elems[key targetRaw]? <|> siblings.elems[key canonical]? | return none
  let some parentView := arrays[key parent.raw]? | return none
  let pv := (← inferType parentView).getAppArgs
  let xAddress := (← inferType rawProof).getAppArgs[2]!
  let some saved := siblings.elems[key raw]? <|> siblings.elems[key xAddress]? | return none
  unless ← isDefEq saved.raw parent.raw do return none
  let some slotY ← slotAt parent.slot targetRaw targetProof | return none
  let some slotX ← slotAt saved.slot raw rawProof | return none
  let values ← mkAppM ``Sem.Arr.values #[pv[8]!]
  let iY ← mkAppM ``BitVec.toNat #[parent.index]
  let iX ← mkAppM ``BitVec.toNat #[saved.index]
  unless ← isDefEq (← inferType slotY).getAppArgs[1]! (← mkAppM ``getElem? #[values,iY]) do return none
  unless ← isDefEq (← inferType slotX).getAppArgs[1]! (← mkAppM ``getElem? #[values,iX]) do return none
  let some different ← ReferenceEval.decideTrue? (← mkAppM ``Ne #[iX,iY]) | return none
  let some path ← ReferenceOrigin.atRaw paths pv[4]! (← mkAppM ``Sem.Tv.ArrayFacts.raw #[parentView]) | return none
  let p := (← inferType path).getAppArgs
  let f := (← inferType forest).getAppArgs
  let member ← mkAppM ``List.mem_of_getElem? #[← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]
  let tree := mkAppN (mkConst ``Sem.Tv.Forest.trees) (f ++ #[forest,p[4]!,member])
  let toParent ← mkAppM ``Sem.Tv.RootPath.reaches_array #[path,parentView]
  let stored := (← inferType update.stored).getAppArgs[2]!.appArg!
  let heap := t[if isArray then 3 else 0]!
  let mutable ← if stored.isAppOf ``Sem.Obj.arr then
      pure (mkAppN (mkConst ``Sem.Tv.mutable_at_array) (#[doc,heap,update.target] ++ stored.getAppArgs ++ #[update.stored]))
    else do
      let owned ← mkAppM ``Sem.valueClass #[doc,stored.getAppArgs[0]!]
      let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
      unless ownedValue.isConstOf ``Bool.false do return none
      pure (mkAppN (mkConst ``Sem.Tv.mutable_at_object)
        (#[doc,heap,update.target] ++ stored.getAppArgs ++ #[update.stored,ownedEq]))
  let x := (← reduce xAddress).appArg!.appArg!
  let some layout ← ValueGraph.layout? doc | return none
  let frame ← mkAppM ``Sem.Tv.sibling_elem_frame
    #[doc,heap,← mkAppM ``Sem.Tv.LiveRoot.value #[p[4]!],pv[6]!,pv[7]!,pv[8]!,x,update.target,iX,iY,
      update.replacement,siblings.typed,layout,tree,toParent,
      ← mkAppM ``Sem.Tv.ArrayFacts.stored #[parentView],slotX,slotY,different,mutable]
  let frame ← mkAppM ``Sem.Tv.heapFrame_raw #[heap,← fixed ``Sem.St.heap #[update.post],raw,xAddress,rawProof,
    mkExpectedPropHint frame (← mkAppM ``Sem.Tv.HeapFrame #[heap,← fixed ``Sem.St.heap #[update.post],
      ← mkAppM ``Sem.reach #[heap,xAddress]])]
  return some frame

/-- Frame a view that is an element child of the written array itself: its
saved slot is stated at the array's own view before the write (a move's
restated view has other storage). -/
private def childElemFrame (doc : Expr) (update : ReferenceStore.Update) (paths : ReferenceOrigin.Paths)
    (forest : Option Expr) (arrays : Std.HashMap Expr Expr) (siblings : Siblings) (raw rawProof : Expr) :
    MetaM (Option Expr) := do
  let some forest := forest | return none
  let some original := update.originalView | return none
  unless (← inferType original).isAppOf ``Sem.Tv.ArrayFacts do return none
  let o := (← inferType original).getAppArgs
  let old := (arrays[key o[4]!]?).getD original
  let t := (← inferType old).getAppArgs
  unless ← isDefEq t[6]! o[6]! do return none
  let targetProof ← mkAppM ``Sem.Tv.ArrayFacts.raw #[old]
  let canonical := (← inferType targetProof).getAppArgs[2]!
  let xAddress := (← inferType rawProof).getAppArgs[2]!
  let some saved := siblings.elems[key raw]? <|> siblings.elems[key xAddress]? | return none
  unless (← isDefEq saved.raw t[4]!) || (← isDefEq saved.raw canonical) do return none
  let some slotX ← slotAt saved.slot raw rawProof | return none
  let iX ← mkAppM ``BitVec.toNat #[saved.index]
  unless ← isDefEq (← inferType slotX).getAppArgs[1]!
      (← mkAppM ``getElem? #[← mkAppM ``Sem.Arr.values #[t[8]!],iX]) do return none
  let storedProof ← mkAppM ``Sem.Tv.ArrayFacts.stored #[old]
  let stored := (← inferType storedProof).getAppArgs[2]!.appArg!
  let some path ← ReferenceOrigin.atRaw paths t[4]! targetProof | return none
  let p := (← inferType path).getAppArgs
  let f := (← inferType forest).getAppArgs
  let member ← mkAppM ``List.mem_of_getElem? #[← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]
  let tree := mkAppN (mkConst ``Sem.Tv.Forest.trees) (f ++ #[forest,p[4]!,member])
  let toParent ← mkAppM ``Sem.Tv.RootPath.reaches_array #[path,old]
  let heap := t[3]!
  let mutable := mkAppN (mkConst ``Sem.Tv.mutable_at_array)
    (#[doc,heap,t[6]!] ++ stored.getAppArgs ++ #[storedProof])
  let x := (← reduce xAddress).appArg!.appArg!
  let some layout ← ValueGraph.layout? doc | return none
  let frame ← mkAppM ``Sem.Tv.child_elem_frame
    #[doc,heap,← mkAppM ``Sem.Tv.LiveRoot.value #[p[4]!],t[6]!,t[7]!,t[8]!,x,iX,update.replacement,
      siblings.typed,layout,tree,toParent,storedProof,slotX,mutable]
  let frame ← mkAppM ``Sem.Tv.heapFrame_raw #[heap,← fixed ``Sem.St.heap #[update.post],raw,xAddress,rawProof,
    mkExpectedPropHint frame (← mkAppM ``Sem.Tv.HeapFrame #[heap,← fixed ``Sem.St.heap #[update.post],
      ← mkAppM ``Sem.reach #[heap,xAddress]])]
  return some frame

/-- Frame a view that is a field child of the written object itself: its
saved or decoded slot is stated at the object's record before the write. -/
private def childFieldFrame (doc : Expr) (update : ReferenceStore.Update) (paths : ReferenceOrigin.Paths)
    (forest : Option Expr) (objects : Std.HashMap Expr Expr) (siblings : Siblings) (raw rawProof : Expr) :
    MetaM (Option Expr) := do
  let some forest := forest | return none
  let some original := update.originalView | return none
  unless (← inferType original).isAppOf ``Sem.Tv.ObjectFacts do return none
  let o := (← inferType original).getAppArgs
  let old := (objects[key o[1]!]?).getD original
  let t := (← inferType old).getAppArgs
  unless ← isDefEq t[3]! o[3]! do return none
  let targetProof ← mkAppM ``Sem.Tv.ObjectFacts.raw #[old]
  let canonical := (← inferType targetProof).getAppArgs[2]!
  let xAddress := (← inferType rawProof).getAppArgs[2]!
  -- The framed node's slot in the written object's record.
  let mut found : Option (Expr × Expr) := none
  if let some saved := siblings.parents[key raw]? <|> siblings.parents[key xAddress]? then
    if (← isDefEq saved.raw t[1]!) || (← isDefEq saved.raw canonical) then
      if let some slot ← slotAt saved.slot raw rawProof then found := some (saved.key,slot)
  if found.isNone then
    for ((fields,cls,name),view) in siblings.fields.toArray do
      unless fields.consumeMData == t[4]!.consumeMData do continue
      let f := (← inferType view).getAppArgs
      unless (← isDefEq f[6]! raw) || (← isDefEq f[6]! xAddress) do continue
      let some slot ← slotAt (← mkAppM ``Sem.Tv.FieldFacts.stored #[view]) raw rawProof | continue
      found := some (← mkAppM ``Prod.mk #[mkStrLit cls,mkStrLit name],slot)
      break
  let some (keyX,slotX) := found | return none
  unless ← isDefEq (← inferType slotX).getAppArgs[1]! (← mkAppM ``Sem.lookup #[t[4]!,keyX]) do return none
  let some path ← ReferenceOrigin.atRaw paths t[1]! targetProof | return none
  let p := (← inferType path).getAppArgs
  let f := (← inferType forest).getAppArgs
  let member ← mkAppM ``List.mem_of_getElem? #[← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]
  let tree := mkAppN (mkConst ``Sem.Tv.Forest.trees) (f ++ #[forest,p[4]!,member])
  let toParent ← mkAppM ``Sem.Tv.RootPath.reaches_object #[path,old]
  let heap := t[0]!
  let storedProof ← mkAppM ``Sem.Tv.ObjectFacts.stored #[old]
  let owned ← mkAppM ``Sem.valueClass #[doc,t[2]!]
  let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
  unless ownedValue.isConstOf ``Bool.false do return none
  let mutable := mkAppN (mkConst ``Sem.Tv.mutable_at_object)
    #[doc,heap,t[3]!,t[2]!,t[4]!,storedProof,ownedEq]
  let x := (← reduce xAddress).appArg!.appArg!
  let some layout ← ValueGraph.layout? doc | return none
  let frame ← mkAppM ``Sem.Tv.child_field_frame
    #[doc,heap,← mkAppM ``Sem.Tv.LiveRoot.value #[p[4]!],t[3]!,t[2]!,t[4]!,x,keyX,update.replacement,
      siblings.typed,layout,tree,toParent,storedProof,slotX,mutable]
  let frame ← mkAppM ``Sem.Tv.heapFrame_raw #[heap,← fixed ``Sem.St.heap #[update.post],raw,xAddress,rawProof,
    mkExpectedPropHint frame (← mkAppM ``Sem.Tv.HeapFrame #[heap,← fixed ``Sem.St.heap #[update.post],
      ← mkAppM ``Sem.reach #[heap,xAddress]])]
  return some frame

/-- One field edge above a node: the parent's view, the field key and the
parent's slot naming the node's address. -/
private structure FieldLevel where
  child : Expr
  parent : Expr
  key : Expr
  slot : Expr
  /-- An element edge's index; a field edge has none. -/
  index : Option Expr := none
  deriving Inhabited

/-- The field parent of a node: its saved parent slot, or a decoded field
slot of a current object view. -/
private def fieldParent (objects : Std.HashMap Expr Expr) (siblings : Siblings) (raw rawProof : Expr) :
    MetaM (Option (Expr × Expr × Expr)) := do
  let address := (← inferType rawProof).getAppArgs[2]!
  if let some saved := siblings.parents[key raw]? <|> siblings.parents[key address]? then
    if let some view := objects[key saved.raw]? then
      if let some slot ← slotAt saved.slot raw rawProof then
        let p := (← inferType view).getAppArgs
        if ← isDefEq (← inferType slot).getAppArgs[1]! (← mkAppM ``Sem.lookup #[p[4]!,saved.key]) then
          return some (view,saved.key,slot)
  for ((fields,cls,name),field) in siblings.fields.toArray do
    let f := (← inferType field).getAppArgs
    unless (← isDefEq f[6]! raw) || (← isDefEq f[6]! address) do continue
    let some slot ← slotAt (← mkAppM ``Sem.Tv.FieldFacts.stored #[field]) raw rawProof | continue
    for (_,view) in objects.toArray do
      unless (← inferType view).getAppArgs[4]!.consumeMData == fields.consumeMData do continue
      return some (view,← mkAppM ``Prod.mk #[mkStrLit cls,mkStrLit name],slot)
  return none

/-- The element parent of a node: its saved parent slot, at the parent
array's current view. -/
private def elemParent (arrays : Std.HashMap Expr Expr) (siblings : Siblings) (raw rawProof : Expr) :
    MetaM (Option (Expr × Expr × Expr)) := do
  let address := (← inferType rawProof).getAppArgs[2]!
  let some saved := siblings.elems[key raw]? <|> siblings.elems[key address]? | return none
  let view? ← match arrays[key saved.raw]? with
    | some view => pure (some view)
    | none => arrays.toArray.findSomeM? fun (_,view) => do
      return if (← inferType view).getAppArgs[4]!.consumeMData == saved.raw.consumeMData then some view else none
  let some view := view? | return none
  let some slot ← slotAt saved.slot raw rawProof | return none
  let p := (← inferType view).getAppArgs
  let wanted ← mkAppM ``getElem? #[← mkAppM ``Sem.Arr.values #[p[8]!],← mkAppM ``BitVec.toNat #[saved.index]]
  unless ← isDefEq (← inferType slot).getAppArgs[1]! wanted do return none
  return some (view,saved.index,slot)

/-- A node's field and element ancestors, nearest first, at most `depth`. -/
private def fieldAncestors (objects : Std.HashMap Expr Expr) (siblings : Siblings) (raw rawProof : Expr)
    (depth : Nat := 8) (arrays : Std.HashMap Expr Expr := {}) : MetaM (Array FieldLevel) := do
  let mut levels := #[]
  let mut raw := raw
  let mut rawProof := rawProof
  for _ in [:depth] do
    let child := (← reduce (← inferType rawProof).getAppArgs[2]!).appArg!.appArg!
    if let some (view,fieldKey,slot) ← fieldParent objects siblings raw rawProof then
      levels := levels.push {child,parent := view,key := fieldKey,slot}
      raw := (← inferType view).getAppArgs[1]!
      rawProof ← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
    else if let some (view,index,slot) ← elemParent arrays siblings raw rawProof then
      levels := levels.push {child,parent := view,key := index,slot,index := some index}
      raw := (← inferType view).getAppArgs[4]!
      rawProof ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
    else break
  return levels

/-- `Reach h top bottom` down a node's ancestors, from level `top` to the node. -/
private def reachDown (heap : Expr) (levels : Array FieldLevel) (top : Nat) : MetaM Expr := do
  let start := levels[top]!.child
  let mut proof := mkAppN (mkConst ``Sem.Reach.refl) #[heap,start]
  for k in (List.range top).reverse do
    let l := levels[k]!
    let p := (← inferType l.parent).getAppArgs
    if let some index := l.index then
      unless ← isDefEq p[3]! heap do throwError "element ancestor at another heap"
      let i ← mkAppM ``BitVec.toNat #[index]
      let edge := mkAppN (mkConst ``Sem.Tv.array_value_edge)
        #[heap,p[6]!,p[7]!,p[8]!,i,l.child,← mkAppM ``Sem.Tv.ArrayFacts.stored #[l.parent],l.slot]
      proof := mkAppN (mkConst ``Sem.Reach.step) #[heap,start,p[6]!,l.child,proof,← mkAppM ``Sem.Slot.elem #[i],edge]
    else
      unless ← isDefEq p[0]! heap do throwError "field ancestor at another heap"
      let edge := mkAppN (mkConst ``Sem.Tv.object_value_edge)
        #[heap,p[3]!,p[2]!,p[4]!,l.key,l.child,← mkAppM ``Sem.Tv.ObjectFacts.stored #[l.parent],l.slot]
      proof := mkAppN (mkConst ``Sem.Reach.step) #[heap,start,p[3]!,l.child,proof,← mkAppM ``Sem.Slot.field #[l.key],edge]
  return proof

/-- Frame a view below another field child of a common object ancestor of
the written node, in a root's tree: the two branches are separate subtrees. -/
private def branchFrame (doc : Expr) (update : ReferenceStore.Update) (paths : ReferenceOrigin.Paths)
    (forest : Option Expr) (objects : Std.HashMap Expr Expr) (siblings : Siblings)
    (raw rawProof : Expr) (arrays : Std.HashMap Expr Expr := {}) : MetaM (Option Expr) := do
  let some forest := forest | return none
  let some old := update.originalView | return none
  let oldType ← inferType old
  let isArray := oldType.isAppOf ``Sem.Tv.ArrayFacts
  let t := oldType.getAppArgs
  let heap := t[if isArray then 3 else 0]!
  let targetRaw := t[if isArray then 4 else 1]!
  let targetProof ← mkAppM (if isArray then ``Sem.Tv.ArrayFacts.raw else ``Sem.Tv.ObjectFacts.raw) #[old]
  let targetLevels ← fieldAncestors objects siblings targetRaw targetProof 8 arrays
  if targetLevels.isEmpty then return none
  let framedLevels ← fieldAncestors objects siblings raw rawProof 8 arrays
  let stored := (← inferType update.stored).getAppArgs[2]!.appArg!
  for i in [:targetLevels.size] do
    for j in [:framedLevels.size] do
      let a := targetLevels[i]!
      let b := framedLevels[j]!
      -- The two branches part at a field of a common object.
      unless a.index.isNone && b.index.isNone do continue
      let pa := (← inferType a.parent).getAppArgs
      unless ← isDefEq pa[3]! (← inferType b.parent).getAppArgs[3]! do continue
      unless ← isDefEq (← inferType b.slot).getAppArgs[1]! (← mkAppM ``Sem.lookup #[pa[4]!,b.key]) do continue
      let some different ← ReferenceEval.decideTrue? (← mkAppM ``Ne #[b.key,a.key]) | continue
      let some path ← ReferenceOrigin.atRaw paths pa[1]! (← mkAppM ``Sem.Tv.ObjectFacts.raw #[a.parent]) | continue
      let p := (← inferType path).getAppArgs
      let f := (← inferType forest).getAppArgs
      let member ← mkAppM ``List.mem_of_getElem? #[← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]
      let tree := mkAppN (mkConst ``Sem.Tv.Forest.trees) (f ++ #[forest,p[4]!,member])
      let toParent ← mkAppM ``Sem.Tv.RootPath.reaches_object #[path,a.parent]
      let mutable ← if stored.isAppOf ``Sem.Obj.arr then
          pure (mkAppN (mkConst ``Sem.Tv.mutable_at_array) (#[doc,heap,update.target] ++ stored.getAppArgs ++ #[update.stored]))
        else do
          let owned ← mkAppM ``Sem.valueClass #[doc,stored.getAppArgs[0]!]
          let (ownedValue,ownedEq) ← ValueGraph.classEquation owned
          unless ownedValue.isConstOf ``Bool.false do return none
          pure (mkAppN (mkConst ``Sem.Tv.mutable_at_object)
            (#[doc,heap,update.target] ++ stored.getAppArgs ++ #[update.stored,ownedEq]))
      let z := framedLevels[0]!.child
      let some layout ← ValueGraph.layout? doc | return none
      let frame ← mkAppM ``Sem.Tv.branch_field_frame
        #[doc,heap,← mkAppM ``Sem.Tv.LiveRoot.value #[p[4]!],pa[3]!,pa[2]!,pa[4]!,b.child,a.child,z,update.target,
          b.key,a.key,update.replacement,siblings.typed,layout,tree,toParent,
          ← mkAppM ``Sem.Tv.ObjectFacts.stored #[a.parent],b.slot,a.slot,different,
          ← reachDown heap targetLevels i,← reachDown heap framedLevels j,mutable]
      let address := (← inferType rawProof).getAppArgs[2]!
      return some (← mkAppM ``Sem.Tv.heapFrame_raw #[heap,← fixed ``Sem.St.heap #[update.post],raw,address,rawProof,
        mkExpectedPropHint frame (← mkAppM ``Sem.Tv.HeapFrame #[heap,← fixed ``Sem.St.heap #[update.post],
          ← mkAppM ``Sem.reach #[heap,address]])])
  return none

/-- The only scan is the fixed input inventory plus current local bindings.
Old fact maps and the continuation are never scanned. Unproved frames are
omitted; using such a reference then fails at the consuming node. -/
def build (goal : MVarId) (doc : Expr) (update : ReferenceStore.Update)
    (seeds : Array Expr) (locals : Option ReferenceEval.Locals) (roots : Occurrences)
    (paths : ReferenceOrigin.Paths)
    (forest : Option Expr) (arrays objects : Std.HashMap Expr Expr)
    (lookupProp : Expr → MetaM (Option Expr)) (equations : Std.HashMap Expr Expr := {})
    (siblings : Option Siblings := none) :
    MetaM (MVarId × Views) := do
  let keys := seeds ++ (locals.map (·.bindings.map (key ∘ Prod.snd))).getD #[]
  -- Every spelling that named a view names its retained view: a saved parent
  -- may name it by another raw value than the live local's.
  let mut spellings : Std.HashMap Expr (Array Expr) := {}
  for (k,v) in arrays.toArray ++ objects.toArray do
    spellings := spellings.insert v ((spellings.getD v #[]).push k)
  let mut goal := goal
  let mut result : Views := {}
  let mut seen : Std.HashMap Expr (Option Expr) := {}
  for raw in keys do
    let view := arrays[raw]? <|> objects[raw]?
    let some view := view | continue
    let isArray := arrays.contains raw
    let (next,framed) ← if let some cached := seen[view]? then pure (goal,cached) else goal.withContext do
      let t := (← inferType view).getAppArgs
      let n := t[if isArray then 6 else 3]!
      if ← isDefEq n update.target then return (goal,none)
      let raw := t[if isArray then 4 else 1]!
      let rawProof ← mkAppM (if isArray then ``Sem.Tv.ArrayFacts.raw else ``Sem.Tv.ObjectFacts.raw) #[view]
      let frame ← forestFrame doc update roots paths forest raw rawProof
      let distinct ← if frame.isSome then pure none else different update view lookupProp equations
      -- A distinct address frames an object or a scalar array; an array of
      -- references is framed by its element relation to the written node.
      let frame ← if frame.isSome then pure frame else if distinct.isSome then
          match siblings, isArray with
          | some siblings, true =>
            match (← observing? (elemSiblingFrame doc update paths forest arrays siblings raw rawProof)).join with
            | some frame => pure (some frame)
            | none =>
              match (← observing? (childElemFrame doc update paths forest arrays siblings raw rawProof)).join with
              | some frame => pure (some frame)
              | none => pure (← observing? (childFieldFrame doc update paths forest objects siblings raw rawProof)).join
          | _, _ => pure none
        else
        match siblings with
        | some siblings =>
          match ← siblingFrame doc update paths forest objects siblings raw rawProof with
          | some frame => pure (some frame)
          | none =>
            match (← observing? (elemSiblingFrame doc update paths forest arrays siblings raw rawProof)).join with
            | some frame => pure (some frame)
            | none =>
              match (← observing? (childElemFrame doc update paths forest arrays siblings raw rawProof)).join with
              | some frame => pure (some frame)
              | none =>
                match (← observing? (childFieldFrame doc update paths forest objects siblings raw rawProof)).join with
                | some frame => pure (some frame)
                | none => pure (← observing? (branchFrame doc update paths forest objects siblings raw rawProof arrays)).join
        | none => pure none
      let proof ← if isArray then do
          let some law ← arrayLaw t[0]! | return (goal,none)
          let frame ← if let some frame := frame then pure frame else do
            let some distinct := distinct | return (goal,none)
            let scalar ← fixed ``Sem.Tv.ScalarArray #[t[8]!]
            -- Scalar storage by evaluation, or by the view's decoded tag.
            let scalarProof ← if (← reduce scalar).isConstOf ``True then pure (mkConst ``True.intro) else do
              let (tag,same) ← match equations[t[7]!.consumeMData]? with
                | some eq => pure ((← inferType eq).getAppArgs[2]!,eq)
                | none => pure (t[7]!,← mkEqRefl t[7]!)
              let isRef ← mkAppM ``Sem.Ty.isRef #[tag]
              unless (← reduce isRef).isConstOf ``Bool.false do return (goal,none)
              mkAppM ``Sem.Tv.ArrayFacts.scalarArray
                #[view,same,mkExpectedPropHint (← mkEqRefl isRef) (← mkEq isRef (mkConst ``Bool.false))]
            fixed ``Sem.Tv.scalarArray_set_frame
              #[t[3]!,raw,n,update.target,t[7]!,t[8]!,update.replacement,rawProof,
                ← mkAppM ``Sem.Tv.ArrayFacts.stored #[view],scalarProof,distinct]
          fixed ``Sem.Tv.ArrayFacts.frame
            #[t[0]!,t[1]!,law,doc,t[3]!,← fixed ``Sem.St.heap #[update.post],raw,t[5]!,n,t[7]!,t[8]!,t[9]!,view,frame]
        else if let some frame := frame then
          fixed ``Sem.Tv.ObjectFacts.reach_frame
            #[t[0]!,← fixed ``Sem.St.heap #[update.post],raw,t[2]!,n,t[4]!,view,frame]
        else do
          let some distinct := distinct | return (goal,none)
          fixed ``Sem.Tv.ObjectFacts.set_frame
            #[t[0]!,raw,t[2]!,n,update.target,t[4]!,update.replacement,view,distinct]
      -- A retained view must name this node's actual heap. Reusing its
      -- preceding `Heap.set` expression accumulates a second store history
      -- that every parent abstraction would then have to normalize.
      let type ← inferType proof
      let current := type.getAppArgs.set! (if isArray then 3 else 0)
        (← fixed ``Sem.St.heap #[update.post])
      let proof := mkExpectedPropHint proof (mkAppN type.getAppFn current)
      let (id,next) ← (← goal.define `tv_retained_view (← inferType proof) proof).intro `tv_retained_view
      return (next,some (mkFVar id))
    goal := next
    seen := seen.insert view framed
    if let some proof := framed then
      for k in (spellings.getD view #[]).push raw do
        if isArray then
          unless result.arrays.contains k do result := {result with arrays := result.arrays.insert k proof}
        else
          unless result.objects.contains k do result := {result with objects := result.objects.insert k proof}
  return (goal,result)

end AchatesProof.Tv.ReferenceFrame
