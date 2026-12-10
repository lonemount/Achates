import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.CallOutput
import AchatesProof.Tv.EntryViews
import Lean

/-! Decode only the successful call's component list. Constructors and
written arguments retain the callee's original descriptor identities; the
model product's values never select those identities. -/
namespace AchatesProof.Tv.ReferenceCallOutput
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

/-- Expose only the finite result tuple. Structure eta makes this value
definitionally equal to the opaque result while allowing its pattern match
to reduce; neither the model body nor its continuation is traversed. -/
partial def tuple (value : Expr) : MetaM Expr := do
  let ty ← reduce (← inferType value)
  unless ty.isAppOfArity ``Prod 2 do return value
  mkAppM ``Prod.mk #[← tuple (← mkAppM ``Prod.fst #[value]),
    ← tuple (← mkAppM ``Prod.snd #[value])]

structure Output where
  rows : Array Expr
  unchanged : Expr
  shape : Expr
  keeps : Expr
  returned : Option Expr := none
  deriving Inhabited

/-- Read the callee's actual nonwritten-parameter clauses by descriptor
position. Each is composed with the pre-call abstraction checked during
binding. A model value never selects the original raw argument. -/
def nonwritten (before : Array Expr) (output : Output) : MetaM Output := do
  let mut proof := output.unchanged
  let mut rows := output.rows
  repeat
    let type ← inferType proof
    let reduced ← reduce type
    if reduced.isConstOf ``True then break
    unless type.isAppOfArity ``Sem.Fn.unchangedAt 8 && reduced.isAppOfArity ``And 2 do
      throwError "callee nonwritten arguments need their indexed descriptor clauses"
    let a := type.getAppArgs
    let some index ← getNatValue? (← reduce a[7]!) | throwError "callee frame has no literal argument index"
    unless index < before.size do throwError "callee frame has no checked input row at its argument index"
    let paramAt ← mkAppM ``getElem? #[← mkAppM ``Sem.ordinaryParams #[a[3]!],a[7]!]
    let param ← reduce paramAt
    unless param.isAppOfArity ``Option.some 2 do throwError "callee frame names a missing descriptor parameter"
    let param := param.appArg!
    let ref ← mkAppM ``Sem.Ty.isRef #[← mkAppM ``Sem.Ir.Param.ty #[param]]
    let written ← mkAppM ``List.contains #[a[6]!,a[7]!]
    let ctor ← mkAppM ``Sem.isCtor #[a[3]!]
    unless !(← reduce ref).isConstOf ``Bool.true || (← reduce written).isConstOf ``Bool.true ||
        ((← reduce ctor).isConstOf ``Bool.true && index == 0) do
      let old := before[index]!
      let rowType := (← inferType old).getAppArgs
      let row := rowType[1]!
      unless row.isAppOfArity ``Sem.abstract 7 do throwError "callee input row lost its abstraction boundary"
      let raw := row.getAppArgs[5]!
      let argAt ← mkAppM ``getElem? #[← mkAppM ``Sem.Entry.args #[a[4]!],a[7]!]
      let notWritten ← mkAppM ``Sem.Tv.call_not_written #[a[6]!,a[7]!,← mkEqRefl written]
      let ordinary ← mkAppM ``Or #[← mkEq ctor (mkConst ``Bool.false),
        ← mkAppM ``Ne #[a[7]!,mkNatLit 0]]
      let clause := mkProj ``And 0 proof
      let same := mkAppN clause #[param,raw,← mkEqRefl paramAt,← mkEqRefl argAt,
        ← mkEqRefl ref,notWritten,← mkDecideProof ordinary]
      rows := rows.push (← mkEqTrans same old)
    proof ← mkAppM ``And.right #[proof]
  return {output with rows}

private partial def rows (doc heap components model agrees : Expr) : MetaM (Array Expr) := do
  let components ← reduce components
  if components.isAppOf ``List.nil then return #[]
  unless components.isAppOfArity ``List.cons 3 do throwError "callee components are not a finite list"
  let component ← reduce components.getAppArgs[1]!
  let rest := components.getAppArgs[2]!
  let pair ← reduce component.getAppArgs[3]!
  let ty := component.getAppArgs[2]!
  let nullable := pair.getAppArgs[2]!
  let raw ← reduce pair.getAppArgs[3]!
  let type ← reduce (← inferType model)
  if (← reduce rest).isAppOf ``List.nil then
    let abstraction ← synthInstance (mkApp (mkConst ``Sem.Abs) type)
    let row ← mkAppOptM ``Sem.Tv.agrees_single_row
      ((#[type,abstraction,doc,heap,ty,nullable,raw,model,agrees]).map some)
    return #[← mkAppM ``And.right #[row]]
  unless type.isAppOfArity ``Prod 2 do throwError "callee components need the model's ordered product"
  let a := type.getAppArgs
  let first ← mkAppOptM ``Prod.fst #[some a[0]!,some a[1]!,some model]
  let remaining ← mkAppOptM ``Prod.snd #[some a[0]!,some a[1]!,some model]
  let abstraction ← synthInstance (mkApp (mkConst ``Sem.Abs) a[0]!)
  let resultAbs ← synthInstance (mkApp (mkConst ``Sem.AbsRes) a[1]!)
  let row := mkAppN (mkConst ``Sem.Tv.agrees_product_row)
    #[a[0]!,a[1]!,abstraction,resultAbs,doc,heap,ty,nullable,raw,rest,first,remaining,agrees]
  let data := mkProj ``And 1 row
  return #[← mkAppM ``And.left #[data]] ++
    (← rows doc heap rest remaining (mkProj ``And 1 data))

/-- Each descriptor and written index is checked on the actual method.
Ordinary nonvoid calls recover their raw value from semantic success. -/
def build (related method selected : Expr) : MetaM Output := do
  let type := (← inferType related).consumeMData
  unless type.isAppOfArity ``Sem.Tv.Reference.ResultRel 8 do throwError "expected a successful callee relation"
  let a := type.getAppArgs
  let doc := a[2]!
  let id := a[3]!
  let writes := a[4]!
  let entry := a[5]!
  let out ← reduce a[6]!
  unless out.isAppOfArity ``Sem.Out.fine 2 do throwError "callee relation has no successful heap"
  let triple := out.appArg!
  let heap ← reduce (← mkAppM ``Prod.fst #[triple])
  let tail ← reduce (← mkAppM ``Prod.snd #[triple])
  let statics ← reduce (← mkAppM ``Prod.fst #[tail])
  let value ← reduce (← mkAppM ``Prod.snd #[tail])
  let mut returned := none
  let actual ← if (← reduce (← mkAppM ``Sem.isCtor #[method])).isConstOf ``Bool.false then do
      let descriptor ← mkAppM ``Sem.resultTy #[method]
      let result ← reduce descriptor
      if result.isAppOfArity ``Option.some 2 then
        let pair ← reduce result.appArg!
        let present := mkAppN (mkConst ``Sem.Tv.Reference.resultRel_return_present)
          #[a[0]!,a[1]!,doc,id,writes,entry,method,pair.getAppArgs[2]!,pair.getAppArgs[3]!,heap,statics,value,a[7]!,
            selected,
            mkExpectedPropHint (← mkEqRefl (mkConst ``Bool.false))
              (← mkEq (← mkAppM ``Sem.isCtor #[method]) (mkConst ``Bool.false)),
            mkExpectedPropHint (← mkEqRefl result) (← mkEq descriptor result),related]
        let raw ← mkAppM ``Option.get #[value,present]
        let eq ← mkEqSymm (← mkAppM ``Option.some_get #[present])
        returned := some eq
        mkAppM ``Option.some #[raw]
      else pure value
    else pure value
  let term ← mkAppM ``Sem.components #[method,writes,entry,actual]
  let components ← reduce term
  unless components.isAppOfArity ``Option.some 2 do
    throwError "callee result needs its successful raw-return inversion"
  let components := components.appArg!
  let componentProof ← if let some eq := returned then do
      withLocalDeclD `returned (← inferType value) fun raw => do
        let fn ← mkLambdaFVars #[raw] (← mkAppM ``Sem.components #[method,writes,entry,raw])
        mkEqTrans (← mkCongrArg fn eq) (← mkEqRefl term)
    else mkEqRefl term
  -- These components have already been decoded from the actual method.
  -- State the checked equality at that spelling, so argument inference does
  -- not recompute the descriptor and constructor flag at each use.
  let componentProof := mkExpectedPropHint componentProof
    (← mkEq (← mkAppM ``Sem.components #[method,writes,entry,value])
      (← mkAppM ``Option.some #[components]))
  let data := mkAppN (mkConst ``Sem.Tv.Reference.resultRel_rows)
    #[a[0]!,a[1]!,doc,id,writes,entry,method,heap,statics,value,a[7]!,components,
      selected,componentProof,related]
  let agrees := mkProj ``And 0 data
  let data := mkProj ``And 1 data
  let unchanged := mkProj ``And 0 data
  let data := mkProj ``And 1 data
  let shape := mkProj ``And 0 data
  let shape ← if let some eq := returned then do
      let ordinary := mkExpectedPropHint (← mkEqRefl (mkConst ``Bool.false))
        (← mkEq (← mkAppM ``Sem.isCtor #[method]) (mkConst ``Bool.false))
      mkAppM ``Sem.Tv.call_shape_return #[doc,method,entry,heap,statics,value,actual.appArg!,ordinary,eq,shape]
    else pure shape
  return {
    returned
    unchanged
    rows := ← rows doc heap components a[7]! agrees
    shape
    keeps := mkProj ``And 1 data}

/-- Keep a known argument address. Inversion of a row at `.ref (some m)`
introduces a fresh address with an equation to `m`; saved slots and parents
name `m`, so the view is restated there. -/
private def address (name : Name) (position : Nat) (view : Expr) : MetaM Expr := do
  let raw ← whnfR (← inferType view).getAppArgs[position]!
  unless raw.isAppOfArity ``Sem.Val.ref 1 do return view
  unless (← whnfR raw.appArg!).isAppOfArity ``Option.some 2 do return view
  mkAppM name #[view]

/-- The library readers expose actual post-heap storage and fields. Their
typed-field premises come from the checked callee walk, never from the row. -/
def views (output : Output) (typed : Expr) (components : Option Nat := none) : TacticM EntryViews.Decoded := do
  let mut decoded : EntryViews.Decoded := {}
  for index in [:output.rows.size] do
    let row := output.rows[index]!
    let next ← (← getMainGoal).withContext do
      let equation := (← inferType row).getAppArgs
      let term := equation[1]!
      unless term.isAppOfArity ``Sem.abstract 7 do throwError "callee row is not a descriptor abstraction"
      let a := term.getAppArgs
      let model ← reduce equation[2]!
      unless model.isAppOfArity ``Option.some 2 do throwError "callee row has no successful model value"
      let descriptor ← mkAppOptM ``Sem.Abs.descr #[some a[0]!,some a[1]!]
      let ty ← reduce (← mkAppM ``Sem.Descr.ty #[descriptor])
      -- Immutable nonwritten arguments already have caller views. Their
      -- existing full-reach frame proofs supply the post-heap views below.
      -- Keep every row indexed, and eagerly decode arrays and owned classes.
      if let some count := components then
        if index ≥ count && ty.isAppOfArity ``Sem.Ty.cls 1 then
          let immutable ← mkAppM ``Sem.valueClass #[a[2]!,ty.appArg!]
          let (immutableValue,_) ← ValueGraph.classEquation immutable
          if immutableValue.isConstOf ``Bool.true then return {}
      EntryViews.buildFacts a[2]! a[3]! typed ty a[5]! model.appArg! row
    let (arrays,objects) ← (← getMainGoal).withContext do
      return (← next.arrays.mapM fun view => address ``Sem.Tv.ArrayFacts.at_address 4 view,
        ← next.objects.mapM fun view => address ``Sem.Tv.ObjectFacts.at_address 1 view)
    decoded := {
      arrays := decoded.arrays ++ arrays
      objects := decoded.objects ++ objects
      fields := decoded.fields ++ next.fields
      equations := decoded.equations ++ next.equations
      tags := decoded.tags ++ next.tags}
  return decoded

/-- Canonicalize only the returned identity, using its actual heap reader.
The result's rows and shape are transported along that proved equality. -/
def canonical (output : Output) (decoded : EntryViews.Decoded) : MetaM Output := do
  let some returned := output.returned | return output
  let raw := (← inferType returned).getAppArgs[2]!.appArg!
  let mut identities := #[]
  for view in decoded.objects ++ decoded.arrays do
    let object := (← inferType view).isAppOfArity ``Sem.Tv.ObjectFacts 5
    identities := identities.push (← mkAppM (if object then ``Sem.Tv.ObjectFacts.raw else ``Sem.Tv.ArrayFacts.raw) #[view])
  for proof in decoded.equations do
    let t ← inferType proof
    if t.isAppOfArity ``Eq 3 && t.getAppArgs[0]!.isConstOf ``Sem.Val &&
        (← reduce t.getAppArgs[2]!).isAppOfArity ``Sem.Val.ref 1 then
      identities := identities.push proof
  for identity in identities do
    let eq := (← inferType identity).getAppArgs
    unless ← isDefEq eq[1]! raw do continue
    let someFn ← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)]
    let returned ← mkEqTrans returned (← mkCongrArg someFn identity)
    let mut rows := #[]
    for row in output.rows do
      let type := (← inferType row).getAppArgs
      let a := type[1]!.getAppArgs
      if ← isDefEq a[5]! raw then
        let predicate ← withLocalDeclD `raw (mkConst ``Sem.Val) fun value => do
          mkLambdaFVars #[value] (← mkEq (mkAppN type[1]!.getAppFn (a.set! 5 value)) type[2]!)
        rows := rows.push (← mkEqMP (← mkCongrArg predicate identity) row)
      else rows := rows.push row
    let shapeType ← inferType output.shape
    let a := shapeType.getAppArgs
    let predicate ← withLocalDeclD `raw (mkConst ``Sem.Val) fun value => do
      mkLambdaFVars #[value] (mkAppN shapeType.getAppFn (a.set! 5 (← mkAppM ``Option.some #[value])))
    let shape ← mkEqMP (← mkCongrArg predicate identity) output.shape
    return {output with rows,shape,returned := some returned}
  return output

/-- Read only the actual successful semantic return's descriptor check.
This construction is separate from the recursive node walk and mentions no
caller continuation. -/
@[noinline] def returnAccepted (doc method entry heap statics value execution : Expr)
    (output : Output) : MetaM (Option Expr) :=
  output.returned.mapM fun eq => do
    let raw := (← inferType eq).getAppArgs[2]!.appArg!
    let ty ← mkAppM ``Sem.Ir.Ret.ty #[← mkAppM ``Sem.Ir.Method.ret #[method]]
    let checked ← mkAppM ``Sem.Tv.call_return_ok
      #[doc,method,entry,heap,statics,value,execution]
    mkAppM ``Sem.Tv.call_return_accepts #[doc,method,heap,statics,value,raw,
      ← mkDecideProof (← mkAppM ``Ne #[ty,mkConst ``Sem.Ty.V]),eq,checked]

/-- Widen only this returned scalar's checked descriptor row. Short and
char have the same Lean carrier; their actual return acceptance selects
the signed or unsigned widening lemma. -/
def widened (output : Output) (accepted : Option Expr) : MetaM (Expr × Expr) := do
  let some returned := output.returned | throwError "assigned call has no successful raw return"
  let raw := (← inferType returned).getAppArgs[2]!.appArg!
  let term ← mkAppM ``Sem.widen #[raw]
  let value ← reduce term
  if value.isAppOf ``Sem.Val.ref || value.isAppOf ``Sem.Val.int || value.isAppOf ``Sem.Val.long then
    return (value,← mkEqRefl term)
  let some accepted := accepted | throwError "assigned scalar result lost its semantic descriptor check"
  let checked := (← inferType accepted).getAppArgs[1]!.getAppArgs
  let reference ← mkAppM ``Sem.Ty.isRef #[checked[2]!]
  if (← reduce reference).isConstOf ``Bool.true then
    let canonical ← reduce raw
    let same ← mkAppM ``Sem.Tv.widen_of_accepts_reference
      #[checked[0]!,checked[1]!,checked[2]!,raw,← mkEqRefl reference,accepted]
    return (canonical,mkExpectedPropHint same (← mkEq term canonical))
  let tag := (← reduce checked[2]!).getAppFn.constName!.getString!
  unless tag ∈ ["I","J","Z","B","S","C"] do throwError "assigned result has no supported widening row"
  for row in output.rows do
    let type := (← inferType row).getAppArgs
    let a := type[1]!.getAppArgs
    unless ← isDefEq a[5]! raw do continue
    let model ← reduce type[2]!
    let args := #[a[2]!,a[3]!,a[5]!,model.appArg!,a[4]!,a[6]!]
    let read ← mkAppM (Name.str `Sem.Tv ("field_read_" ++ tag))
      (args ++ (if tag ∈ ["S","C"] then #[accepted] else #[]) ++ #[row])
    let equation ← mkAppM ``Option.some.inj
      #[← mkEqTrans (← mkEqSymm (← mkAppM ``Sem.Tv.fieldRead_widen #[raw])) read]
    if tag ∈ ["Z","B","S","C"] then
      let op := match tag with
        | "Z" => ``Java.ofBool | "B" => ``Java.ofByte | "S" => ``Java.ofShort | _ => ``Java.ofChar
      let sealedEq ← mkAppM (op.appendAfter "_def") #[model.appArg!]
      let same ← mkCongrArg (mkConst ``Sem.Val.int) (← mkEqSymm sealedEq)
      let equation ← mkEqTrans equation same
      return ((← inferType equation).getAppArgs[2]!,equation)
    return ((← inferType equation).getAppArgs[2]!,equation)
  throwError "assigned scalar result has no original returned row"

private partial def prove (output : Output) (type : Expr) : MetaM Expr := do
  let type := type.consumeMData
  if type.isAppOfArity ``And 2 then
    return ← mkAppM ``And.intro #[← prove output type.getAppArgs[0]!,← prove output type.getAppArgs[1]!]
  for proof in output.rows ++ #[output.unchanged,output.shape,output.keeps] do
    if ← isDefEq (← inferType proof) type then return proof
  throwError "call output does not supply this original-identity row"

elab "achates_tv_call_output " source:ident : tactic => withoutRecover <| Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let decl ← getLocalDeclFromUserName source.getId
    let related := mkFVar decl.fvarId
    let type := (← inferType related).consumeMData
    unless type.isAppOfArity ``Sem.Tv.Reference.ResultRel 8 do throwError "expected a successful callee relation"
    let a := type.getAppArgs
    -- This standalone boundary command prepares the selection once. The
    -- production builder receives its indexed method and lookup proof.
    let record ← MethodLookup.value a[2]! a[3]!
    unless record.isAppOfArity ``Option.some 2 do throwError "callee relation names no method"
    let record ← reduce record.appArg!
    unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "callee relation names no lifted method"
    let method := record.appArg!
    let selected ← mkAppM ``Sem.Tv.method_of_findMethod #[← MethodLookup.proof a[2]! a[3]!]
    let output ← build related method selected
    goal.assign (← prove output (← goal.getType))
    replaceMainGoal []

end AchatesProof.Tv.ReferenceCallOutput
