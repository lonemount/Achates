import AchatesProof.Tv.StoreBoundary
import AchatesProof.Tv.BoundaryRows
import AchatesProof.Tv.ReferenceBoundary
import AchatesProof.Tv.ResultRoots
import AchatesProof.Tv.ValueGraph
import Lean

/-! Changed-heap terminal rows. The record selects each original argument
occurrence, and the current indexed array view supplies its post-state value.
There is no equality test between model trees to select a heap identity. -/
namespace AchatesProof.Tv.UpdatedBoundary
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def checkedRefl (term value : Expr) : MetaM Expr := do
  let proof ← mkEqRefl term
  unless ← isDefEq (← inferType proof) (← mkEq term value) do
    throwError "updated output differs from its declared row"
  return proof

private def member (index writes : Expr) : MetaM (Option Expr) := do
  let mut rest ← reduce writes
  let mut prior : Array Expr := #[]
  repeat
    if rest.isAppOf ``List.nil then return none
    unless rest.isAppOfArity ``List.cons 3 do throwError "written parameters are not a finite list"
    let value := rest.getAppArgs[1]!
    let tail := rest.getAppArgs[2]!
    if ← isDefEq value index then
      let mut proof := mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Nat,index,tail]
      for before in prior.reverse do proof ← mkAppM ``List.mem_cons_of_mem #[before,proof]
      return some proof
    prior := prior.push value
    rest ← reduce tail
  return none

private partial def unchanged (type args : Expr) (views original : BoundaryRows.Views) : MetaM Expr := do
  let goal ← reduce type
  if goal.isConstOf ``True then return mkConst ``True.intro
  unless type.isAppOfArity ``Sem.Fn.unchangedAt 8 && goal.isAppOfArity ``And 2 do
    throwError "unchanged reference needs its retained-root frame"
  let a := type.getAppArgs
  let doc := a[2]!
  let method := a[3]!
  let entry := a[4]!
  let heap := a[5]!
  let writes := a[6]!
  let index := a[7]!
  let params ← mkAppM ``Sem.ordinaryParams #[method]
  let selected ← mkAppM ``getElem? #[params,index]
  let any ← withLocalDeclD `p (mkConst ``Sem.Ir.Param) fun p => do
    mkAppM ``Option.any #[← mkLambdaFVars #[p] (← mkAppM ``Sem.Ty.isRef #[← mkAppM ``Sem.Ir.Param.ty #[p]]),selected]
  let left ← mkEq any (mkConst ``Bool.false)
  let right ← mkAppM ``List.Mem #[index,writes]
  let skip ← if (← reduce any).isConstOf ``Bool.false then
      pure (some (← mkAppOptM ``Or.inl #[some left,some right,some (← mkEqRefl any)]))
    else if let some written ← member index writes then
      pure (some (← mkAppOptM ``Or.inr #[some left,some right,some written]))
    else pure none
  let fn ← reduce a[0]!
  unless fn.isForall do throwError "parameter frame is not a function row"
  let alpha := fn.bindingDomain!
  let abstraction ← synthInstance (mkApp (mkConst ``Sem.Abs) alpha)
  let ctor ← mkAppM ``Sem.isCtor #[method]
  let head ← if (← reduce ctor).isConstOf ``Bool.true && (← isDefEq index (mkNatLit 0)) then
      mkAppOptM ``Sem.Tv.unchanged_parameter_receiver
        #[some alpha,some abstraction,some doc,some method,some entry,some heap,some writes,
          some index,some (← mkEqRefl ctor),some (← mkEqRefl index)]
    else if let some skip := skip then
      mkAppOptM ``Sem.Tv.unchanged_parameter_skipped
        #[some alpha,some abstraction,some doc,some method,some entry,some heap,some writes,some index,some skip]
    else do
      let selectedValue ← reduce selected
      unless selectedValue.isAppOfArity ``Option.some 2 do throwError "missing original parameter record"
      let p := selectedValue.appArg!
      let originalArgs := (← inferType args).getAppArgs[2]!
      let atIndex ← mkAppM ``getElem? #[originalArgs,index]
      let value ← reduce atIndex
      unless value.isAppOfArity ``Option.some 2 do throwError "missing original reference argument"
      let raw := value.appArg!
      let nullable ← mkAppM ``Sem.Ir.Param.nullable #[p]
      let same ← if let some old := original.arrays[raw.consumeMData]? then do
          let some current := views.arrays[raw.consumeMData]? | throwError "unchanged reference needs its retained array row"
          let abstractView := fun (view : Expr) => do
            let v := (← inferType view).getAppArgs
            pure (mkAppN (mkConst ``Sem.Tv.array_facts_abstract) (v ++ #[view,nullable]))
          if ← isDefEq (← inferType old).getAppArgs[5]! (← inferType current).getAppArgs[5]! then
            mkEqTrans (← abstractView current) (← mkEqSymm (← abstractView old))
          else do
            let makeRow := fun h => mkAppOptM ``Sem.abstract
              #[some alpha,some abstraction,some doc,some h,some nullable,some raw,some (mkConst ``Bool.false)]
            let currentRow ← makeRow heap
            let oldRow ← makeRow (← mkAppM ``Sem.Entry.heap #[entry])
            let (currentValue,currentProof) ← BoundaryRows.read views currentRow
            let (oldValue,oldProof) ← BoundaryRows.read original oldRow
            let (oldValue,oldProof) ← BoundaryRows.atModel original oldRow oldValue oldProof currentValue
            unless ← isDefEq currentValue oldValue do
              throwError "nonwritten array differs from its entry value"
            mkEqTrans currentProof (← mkEqSymm oldProof)
        else do
          let makeRow := fun h => mkAppOptM ``Sem.abstract
            #[some alpha,some abstraction,some doc,some h,some nullable,some raw,some (mkConst ``Bool.false)]
          let (currentValue,current) ← BoundaryRows.read views (← makeRow heap)
          let oldRow ← makeRow (← mkAppM ``Sem.Entry.heap #[entry])
          let (oldValue,old) ← BoundaryRows.read original oldRow
          let (oldValue,old) ← BoundaryRows.atModel original oldRow oldValue old currentValue
          unless ← isDefEq currentValue oldValue do throwError "nonwritten class differs from its entry value"
          mkEqTrans current (← mkEqSymm old)
      let arg ← mkAppM ``Sem.Tv.entry_argument_at #[entry,originalArgs,index,raw,args,← mkEqRefl atIndex]
      mkAppOptM ``Sem.Tv.unchanged_parameter_value
        #[some alpha,some abstraction,some doc,some method,some entry,some heap,some writes,
          some index,some p,some raw,some (← mkEqRefl selected),some arg,some same]
  unless ← isDefEq (← inferType head) goal.getAppArgs[0]! do
    throwError "parameter frame has a different abstraction row"
  let tail ← unchanged goal.getAppArgs[1]! args views original
  return ← mkAppM ``And.intro #[← instantiateMVars head,tail]

mutual
  private partial def rows (type cs : Expr) (views : BoundaryRows.Views) : MetaM Expr := do
    let cs ← reduce cs
    if cs.isAppOf ``List.nil then return ← checkedRefl cs cs
    unless cs.isAppOfArity ``List.cons 3 do throwError "updated components are not a finite list"
    let component ← reduce cs.getAppArgs[1]!
    let tail := cs.getAppArgs[2]!
    let a := component.getAppArgs
    let pair ← reduce a[3]!
    let witnesses := #[a[2]!,pair.getAppArgs[2]!,pair.getAppArgs[3]!]
    let proof ← mkFreshExprMVar type
    let mut goal := proof.mvarId!
    for witness in witnesses do
      let target ← reduce (← goal.getType)
      unless target.isAppOfArity ``Exists 2 do throwError "updated result has a different component carrier"
      let next ← mkFreshExprMVar (← instantiateLambda target.getAppArgs[1]! #[witness])
      goal.assign (← mkAppOptM ``Exists.intro
        #[some target.getAppArgs[0]!,some target.getAppArgs[1]!,some witness,some next])
      goal := next.mvarId!
    let target ← reduce (← goal.getType)
    if target.isAppOfArity ``Exists 2 then
      let next ← mkFreshExprMVar (← instantiateLambda target.getAppArgs[1]! #[tail])
      goal.assign (← mkAppOptM ``Exists.intro
        #[some target.getAppArgs[0]!,some target.getAppArgs[1]!,some tail,some next])
      goal := next.mvarId!
    goal.assign (← conjuncts (← goal.getType) witnesses[2]! witnesses[1]! tail views)
    instantiateMVars proof

  private partial def conjuncts (type raw nullable tail : Expr)
      (views : BoundaryRows.Views) : MetaM Expr := do
    let reduced ← reduce type
    if reduced.isConstOf ``True then return mkConst ``True.intro
    if reduced.isAppOfArity ``And 2 then
      return ← mkAppM ``And.intro
        #[← conjuncts reduced.getAppArgs[0]! raw nullable tail views,
          ← conjuncts reduced.getAppArgs[1]! raw nullable tail views]
    if reduced.isAppOfArity ``Exists 2 then return ← rows type tail views
    if reduced.isAppOfArity ``Eq 3 then
      -- Heap rows use their indexed storage witnesses first. A failed rfl
      -- attempt here would evaluate the actual heap's replacement history.
      if !reduced.getAppArgs[1]!.isAppOfArity ``Sem.abstract 7 then
        let proof ← mkEqRefl reduced.getAppArgs[1]!
        if ← isDefEq (← inferType proof) type then return proof
        throwError "updated output differs from its declared row"
      unless reduced.getAppArgs[2]!.isAppOfArity ``Option.some 2 do
        throwError "updated result needs its successful abstraction row"
      if let some view := views.arrays[raw.consumeMData]? then
        -- A view indexed by the identity spelling is stated there.
        let view ← if ← isDefEq (← inferType view).getAppArgs[4]! raw then pure view
          else mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view]
        let a := (← inferType view).getAppArgs
        let proof := mkAppN (mkConst ``Sem.Tv.array_facts_abstract) (a ++ #[view,nullable])
        let (_,proof) ← BoundaryRows.atModel views reduced.getAppArgs[1]! a[5]! proof reduced.getAppArgs[2]!.appArg!
        unless ← isDefEq (← inferType proof) type do throwError "written array has a different post-state value"
        return proof
      let (_,proof) ← BoundaryRows.readAt views reduced.getAppArgs[1]! reduced.getAppArgs[2]!.appArg!
      unless ← isDefEq (← inferType proof) type do
        throwError "written class has a different post-state value"
      return proof
    throwError "updated result needs its component abstraction"
end

private theorem null_immutable (doc : Sem.Ir.Doc) (heap : Sem.Heap) :
    Sem.Tv.ImmutableReach doc heap (.ref none) := by
  intro n reached
  cases reached

/-- The returned value's current object view, when its class is an immutable
value class; the typing is the terminal heap's. -/
private def immutableResult (doc heap : Expr) (typed : Option Expr) (views : BoundaryRows.Views)
    (raw : Expr) (domain : Option Expr) (immutableRows : Std.HashMap Expr Expr) : MetaM (Option Expr) := do
  let expected ← mkAppM ``Sem.Tv.ImmutableReach #[doc,heap,raw]
  if let some proof := immutableRows[raw.consumeMData]? <|> immutableRows[(← reduce raw).consumeMData]? then
    if ← isDefEq (← inferType proof) expected then return some proof
  let value ← reduce raw
  if value.isAppOfArity ``Sem.Val.ref 1 then
    if (← reduce value.appArg!).isAppOf ``Option.none then
      return some (← mkAppM ``null_immutable #[doc,heap])
  let some typed := typed | return none
  let object? := views.objects[raw.consumeMData]? <|> views.objects[value.consumeMData]?
  if object?.isNone then
    let some view := views.tags[raw.consumeMData]? <|> views.tags[value.consumeMData]? | return none
    let view ← if ← isDefEq (← inferType view).getAppArgs[0]! heap then pure view else do
      let some domain := domain | throwError "immutable node result needs its heap-domain certificate"
      mkAppM ``Sem.Tv.Tagged.domain #[view,domain]
    return ← NodeReader.immutable? view doc typed (← ValueGraph.buildLayout doc)
  let view := object?.get!
  let o := (← inferType view).getAppArgs
  -- A view found under the address spelling is restated at the returned spelling.
  let view ← if ← isDefEq o[1]! raw then pure view else
    mkAppOptM ``Sem.Tv.ObjectFacts.mk
      #[o[0]!,raw,o[2]!,o[3]!,o[4]!,← mkEqRefl raw,← mkAppM ``Sem.Tv.ObjectFacts.stored #[view]]
  unless ← isDefEq o[0]! heap do return none
  unless ← isDefEq (← inferType typed).getAppArgs[1]! heap do return none
  let value ← mkAppM ``Sem.valueClass #[doc,o[2]!]
  let (valueValue,valueEq) ← ValueGraph.classEquation value
  unless valueValue.isConstOf ``Bool.true do return none
  let immutable ← mkAppM ``Sem.Tv.ObjectFacts.immutableReach
    #[view,typed,← ValueGraph.buildLayout doc,valueEq]
  let target ← mkAppM ``Sem.Tv.ImmutableReach #[doc,heap,raw]
  unless ← isDefEq (← inferType immutable) target do return none
  return some immutable

/-- The current forest must describe this terminal's heap. Original-entry
argument equality supplies components even after local rebinding. -/
def build (doc method rel out model forest args slots : Expr)
    (views original : BoundaryRows.Views) (origins : Std.HashMap Expr Expr := {})
    (receiverSound : Option Expr := none) (typed : Option Expr := none)
    (paths : Std.HashMap Expr Expr := {}) (domain : Option Expr := none)
    (immutableRows : Std.HashMap Expr Expr := {})
    (selected : Option Expr := none) : MetaM Expr := do
  unless rel.isAppOfArity ``Sem.Tv.Reference.ResultRel 6 do throwError "missing updated result relation"
  let r := rel.getAppArgs
  let f := r[0]!
  let inst := r[1]!
  let entry := r[5]!
  let writes := r[4]!
  let hc ← mkAppM ``Sem.isCtor #[method]
  let ctor := (← reduce hc).isConstOf ``Bool.true
  let out ← reduce out
  unless out.isAppOfArity ``Sem.Out.fine 2 do throwError "successful output is stuck"
  let tuple ← reduce out.appArg!
  let pair ← reduce tuple.getAppArgs[3]!
  let heap := tuple.getAppArgs[2]!
  let statics := pair.getAppArgs[2]!
  let returned ← reduce pair.getAppArgs[3]!
  let ft := (← inferType forest).getAppArgs
  unless ← isDefEq ft[4]! heap do throwError "updated forest has a different terminal heap"
  unless ← isDefEq ft[5]! statics do throwError "updated forest has different terminal statics"
  let originalArgs := (← inferType args).getAppArgs[2]!
  let copy := mkAppN (mkConst ``Sem.Entry.mk)
    #[originalArgs,← mkAppM ``Sem.Entry.heap #[entry],← mkAppM ``Sem.Entry.statics #[entry]]
  let components ← mkAppM ``Sem.components #[method,writes,copy,returned]
  let value ← reduce components
  unless value.isAppOfArity ``Option.some 2 do throwError "updated result has no descriptor components"
  let cs := value.appArg!
  let componentsEq ← mkAppM ``Sem.Tv.components_entry_args #[method,writes,entry,originalArgs,returned,args]
  let rowsType ← mkAppOptM ``Sem.AbsRes.agrees
    #[some (← inferType model),some (← mkAppOptM ``Sem.Fn.resultAbs #[some f,some inst]),
      some doc,some heap,some cs,some model]
  let rows ← rows rowsType cs views
  let unchangedType ← mkAppOptM ``Sem.Fn.unchangedAt
    #[some f,some inst,some doc,some method,some entry,some heap,some writes,some (mkNatLit 0)]
  let frame ← unchanged unchangedType args views original
  let shaped ← if ctor then do
      let first ← mkAppM ``getElem? #[originalArgs,mkNatLit 0]
      let first ← reduce first
      unless first.isAppOfArity ``Option.some 2 do throwError "constructor result has no original receiver"
      pure first
    else pure returned
  -- An immutable object result has an empty footprint in the typed terminal heap.
  let immutable ← if ctor || !shaped.isAppOfArity ``Option.some 2 then pure none else
    immutableResult doc heap typed views shaped.appArg! domain immutableRows
  if shaped.isAppOfArity ``Option.some 2 && immutable.isNone then
    let raw := shaped.appArg!
    let scalar ← mkAppM ``Sem.Tv.scalarValue #[raw]
    if ctor || !(← reduce scalar).isConstOf ``Bool.true then
      let some origin := origins[(← reduce raw).consumeMData]? |
        throwError "reference result needs its entry-footprint provenance"
      let resultShape ← ResultRoots.shape doc method entry heap statics raw forest slots origin args paths typed
      let resultShape ← if ctor then do
          let arg ← mkAppM ``Sem.Tv.entry_argument_at
            #[entry,originalArgs,mkNatLit 0,raw,args,← mkEqRefl (← mkAppM ``getElem? #[originalArgs,mkNatLit 0])]
          mkAppM ``Sem.Tv.shape_ctor_entry_arg
            #[doc,method,entry,heap,statics,raw,returned,← mkEqRefl hc,arg,resultShape]
        else pure resultShape
      let receiver ← reduce ft[3]!
      let sound ← if let some proof := receiverSound then pure proof
        else if receiver.isAppOf ``Option.none then
          mkAppM ``Sem.Tv.receiver_sound_none #[method,entry]
        else if receiver.isAppOfArity ``Option.some 2 then do
          let n := receiver.appArg!
          let ref ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[n]]
          let arg ← mkAppM ``Sem.Tv.entry_argument_at
            #[entry,originalArgs,mkNatLit 0,ref,args,← mkEqRefl (← mkAppM ``getElem? #[originalArgs,mkNatLit 0])]
          mkAppM ``Sem.Tv.receiver_sound_some #[method,entry,n,← mkEqRefl hc,arg]
        else throwError "result forest has no justified constructor receiver"
      let hm ← ReferenceBoundary.selection doc r[3]! method selected
      let proof := mkAppN (mkConst ``Sem.Tv.resultRel_forest_shape)
        #[f,inst,doc,method,entry,writes,ft[3]!,heap,statics,returned,ft[6]!,cs,model,
          hm,forest,sound,componentsEq,rows,frame,resultShape]
      unless ← isDefEq (← inferType proof) (mkApp2 rel out model) do
        throwError "reference boundary has a different result row"
      return proof
  let (lemma,scalar) ← if returned.isAppOf ``Option.none then
      pure (``Sem.Tv.resultRel_forest,← mkAppM ``Sem.Tv.scalar_return_none #[heap])
    else if let some immutable := immutable then
      pure (``Sem.Tv.resultRel_forest_empty,← mkAppM ``Sem.Tv.immutable_return_some #[immutable])
    else if returned.isAppOfArity ``Option.some 2 then do
      let isScalar ← mkAppM ``Sem.Tv.scalarValue #[returned.appArg!]
      unless (← reduce isScalar).isConstOf ``Bool.true do throwError "reference result needs its fresh-root boundary"
      pure (``Sem.Tv.resultRel_forest,← mkAppM ``Sem.Tv.scalar_return_some #[heap,returned.appArg!,← mkEqRefl isScalar])
    else throwError "invalid updated return"
  let hm ← ReferenceBoundary.selection doc r[3]! method selected
  let (forest,originalValues) ← ResultRoots.arguments forest args
  let ft := (← inferType forest).getAppArgs
  let proof := mkAppN (mkConst lemma)
    #[f,inst,doc,method,entry,writes,heap,statics,returned,ft[6]!,cs,model,
      hm,← mkEqRefl hc,originalValues,
      forest,slots,scalar,componentsEq,rows,frame]
  unless ← isDefEq (← inferType proof) (mkApp2 rel out model) do throwError "updated boundary has a different result row"
  return proof

end AchatesProof.Tv.UpdatedBoundary
