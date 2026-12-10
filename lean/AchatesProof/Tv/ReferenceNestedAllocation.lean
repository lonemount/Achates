import AchatesProof.Tv.ReferenceAllocation
import AchatesProof.Tv.NestedStep
import AchatesProof.Tv.Convergence

/-! The complete count spine is read once. A recursive descriptor row is
built once per dimension, and actual heap identities come only from the
checked allocator. No model subtree is used as an address. -/
namespace AchatesProof.Tv.ReferenceNestedAllocation
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def reflAs (term value : Expr) : MetaM Expr := do
  let proof ← mkEqRefl term
  unless ← isDefEq (← inferType proof) (← mkEq term value) do
    throwError "nested allocation certificate does not match its descriptor"
  return proof

private def define (goal : MVarId) (name : Name) (value : Expr) (type : Option Expr := none) : MetaM (MVarId × Expr) := goal.withContext do
  let (id,next) ← (← goal.define name (type.getD (← inferType value)) value).intro name
  return (next,mkFVar id)

private partial def row (doc ty leaf : Expr) (counts : List Expr) : MetaM Expr := do
  let ty ← reduce ty
  unless ty.isAppOfArity ``Sem.Ty.arr 1 do throwError "nested allocation has no array descriptor"
  let elem ← reduce ty.appArg!
  match counts with
  | [] => throwError "nested allocation has no count"
  | [n] =>
    let suffix ← match elem.getAppFn.constName? with
      | some ``Sem.Ty.I => pure "i" | some ``Sem.Ty.J => pure "j"
      | some ``Sem.Ty.Z => pure "z" | some ``Sem.Ty.B => pure "b"
      | some ``Sem.Ty.S => pure "s" | some ``Sem.Ty.C => pure "c"
      | _ => throwError "nested allocation has no primitive leaf"
    mkAppM (Name.str `Sem.Tv ("allocationRow_" ++ suffix)) #[doc,n]
  | n :: ns =>
    let child ← row doc elem leaf ns
    let c := (← inferType child).getAppArgs
    let some law ← ReferenceFrame.arrayLaw c[0]! | throwError "nested array row has no library frame law"
    let rest ← mkListLit (mkConst ``JInt) ns
    let shape ← mkAppM ``Sem.Ty.arrayShape #[elem]
    let shapeEq ← reflAs shape (← mkAppM ``Option.some #[← mkAppM ``Prod.mk #[leaf,mkNatLit ns.length]])
    let empty ← mkListLit (mkConst ``JInt) []
    let nonempty ← mkDecideProof (← mkAppM ``Ne #[rest,empty])
    let carrier ← mkAppM ``Sem.carrierMatches
      #[elem,← mkAppM ``Sem.Descr.ty #[← mkAppOptM ``Sem.Abs.descr #[some c[0]!,some c[1]!]]]
    let parent := mkAppN (mkConst ``Sem.Tv.allocationRow_cons) #[c[0]!,c[1]!,law,doc,elem,leaf,n,rest,
      c[5]!,shapeEq,nonempty,← reflAs carrier (mkConst ``Bool.true),child]
    let zero ← match leaf.getAppFn.constName? with
      | some ``Sem.Ty.Z => pure (mkConst ``Bool.false)
      | some ``Sem.Ty.I => pure (mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) (mkNatLit 0))
      | some ``Sem.Ty.J => pure (mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 64) (mkNatLit 0))
      | some ``Sem.Ty.B => pure (mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 8) (mkNatLit 0))
      | _ => pure (mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 16) (mkNatLit 0))
    let eq ← mkAppM ``AchatesProof.Array.allocDims_cons
      #[zero,n,ns.head!,← mkListLit (mkConst ``JInt) ns.tail!]
    let arrayTy ← inferType (← inferType eq).getAppArgs[1]!
    let wrap ← withLocalDeclD `array arrayTy fun array => do mkLambdaFVars #[array] (← mkAppM ``Option.some #[array])
    let eq ← mkAppM ``Eq.symm #[← mkCongrArg wrap eq]
    let p := (← inferType parent).getAppArgs
    return mkAppN (mkConst ``Sem.Tv.AllocationRow.congr)
      (p ++ #[(← inferType eq).getAppArgs[2]!,parent,eq])

structure Prepared where
  allocate : Expr
  model : Expr
  equality : Expr

abbrev Cache := Std.HashMap Expr Prepared

private def prepare (goal : MVarId) (doc ty ns : Expr)
    (rows : Array (Expr × Expr × Expr × Expr)) : MetaM (MVarId × Prepared) := goal.withContext do
  let counts := rows.map (·.2.1)
  let mut sizes := mkConst ``Sem.Tv.checked_sizes_nil
  let mut suffix ← mkListLit (mkConst ``JInt) []
  for (_,n,_,check) in rows.reverse do
    sizes ← mkAppM ``Sem.Tv.checked_sizes_cons #[n,suffix,check,sizes]
    suffix ← mkAppM ``List.cons #[n,suffix]
  let mut leaf ← reduce ty
  while leaf.isAppOfArity ``Sem.Ty.arr 1 do leaf ← reduce leaf.appArg!
  let shape ← mkAppM ``Sem.Ty.arrayShape #[ty]
  let shapeEq ← reflAs shape (← mkAppM ``Option.some #[← mkAppM ``Prod.mk #[leaf,mkNatLit rows.size]])
  let abstracted ← row doc ty leaf counts.toList
  let value := (← inferType abstracted).getAppArgs[5]!
  let some fullLaw ← ReferenceFrame.arrayLaw (← inferType value) | throwError "nested result has no library row"
  let canonical ← reduce (← inferType fullLaw).getAppArgs[0]!
  let arrayTy ← reduce canonical.appArg!
  let listTy ← reduce arrayTy.getAppArgs[0]!
  let some elementLaw ← ReferenceFrame.arrayLaw listTy.appArg! | throwError "nested element has no library row"
  let element := (← inferType elementLaw).getAppArgs
  let leafSuffix := leaf.getAppFn.constName!.getString!.toLower
  let modelEq ← mkAppM (Name.str `Sem.Tv ("checked_multianewarray_" ++ leafSuffix))
    #[counts[0]!,← mkListLit (mkConst ``JInt) counts.toList.tail!,sizes]
  let result := (← inferType modelEq).getAppArgs[2]!
  let (goal,modelArray) ← define goal `tv_nested_model result.appArg! (some canonical.appArg!)
  let allocate ← goal.withContext do
    withLocalDeclD `heap (mkConst ``Sem.Heap) fun heap => do
      withLocalDeclD `typed (← mkAppM ``Sem.Heap.typed #[doc,heap]) fun typed => do
        mkLambdaFVars #[heap,typed] (← mkAppOptM ``Sem.Tv.nestedAllocated
          #[some element[0]!,some element[1]!,some doc,some (← reduce ty).appArg!,some leaf,some ns,
            some heap,some modelArray,some typed,some shapeEq,some sizes,some abstracted])
  let (goal,allocate) ← define goal `tv_nested_allocator allocate
  let (goal,modelEq) ← define goal `tv_nested_model_equality modelEq
  return (goal,{allocate,model := modelArray,equality := modelEq})

/-- Cache only a descriptor/count row, never a heap, fresh identity or body
continuation. A different actual count value selects a different row. -/
def build (goal : MVarId) (doc state expr model : Expr) (locals : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) (heapState : Expr) (cache : Cache) :
    MetaM (MVarId × ReferenceAllocation.Update × Cache) := goal.withContext do
  let e ← reduce expr
  unless e.isAppOfArity ``Sem.Ir.Expr.multianewarray 2 do throwError "not a multidimensional allocation"
  let ty ← reduce e.getAppArgs[0]!
  let es := e.getAppArgs[1]!
  let mut rest := es
  let mut rows : Array (Expr × Expr × Expr × Expr) := #[]
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "nested count spine is not finite"
    let current := rest.getAppArgs[1]!
    let (count,evaluated) ← ReferenceEval.expression doc state current locals facts
    let count ← reduce count
    unless count.isAppOfArity ``Sem.Val.int 1 do throwError "nested array size is not an int"
    let op ← mkAppM ``Java.checkNewsize #[count.appArg!]
    let checked ← if let some checked := facts.equations[op.consumeMData]? then pure checked else mkEqRefl op
    unless ← isDefEq (← inferType checked) (← mkEq op (← mkAppM ``JResult.ok #[mkConst ``Unit.unit])) do
      throwError "nested array size has no successful check"
    rows := rows.push (current,count.appArg!,evaluated,checked)
    rest := rest.getAppArgs[2]!
  unless rows.size ≥ 2 do throwError "multidimensional allocation needs at least two counts"
  let counts := rows.map (·.2.1)
  let ns ← mkListLit (mkConst ``JInt) counts.toList
  let cacheKey := mkApp2 (mkConst ``Sem.allocArray) ty ns
  let (goal,prepared) ← if let some cached := cache[cacheKey]? then pure (goal,cached) else prepare goal doc ty ns rows
  let cache := cache.insert cacheKey prepared
  goal.withContext do
    let mut args ← mkAppM ``Sem.Tv.Convergence.args_nil #[doc,state]
    let mut suffix ← mkListLit (mkConst ``JInt) []
    let mut expressions ← mkListLit (mkConst ``Sem.Ir.Expr) []
    for (ex,n,hn,_) in rows.reverse do
      let values ← mkAppM ``List.map #[mkConst ``Sem.Val.int,suffix]
      args ← mkAppM ``Sem.Tv.Convergence.args_cons
        #[doc,state,ex,expressions,← mkAppM ``Sem.Val.int #[n],values,hn,args]
      suffix ← mkAppM ``List.cons #[n,suffix]
      expressions ← mkAppM ``List.cons #[ex,expressions]
    let heap := (← inferType heapState).getAppArgs[4]!
    let typed ← mkAppM ``Sem.Tv.HeapState.typed #[heapState]
    let (goal,witness) ← define goal `tv_nested_witness (mkApp2 prepared.allocate heap typed)
    goal.withContext do
      let (goal,allocatedHeap) ← define goal `tv_nested_heap (← mkAppM ``Sem.Tv.NestedAllocated.heap #[witness])
      let (goal,fresh) ← define goal `tv_nested_identity (← mkAppM ``Sem.Tv.NestedAllocated.root #[witness])
      goal.withContext do
        let allocation ← mkAppM ``Sem.Tv.NestedAllocated.allocated #[witness]
        let enough ← mkDecideProof (← mkAppM ``LE.le #[mkNatLit 2,← mkAppM ``List.length #[es]])
        let evaluation ← mkAppM ``Sem.Tv.multianewarray_assign #[doc,state,ty,es,ns,allocatedHeap,fresh,enough,args,allocation]
        let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[fresh]]
        let modelEq := prepared.equality
        let result ← mkAppM ``JResult.ok #[prepared.model]
        let head ← ReferenceEval.modelHead model
        let op := if head.isAppOfArity ``Bind.bind 6 then head.getAppArgs[4]! else head
        unless ← isDefEq op (← inferType modelEq).getAppArgs[1]! do
          throwError "model allocates different nested dimensions or counts"
        let (next,equality) ← if head.isAppOfArity ``Bind.bind 6 then do
            let a := head.getAppArgs
            let binder := mkLambda `allocated .default (← inferType op) (mkAppN head.getAppFn (a.set! 4 (mkBVar 0)))
            pure ((mkApp a[5]! prepared.model).headBeta,← mkCongrArg binder modelEq)
          else pure (result,modelEq)
        let post ← reduce (← inferType evaluation).getAppArgs[2]!.appArg!.getAppArgs[2]!
        -- Keep the actual heap/identity named, and expose only the current
        -- locals/statics. Their projection history would otherwise grow with
        -- every earlier allocation, even when its destination is overwritten.
        let post ← if post.isAppOfArity ``Sem.St.mk 3 then do
            let a := post.getAppArgs
            pure (mkAppN post.getAppFn #[← reduce a[0]!,allocatedHeap,← reduce a[2]!])
          else pure post
        let stateProof ← mkAppM ``Sem.Tv.HeapState.allocArray #[heapState,ty,ns,fresh,allocation]
        let extension ← mkAppM ``Sem.Tv.allocArray_extension #[ty,ns,heap,allocatedHeap,fresh,allocation]
        let view ← mkAppM ``Sem.Tv.NestedAllocated.view #[witness]
        let viewType ← inferType view
        let view := mkExpectedPropHint view (mkAppN viewType.getAppFn
          (viewType.getAppArgs.set! 3 allocatedHeap |>.set! 4 raw |>.set! 6 fresh))
        let (goal,post) ← define goal `tv_allocated_state post
        goal.withContext do
          let (goal,stateProof) ← define goal `tv_allocated_heap_state stateProof
          let (goal,view) ← define goal `tv_allocated_array view
          let (goal,extension) ← define goal `tv_allocation_extension extension
          return (goal,{post,raw,evaluation,model := next,equality,view,heapState := stateProof,allocation,extension},cache)

end AchatesProof.Tv.ReferenceNestedAllocation
