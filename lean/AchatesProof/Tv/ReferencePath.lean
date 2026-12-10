import AchatesProof.Tv.KnownReads
import AchatesProof.Tv.ReferenceEval
import AchatesProof.Tv.BoundaryRows
import AchatesProof.Tv.ReferenceFrame
import AchatesProof.Tv.ArrayParent
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.MoveStore
import Lean

/-! Functional write-backs follow the raw path captured by a reference read.
Each parent operation is checked against its current heap abstraction before
the remaining node is visited. No suffix or model value selects a path. -/
namespace AchatesProof.Tv.ReferencePath
open Lean Meta

structure Parent where
  raw : Expr
  ctor : Bool := false
  arrayIndex : Option Expr := none
  arraySlot : Option Expr := none
  fieldKey : Option Expr := none
  fieldSlot : Option Expr := none
  /-- The exact captured parent record and typed slot; later reads can use
  different field-list witnesses for the same address. -/
  record : Option Expr := none
  field : Option Expr := none

abbrev Parents := Std.HashMap Expr Parent

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

/-- An array view named by a saved parent's raw spelling: indexed by it, or
a view whose own raw value is that spelling (a frame indexes a retained view
by the live local's value). -/
def arrayView? (arrays : Std.HashMap Expr Expr) (raw : Expr) : MetaM (Option Expr) := do
  if let some view := arrays[raw.consumeMData]? then return some view
  arrays.toArray.findSomeM? fun (_,view) => do
    return if (← inferType view).getAppArgs[4]!.consumeMData == raw.consumeMData then some view else none

/-- The root path of an array view: by its raw spelling or identity, or a
path kept under another spelling of the same address, transported through
both views' raw equations. -/
def pathAt (paths : ReferenceOrigin.Paths) (arrays : Std.HashMap Expr Expr) (view : Expr) :
    MetaM (Option Expr) := do
  let v := (← inferType view).getAppArgs
  let rawEq ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
  if let some path ← ReferenceOrigin.atRaw paths v[4]! rawEq then return some path
  for (k,path) in paths.toArray do
    let some other := arrays[k]? | continue
    let o := (← inferType other).getAppArgs
    unless ← isDefEq o[6]! v[6]! do continue
    unless ← isDefEq (← inferType path).getAppArgs[5]! o[4]! do continue
    let atIdentity ← mkAppM ``Sem.Tv.RootPath.raw_eq #[path,← mkAppM ``Sem.Tv.ArrayFacts.raw #[other]]
    return some (← mkAppM ``Sem.Tv.RootPath.raw_eq #[atIdentity,← mkEqSymm rawEq])
  return none

/-- Consume precisely one operation for each captured parent. The current
library reader checks the entire parent value, including its actual fields. -/
def ascend (goal : MVarId) (doc : Expr) (update : ReferenceStore.Update) (raw : Expr)
    (parents : Parents) (views : BoundaryRows.Views) (oldArrays : Std.HashMap Expr Expr)
    (paths : ReferenceOrigin.Paths) (forest typed : Option Expr)
    (equations : Std.HashMap Expr Expr := {}) :
    MetaM (MVarId × Expr × Expr × BoundaryRows.Views) := do
  let model := update.model
  let heap ← mkAppM ``Sem.St.heap #[update.post]
  let old := (← inferType update.originalView.get!).getAppArgs
  let oldHeap := old[if update.arrayView.isSome then 3 else 0]!
  let mut goal := goal
  let mut views := views
  let mut current := model
  let mut raw := raw.consumeMData
  let mut equality ← mkEqRefl model
  let mut toTarget := mkAppN (mkConst ``Sem.Reach.refl) #[oldHeap,update.target]
  let mut seen : Std.HashSet Expr := {}
  repeat
    let some parent := parents[raw]? | break
    if seen.contains raw then throwError "reference write-back path has a cycle"
    seen := seen.insert raw
    -- A nested write-back block is reassociated first; its parent operation
    -- is then this bind's own head.
    let (normalized,reassociated) ← ReferenceEval.normalizeBind current
    if normalized != current then
      equality ← mkEqTrans equality reassociated
      current := normalized
    let (advanced,readEquality) ← KnownReads.advance current equations
    equality ← mkEqTrans equality readEquality
    current := advanced
    let head ← ReferenceEval.modelHead current
    unless head.isAppOfArity ``Bind.bind 6 do throwError "missing parent write-back bind"
    let a := head.getAppArgs
    let op := a[4]!
    let (next,nextViews,proof,nextTarget) ← if let some index := parent.arrayIndex then goal.withContext do
        unless op.isAppOf ``Java.aastore do throwError "parent path needs its array write-back"
        let some view ← arrayView? oldArrays parent.raw | throwError "array parent needs its current pre-heap view"
        let v := (← inferType view).getAppArgs
        let some path ← pathAt paths oldArrays view |
          throwError "array parent needs its live-root occurrence"
        let p := (← inferType path).getAppArgs
        let some forest := forest | throwError "array parent needs its forest"
        let f := (← inferType forest).getAppArgs
        let some typed := typed | throwError "array parent needs its typed heap"
        let some child := views.arrays[raw]? | throwError "array parent needs its post-heap child row"
        let childArgs := (← inferType child).getAppArgs
        let childAbs ← mkAppM ``Sem.Tv.ArrayFacts.abs #[child]
        let some law ← ReferenceFrame.arrayLaw v[0]! | throwError "array parent needs its abstraction frame law"
        let slot := parent.arraySlot.get!
        let i ← mkAppM ``BitVec.toNat #[index]
        let childRaw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[childArgs[6]!]]
        let bound := mkAppN (mkConst ``Sem.Tv.array_slot_bound)
          (v ++ #[i,childRaw,view,slot])
        let proof ← mkAppM ``AchatesProof.Array.aastore_ok
          #[v[9]!,index,← mkAppM ``Option.some #[childArgs[9]!],bound]
        -- A root the loop varies names its contents by its indexed equation.
        let proof ← if ← isDefEq op (← inferType proof).getAppArgs[1]! then pure proof else do
          let o := op.getAppArgs
          let some known := equations[o[1]!.consumeMData]? |
            throwError "array parent write-back has a different array, index or child"
          let rewritten := mkAppN op.getAppFn (o.set! 1 (← inferType known).getAppArgs[2]!)
          unless ← isDefEq rewritten (← inferType proof).getAppArgs[1]! do
            throwError "array parent write-back has a different array, index or child"
          let operand ← withLocalDeclD `parentArray (← inferType o[1]!) fun x =>
            mkLambdaFVars #[x] (mkAppN op.getAppFn (o.set! 1 x))
          mkEqTrans (← mkCongrArg operand known) proof
        let tree := mkAppN (mkConst ``Sem.Tv.Forest.trees)
          (f ++ #[forest,p[4]!,← mkAppM ``List.mem_of_getElem? #[← mkAppM ``Sem.Tv.RootPath.occurrence #[path]]])
        let stored := (← inferType update.stored).getAppArgs[2]!.appArg!
        let mutable ← if stored.isAppOf ``Sem.Obj.arr then
            pure (mkAppN (mkConst ``Sem.Tv.mutable_at_array)
              (#[doc,oldHeap,update.target] ++ stored.getAppArgs ++ #[update.stored]))
          else do
            let owned ← mkAppM ``Sem.valueClass #[doc,stored.getAppArgs[0]!]
            let (_,ownedEq) ← ValueGraph.classEquation owned
            pure (mkAppN (mkConst ``Sem.Tv.mutable_at_object)
              (#[doc,oldHeap,update.target] ++ stored.getAppArgs ++ #[update.stored,ownedEq]))
        let updated := mkAppN (mkConst ``Sem.Tv.array_parent_update)
          #[v[0]!,v[1]!,law,doc,oldHeap,p[2]!,p[3]!,p[4]!,v[4]!,v[5]!,v[6]!,v[7]!,v[8]!,v[9]!,
            i,childArgs[6]!,update.target,update.replacement,← mkAppM ``Option.some #[childArgs[9]!],
            typed,← ValueGraph.buildLayout doc,tree,path,view,slot,toTarget,mutable,childAbs]
        let type ← inferType updated
        let updated := mkExpectedPropHint updated (mkAppN type.getAppFn (type.getAppArgs.set! 3 heap))
        let (id,next) ← (← goal.define `tv_array_parent (← inferType updated) updated).intro `tv_array_parent
        let edge := mkAppN (mkConst ``Sem.Tv.array_value_edge)
          #[oldHeap,v[6]!,v[7]!,v[8]!,i,childArgs[6]!,← mkAppM ``Sem.Tv.ArrayFacts.stored #[view],slot]
        let nextTarget := mkAppN (mkConst ``Sem.Tv.reach_trans)
          #[oldHeap,v[6]!,childArgs[6]!,update.target,
            mkAppN (mkConst ``Sem.Reach.step) #[oldHeap,v[6]!,v[6]!,childArgs[6]!,
              mkAppN (mkConst ``Sem.Reach.refl) #[oldHeap,v[6]!],← mkAppM ``Sem.Slot.elem #[i],edge],toTarget]
        let canonical ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[v[6]!]]
        -- The model may read the written row back from its parent.
        let readBack ← mkAppM ``Sem.Tv.aaload_moved #[v[9]!,index,← mkAppM ``Option.some #[childArgs[9]!],bound]
        let readKey := (← ReferenceEval.modelKey (← inferType readBack).getAppArgs[1]!).consumeMData
        let arrays := (views.arrays.insert parent.raw.consumeMData (mkFVar id)).insert canonical (mkFVar id)
        return (next,{views with arrays,equations := views.equations.insert readKey readBack},proof,nextTarget)
      else do
        unless op.isAppOf ``Java.putfield do throwError "parent path needs its field write-back"
        let o := op.getAppArgs
        let defn := mkAppN (mkConst ``Java.putfield_def) o
        -- An object a loop carries by its row names its record by an indexed equation.
        let proof ← if (← reduce (← inferType defn).getAppArgs[2]!).isAppOfArity ``JResult.ok 2 then pure defn
          else match equations[o[2]!.consumeMData]? <|> equations[(← whnfR o[2]!).consumeMData]? with
            | some known =>
              let rewritten := mkAppN (mkConst ``Java.putfield_def) (o.set! 2 (← inferType known).getAppArgs[2]!)
              let operand ← withLocalDeclD `parentObject (← inferType o[2]!) fun x =>
                mkLambdaFVars #[x] (mkAppN op.getAppFn (o.set! 2 x))
              mkEqTrans (← mkCongrArg operand known) rewritten
            | none => pure defn
        pure (goal,views,proof,toTarget)
    goal := next
    views := nextViews
    toTarget := nextTarget
    views ← goal.withContext do
      let mut views := views
      if let some record := parent.record then
        if let some keptRecord ← goal.withContext (ReferenceFrame.recordAfter? update record heap) then
          views := {views with objects := views.objects.insert parent.raw.consumeMData keptRecord}
          if let some field := parent.field then
            let a := (← inferType field).getAppArgs
            let .lit (.strVal cls) ← reduce a[3]! | throwError "captured field owner is not literal"
            let .lit (.strVal name) ← reduce a[4]! | throwError "captured field name is not literal"
            let currentField ← mkAppM ``Sem.Tv.FieldFacts.tags
              #[a[0]!,a[1]!,heap,a[2]!,a[3]!,a[4]!,a[5]!,a[6]!,field,update.tags]
            views := {views with fields := views.fields.insert (a[2]!,cls,name) currentField}
      return views
    -- The rest of this iteration uses any newly bound array-parent row.
    let (nextCurrent,nextEquality,parentRows) ← goal.withContext do
      let result ← reduce (← inferType proof).getAppArgs[2]!
      unless result.isAppOfArity ``JResult.ok 2 do throwError "parent write-back is not successful"
      let reference ← mkAppM ``Option.some #[result.appArg!]
      let alpha ← inferType reference
      let absInstance ← synthInstance (mkApp (mkConst ``Sem.Abs) alpha)
      let row ← mkAppOptM ``Sem.abstract
        #[some alpha,some absInstance,some doc,some heap,some (mkConst ``Bool.false),some parent.raw,
          some (mkConst (if parent.ctor then ``Bool.true else ``Bool.false))]
      -- The saved slot names this parent's stored child.
      let views ← if let some slot := parent.fieldSlot then do
          let lhs := (← inferType slot).getAppArgs[1]!
          pure {views with equations := views.equations.insert lhs.consumeMData slot}
        else pure views
      let (value,rowProof) ← BoundaryRows.read views row
      let parentRows ← if let some index ← BoundaryRows.rowKey? row then
          pure (views.rows.insert index rowProof)
        else pure views.rows
      -- A retained child may be read by its model's name, the model by its value.
      let read := value
      let value ← if ← isDefEq value reference then pure value else BoundaryRows.modelForm views value
      let (value,proof) ← if ← isDefEq value reference then do
          let value ← reduce value
          unless value.isAppOfArity ``Option.some 2 do throwError "parent write-back has no nonnull model row"
          pure (value,mkExpectedPropHint proof (← mkEq op (← mkAppM ``JResult.ok #[value.appArg!])))
        else do
          -- Both read through their equations: the model's write-back and the
          -- read record name the same fields.
          let (left,leftEq) ← BoundaryRows.modelFormDeep views reference
          let (right,rightEq) ← BoundaryRows.modelFormDeep views read
          unless ← isDefEq left right do throwError "parent write-back has a different heap value"
          let value ← reduce read
          unless value.isAppOfArity ``Option.some 2 do throwError "parent write-back has no nonnull model row"
          let same ← mkEqTrans leftEq (← mkEqSymm (mkExpectedPropHint rightEq (← mkEq value right)))
          let same ← mkAppM ``Option.some.inj #[mkExpectedPropHint same (← mkEq reference value)]
          pure (value,← mkEqTrans proof (← mkCongrArg (← mkAppOptM ``JResult.ok #[some (← inferType value.appArg!)]) same))
      -- Continue with the reader's finite record, rather than retaining a
      -- chain of setters and projections from every previous write-back.
      let result ← mkAppM ``JResult.ok #[value.appArg!]
      let binder := mkLambda `parentResult .default (← inferType op)
        (mkAppN head.getAppFn (a.set! 4 (mkBVar 0)))
      return ((mkApp a[5]! result.appArg!).headBeta,← mkEqTrans equality (← mkCongrArg binder proof),parentRows)
    views := {views with rows := parentRows}
    current := nextCurrent
    equality := nextEquality
    raw := parent.raw.consumeMData
  return (goal,current,equality,views)

/-- Carry the saved parents of live values across a call. A parent stays
only at its current row: the saved slot is about that row's storage, so
the kernel checks that the call left it unchanged. The child's containing
path is rebuilt from the parent's current path through the slot; neither
a model value nor an old path supplies it. Each chain edge is visited once,
ancestors first, and only chains of live values are kept. -/
def rebase (parents : Parents) (paths : ReferenceOrigin.Paths) (arrays objects : Std.HashMap Expr Expr)
    (old : ReferenceEval.Facts) (live : Array Expr) : MetaM (Parents × ReferenceOrigin.Paths) := do
  let mut paths := paths
  let mut kept : Parents := {}
  let mut seen : Std.HashSet Expr := {}
  for start in live do
    let mut chain := #[]
    let mut raw := start.consumeMData
    repeat
      if seen.contains raw then break
      seen := seen.insert raw
      let some parent := parents[raw]? | break
      chain := chain.push (raw,parent)
      raw := parent.raw.consumeMData
    for (child,parent) in chain.reverse do
      let edge ← observing? do
        let step ← if let some index := parent.arrayIndex then do
            let some view ← arrayView? arrays parent.raw | throwError "no current array parent"
            let some slot := parent.arraySlot | throwError "no saved array slot"
            let v := (← inferType view).getAppArgs
            let value := (← inferType slot).getAppArgs[2]!.appArg!
            let some path ← pathAt paths arrays view
              | throwError "no current array parent path"
            mkAppM ``Sem.Tv.RootPath.element
              #[path,v[5]!,v[6]!,v[7]!,v[8]!,v[9]!,← mkAppM ``BitVec.toNat #[index],value,view,slot]
          else do
            let some view := objects[parent.raw.consumeMData]? | throwError "no current object parent"
            let (some fieldKey,some slot) := (parent.fieldKey,parent.fieldSlot) | throwError "no saved field slot"
            let v := (← inferType view).getAppArgs
            let value := (← inferType slot).getAppArgs[2]!.appArg!
            let some path ← ReferenceOrigin.atRaw paths v[1]! (← mkAppM ``Sem.Tv.ObjectFacts.raw #[view])
              | throwError "no current object parent path"
            mkAppM ``Sem.Tv.RootPath.field
              #[path,v[2]!,v[3]!,v[4]!,fieldKey,value,view,slot]
        let value := (← inferType step).getAppArgs[5]!
        if ← isDefEq child value then return (step,step)
        let (canonical,identity) ← ReferenceEval.rawReference old child
        unless ← isDefEq canonical value do throwError "saved child has a different identity"
        let path ← mkAppM ``Sem.Tv.RootPath.raw_eq #[step,← mkEqSymm identity]
        return (step,path)
      match edge with
      | some (step,path) =>
        paths ← ReferenceOrigin.insert (← ReferenceOrigin.insert paths step) path
        kept := kept.insert child parent
      | none => pure ()
  return (kept,paths)

end AchatesProof.Tv.ReferencePath
