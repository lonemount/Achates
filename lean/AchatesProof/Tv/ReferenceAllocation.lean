import AchatesProof.Tv.AllocationStep
import AchatesProof.Tv.ReferenceFrame
import Lean

/-! Primitive allocation certificates. Only the current count, model operation
and live input/local inventory are inspected. All returned facts are proved at
the actual post-heap; no proof continuation is abstracted. -/
namespace AchatesProof.Tv.ReferenceAllocation
open Lean Meta

private def key (e : Expr) := e.consumeMData
private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e
private def fixed (name : Name) (args : Array Expr) : MetaM Expr := pure (mkAppN (mkConst name) args)

private def defineProof (goal : MVarId) (name : Name) (proof : Expr) :
    MetaM (MVarId × Expr) := goal.withContext do
  let (id,next) ← (← goal.define name (← inferType proof) proof).intro name
  return (next,mkFVar id)

structure Update where
  post : Expr
  raw : Expr
  evaluation : Expr
  model : Expr
  equality : Expr
  view : Expr
  heapState : Expr
  allocation : Expr
  extension : Expr
  leaf : Option Expr := none

/-- Match the descriptor and the model's sealed allocator before advancing
its bind. The checked size is shared with the preceding explicit check. -/
def build (goal : MVarId) (doc state expr model : Expr) (locals : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) (heapState : Expr) : MetaM (MVarId × Update) := goal.withContext do
  let e ← reduce expr
  unless e.isAppOfArity ``Sem.Ir.Expr.newarray 2 do throwError "not a primitive array allocation"
  let ty ← reduce e.getAppArgs[0]!
  unless ty.isAppOfArity ``Sem.Ty.arr 1 do throwError "allocation has no array descriptor"
  let elem ← reduce ty.appArg!
  let suffix ← match elem.getAppFn.constName? with
    | some ``Sem.Ty.I => pure "i" | some ``Sem.Ty.J => pure "j"
    | some ``Sem.Ty.Z => pure "z" | some ``Sem.Ty.B => pure "b"
    | some ``Sem.Ty.S => pure "s" | some ``Sem.Ty.C => pure "c"
    | _ => throwError "allocation needs its complete nested-array rule"
  let (count,hcount) ← ReferenceEval.expression doc state e.getAppArgs[1]! locals facts
  let count ← reduce count
  unless count.isAppOfArity ``Sem.Val.int 1 do throwError "allocation size is not an int"
  let n := count.appArg!
  let checkedOp ← mkAppM ``Java.checkNewsize #[n]
  let checked ← if let some checked := facts.equations[key checkedOp]? then pure checked else mkEqRefl checkedOp
  let checkedTy ← mkEq checkedOp (← mkAppM ``JResult.ok #[mkConst ``Unit.unit])
  unless ← isDefEq (← inferType checked) checkedTy do throwError "allocation size has no successful check"
  let rows ← fixed (Name.str `Sem.Tv ("checked_newarray_" ++ suffix)) #[n,checked]
  let modelEq ← mkAppM ``And.left #[rows]
  let primitive ← mkAppM ``And.right #[rows]
  let a := (← inferType primitive).getAppArgs[2]!.appArg!
  -- The current invariant names the heap without the assignment state's
  -- local bindings. Carrying `St.heap (St.bind ... raw)` in a fresh raw value
  -- would retain every previous raw value inside the next identity.
  let heap := (← inferType heapState).getAppArgs[4]!
  let typed ← mkAppM ``Sem.Tv.HeapState.typed #[heapState]
  let shape ← mkAppM ``Sem.Ty.arrayShape #[ty]
  let shapeEq ← mkEqRefl shape
  let allocation ← fixed ``Sem.Tv.primitive_allocArray #[doc,heap,elem,n,a,typed,shapeEq,checked,primitive]
  let evaluation ← fixed ``Sem.Tv.newarray_assign
    #[doc,state,e.getAppArgs[1]!,elem,n,a,typed,hcount,shapeEq,checked,primitive]
  let pair := (← inferType evaluation).getAppArgs[2]!.appArg!
  let post := pair.getAppArgs[2]!
  let fresh ← mkAppM ``Sem.Heap.next #[heap]
  let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[fresh]]
  let ns ← mkListLit (mkConst ``JInt) [n]
  let nextState ← mkAppM ``Sem.Tv.HeapState.allocArray #[heapState,ty,ns,fresh,allocation]
  let extension ← mkAppM ``Sem.Tv.allocArray_extension
    #[ty,ns,heap,← mkAppM ``Sem.St.heap #[post],fresh,allocation]
  let row ← fixed (Name.str `Sem.Tv ("primitiveArrayRow_" ++ suffix))
    #[(← inferType modelEq).getAppArgs[2]!.appArg!]
  let stored ← fixed ``Sem.Tv.heap_alloc_get
    #[heap,← mkAppM ``Sem.St.heap #[post],← mkAppM ``Sem.Obj.arr #[elem,a],fresh,
      ← fixed ``Sem.Tv.typed_alloc_success #[doc,heap,← mkAppM ``Sem.Obj.arr #[elem,a],typed]]
  let view ← mkAppM ``Sem.Tv.PrimitiveArrayRow.view #[row,doc,← mkAppM ``Sem.St.heap #[post],fresh,stored]
  let head ← ReferenceEval.modelHead model
  let op := if head.isAppOfArity ``Bind.bind 6 then head.getAppArgs[4]! else head
  unless ← isDefEq op (← inferType modelEq).getAppArgs[1]! do
    throwError "model allocates a different primitive array or size"
  let result := (← inferType modelEq).getAppArgs[2]!
  let (next,equality) ← if head.isAppOfArity ``Bind.bind 6 then do
      let args := head.getAppArgs
      let binder := mkLambda `allocated .default (← inferType op)
        (mkAppN head.getAppFn (args.set! 4 (mkBVar 0)))
      pure ((mkApp args[5]! result.appArg!).headBeta,← mkCongrArg binder modelEq)
    else pure (result,modelEq)
  let post ← reduce post
  let post ← if post.isAppOfArity ``Sem.St.mk 3 then do
      let a := post.getAppArgs
      let after := (← inferType allocation).getAppArgs[2]!.appArg!.getAppArgs[2]!
      pure (mkAppN post.getAppFn #[← reduce a[0]!,after,← reduce a[2]!])
    else pure post
  let (goal,post) ← defineProof goal `tv_allocated_state post
  goal.withContext do
    let heap ← mkAppM ``Sem.St.heap #[post]
    let atHeap (proof : Expr) (index : Nat) : MetaM Expr := do
      let type ← inferType proof
      pure (mkExpectedPropHint proof (mkAppN type.getAppFn (type.getAppArgs.set! index heap)))
    let (goal,nextState) ← defineProof goal `tv_allocated_heap_state (← atHeap nextState 4)
    let (goal,view) ← defineProof goal `tv_allocated_array (← atHeap view 3)
    let (goal,extension) ← defineProof goal `tv_allocation_extension (← atHeap extension 1)
    return (goal,{post,raw,evaluation,model := next,equality,view,heapState := nextState,allocation,extension})

/-- Retain precisely fixed input values and current locals. Each old view is
framed by actual stored reach, rather than by equality of model arrays. -/
def retain (goal : MVarId) (doc : Expr) (update : Update) (seeds : Array Expr)
    (locals : Option ReferenceEval.Locals) (facts : ReferenceEval.Facts) (typed : Expr) :
    MetaM (MVarId × ReferenceFrame.Views) := do
  let mut goal := goal
  let mut views : ReferenceFrame.Views := {}
  let mut seen : Std.HashMap Expr (Option Expr) := {}
  for raw in seeds ++ (locals.map (·.bindings.map (key ∘ Prod.snd))).getD #[] do
    let some view := facts.arrays[raw]? <|> facts.objects[raw]? | continue
    let isArray := facts.arrays.contains raw
    let (next,proof) ← if let some proof := seen[view]? then pure (goal,proof) else goal.withContext do
      let t := (← inferType view).getAppArgs
      let located ← if isArray then mkAppM ``Sem.Tv.ArrayFacts.located #[view,typed]
        else mkAppM ``Sem.Tv.ObjectFacts.located #[view,doc,typed]
      let frame ← mkAppM ``Sem.Tv.HeapExtension.located_frame
        #[update.extension,t[if isArray then 4 else 1]!,located]
      let proof ← if isArray then do
          let some law ← ReferenceFrame.arrayLaw t[0]! | return (goal,none)
          fixed ``Sem.Tv.ArrayFacts.frame
            #[t[0]!,t[1]!,law,doc,t[3]!,← mkAppM ``Sem.St.heap #[update.post],t[4]!,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,view,frame]
        else do
          fixed ``Sem.Tv.ObjectFacts.reach_frame
            #[t[0]!,← mkAppM ``Sem.St.heap #[update.post],t[1]!,t[2]!,t[3]!,t[4]!,view,frame]
      let (next,proof) ← defineProof goal `tv_allocation_retained_view proof
      return (next,some proof)
    goal := next
    seen := seen.insert view proof
    if let some proof := proof then
      views := if isArray then {views with arrays := views.arrays.insert raw proof}
        else {views with objects := views.objects.insert raw proof}
  return (goal,views)

structure Pruned where
  heapState : Expr
  paths : ReferenceOrigin.Paths
  allocated : Std.HashSet Nat
  occurrences : ReferenceFrame.Occurrences

/-- Original roots retain every occurrence. An allocation occurrence can be
forgotten only when no fixed input or current local path selects it. Thus
repeated rebinding does not grow the root inventory with method length. -/
def prune (heapState : Expr) (paths : ReferenceOrigin.Paths) (allocated : Std.HashSet Nat) :
    MetaM Pruned := do
  let state := (← inferType heapState).getAppArgs
  let mut needed : Std.HashSet Nat := {}
  for (_,path) in paths.toArray do
    let some i ← getNatValue? (← reduce (← inferType path).getAppArgs[3]!) |
      throwError "allocation root path has no finite occurrence"
    needed := needed.insert i
  let mut rest := state[6]!
  let mut rows : Array (Expr × Bool) := #[]
  let mut kept : Array Expr := #[]
  let mut indices : Std.HashMap Nat Nat := {}
  let mut liveAllocated := {}
  let mut index := 0
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "allocation roots are not finite"
    let root := rest.getAppArgs[1]!
    let keep := !allocated.contains index || needed.contains index
    rows := rows.push (root,keep)
    if keep then
      indices := indices.insert index kept.size
      if allocated.contains index then liveAllocated := liveAllocated.insert kept.size
      kept := kept.push root
    rest := rest.getAppArgs[2]!
    index := index+1
  if kept.size == rows.size then
    let occurrences ← ReferenceFrame.occurrences (some (← mkAppM ``Sem.Tv.HeapState.forest #[heapState]))
    return {heapState,paths,allocated := liveAllocated,occurrences}
  let roots ← mkListLit (mkConst ``Sem.Tv.LiveRoot) kept.toList
  let mut sublist := mkApp (mkConst ``List.Sublist.slnil [Level.zero]) (mkConst ``Sem.Tv.LiveRoot)
  for (root,keep) in rows.reverse do
    sublist ← mkAppM (if keep then ``List.Sublist.cons_cons else ``List.Sublist.cons) #[root,sublist]
  let next ← mkAppM ``Sem.Tv.HeapState.restrict #[heapState,sublist]
  let mut nextPaths := {}
  let mut seen : Std.HashMap Expr Expr := {}
  for (raw,path) in paths.toArray do
    let proof ← if let some proof := seen[path]? then pure proof else do
      let a := (← inferType path).getAppArgs
      let some i ← getNatValue? (← reduce a[3]!) | throwError "allocation root index is not finite"
      let some j := indices[i]? | throwError "allocation pruning dropped a live root occurrence"
      let occurrence ← mkAppM ``getElem? #[roots,mkNatLit j]
      mkAppM ``Sem.Tv.RootPath.reindex #[path,← mkEqRefl occurrence]
    seen := seen.insert path proof
    nextPaths := nextPaths.insert raw proof
  let occurrences ← ReferenceFrame.occurrences (some (← mkAppM ``Sem.Tv.HeapState.forest #[next]))
  return {heapState := next,paths := nextPaths,allocated := liveAllocated,occurrences}

end AchatesProof.Tv.ReferenceAllocation
