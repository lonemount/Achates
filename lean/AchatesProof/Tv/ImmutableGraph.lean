import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.ImmutableReader
import AchatesProof.Tv.NodeReader
import Lean

/-! Finite immutable certificates for the actual library readers. A class's
declaring records are checked in full. Child certificates are cached by their
library instance, and have no premise about a method or its continuation. -/
namespace AchatesProof.Tv.ImmutableGraph
open Lean Meta Elab Tactic

abbrev Cache := Std.HashMap Expr Expr
private abbrev BuildM := OptionT (StateRefT Cache TacticM)

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e

private def note (name : Name) (proof : Expr) : TacticM Expr := do
  let (id,next) ← (← getMainGoal).note name proof
  setGoals [next]
  return mkFVar id

private def unpack (proof : Expr) : TacticM (Array Expr) := do
  let type ← inferType proof
  if type.isAppOfArity ``And 2 then
    let args := type.getAppArgs ++ #[proof]
    return #[mkAppN (mkConst ``And.left) args,mkAppN (mkConst ``And.right) args]
  let h ← note `tv_immutable_data proof
  let branches ← (← getMainGoal).cases h.fvarId!
  let [branch] := branches.toList | throwError "immutable reader expected one successful branch"
  setGoals [branch.mvarId]
  return branch.fields

private partial def readerHead (e : Expr) : MetaM Expr := do
  let e := e.consumeMData
  if e.isAppOf ``Option.some || e.isAppOf ``Option.bind || e.isAppOf ``Bind.bind ||
      e.isAppOf ``Option.map || e.isAppOf ``Functor.map then return e
  if e.isLet then return ← readerHead (e.letBody!.instantiate1 e.letValue!)
  if e.getAppFn.isLambda then return ← readerHead e.headBeta
  if let some f ← reduceProj? e.getAppFn then return ← readerHead (mkAppN f e.getAppArgs).headBeta
  if let some next ← unfoldDefinition? e then return ← readerHead next
  throwError "immutable requires a supported library reader"

private structure Declaration where
  pair : Expr
  field : Expr

private structure Fields where
  declarations : Expr
  selected : Expr
  byKey : Std.HashMap (String × String) Declaration

private def fields (doc cls : Expr) : MetaM Fields := do
  let selected ← mkAppM ``Sem.fieldsOf #[doc,cls]
  let result ← reduce selected
  unless result.isAppOfArity ``Option.some 2 do throwError "immutable class has no declaring records"
  let mut rest := result.appArg!
  let mut pairs := #[]
  let mut byKey := {}
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid immutable declaring records"
    let pair ← reduce rest.getAppArgs[1]!
    let k ← reduce pair.getAppArgs[2]!
    let .lit (.strVal owner) ← reduce k.getAppArgs[2]! | throwError "nonliteral immutable owner"
    let .lit (.strVal name) ← reduce k.getAppArgs[3]! | throwError "nonliteral immutable field"
    unless !byKey.contains (owner,name) do throwError "duplicate immutable declaring key"
    byKey := byKey.insert (owner,name) {pair,field := pair.getAppArgs[3]!}
    pairs := pairs.push pair
    rest := rest.getAppArgs[2]!
  let ty ← mkAppM ``Prod #[mkConst ``Sem.InstanceKey,mkConst ``Sem.Ir.Field]
  let declarations ← mkListLit ty pairs.toList
  let rhs ← mkAppM ``Option.some #[declarations]
  return {declarations,byKey,selected := (← ClassFacts.eq selected rhs)}

private structure Context where
  doc : Expr
  heap : Expr
  typed : Expr

private structure Data where
  object : Option Expr := none
  metadata : Option Fields := none
  rows : Std.HashMap (String × String) Expr := {}

private partial def fieldList (c : Context) (fs decls : Expr) (rows : Std.HashMap (String × String) Expr) : BuildM Expr := do
  let decls ← reduce decls
  if decls.isAppOf ``List.nil then
    return ← mkAppM ``Sem.Tv.immutableFields_nil #[c.doc,c.heap,fs]
  unless decls.isAppOfArity ``List.cons 3 do throwError "invalid immutable declaration list"
  let pair ← reduce decls.getAppArgs[1]!
  let key ← reduce pair.getAppArgs[2]!
  let .lit (.strVal cls) ← reduce key.getAppArgs[2]! | throwError "nonliteral immutable key"
  let .lit (.strVal name) ← reduce key.getAppArgs[3]! | throwError "nonliteral immutable key"
  let some proof := rows[(cls,name)]? | throwError "library reader omits a declaring field"
  mkAppM ``Sem.Tv.immutableFields_cons #[c.doc,c.heap,fs,pair,decls.getAppArgs[2]!,proof,
    ← fieldList c fs decls.getAppArgs[2]! rows]

mutual
  private partial def reader (doc ty inst : Expr) : BuildM Expr := do
    if let some proof := (← get)[inst]? then return proof
    let descr ← reduce (← mkAppOptM ``Sem.Abs.descr #[some ty,some inst])
    let kind ← reduce (← mkAppM ``Sem.Descr.ty #[descr])
    let proof ← if kind.isAppOf ``Sem.Ty.arr then failure
      else if kind.isAppOf ``Sem.Ty.cls then do
        if let some node ← NodeReader.inspect? ty inst then
          let mut children := #[]
          for payload in node.payloads do
            let carrier ← mkAppM ``Option #[payload]
            let childInst ← synthInstance (← mkAppM ``Sem.Abs #[carrier])
            children := children.push (← reader doc carrier childInst)
          NodeReader.immutable node doc inst children
        else classReader doc ty inst
      else do
        let name := kind.getAppFn.constName!.getString!
        let theoremName := if name == "C" then `Sem.Tv.readerImmutable_S
          else Name.str `Sem.Tv ("readerImmutable_" ++ name)
        mkAppM theoremName #[doc]
    let expected ← mkAppOptM ``Sem.Tv.ReaderImmutable #[some doc,some ty,some inst]
    unless ← isDefEq (← inferType proof) expected do throwError "immutable certificate uses a different library instance"
    let proof := mkExpectedPropHint proof expected
    modify fun cache => cache.insert inst proof
    return proof

  private partial def atomic (c : Context) (data : Data) (term value proof : Expr) : BuildM Data := do
    (← getMainGoal).withContext do
      if term.isAppOfArity ``Sem.objectFields 3 then
        unless data.object.isNone do throwError "immutable class has multiple root readers"
        let a := term.getAppArgs
        let parts ← unpack (← mkAppM ``Sem.Tv.object_facts #[c.heap,a[2]!,a[1]!,value,proof])
        return {data with object := some parts[1]!,metadata := some (← fields c.doc a[1]!)}
      unless term.isAppOfArity ``Sem.absField 9 do throwError "unsupported immutable reader binder"
      let some metadata := data.metadata | throwError "immutable field lacks its root object"
      let a := term.getAppArgs
      let .lit (.strVal cls) ← reduce a[5]! | throwError "nonliteral immutable field owner"
      let .lit (.strVal name) ← reduce a[6]! | throwError "nonliteral immutable field name"
      let some decl := metadata.byKey[(cls,name)]? | throwError "immutable field absent from declaring records"
      let raw ← unpack (mkAppN (mkConst ``Sem.Tv.absField_inv) (a ++ #[value,proof]))
      let parts ← (← getMainGoal).withContext do unpack raw[1]!
      (← getMainGoal).withContext do
        let child ← reader c.doc a[0]! a[1]!
        let key ← mkAppM ``Prod.fst #[decl.pair]
        let row ← mkAppM ``Sem.Tv.immutableField_reader
          #[c.doc,c.heap,a[4]!,key,decl.field,raw[0]!,value,child,c.typed,parts[0]!,parts[1]!]
        return {data with rows := data.rows.insert (cls,name) row}

  private partial def spine (c : Context) (data : Data) (term value proof : Expr) : BuildM Data := do
    (← getMainGoal).withContext do
      let head ← readerHead term
      if head.isAppOfArity ``Option.some 2 then return data
      let a := head.getAppArgs
      let isMap := head.isAppOf ``Option.map || head.isAppOf ``Functor.map
      let (x,f) := if head.isAppOf ``Bind.bind then (a[4]!,a[5]!)
        else if head.isAppOf ``Functor.map then (a[5]!,a[4]!)
        else if isMap then (a[3]!,a[2]!) else (a[2]!,a[3]!)
      let inputType ← whnf (← inferType x)
      let outputType ← inferType value
      let raw ← unpack (mkAppN (mkConst (if isMap then ``Sem.Tv.option_map_inv else ``Sem.Tv.option_bind_inv))
        #[inputType.appArg!,outputType,x,f,value,proof])
      let parts ← (← getMainGoal).withContext do unpack raw[1]!
      (← getMainGoal).withContext do
        if isMap then spine c data x raw[0]! parts[0]!
        else
          let data ← atomic c data x raw[0]! parts[0]!
          spine c data (mkApp f raw[0]!).headBeta value parts[1]!

  private partial def classReader (doc ty inst : Expr) : BuildM Expr := OptionT.mk do
    let saved ← getGoals
    try
      (do
        let type ← mkAppOptM ``Sem.Tv.ReaderImmutable #[some doc,some ty,some inst]
        let proof ← mkFreshExprMVar type
        let (ids,body) ← proof.mvarId!.introN 5
        setGoals [body]
        body.withContext do
          let a := ids.map mkFVar
          let c : Context := {doc,heap := a[0]!,typed := a[3]!}
          let row ← mkAppOptM ``Sem.Abs.abs #[some ty,some inst,some doc,some c.heap,some a[1]!]
          let data ← spine c {} row a[2]! a[4]!
          (← getMainGoal).withContext do
            let some obj := data.object | throwError "immutable library class has no object reader"
            let some metadata := data.metadata | throwError "immutable library class has no fields"
            let o := (← inferType obj).getAppArgs
            let check ← mkAppM ``Sem.valueClass #[doc,o[2]!]
            let (checkValue,checkEq) ← ValueGraph.classEquation check
            unless checkValue.isConstOf ``Bool.true do failure
            let value := checkEq
            let immutable ← fieldList c o[4]! metadata.declarations data.rows
            let result ← mkAppM ``Sem.Tv.object_immutable_fields
              #[doc,c.heap,a[1]!,o[3]!,o[2]!,o[4]!,metadata.declarations,
                ← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj],c.typed,
                ← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj],value,metadata.selected,immutable]
            (← getMainGoal).assign result
            instantiateMVars proof : BuildM Expr).run
    finally
      setGoals saved
end

/-- Build a closed finite type certificate. Arrays and mutable payloads
return none; malformed library readers are refused with their diagnostic. -/
def build? (doc ty inst : Expr) : TacticM (Option Expr) := do
  return (← (reader doc ty inst).run.run {}).1

/-- Apply only to a successful ordinary boundary row at its actual heap. -/
def ofRow? (doc heap typed row : Expr) : TacticM (Option Expr) := do
  let eq := (← inferType row).getAppArgs
  unless eq[1]!.isAppOfArity ``Sem.abstract 7 do
    throwError "immutable reader needs a boundary row"
  let a := eq[1]!.getAppArgs
  unless (← reduce a[6]!).isConstOf ``Bool.false do return none
  unless ← isDefEq a[2]! doc do throwError "immutable row has a different document"
  unless ← isDefEq a[3]! heap do return none
  let value ← reduce eq[2]!
  unless value.isAppOfArity ``Option.some 2 do throwError "immutable reader needs a successful row"
  let some reader ← build? doc a[0]! a[1]! | return none
  return some (← mkAppOptM ``Sem.Tv.abstract_reader_immutable
    ((#[a[0]!,a[1]!,doc,heap,a[5]!,value.appArg!,a[4]!,reader,typed,row]).map some))

end AchatesProof.Tv.ImmutableGraph
