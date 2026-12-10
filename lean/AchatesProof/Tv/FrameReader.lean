import AchatesProof.Tv.NodeReader
import AchatesProof.Tv.StoreFrame
import Lean

/-! Frame certificates are built from the actual finite library readers.
No frame law is assumed for an arbitrary Abs instance. The certificate
contains no method body, continuation or accumulated local context. -/
namespace Sem.Tv

theorem option_bind_frame {α β : Type} (before after : Option α)
    (f g : α → Option β) (same : after = before) (next : ∀ x, f x = g x) :
    after.bind f = before.bind g := by
  rw [same]
  cases before with
  | none => rfl
  | some x => exact next x

theorem objectFields_bind_frame {α : Type} (h h' : Heap) (raw : Val) (cls : String)
    (f g : List (InstanceKey × Val) → Option α) (hf : HeapFrame h h' (reach h raw))
    (next : ∀ n fs, raw = .ref (some n) → h.get n = some (.obj cls fs) → f fs = g fs) :
    (objectFields h' cls raw).bind f = (objectFields h cls raw).bind g := by
  rw [objectFields_frame h h' cls raw hf]
  cases row : objectFields h cls raw with
  | none => rfl
  | some fs =>
    obtain ⟨n,identity,stored⟩ := objectFields_inv h cls raw fs row
    exact next n fs identity stored

end Sem.Tv

namespace AchatesProof.Tv.FrameReader
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def reflAt (left right : Expr) : MetaM Expr := do
  unless ← withOptions (fun opts => opts.setBool `smartUnfolding false) <|
      withTransparency .all <| isDefEq left right do
    throwError "frame certificate requires the actual library reader"
  return mkExpectedPropHint (← mkEqRefl left) (← mkEq left right)

private partial def head (e : Expr) : MetaM Expr := do
  let e := e.consumeMData
  if e.isAppOf ``Option.some || e.isAppOf ``Option.bind || e.isAppOf ``Bind.bind ||
      e.isAppOf ``Option.map || e.isAppOf ``Functor.map ||
      e.isAppOf ``Sem.objectFields || e.isAppOf ``Sem.absField then return e
  if e.isLet then return ← head (e.letBody!.instantiate1 e.letValue!)
  if e.getAppFn.isLambda then return ← head e.headBeta
  if let some f ← reduceProj? e.getAppFn then return ← head (mkAppN f e.getAppArgs).headBeta
  if let some next ← unfoldDefinition? e then return ← head next
  throwError "unsupported frame reader"

private structure Object where
  address : Expr
  cls : Expr
  fields : Expr
  stored : Expr
  frame : Expr

private structure Context where
  doc : Expr
  before : Expr
  after : Expr
  raw : Expr
  frame : Expr
  object : Option Object := none

private abbrev BuildM := StateRefT (Std.HashMap Expr Expr) MetaM

/-- A complete closed law fixes both the carrier and its actual instance.
It has no document, method, heap or continuation parameter supplied by a
caller. Open instances retain the local finite-dependency cache below. -/
private structure Laws where
  proofs : Std.HashMap Expr Expr := {}
  recent : List Expr := []
  count : Nat := 0
  deriving Inhabited

private def Laws.insert (cache : Laws) (type proof : Expr) : Laws :=
  if cache.proofs.contains type then cache else
    {proofs := cache.proofs.insert type proof,recent := type :: cache.recent,count := cache.count + 1}

private initialize lawCache : EnvExtension Laws ←
  registerEnvExtension (pure {}) (asyncMode := .sync)
    (replay? := some fun oldState newState _ cache =>
      (newState.recent.take (newState.count - oldState.count)).foldl
        (fun cache type => cache.insert type newState.proofs[type]!) cache)

mutual
  private partial def reader (ty inst : Expr) : BuildM Expr := do
    if let some proof := (← get)[inst]? then return proof
    let expected ← mkAppOptM ``Sem.Tv.AbsFrame #[some ty,some inst]
    let closed := !expected.hasFVar && !expected.hasMVar && !expected.hasLooseBVars
    if closed then
      if let some proof := (lawCache.getState (← getEnv)).proofs[expected]? then
        modify (·.insert inst proof)
        return proof
    let descr ← reduce (← mkAppOptM ``Sem.Abs.descr #[some ty,some inst])
    let kind ← reduce (← mkAppM ``Sem.Descr.ty #[descr])
    let proof ← if kind.isAppOf ``Sem.Ty.arr then do
        let option ← whnf ty
        let array := option.appArg!
        unless array.isAppOf ``JArray do throwError "unsupported array frame carrier"
        let element := array.appArg!
        let child ← reader element (← synthInstance (← mkAppM ``Sem.Abs #[element]))
        mkAppM ``Sem.Tv.absFrame_array #[child]
      else if kind.isAppOf ``Sem.Ty.cls then do
        if let some node ← NodeReader.inspect? ty inst then
          let mut children := #[]
          for payload in node.payloads do
            let carrier ← mkAppM ``Option #[payload]
            children := children.push (← reader carrier (← synthInstance (← mkAppM ``Sem.Abs #[carrier])))
          NodeReader.frame node inst children
        else classReader ty inst
      else do
        let .const (.str _ name) _ := kind.getAppFn |
          throwError "unsupported scalar frame carrier"
        let name := if name == "C" then "short" else match name with
          | "I" => "int" | "J" => "long" | "Z" => "bool" | "B" => "byte" | "S" => "short" | _ => ""
        unless name != "" do throwError "unsupported scalar frame carrier"
        pure (mkConst (Name.str `Sem.Tv ("absFrame_" ++ name)))
    unless ← isDefEq (← inferType proof) expected do throwError "frame law uses a different library instance"
    let proof := mkExpectedPropHint proof expected
    if closed && !proof.hasFVar && !proof.hasMVar && !proof.hasLooseBVars then
      modifyEnv fun env => lawCache.modifyState env (·.insert expected proof)
    modify (·.insert inst proof)
    return proof

  private partial def spine (c : Context) (after before : Expr) : BuildM Expr := do
    let a ← head after
    let b ← head before
    if a.isAppOf ``Option.some then return ← reflAt after before
    if a.isAppOfArity ``Sem.absField 9 then
      let some object := c.object | throwError "frame field has no actual parent object"
      let args := a.getAppArgs
      let law ← reader args[0]! args[1]!
      let proof ← mkAppM ``Sem.Tv.absField_of_frame
        #[law,c.doc,c.before,c.after,object.address,object.cls,object.fields,
          args[5]!,args[6]!,args[7]!,args[8]!,object.stored,object.frame]
      return mkExpectedPropHint proof (← mkEq after before)
    let isMap := a.isAppOf ``Option.map || a.isAppOf ``Functor.map
    let split := fun (e : Expr) =>
      let xs := e.getAppArgs
      if e.isAppOf ``Bind.bind then (xs[4]!,xs[5]!)
      else if e.isAppOf ``Functor.map then (xs[5]!,xs[4]!)
      else if e.isAppOf ``Option.map then (xs[3]!,xs[2]!) else (xs[2]!,xs[3]!)
    let (x,f) := split a
    let (y,g) := split b
    let proof ← if isMap then do
        let same ← spine c x y
        let binder ← withLocalDeclD `source (← inferType x) fun source => do
          mkLambdaFVars #[source] (← mkAppM ``Option.map #[f,source])
        unless ← isDefEq f g do throwError "frame map changes its projection"
        mkCongrArg binder same
      else if x.isAppOfArity ``Sem.objectFields 3 then do
        let cls := x.getAppArgs[1]!
        let type ← mkAppM ``Sem.Tv.objectFields_bind_frame #[c.before,c.after,c.raw,cls,f,g,c.frame]
        let pending ← inferType type
        unless pending.isForall do throwError "frame root binder has no field obligation"
        let next ← forallTelescope pending.bindingDomain! fun fields _ => do
          let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[fields[0]!]]
          let frame ← mkAppM ``Sem.Tv.heapFrame_raw #[c.before,c.after,raw,c.raw,← mkEqSymm fields[2]!,c.frame]
          let c := {c with object := some {address := fields[0]!,cls,fields := fields[1]!,stored := fields[3]!,frame}}
          mkLambdaFVars fields (← spine c (mkApp f fields[1]!).headBeta (mkApp g fields[1]!).headBeta)
        pure (mkApp type next)
      else do
        let same ← spine c x y
        let sourceType := (← inferType x).appArg!
        let next ← withLocalDeclD `field sourceType fun field => do
          mkLambdaFVars #[field] (← spine c (mkApp f field).headBeta (mkApp g field).headBeta)
        mkAppM ``Sem.Tv.option_bind_frame #[y,x,f,g,same,next]
    return mkExpectedPropHint proof (← mkEq after before)

  private partial def classReader (ty inst : Expr) : BuildM Expr := do
    let expected ← mkAppOptM ``Sem.Tv.AbsFrame #[some ty,some inst]
    forallTelescopeReducing expected fun args _ => do
      let c : Context := {doc := args[0]!,before := args[1]!,after := args[2]!,raw := args[3]!,frame := args[4]!}
      let mut proofs := #[]
      for projection in [``Sem.Abs.abs,``Sem.Abs.ctorAbs] do
        let before ← mkAppOptM projection #[some ty,some inst,some c.doc,some c.before,some c.raw]
        let after ← mkAppOptM projection #[some ty,some inst,some c.doc,some c.after,some c.raw]
        proofs := proofs.push (← spine c after before)
      mkLambdaFVars args (← mkAppM ``And.intro proofs)
end

/-- Build from the caller's actual instance, memoizing only finite type
dependencies. No arbitrary or validator-supplied Abs frame law is used. -/
def build (ty inst : Expr) : MetaM Expr := do
  return (← (reader ty inst).run {}).1

end AchatesProof.Tv.FrameReader
