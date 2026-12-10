import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.Readiness
import AchatesProof.Tv.NodeReader
import Lean

/-! Finite readiness certificates for the actual library readers. A class's
declaring records are checked in full. Child certificates are cached by their
library instance, and have no premise about a method or its continuation. -/
namespace AchatesProof.Tv.ReadinessGraph
open Lean Meta Elab Tactic

abbrev Cache := Std.HashMap Expr Expr
private abbrev BuildM := StateRefT Cache TacticM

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
  let h ← note `tv_ready_data proof
  let branches ← (← getMainGoal).cases h.fvarId!
  let [branch] := branches.toList | throwError "readiness reader expected one successful branch"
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
  throwError "readiness requires a supported library reader"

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
  unless result.isAppOfArity ``Option.some 2 do throwError "readiness class has no declaring records"
  let mut rest := result.appArg!
  let mut pairs := #[]
  let mut byKey := {}
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid readiness declaring records"
    let pair ← reduce rest.getAppArgs[1]!
    let k ← reduce pair.getAppArgs[2]!
    let .lit (.strVal owner) ← reduce k.getAppArgs[2]! | throwError "nonliteral readiness owner"
    let .lit (.strVal name) ← reduce k.getAppArgs[3]! | throwError "nonliteral readiness field"
    unless !byKey.contains (owner,name) do throwError "duplicate readiness declaring key"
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
  building : Expr

private structure Data where
  object : Option Expr := none
  metadata : Option Fields := none
  rows : Std.HashMap (String × String) Expr := {}

private partial def fieldList (c : Context) (fs decls : Expr) (rows : Std.HashMap (String × String) Expr) : MetaM Expr := do
  let decls ← reduce decls
  if decls.isAppOf ``List.nil then
    return ← mkAppM ``Sem.Tv.readyFields_nil #[c.doc,c.heap,fs,c.building]
  unless decls.isAppOfArity ``List.cons 3 do throwError "invalid readiness declaration list"
  let pair ← reduce decls.getAppArgs[1]!
  let key ← reduce pair.getAppArgs[2]!
  let .lit (.strVal cls) ← reduce key.getAppArgs[2]! | throwError "nonliteral readiness key"
  let .lit (.strVal name) ← reduce key.getAppArgs[3]! | throwError "nonliteral readiness key"
  let some proof := rows[(cls,name)]? | throwError "library reader omits a declaring field"
  mkAppM ``Sem.Tv.readyFields_cons #[c.doc,c.heap,fs,c.building,pair,decls.getAppArgs[2]!,proof,
    ← fieldList c fs decls.getAppArgs[2]! rows]

mutual
  private partial def reader (doc ty inst : Expr) : BuildM Expr := do
    if let some proof := (← get)[inst]? then return proof
    let descr ← reduce (← mkAppOptM ``Sem.Abs.descr #[some ty,some inst])
    let kind ← reduce (← mkAppM ``Sem.Descr.ty #[descr])
    let proof ← if kind.isAppOf ``Sem.Ty.arr then do
        let option ← whnf ty
        let array ← whnf option.appArg!
        -- JArray is a reducible subtype; retain its element before unfolding it.
        let arrayTy := option.appArg!
        let arrayTy ← if arrayTy.isAppOf ``JArray then pure arrayTy else reduce arrayTy
        unless arrayTy.isAppOf ``JArray do throwError "array readiness has an unsupported carrier {array}"
        let element := arrayTy.appArg!
        let instanceType ← mkAppM ``Sem.Abs #[element]
        let elementInst ← synthInstance instanceType
        let child ← reader doc element elementInst
        mkAppM ``Sem.Tv.readerReady_array #[doc,child]
      else if kind.isAppOf ``Sem.Ty.cls then do
        if let some node ← NodeReader.inspect? ty inst then
          let mut children := #[]
          for payload in node.payloads do
            let carrier ← mkAppM ``Option #[payload]
            let childInst ← synthInstance (← mkAppM ``Sem.Abs #[carrier])
            children := children.push (← reader doc carrier childInst)
          NodeReader.ready node doc inst children
        else classReader doc ty inst
      else do
        let name := kind.getAppFn.constName!.getString!
        let theoremName := if name == "C" then `Sem.Tv.readerReady_S
          else Name.str `Sem.Tv ("readerReady_" ++ name)
        mkAppM theoremName #[doc]
    let expected ← mkAppOptM ``Sem.Tv.ReaderReady #[some doc,some ty,some inst]
    unless ← isDefEq (← inferType proof) expected do throwError "readiness certificate uses a different library instance"
    let proof := mkExpectedPropHint proof expected
    modify fun cache => cache.insert inst proof
    return proof

  private partial def atomic (c : Context) (data : Data) (term value proof : Expr) : BuildM Data := do
    (← getMainGoal).withContext do
      if term.isAppOfArity ``Sem.objectFields 3 then
        unless data.object.isNone do throwError "readiness class has multiple root readers"
        let a := term.getAppArgs
        let parts ← unpack (← mkAppM ``Sem.Tv.object_facts #[c.heap,a[2]!,a[1]!,value,proof])
        return {data with object := some parts[1]!,metadata := some (← fields c.doc a[1]!)}
      unless term.isAppOfArity ``Sem.absField 9 do throwError "unsupported readiness reader binder"
      let some metadata := data.metadata | throwError "readiness field lacks its root object"
      let a := term.getAppArgs
      let .lit (.strVal cls) ← reduce a[5]! | throwError "nonliteral readiness field owner"
      let .lit (.strVal name) ← reduce a[6]! | throwError "nonliteral readiness field name"
      let some decl := metadata.byKey[(cls,name)]? | throwError "readiness field absent from declaring records"
      let raw ← unpack (mkAppN (mkConst ``Sem.Tv.absField_inv) (a ++ #[value,proof]))
      let parts ← (← getMainGoal).withContext do unpack raw[1]!
      (← getMainGoal).withContext do
        let child ← reader c.doc a[0]! a[1]!
        let key ← mkAppM ``Prod.fst #[decl.pair]
        let row ← mkAppM ``Sem.Tv.readyField_reader
          #[c.doc,c.heap,a[4]!,c.building,key,decl.field,raw[0]!,value,child,c.typed,parts[0]!,parts[1]!]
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

  private partial def classReader (doc ty inst : Expr) : BuildM Expr := do
    let saved ← getGoals
    try
      let type ← mkAppOptM ``Sem.Tv.ReaderReady #[some doc,some ty,some inst]
      let proof ← mkFreshExprMVar type
      let (ids,body) ← proof.mvarId!.introN 5
      setGoals [body]
      body.withContext do
        let a := ids.map mkFVar
        let c : Context := {doc,heap := a[0]!,typed := a[3]!,building := mkConst ``Bool.false}
        let row ← mkAppOptM ``Sem.Abs.abs #[some ty,some inst,some doc,some c.heap,some a[1]!]
        let data ← spine c {} row a[2]! a[4]!
        (← getMainGoal).withContext do
          let some obj := data.object | throwError "readiness library class has no object reader"
          let some metadata := data.metadata | throwError "readiness library class has no fields"
          let o := (← inferType obj).getAppArgs
          let ready ← fieldList c o[4]! metadata.declarations data.rows
          let result ← mkAppM ``Sem.Tv.object_nonnull_fields
            #[doc,c.heap,a[1]!,o[3]!,o[2]!,o[4]!,metadata.declarations,
              ← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj],c.typed,
              ← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj],metadata.selected,ready]
          (← getMainGoal).assign result
          instantiateMVars proof
    finally
      setGoals saved
end

/-- Read the building root with its exceptional immediate field flag. All
children use the ordinary library row through ReaderReady certificates. -/
def constructor (doc heap typed value model abstraction : Expr) (cache : Cache := {}) : TacticM (Expr × Cache) := do
  (do
    let a := (← inferType abstraction).getAppArgs[1]!.getAppArgs
    let row ← mkAppOptM ``Sem.Abs.ctorAbs #[some a[0]!,some a[1]!,some doc,some heap,some value]
    let strict ← mkAppM ``Sem.Tv.abstract_strict #[doc,heap,value,a[6]!,model,abstraction]
    let c : Context := {doc,heap,typed,building := mkConst ``Bool.true}
    let data ← spine c {} row model strict
    (← getMainGoal).withContext do
      let some obj := data.object | throwError "constructor readiness lacks its object reader"
      let some metadata := data.metadata | throwError "constructor readiness lacks its declaring records"
      let o := (← inferType obj).getAppArgs
      let ready ← fieldList c o[4]! metadata.declarations data.rows
      let proof ← mkAppM ``Sem.Tv.object_ready_fields
        #[doc,heap,o[3]!,o[2]!,o[4]!,metadata.declarations,c.building,typed,
          ← mkAppM ``Sem.Tv.ObjectFacts.stored #[obj],metadata.selected,ready]
      mkAppM ``Sem.Tv.rootReady_raw #[doc,heap,value,o[3]!,c.building,
        ← mkAppM ``Sem.Tv.ObjectFacts.raw #[obj],proof] : BuildM Expr).run cache

/-- Readiness of a successful ordinary row, using the library instance's
finite certificate once. This completes a constructor result with no
placeholder exemption at the caller's next node. -/
def ofRow (doc heap typed row : Expr) (cache : Cache := {}) : TacticM (Expr × Cache) := do
  (do
    let eq := (← inferType row).getAppArgs
    let a := eq[1]!.getAppArgs
    unless eq[1]!.isAppOfArity ``Sem.abstract 7 do throwError "readiness needs an abstraction row"
    let model ← reduce eq[2]!
    unless model.isAppOfArity ``Option.some 2 do throwError "readiness needs a successful abstraction"
    unless (← reduce a[6]!).isConstOf ``Bool.false do throwError "completed readiness cannot use constructor placeholders"
    let law ← reader doc a[0]! a[1]!
    let data ← mkAppOptM ``Sem.Tv.abstract_reader_ready
      ((#[a[0]!,a[1]!,doc,heap,a[5]!,model.appArg!,a[4]!,law,typed,row]).map some)
    let root ← mkAppM ``Sem.Tv.LiveRoot.mk #[a[5]!,a[4]!,mkConst ``Bool.false]
    mkAppM ``Sem.Tv.rootReady_of_nonnull #[doc,heap,root,
      ← mkAppM ``And.right #[data],← mkAppM ``And.left #[data]] : BuildM Expr).run cache

end AchatesProof.Tv.ReadinessGraph
