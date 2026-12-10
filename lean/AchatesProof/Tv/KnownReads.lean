import AchatesProof.Tv.ReferenceEval
namespace AchatesProof.Tv.KnownReads
open Lean Meta
/-- Consume only successful primitive reads already certified at this node.
The first other operation stays at the head for its own node rule. -/
def advance (model : Expr) (equations : Std.HashMap Expr Expr) : MetaM (Expr × Expr) := do
  let mut current := model
  let mut equality ← mkEqRefl model
  repeat
    let (normalized,reassociated) ← ReferenceEval.normalizeBind current
    if normalized != current then
      equality ← mkEqTrans equality reassociated
      current := normalized
    let (selected,selection) ← ReferenceEval.constructorBind {equations} current
    if selected != current then
      equality ← mkEqTrans equality selection
      current := selected
      continue
    let head ← ReferenceEval.modelHead current
    unless head.isAppOfArity ``Bind.bind 6 do break
    let a := head.getAppArgs
    unless a[4]!.getAppFn.constName? ∈ [some ``Java.arraylength,some ``Java.aaload,
        some ``Java.getfield,some ``Java.getfieldZ,some ``Java.getfieldB,
        some ``Java.getfieldS,some ``Java.getfieldC,some ``Java.idiv,
        some ``Java.irem,some ``Java.ldiv,some ``Java.lrem] do break
    let some (value,eq) ← observing? (ReferenceEval.modelEquation {equations} a[4]!) | break
    let value ← withTransparency .all <| whnf value
    unless value.isAppOfArity ``JResult.ok 2 do break
    let eq := mkExpectedPropHint eq (← mkEq a[4]! value)
    let next := (mkApp a[5]! value.appArg!).headBeta
    let context ← withLocalDeclD `read (← inferType a[4]!) fun x =>
      mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 4 x))
    equality ← mkEqTrans equality (mkExpectedPropHint (← mkCongrArg context eq) (← mkEq current next))
    current := next
  return (current,equality)
end AchatesProof.Tv.KnownReads
