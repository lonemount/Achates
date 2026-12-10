import AchatesProof.Tv.JdkCopy
import AchatesProof.Tv.ReferenceAllocation
import AchatesProof.Tv.ReferenceScalarCall
import AchatesProof.Tv.JdkArrayRegistry

/-! The copy node inspects only its evaluated operands and model operation.
Fresh-result facts are constructed after its successful-result binder. -/
namespace AchatesProof.Tv.JdkCopyCall
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

def tag? (id : String) : Option String :=
  match id with
  | "java.util.Arrays#copyOf([II)[I" => some "I"
  | "java.util.Arrays#copyOf([JI)[J" => some "J"
  | "java.util.Arrays#copyOf([ZI)[Z" => some "Z"
  | "java.util.Arrays#copyOf([BI)[B" => some "B"
  | "java.util.Arrays#copyOf([SI)[S" => some "S"
  | "java.util.Arrays#copyOf([CI)[C" => some "C"
  | _ => none

structure Call where
  destination : Expr
  target : Expr
  args : Expr
  values : Expr
  evaluated : Expr
  absent : Expr
  elem : Expr
  wrap : Expr
  op : Expr
  next : Expr
  model : Expr
  equality : Expr
  row : Expr
  nonnull : Expr
  name : String

def build (doc state stmt model : Expr) (locals : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) (typed : Expr) : MetaM Call := do
  let node ← reduce (← mkAppM ``Sem.callNode #[stmt])
  unless node.isAppOfArity ``Option.some 2 do throwError "expected a copyOf call"
  let node ← reduce node.appArg!
  let destination ← reduce node.getAppArgs[2]!
  unless destination.isAppOf ``Option.some || destination.isAppOf ``Option.none do
    throwError "copyOf has no call destination record"
  let pair ← reduce node.getAppArgs[3]!
  let target ← reduce pair.getAppArgs[2]!
  let .lit (.strVal id) := target | throwError "nonliteral copyOf target"
  let some name := tag? id | throwError "unmodeled copyOf target"
  let args := pair.getAppArgs[3]!
  let first ← reduce (← JdkArrayRegistry.argument args 0)
  unless first.isAppOf ``Sem.Ir.Expr.load do throwError "copyOf requires an array local"
  let place ← reduce first.appArg!
  unless place.isAppOf ``Sem.Ir.Place.local do throwError "copyOf requires an array local"
  let (view,base) ← ReferenceEval.arrayAt doc state place locals facts
  let original := (← inferType view).getAppArgs
  let (values,evaluated) ← ReferenceScalarCall.arguments doc state args locals facts
  let vs ← reduce values
  unless vs.isAppOf ``List.cons do throwError "missing copyOf array argument"
  let (loaded,read) ← ReferenceEval.expression doc state first locals facts
  unless ← isDefEq vs.getAppArgs[1]! loaded do throwError "copyOf array operand differs from its evaluation"
  let identity ← mkAppM ``Sem.Tv.arrayArg_local_identity
    #[doc,state,place.appArg!,loaded,original[6]!,original[7]!,original[8]!,base,read]
  let view ← mkAppM ``Sem.Tv.ArrayFacts.reraw #[view,identity]
  let t := (← inferType view).getAppArgs
  let rest ← reduce vs.getAppArgs[2]!
  unless rest.isAppOf ``List.cons do throwError "missing copyOf size"
  unless (← reduce rest.getAppArgs[2]!).isAppOf ``List.nil do throwError "too many copyOf arguments"
  let count ← reduce rest.getAppArgs[1]!
  unless count.isAppOfArity ``Sem.Val.int 1 do throwError "copyOf size is not int"
  let elem := mkConst (Name.str ``Sem.Ty name)
  let wrap := mkConst (Name.str ``Sem.Arr name.toLower)
  let tag := (facts.equations[t[7]!.consumeMData]?).getD (← mkEqRefl t[7]!)
  unless ← isDefEq (← inferType tag).getAppArgs[2]! elem do throwError "copyOf descriptor differs from actual storage"
  let op ← mkAppM (Name.str `Jdk.Arrays ("copyOf_" ++ name.toLower))
    #[← mkAppM ``Option.some #[t[9]!],count.appArg!]
  let head ← ReferenceEval.modelHead model
  let bound := head.isAppOfArity ``Bind.bind 6
  let actual := if bound then head.getAppArgs[4]! else head
  let operation ← if ← isDefEq actual op then mkEqRefl actual else do
    let aa := actual.getAppArgs
    unless aa.size == 2 do throwError "model has a different copyOf operation"
    let modelEq ← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[view]
    unless ← isDefEq aa[0]! t[5]! do throwError "model copyOf operands differ from the evaluated row"
    let change ← withLocalDeclD `copySource (← inferType aa[0]!) fun source =>
      mkLambdaFVars #[source] (mkAppN actual.getAppFn (aa.set! 0 source))
    let eq ← mkCongrArg change modelEq
    unless ← isDefEq (← inferType eq).getAppArgs[2]! op do throwError "model copyOf operands differ from the evaluated row"
    pure eq
  let next ← if bound then pure head.getAppArgs[5]! else
    withLocalDeclD `copyResult (← inferType op).appArg! fun value => do
      mkLambdaFVars #[value] (← mkAppM ``JResult.ok #[value])
  let nextModel ← mkAppM ``Bind.bind #[op,next]
  let equality ← if bound then do
      let a := head.getAppArgs
      let binder := mkLambda `copyOperation .default (← inferType actual)
        (mkAppN head.getAppFn (a.set! 4 (mkBVar 0)))
      mkCongrArg binder operation
    else mkEqTrans operation (← mkAppM ``Sem.Tv.jdk_model_bind #[op])
  unless (← MethodLookup.value doc target).isAppOf ``Option.none do throwError "copyOf target has a method record"
  let row ← mkAppM (Name.str `Sem.Tv ("jdk_copy_run_" ++ name))
    #[doc,state,t[4]!,t[5]!,t[6]!,t[7]!,t[8]!,t[9]!,count.appArg!,view,tag,typed]
  let nonnull ← mkAppM (Name.str `Sem.Tv ("jdk_copy_nonnull_" ++ name)) #[t[9]!,count.appArg!]
  let absent ← MethodLookup.proof doc target
  return ⟨destination,target,args,values,evaluated,absent,elem,wrap,op,next,nextModel,equality,row,nonnull,name⟩

def fresh (goal : MVarId) (doc state heapState : Expr) (call : Call) (after model : Expr) :
    MetaM (MVarId × ReferenceAllocation.Update) := goal.withContext do
  let heap := (← inferType heapState).getAppArgs[4]!
  let typed ← mkAppM ``Sem.Tv.HeapState.typed #[heapState]
  let contents ← mkAppM (Name.str ``Sem.Arr call.name.toLower) #[after]
  let obj ← mkAppM ``Sem.Obj.arr #[call.elem,contents]
  let allocation ← mkAppM ``Sem.Tv.typed_alloc_success #[doc,heap,obj,typed]
  let allocated := (← inferType allocation).getAppArgs[2]!.appArg!.getAppArgs[2]!
  let id ← mkAppM ``Sem.Heap.next #[heap]
  let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[id]]
  let scalar := mkConst ``True.intro
  let check ← mkEqRefl (← mkAppM ``Sem.Arr.typeOk #[contents,call.elem])
  let nextState ← mkAppM ``Sem.Tv.HeapState.alloc_scalar
    #[heapState,call.elem,contents,id,allocation,scalar,check]
  let stored ← mkAppM ``Sem.Tv.heap_alloc_get #[heap,allocated,obj,id,allocation]
  let row ← mkAppM (Name.str `Sem.Tv ("primitiveArrayRow_" ++ call.name.toLower)) #[after]
  let view ← mkAppM ``Sem.Tv.PrimitiveArrayRow.view #[row,doc,allocated,id,stored]
  let extension ← mkAppM ``Sem.Tv.heap_alloc_extension #[heap,allocated,obj,id,allocation]
  let leaf ← mkAppM ``Sem.Tv.scalarArray_leaf #[call.elem,contents,scalar]
  let state ← reduce state
  unless state.isAppOfArity ``Sem.St.mk 3 do throwError "copyOf has no concrete state record"
  let a := state.getAppArgs
  let post := mkAppN state.getAppFn #[a[0]!,allocated,a[2]!]
  let (id,goal) ← (← goal.define `tv_copied_state (← inferType post) post).intro `tv_copied_state
  let equality ← mkEqRefl model
  return (goal,⟨mkFVar id,raw,call.row,model,equality,view,nextState,allocation,extension,some leaf⟩)

end AchatesProof.Tv.JdkCopyCall
