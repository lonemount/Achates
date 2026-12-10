import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ResultBoundary
import AchatesProof.Tv.ReferenceEval
import Lean

/-! A reference return's verifier check reads the indexed actual storage.
It does not normalize the heap history or infer acceptance from a model. -/
namespace AchatesProof.Tv.ReferenceTerminal
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e

/-- A view found under the returned value's address spelling is restated at that spelling
(its raw equation becomes `rfl`), so the acceptance it proves is about the returned value. -/
private def restate (view v : Expr) : MetaM Expr := do
  let t := (← inferType view).getAppArgs
  if t.size == 5 then
    if ← isDefEq t[1]! v then return view
    mkAppOptM ``Sem.Tv.ObjectFacts.mk
      #[t[0]!,v,t[2]!,t[3]!,t[4]!,← ClassFacts.refl v,← mkAppM ``Sem.Tv.ObjectFacts.stored #[view]]
  else
    if ← isDefEq t[4]! v then return view
    mkAppM ``Sem.Tv.ArrayFacts.reraw #[view,← ClassFacts.refl v]

def equation? (term : Expr) (facts : ReferenceEval.Facts)
    (restrictions : Std.HashMap Expr NodeReader.Restriction := {}) : MetaM (Option Expr) := do
  unless term.isAppOfArity ``Sem.Tv.finish 4 do return none
  let a := term.getAppArgs
  let compl ← reduce a[3]!
  unless compl.isAppOfArity ``Sem.Compl.ret 1 do return none
  let returned ← reduce compl.appArg!
  unless returned.isAppOfArity ``Option.some 2 do return none
  let v := returned.appArg!
  let ty ← reduce (← mkAppM ``Sem.Ir.Ret.ty #[← mkAppM ``Sem.Ir.Method.ret #[a[1]!]])
  let reference ← mkAppM ``Sem.Ty.isRef #[ty]
  unless (← reduce reference).isConstOf ``Bool.true do return none
  let raw ← reduce v
  let isNull ← if raw.isAppOfArity ``Sem.Val.ref 1 then
      pure ((← reduce raw.appArg!).isAppOf ``Option.none)
    else pure false
  let accepted ← if isNull then do
      let accepted ← mkAppM ``Sem.accepts #[a[0]!,← mkAppM ``Sem.St.heap #[a[2]!],ty,v]
      unless (← reduce accepted).isConstOf ``Bool.true do throwError "null return has an invalid descriptor"
      pure (mkExpectedPropHint (← ClassFacts.refl accepted) (← mkEq accepted (mkConst ``Bool.true)))
    else if ty.isAppOfArity ``Sem.Ty.arr 1 then do
      let some view := facts.arrays[v.consumeMData]? <|> facts.arrays[raw.consumeMData]? |
        throwError "reference return has no current array storage"
      let view ← restate view v
      let t := (← inferType view).getAppArgs
      let tag ← if let some eq := facts.equations[t[7]!.consumeMData]? then pure eq else ClassFacts.refl t[7]!
      let shape ← mkAppM ``Option.isNone #[← mkAppM ``Sem.Ty.arrayShape #[ty]]
      mkAppM ``Sem.Tv.ArrayFacts.return_accepts #[view,ty.appArg!,tag,← ClassFacts.refl shape]
    else if ty.isAppOfArity ``Sem.Ty.cls 1 then do
      if let some view := facts.objects[v.consumeMData]? <|> facts.objects[raw.consumeMData]? then
        let view ← restate view v
        let t := (← inferType view).getAppArgs
        let declared ← mkAppM ``Option.isNone #[← mkAppM ``Sem.findClass #[a[0]!,ty.appArg!]]
        let sub ← mkAppM ``Option.getD #[← mkAppM ``Sem.subclass #[a[0]!,t[2]!,ty.appArg!],mkConst ``Bool.false]
        mkAppM ``Sem.Tv.ObjectFacts.return_accepts #[view,a[0]!,ty.appArg!,← ClassFacts.refl declared,← ClassFacts.refl sub]
      else
        let some view := facts.tags[v.consumeMData]? <|> facts.tags[raw.consumeMData]? |
          throwError "reference return has no current object storage"
        let current ← mkAppM ``Sem.St.heap #[a[2]!]
        let view ← if ← isDefEq (← inferType view).getAppArgs[0]! current then pure view else do
          let domain ← if let some domain := facts.heapDomain then pure domain
            else if let some heapState := facts.heapState then mkAppM ``Sem.Tv.HeapState.domain #[heapState]
            else throwError "closed-tree return needs its heap-domain certificate"
          mkAppM ``Sem.Tv.Tagged.domain #[view,domain]
        let restriction := restrictions[(← NodeReader.modelKey view)]?
        NodeReader.accepted view a[0]! ty.appArg! restriction
    else throwError "reference return has an unsupported descriptor"
  return ← mkAppM ``Sem.Tv.finish_return_reference #[a[0]!,a[1]!,a[2]!,v,← ClassFacts.refl reference,accepted]

end AchatesProof.Tv.ReferenceTerminal
