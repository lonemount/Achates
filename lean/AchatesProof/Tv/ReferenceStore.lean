import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ReferenceEval
import AchatesProof.Tv.StoreView
import AchatesProof.Tv.ReferenceFields
import AchatesProof.Tv.StoreFrame
import Lean

/-! Scalar store certificates at the actual array or field identity. The
model advances by its sealed operation equation. No continuation is inspected
or abstracted here. Reference stores require the separate move/copy rules. -/
namespace AchatesProof.Tv.ReferenceStore
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e

private def fixed (name : Name) (args : Array Expr) : MetaM Expr :=
  pure (mkAppN (mkConst name) args)

structure Update where
  post : Expr
  equation : Expr
  model : Expr
  modelEquation : Expr
  target : Expr
  replacement : Expr
  stored : Expr
  tags : Expr
  read : Option Expr := none
  objectView : Option Expr := none
  fieldView : Option Expr := none
  arrayView : Option Expr := none
  heapTyped : Option Expr := none
  edges : Option Expr := none
  originalSlot : Option Expr := none
  scalarOld : Option Expr := none
  scalarNew : Option Expr := none
  originalView : Option Expr := none
  tag : Option Expr := none
  after : Option Expr := none

/-- Match the model's store with the checked one. A call's written row names
its current model reference only after the call returns: a reference operand
may be rewritten by its indexed equality, and nothing else. -/
private def matchOp (facts : ReferenceEval.Facts) (op equation : Expr) : MetaM Expr := do
  let wanted := (← inferType equation).getAppArgs[1]!
  if ← isDefEq op wanted then return equation
  let o := op.getAppArgs
  for j in [:o.size] do
    -- A projection of a decoded record is looked up at its reduced field.
    let some known := facts.equations[o[j]!.consumeMData]? <|>
        facts.equations[(← whnfR o[j]!).consumeMData]? | continue
    let value := (← inferType known).getAppArgs[2]!
    unless (← whnfR value).isAppOf ``Option.some do continue
    let rewritten := mkAppN op.getAppFn (o.set! j value)
    unless ← isDefEq rewritten wanted do continue
    let operand ← withLocalDeclD `storeOperand (← inferType o[j]!) fun x =>
      mkLambdaFVars #[x] (mkAppN op.getAppFn (o.set! j x))
    return ← mkEqTrans (← mkCongrArg operand known) equation
  throwError "model uses a different store operation"

/-- Advance exactly a successful operation, retaining its bind continuation. -/
def advance (facts : ReferenceEval.Facts) (model equation : Expr) : MetaM (Expr × Expr) := do
  let head ← ReferenceEval.modelHead model
  let eq := (← inferType equation).getAppArgs
  let result ← reduce eq[2]!
  unless result.isAppOfArity ``JResult.ok 2 do throwError "store model is not successful"
  unless head.isAppOfArity ``Bind.bind 6 do
    return (result,← matchOp facts head equation)
  let a := head.getAppArgs
  let equation ← matchOp facts a[4]! equation
  let binder := mkLambda `stored .default (← inferType a[4]!)
    (mkAppN head.getAppFn (a.set! 4 (mkBVar 0)))
  return ((mkApp a[5]! result.appArg!).headBeta,← mkCongrArg binder equation)

/-- Array indices must have the actual checked bound. The descriptor selects
one of the six primitive store equations, including the distinct S/C tags. -/
def array (goal : MVarId) (doc state p value model : Expr) (env : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) (typed : Expr) : MetaM (MVarId × Update) := do
  let p ← reduce p
  let a := p.getAppArgs
  let (view,base) ← ReferenceEval.arrayAt doc state a[0]! env facts
  let originalView := view
  let t := (← inferType view).getAppArgs
  let (index,hi) ← ReferenceEval.expression doc state a[1]! env facts
  let index ← reduce index
  unless index.isAppOfArity ``Sem.Val.int 1 do throwError "store index is not an int"
  let i := index.appArg!
  let checkedOp ← mkAppM ``Java.checkIndex #[← mkAppM ``Option.some #[t[9]!],i]
  let some checked := facts.equations[checkedOp.consumeMData]? | throwError "array store has no checked index"
  let bounds ← fixed ``Sem.Tv.array_checked_bound #[t[0]!,t[9]!,i,checked]
  let (elem,tag) ← match facts.equations[t[7]!.consumeMData]? with
    | some eq => pure ((← inferType eq).getAppArgs[2]!,eq)
    | none => pure (t[7]!,← ClassFacts.refl t[7]!)
  let elem ← reduce elem
  let some tagName := elem.getAppFn.constName? | throwError "array store has no descriptor"
  let name := tagName.getString!
  unless name ∈ ["I","J","Z","B","S","C"] do throwError "array store needs its reference move rule"
  let value ← reduce value
  unless value.isAppOfArity (if name == "J" then ``Sem.Val.long else ``Sem.Val.int) 1 do
    throwError "array store has a different value carrier"
  let lemma := match name with
    | "I" => ``AchatesProof.Array.iastore_ok | "J" => ``AchatesProof.Array.lastore_ok
    | "Z" => ``AchatesProof.Array.zastore_ok | "B" => ``AchatesProof.Array.bastore_ok
    | "S" => ``AchatesProof.Array.sastore_ok | _ => ``AchatesProof.Array.castore_ok
  let written ← fixed lemma #[t[9]!,i,value.appArg!,bounds]
  let afterValue := (← inferType written).getAppArgs[2]!.appArg!
  let (afterId,goal) ← (← goal.define `tv_stored_model_array (← inferType afterValue) afterValue).intro `tv_stored_model_array
  goal.withContext do
    let after := mkFVar afterId
    let written := mkExpectedPropHint written (← mkEq (← inferType written).getAppArgs[1]! (← mkAppM ``JResult.ok #[after]))
    let equation ← fixed (Name.str `Sem.Tv ("array_store_" ++ name))
      #[doc,state,a[0]!,a[1]!,t[4]!,t[6]!,t[7]!,t[8]!,t[5]!,t[9]!,after,i,value.appArg!,view,tag,base,hi,written]
    let post := (← inferType equation).getAppArgs[2]!.appArg!
    -- The written content keeps the stored content's length.
    let w := afterValue.getAppArgs
    unless afterValue.isAppOfArity ``JArray.withElem 4 do throwError "stored content is not one element write"
    let lengths := mkExpectedPropHint (← fixed ``Sem.Tv.withElem_length #[w[0]!,w[1]!,w[2]!,w[3]!])
      (← mkEq (← mkAppM ``List.length #[← mkAppM ``Subtype.val #[after]])
        (← mkAppM ``List.length #[← mkAppM ``Subtype.val #[t[9]!]]))
    let update ← fixed (Name.str `Sem.Tv ("array_update_" ++ name))
      #[doc,← fixed ``Sem.St.heap #[state],t[4]!,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,after,typed,view,tag,lengths]
    let view ← mkAppM ``And.left #[update]
    let tail ← mkAppM ``And.right #[update]
    let typed ← mkAppM ``And.left #[tail]
    let edges ← mkAppM ``And.right #[tail]
    let storage ← fixed (Name.str `Sem.Tv ("array_storage_" ++ name))
      #[doc,← fixed ``Sem.St.heap #[state],t[4]!,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,originalView,tag]
    let before := (← inferType storage).getAppArgs[2]!
    let v := (← inferType view).getAppArgs
    let stored ← fixed ``Sem.Tv.ArrayFacts.stored (t ++ #[originalView])
    -- By the tag's lemma over both contents: a definitional proof would have
    -- the kernel compare the two contents first.
    let sameTypes ← withLocalDeclD `ty (mkConst ``Sem.Ty) fun ty => do
      mkLambdaFVars #[ty] (← fixed (Name.str `Sem.Tv ("typeOk_" ++ name)) #[t[9]!,after,ty])
    let sameLengths ← fixed (Name.str `Sem.Tv ("values_length_" ++ name)) #[t[9]!,after,lengths]
    let tags ← fixed ``Sem.Tv.array_set_tags
      #[← fixed ``Sem.St.heap #[state],t[6]!,t[7]!,v[7]!,t[8]!,before,v[8]!,stored,tag,storage,sameTypes,sameLengths]
    let (model,modelEquation) ← advance facts model written
    return (goal,{
      post := post
      equation := equation
      model := model
      modelEquation := modelEquation
      target := t[6]!
      replacement := ← fixed ``Sem.Obj.arr #[v[7]!,v[8]!]
      stored := stored
      tags := tags
      arrayView := some view
      heapTyped := some typed
      edges := some edges
      originalView := some originalView
      tag := some tag
      after := some after})

/-- The model store's sealed definition. A model object reference that is not
literally `some` is rewritten by its indexed equation or its consumed
Option discriminant. The setter, value and continuation are untouched. -/
def storeDef (facts : ReferenceEval.Facts) (op : Expr) (opName : Name) : MetaM Expr := do
  let ma := op.getAppArgs
  let defName := Name.str `Java (opName.getString! ++ "_def")
  -- The object is the third operand from the end: `r f v`.
  let index := ma.size - 3
  let object := ma[index]!
  let reduced ← whnfR object
  if reduced.isAppOf ``Option.some then return mkAppN (mkConst defName) ma
  let known ← match facts.equations[object.consumeMData]? <|> facts.equations[reduced.consumeMData]? with
    | some known => pure (some known)
    | none => do
      let (value,same) ← BoundaryRows.modelOperand facts.equations object
      pure (if value == object then none else some same)
  let some known := known | return mkAppN (mkConst defName) ma
  let value := (← inferType known).getAppArgs[2]!
  let known := mkExpectedPropHint known (← mkEq object value)
  let operand ← withLocalDeclD `storedObject (← inferType object) fun x =>
    mkLambdaFVars #[x] (mkAppN op.getAppFn (ma.set! index x))
  let rewritten ← mkCongrArg operand known
  mkAppM ``Eq.trans #[rewritten,mkAppN (mkConst defName) (ma.set! index value)]

/-- The declaring field descriptor controls narrowing. The target identity
comes from the object view and is independent of its model structure. -/
def field (goal : MVarId) (doc state p value model : Expr) (env : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) (typed : Expr) : MetaM (MVarId × Update) := do
  let p ← reduce p
  let a := p.getAppArgs
  let (obj,slot,resolved) ← ReferenceEval.fieldAt doc state p env facts
  let o := (← inferType obj).getAppArgs
  let f := (← inferType slot).getAppArgs
  let ty ← fixed ``Sem.Ir.Field.ty #[f[5]!]
  let tag ← reduce ty
  let some name := tag.getAppFn.constName? | throwError "field store has no descriptor"
  let name := name.getString!
  unless name ∈ ["I","J","Z","B","S","C"] do throwError "field store needs its reference move rule"
  let value ← reduce value
  unless value.isAppOfArity (if name == "J" then ``Sem.Val.long else ``Sem.Val.int) 1 do
    throwError "field store has a different value carrier"
  let written ← fixed (Name.str `Sem.Tv ("field_write_" ++ name))
    #[doc,← fixed ``Sem.St.heap #[state],f[6]!,value.appArg!,← fixed ``Sem.Tv.FieldFacts.accepted (f ++ #[slot])]
  let newValue := (← inferType written).getAppArgs[2]!.appArg!
  let accepts ← fixed ``Sem.accepts #[doc,← fixed ``Sem.St.heap #[state],ty,newValue]
  let accepted ← ClassFacts.refl accepts
  unless ← isDefEq (← inferType accepted) (← mkEq accepts (mkConst ``Bool.true)) do
    throwError "stored field value does not have its descriptor"
  let equation ← mkAppM ``Sem.Tv.store_field
    #[doc,state,a[0]!,a[1]!,a[2]!,o[3]!,o[2]!,o[4]!,f[5]!,f[6]!,value,newValue,resolved,written,accepted]
  let post := (← inferType equation).getAppArgs[2]!.appArg!
  let keyPair ← mkAppM ``Prod.mk #[a[1]!,a[2]!]
  let fieldsValue ← fixed ``Sem.Tv.replaceField #[o[4]!,keyPair,newValue]
  let fieldsValue ← ReferenceFields.normalize fieldsValue
  let (fieldsId,goal) ← (← goal.define `tv_stored_fields (← inferType fieldsValue) fieldsValue).intro `tv_stored_fields
  goal.withContext do
    let fields := mkFVar fieldsId
    let updated ← mkAppM ``Sem.Tv.field_update
      #[doc,← fixed ``Sem.St.heap #[state],o[1]!,o[2]!,o[3]!,o[4]!,a[1]!,a[2]!,f[5]!,f[6]!,newValue,obj,slot,accepted]
    let heap := (← inferType obj).getAppArgs[0]!
    let newHeap ← fixed ``Sem.Heap.set #[heap,o[3]!,← fixed ``Sem.Obj.obj #[o[2]!,fields]]
    let newObj ← mkAppM ``And.left #[updated]
    let newObj := mkExpectedPropHint newObj (← fixed ``Sem.Tv.ObjectFacts #[newHeap,o[1]!,o[2]!,o[3]!,fields])
    let newSlot ← mkAppM ``And.right #[updated]
    let newSlot := mkExpectedPropHint newSlot
      (← fixed ``Sem.Tv.FieldFacts #[doc,newHeap,fields,a[1]!,a[2]!,f[5]!,newValue])
    let fields ← fixed ``Sem.fieldsOf #[doc,o[2]!]
    let found ← reduce fields
    unless found.isAppOfArity ``Option.some 2 do throwError "field store has no declaring records"
    let key ← mkAppM ``Prod.mk #[a[1]!,a[2]!]
    let checked ← fixed ``Sem.Tv.fieldTypesAt #[found.appArg!,key,ty]
    let check ← ClassFacts.refl checked
    unless ← isDefEq (← inferType check) (← mkEq checked (mkConst ``Bool.true)) do
      throwError "field store has conflicting declaring descriptors"
    let sameTypes ← fixed ``Sem.Tv.fieldTypesAt_sound #[found.appArg!,key,ty,check]
    let heap ← fixed ``Sem.St.heap #[state]
    let typed ← mkAppM ``Sem.Tv.field_store_typed
      #[doc,heap,o[3]!,o[2]!,o[4]!,key,f[5]!,newValue,typed,
        ← fixed ``Sem.Tv.ObjectFacts.stored (o ++ #[obj]),found.appArg!,← ClassFacts.refl fields,sameTypes,accepted]
    let scalarTy ← fixed ``Sem.Ty.isRef #[ty]
    let oldScalar ← mkAppM ``Sem.Tv.scalar_accepted
      #[doc,heap,ty,f[6]!,← ClassFacts.refl scalarTy,← fixed ``Sem.Tv.FieldFacts.accepted (f ++ #[slot])]
    let scalar ← fixed ``Sem.Tv.scalar_accepted #[doc,heap,ty,newValue,← ClassFacts.refl scalarTy,accepted]
    let edges ← mkAppM ``Sem.Tv.scalarField_edges
      #[heap,o[3]!,o[2]!,o[4]!,key,f[6]!,newValue,← fixed ``Sem.Tv.ObjectFacts.stored (o ++ #[obj]),
        ← fixed ``Sem.Tv.FieldFacts.stored (f ++ #[slot]),oldScalar,scalar]
    let head ← ReferenceEval.modelHead model
    let op := if head.isAppOfArity ``Bind.bind 6 then head.getAppArgs[4]! else head
    let some opName := op.getAppFn.constName? | throwError "field model is not a store"
    unless opName ∈ [``Java.putfield,``Java.putfieldZ,``Java.putfieldB,``Java.putfieldS,``Java.putfieldC] do
      throwError "field model is not a store"
    let proof ← storeDef facts op opName
    let result ← reduce (← inferType proof).getAppArgs[2]!
    unless result.isAppOfArity ``JResult.ok 2 do throwError "field model is not successful"
    let (modelId,goal) ← (← goal.define `tv_stored_model_object (← inferType result.appArg!) result.appArg!).intro `tv_stored_model_object
    goal.withContext do
      let proof := mkExpectedPropHint proof (← mkEq op (← mkAppM ``JResult.ok #[mkFVar modelId]))
      let (model,modelEquation) ← advance facts model proof
      let newValue ← reduce newValue
      let stored ← fixed ``Sem.Tv.ObjectFacts.stored (o ++ #[obj])
      let replacement ← fixed ``Sem.Obj.obj #[o[2]!, (← inferType newObj).getAppArgs[4]!]
      let tags ← fixed ``Sem.Tv.set_tags
        #[o[0]!,o[3]!,← fixed ``Sem.Obj.obj #[o[2]!,o[4]!],replacement,stored,← ClassFacts.refl o[2]!]
      let readArgs := #[doc,← fixed ``Sem.St.heap #[post],newValue,newValue.appArg!,mkConst ``Bool.false,mkConst ``Bool.false]
      let read ← if name == "S" || name == "C" then
          fixed (Name.str `Sem.Tv ("field_read_" ++ name))
            (readArgs ++ #[← mkAppM ``Sem.Tv.FieldFacts.accepted #[newSlot],← ClassFacts.refl (← mkAppM ``Option.some #[newValue.appArg!])])
        else
          fixed (Name.str `Sem.Tv ("field_read_" ++ name))
            (readArgs ++ #[← ClassFacts.refl (← mkAppM ``Option.some #[newValue.appArg!])])
      return (goal,{
        post := post
        equation := equation
        model := model
        modelEquation := modelEquation
        target := o[3]!
        replacement := replacement
        stored := stored
        tags := tags
        read := some read
        objectView := some newObj
        fieldView := some newSlot
        heapTyped := some typed
        edges := some edges
        originalView := some obj
        originalSlot := some slot
        scalarOld := some oldScalar
        scalarNew := some scalar
        after := some newValue})

/-- Keep indexed sibling slots with their original raw values. The walk
visits this class's fixed declarations; it never scans the accumulated facts
or the remaining method. Unindexed slots can still use the typed record. -/
def frameFields (goal : MVarId) (doc oldObj obj target : Expr)
    (views : Std.HashMap (Expr × String × String) Expr) :
    MetaM (MVarId × Std.HashMap (Expr × String × String) Expr) := do
  let old := (← inferType oldObj).getAppArgs
  let o := (← inferType obj).getAppArgs
  let t := (← inferType target).getAppArgs
  let .lit (.strVal targetCls) ← reduce t[3]! | throwError "nonliteral stored declaring class"
  let .lit (.strVal targetName) ← reduce t[4]! | throwError "nonliteral stored field name"
  let mut fields := ({} : Std.HashMap (Expr × String × String) Expr).insert (o[4]!,targetCls,targetName) target
  let selected ← reduce (← fixed ``Sem.fieldsOf #[doc,old[2]!])
  unless selected.isAppOfArity ``Option.some 2 do throwError "missing sibling field declarations"
  let mut rest := selected.appArg!
  let mut goal := goal
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid sibling field declarations"
    let pair ← reduce rest.getAppArgs[1]!
    unless pair.isAppOfArity ``Prod.mk 4 do throwError "invalid sibling field declaration pair"
    let key ← reduce pair.getAppArgs[2]!
    unless key.isAppOfArity ``Prod.mk 4 do throwError "invalid sibling field key"
    let k := key.getAppArgs
    let .lit (.strVal cls) ← reduce k[2]! | throwError "nonliteral sibling declaring class"
    let .lit (.strVal name) ← reduce k[3]! | throwError "nonliteral sibling field name"
    if (cls,name) != (targetCls,targetName) then
      if let some slot := views[(old[4]!,cls,name)]? then
        let (next,proof) ← goal.withContext do
          let f := (← inferType slot).getAppArgs
          let different ← mkAppM ``BEq.beq #[key,← mkAppM ``Prod.mk #[t[3]!,t[4]!]]
          let proof ← fixed ``Sem.Tv.field_update_sibling
            #[doc,old[0]!,old[1]!,old[2]!,old[3]!,old[4]!,t[3]!,t[4]!,t[6]!,
              k[2]!,k[3]!,f[5]!,f[6]!,oldObj,slot,← ClassFacts.refl different]
          let proof := mkExpectedPropHint proof
            (← fixed ``Sem.Tv.FieldFacts #[doc,o[0]!,o[4]!,k[2]!,k[3]!,f[5]!,f[6]!])
          let (id,next) ← (← goal.define `tv_sibling_field (← inferType proof) proof).intro `tv_sibling_field
          pure (next,mkFVar id)
        goal := next
        fields := fields.insert (o[4]!,cls,name) proof
    rest := rest.getAppArgs[2]!
  return (goal,fields)

end AchatesProof.Tv.ReferenceStore
