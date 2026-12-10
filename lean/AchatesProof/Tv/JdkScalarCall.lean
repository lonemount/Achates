import AchatesProof.Tv.ReferenceScalarCall
import AchatesProof.Tv.JdkScalar

/-! One scalar JDK call at its actual evaluated operands. The target row and
its unchanged state are checked by definitional equality; the caller's proof
continuation is supplied only after this node certificate has been checked. -/
namespace AchatesProof.Tv.JdkScalarCall
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

structure Call where
  destination : Expr
  target : Expr
  args : Expr
  values : Expr
  evaluated : Expr
  absent : Expr
  encode : Expr
  op : Expr
  next : Expr
  model : Expr
  equality : Expr
  row : Expr

def build (doc state stmt model : Expr) (locals : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) : MetaM Call := do
  let node ← reduce (← mkAppM ``Sem.callNode #[stmt])
  unless node.isAppOfArity ``Option.some 2 do throwError "expected a JDK call node"
  let node ← reduce node.appArg!
  let destination := node.getAppArgs[2]!
  let pair ← reduce node.getAppArgs[3]!
  let target ← reduce pair.getAppArgs[2]!
  let args := pair.getAppArgs[3]!
  let .lit (.strVal id) := target | throwError "nonliteral JDK target"
  let scalar ← reduce (← mkAppM ``Sem.Tv.scalarJdk #[target])
  unless scalar.isConstOf ``Bool.true do throwError "unmodeled scalar JDK target {id}"
  let absent ← mkAppM ``Sem.findMethod #[doc,target]
  unless (← MethodLookup.value doc target).isAppOf ``Option.none do throwError "JDK target has a method record"
  let absent := mkExpectedPropHint (← MethodLookup.proof doc target)
    (← mkEq absent (← mkAppOptM ``Option.none #[some (mkConst ``Sem.Ir.MethodRecord)]))
  let (values,evaluated) ← ReferenceScalarCall.arguments doc state args locals facts
  let head ← ReferenceEval.modelHead model
  let bound := head.isAppOfArity ``Bind.bind 6
  let op := if bound then head.getAppArgs[4]! else head
  let type ← reduce (← inferType op)
  unless type.isAppOfArity ``JResult 1 do throwError "JDK model has no result operation"
  let carrier := type.appArg!
  let wrap ← match (id.splitOn ")").getLast! with
    | "I" => pure ``Sem.Val.int
    | "J" => pure ``Sem.Val.long
    | "B" => pure ``Sem.Val.byte
    | "S" => pure ``Sem.Val.short
    | _ => throwError "JDK scalar result descriptor is not covered"
  let encode ← withLocalDeclD `result carrier fun value => do
    mkLambdaFVars #[value] (← mkAppM ``Option.some #[mkApp (mkConst wrap) value])
  let next ← if bound then pure head.getAppArgs[5]! else
    withLocalDeclD `result carrier fun value => do mkLambdaFVars #[value] (← mkAppM ``JResult.ok #[value])
  let nextModel ← mkAppM ``Bind.bind #[op,next]
  let equality ← if bound then pure (mkExpectedPropHint (← mkEqRefl model) (← mkEq model nextModel))
    else mkAppM ``Sem.Tv.jdk_model_bind #[op]
  let run ← mkAppM ``Sem.runJdk #[state,target,values]
  let packed ← mkAppM ``Sem.Tv.jdkScalarPack #[encode,state,op]
  unless ← isDefEq run packed do throwError "JDK row differs from the model at its actual operands"
  let row := mkExpectedPropHint (← mkEqRefl packed) (← mkEq run packed)
  return {destination,target,args,values,evaluated,absent,encode,op,next,model := nextModel,equality,row}

end AchatesProof.Tv.JdkScalarCall
