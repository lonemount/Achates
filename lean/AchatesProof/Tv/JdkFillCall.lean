import AchatesProof.Tv.ReferenceScalarCall
import AchatesProof.Tv.ReferenceStore
import AchatesProof.Tv.JdkFill
import AchatesProof.Tv.JdkArrayRegistry
import AchatesProof.Runtime

/-! One fill node at its evaluated operands. The descriptor fixes both the
actual storage row and the model's boundary conversion. -/
namespace AchatesProof.Tv.JdkFillCall
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

structure Call where
  target : Expr
  args : Expr
  values : Expr
  evaluated : Expr
  absent : Expr
  update : ReferenceStore.Update
  lengths : Expr

def tag? (id : String) : Option String :=
  match id with
  | "java.util.Arrays#fill([II)V" => some "I"
  | "java.util.Arrays#fill([JJ)V" => some "J"
  | "java.util.Arrays#fill([ZZ)V" => some "Z"
  | "java.util.Arrays#fill([BB)V" => some "B"
  | "java.util.Arrays#fill([SS)V" => some "S"
  | "java.util.Arrays#fill([CC)V" => some "C"
  | _ => none

private def boundaryValue (name : String) (scalar converted : Expr) : MetaM (Expr × Expr) := do
  let widened := scalar.consumeMData
  let trip ← match name with
    | "Z" => pure (some (``Java.ofBool,``AchatesProof.Runtime.toBool_ofBool))
    | "B" => pure (some (``Java.ofByte,``AchatesProof.Array.toByte_ofByte))
    | "S" => pure (some (``Java.ofShort,``AchatesProof.Array.toShort_ofShort))
    | "C" => pure (some (``Java.ofChar,``AchatesProof.Array.toChar_ofChar))
    | _ => pure none
  if let some (wide,law) := trip then
    if widened.isAppOfArity wide 1 then
      return (widened.appArg!,← mkAppM law #[widened.appArg!])
  pure (converted,← mkEqRefl converted)


def build (goal : MVarId) (doc state stmt model : Expr) (env : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) (typed : Expr) : MetaM (MVarId × Call) := do
  let node ← reduce (← mkAppM ``Sem.callNode #[stmt])
  unless node.isAppOfArity ``Option.some 2 do throwError "expected a fill call"
  let node ← reduce node.appArg!
  unless (← reduce node.getAppArgs[2]!).isAppOf ``Option.none do throwError "fill returns void"
  let pair ← reduce node.getAppArgs[3]!
  let target ← reduce pair.getAppArgs[2]!
  let .lit (.strVal id) := target | throwError "nonliteral fill target"
  let some name := tag? id | throwError "unmodeled fill target"
  let args := pair.getAppArgs[3]!
  let first ← JdkArrayRegistry.argument args 0
  let first ← reduce first
  unless first.isAppOf ``Sem.Ir.Expr.load do throwError "fill requires an array local"
  let place ← reduce first.appArg!
  unless place.isAppOf ``Sem.Ir.Place.local do throwError "fill requires an array local"
  let (view,base) ← ReferenceEval.arrayAt doc state place env facts
  let original := (← inferType view).getAppArgs
  let (values,evaluated) ← ReferenceScalarCall.arguments doc state args env facts
  let vs ← reduce values
  unless vs.isAppOf ``List.cons do throwError "missing fill array argument"
  let (loaded,read) ← ReferenceEval.expression doc state first env facts
  unless ← isDefEq vs.getAppArgs[1]! loaded do throwError "fill array evaluation differs from its node"
  let identity ← mkAppM ``Sem.Tv.arrayArg_local_identity
    #[doc,state,place.appArg!,loaded,original[6]!,original[7]!,original[8]!,base,read]
  let view ← mkAppM ``Sem.Tv.ArrayFacts.reraw #[view,identity]
  let t := (← inferType view).getAppArgs
  let rest ← reduce vs.getAppArgs[2]!
  unless rest.isAppOf ``List.cons do throwError "missing fill value argument"
  unless (← reduce rest.getAppArgs[2]!).isAppOf ``List.nil do throwError "too many fill arguments"
  let value ← reduce rest.getAppArgs[1]!
  unless value.isAppOfArity (if name == "J" then ``Sem.Val.long else ``Sem.Val.int) 1 do
    throwError "fill scalar operand has the wrong carrier"
  let scalar := value.appArg!
  let converted ← match name with
    | "Z" => mkAppM ``Java.toBool #[scalar]
    | "B" => mkAppM ``Java.toByte #[scalar]
    | "S" => mkAppM ``Java.toShort #[scalar]
    | "C" => mkAppM ``Java.toChar #[scalar]
    | _ => pure scalar
  let (canonical,boundary) ← boundaryValue name scalar converted
  let tag := (facts.equations[t[7]!.consumeMData]?).getD (← mkEqRefl t[7]!)
  let literalTag := mkConst (Name.str ``Sem.Ty name)
  unless ← isDefEq (← inferType tag).getAppArgs[2]! literalTag do throwError "fill descriptor differs from its actual array"
  let written ← mkAppM (Name.str `Sem.Tv ("jdk_fill_" ++ name.toLower ++ "_ok")) #[t[9]!,canonical]
  let filled := (← inferType written).getAppArgs[2]!.appArg!.appArg!
  let (afterId,goal) ← (← goal.define `tv_filled_model_array (← inferType filled) filled).intro `tv_filled_model_array
  goal.withContext do
    let after := mkFVar afterId
    let written := mkExpectedPropHint written (← mkEq (← inferType written).getAppArgs[1]!
      (← mkAppM ``JResult.ok #[← mkAppM ``Option.some #[after]]))
    let lengths ← mkAppM ``Sem.Tv.jdkFilled_length #[t[9]!,canonical]
    let lengths := mkExpectedPropHint lengths (← mkEq
      (← mkAppM ``List.length #[← mkAppM ``Subtype.val #[after]])
      (← mkAppM ``List.length #[← mkAppM ``Subtype.val #[t[9]!]]))
    let operation := (← inferType written).getAppArgs[1]!
    let oa := operation.getAppArgs
    let atValue ← withLocalDeclD `fillValue (← inferType canonical) fun v => do
      mkLambdaFVars #[v] (mkAppN operation.getAppFn (oa.set! (oa.size-1) v))
    let actualWritten ← mkEqTrans (← mkCongrArg atValue boundary) written
    let row ← mkAppM (Name.str `Sem.Tv ("jdk_fill_run_" ++ name))
      #[doc,state,t[4]!,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,after,scalar,view,tag,actualWritten]
    let post := (← inferType row).getAppArgs[2]!.appArg!.appArg!.getAppArgs[2]!
    let checked ← mkAppM (Name.str `Sem.Tv ("array_update_" ++ name))
      #[doc,← mkAppM ``Sem.St.heap #[state],t[4]!,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,after,typed,view,tag,lengths]
    let newView ← mkAppM ``And.left #[checked]
    let tail ← mkAppM ``And.right #[checked]
    let newTyped ← mkAppM ``And.left #[tail]
    let edges ← mkAppM ``And.right #[tail]
    let storage ← mkAppM (Name.str `Sem.Tv ("array_storage_" ++ name))
      #[doc,← mkAppM ``Sem.St.heap #[state],t[4]!,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,view,tag]
    let old := (← inferType storage).getAppArgs[2]!
    let a := (← inferType newView).getAppArgs
    let stored ← mkAppM ``Sem.Tv.ArrayFacts.stored #[view]
    let sameTypes ← withLocalDeclD `ty (mkConst ``Sem.Ty) fun ty => do
      mkLambdaFVars #[ty] (← mkAppM (Name.str `Sem.Tv ("typeOk_" ++ name)) #[t[9]!,after,ty])
    let sameLengths ← mkAppM (Name.str `Sem.Tv ("values_length_" ++ name)) #[t[9]!,after,lengths]
    let tags ← mkAppM ``Sem.Tv.array_set_tags
      #[← mkAppM ``Sem.St.heap #[state],t[6]!,t[7]!,a[7]!,t[8]!,old,a[8]!,stored,tag,storage,sameTypes,sameLengths]
    let modelEq ← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[view]
    let facts := {facts with equations := facts.equations.insert t[5]!.consumeMData modelEq}
    let (next,modelEquation) ← match ← observing? (ReferenceStore.advance facts model written) with
      | some next => pure next
      | none => ReferenceStore.advance facts model actualWritten
    unless (← MethodLookup.value doc target).isAppOf ``Option.none do throwError "fill target has a method record"
    return (goal,{target,args,values,evaluated,absent := ← MethodLookup.proof doc target,lengths,update := {
      post,equation := row,model := next,modelEquation,target := t[6]!,
      replacement := ← mkAppM ``Sem.Obj.arr #[a[7]!,a[8]!],stored,tags,
      arrayView := some newView,heapTyped := some newTyped,edges := some edges,
      originalView := some view,tag := some tag,after := some after}})

end AchatesProof.Tv.JdkFillCall
