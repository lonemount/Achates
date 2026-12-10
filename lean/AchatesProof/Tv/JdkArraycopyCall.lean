import AchatesProof.Tv.JdkArraycopy
import AchatesProof.Tv.ReferenceStore
import AchatesProof.Tv.ReferenceScalarCall
import AchatesProof.Tv.JdkArrayRegistry

/-! One arraycopy node. Both views refer to the pre-call heap, including
when the identities coincide; only the successful destination is updated. -/
namespace AchatesProof.Tv.JdkArraycopyCall
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

def targetId : String := "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

structure Call where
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
  source : Expr
  dest : Expr
  tag : Expr
  name : String
  sp : Expr
  dp : Expr
  len : Expr

private def arrayView (doc state arg value : Expr) (locals : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) : MetaM Expr := do
  let arg ← reduce arg
  unless arg.isAppOf ``Sem.Ir.Expr.load do throwError "arraycopy requires array locals"
  let place ← reduce arg.appArg!
  unless place.isAppOf ``Sem.Ir.Place.local do throwError "arraycopy requires array locals"
  let (view,base) ← ReferenceEval.arrayAt doc state place locals facts
  let original := (← inferType view).getAppArgs
  let (loaded,read) ← ReferenceEval.expression doc state arg locals facts
  unless ← isDefEq loaded value do throwError "arraycopy operand differs from its evaluation"
  let identity ← mkAppM ``Sem.Tv.arrayArg_local_identity
    #[doc,state,place.appArg!,loaded,original[6]!,original[7]!,original[8]!,base,read]
  mkAppM ``Sem.Tv.ArrayFacts.reraw #[view,identity]

def build (doc state stmt model : Expr) (locals : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) : MetaM Call := do
  let node ← reduce (← mkAppM ``Sem.callNode #[stmt])
  unless node.isAppOfArity ``Option.some 2 do throwError "expected an arraycopy call"
  let node ← reduce node.appArg!
  unless (← reduce node.getAppArgs[2]!).isAppOf ``Option.none do throwError "arraycopy returns void"
  let pair ← reduce node.getAppArgs[3]!
  let target ← reduce pair.getAppArgs[2]!
  let .lit (.strVal id) := target | throwError "nonliteral arraycopy target"
  unless id == targetId do throwError "unmodeled arraycopy target"
  let args := pair.getAppArgs[3]!
  let (values,evaluated) ← ReferenceScalarCall.arguments doc state args locals facts
  let mut rest := values
  let mut vs := #[]
  for _ in [:5] do
    rest ← reduce rest
    unless rest.isAppOf ``List.cons do throwError "missing arraycopy operand"
    vs := vs.push rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
  unless (← reduce rest).isAppOf ``List.nil do throwError "too many arraycopy operands"
  let source ← arrayView doc state (← JdkArrayRegistry.argument args 0) vs[0]! locals facts
  let dest ← arrayView doc state (← JdkArrayRegistry.argument args 2) vs[2]! locals facts
  let a := (← inferType source).getAppArgs
  let b := (← inferType dest).getAppArgs
  let srcTag := (facts.equations[a[7]!.consumeMData]?).getD (← mkEqRefl a[7]!)
  let dstTag := (facts.equations[b[7]!.consumeMData]?).getD (← mkEqRefl b[7]!)
  let elem ← reduce (← inferType srcTag).getAppArgs[2]!
  let some tagName := elem.getAppFn.constName? | throwError "arraycopy has no scalar storage tag"
  let name := tagName.getString!
  unless name ∈ ["I","J","Z","B","S","C"] do throwError "arraycopy needs scalar storage"
  unless ← isDefEq (← inferType dstTag).getAppArgs[2]! elem do throwError "arraycopy storage tags differ"
  let mut indices := #[]
  for pos in #[1,3,4] do
    let v ← reduce vs[pos]!
    unless v.isAppOfArity ``Sem.Val.int 1 do throwError "arraycopy position or length is not int"
    indices := indices.push v.appArg!
  let sp := indices[0]!
  let dp := indices[1]!
  let len := indices[2]!
  let wrap := mkConst (Name.str ``Sem.Arr name.toLower)
  let op ← mkAppM ``Jdk.System.arraycopy
    #[← mkAppM ``Option.some #[a[9]!],sp,← mkAppM ``Option.some #[b[9]!],dp,len]
  let head ← ReferenceEval.modelHead model
  let bound := head.isAppOfArity ``Bind.bind 6
  let actual := if bound then head.getAppArgs[4]! else head
  let mut rewritten := actual
  let mut operation ← mkEqRefl actual
  -- Only indexed equalities of these two operand views are candidates.
  -- Scalar operands and the operation itself must agree exactly.
  for view in #[source,dest] do
    let v := (← inferType view).getAppArgs
    let eq ← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[view]
    let rhs := (← inferType eq).getAppArgs[2]!
    for j in [:rewritten.getAppNumArgs] do
      let aa := rewritten.getAppArgs
      unless aa[j]!.consumeMData == v[5]!.consumeMData do continue
      let change ← withLocalDeclD `arraycopyOperand (← inferType v[5]!) fun x =>
        mkLambdaFVars #[x] (mkAppN rewritten.getAppFn (aa.set! j x))
      operation ← mkEqTrans operation (← mkCongrArg change eq)
      rewritten := mkAppN rewritten.getAppFn (aa.set! j rhs)
  unless ← isDefEq rewritten op do throwError "model arraycopy operands differ from the evaluated row"
  let next ← if bound then pure head.getAppArgs[5]! else
    withLocalDeclD `arraycopyResult (← inferType op).appArg! fun v => do
      mkLambdaFVars #[v] (← mkAppM ``JResult.ok #[v])
  let nextModel ← mkAppM ``Bind.bind #[op,next]
  let equality ← if bound then do
      let a := head.getAppArgs
      let binder := mkLambda `arraycopyOperation .default (← inferType actual)
        (mkAppN head.getAppFn (a.set! 4 (mkBVar 0)))
      mkCongrArg binder operation
    else mkEqTrans operation (← mkAppM ``Sem.Tv.jdk_model_bind #[op])
  unless (← MethodLookup.value doc target).isAppOf ``Option.none do throwError "arraycopy target has a method record"
  let row ← mkAppM (Name.str `Sem.Tv ("jdk_arraycopy_run_" ++ name))
    #[doc,state,a[4]!,b[4]!,a[5]!,b[5]!,a[6]!,b[6]!,a[7]!,b[7]!,a[8]!,b[8]!,a[9]!,b[9]!,sp,dp,len,
      source,dest,srcTag,dstTag]
  let nonnull ← mkAppM ``Sem.Tv.jdkArraycopy_nonnull #[a[9]!,b[9]!,sp,dp,len]
  return ⟨target,args,values,evaluated,← MethodLookup.proof doc target,elem,wrap,op,next,nextModel,equality,row,nonnull,
    source,dest,dstTag,name,sp,dp,len⟩

def update (doc state typed : Expr) (call : Call) (after succeeded model : Expr) :
    MetaM (ReferenceStore.Update × Expr) := do
  let view := call.dest
  let t := (← inferType view).getAppArgs
  let a := (← inferType call.source).getAppArgs
  let name := call.name
  let tag := call.tag
  let lengths ← mkAppM ``AchatesProof.Jdk.arraycopy_length
    #[a[9]!,t[9]!,call.sp,call.dp,call.len,after,succeeded]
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
  let state ← reduce state
  unless state.isAppOfArity ``Sem.St.mk 3 do throwError "arraycopy has no concrete state record"
  let st := state.getAppArgs
  let heap ← mkAppM ``Sem.Heap.set #[← mkAppM ``Sem.St.heap #[state],t[6]!,← mkAppM ``Sem.Obj.arr #[a[7]!,a[8]!]]
  let post := mkAppN state.getAppFn #[st[0]!,heap,st[2]!]
  let result : ReferenceStore.Update := {
    post,equation := call.row,model,modelEquation := ← mkEqRefl model,target := t[6]!,
    replacement := ← mkAppM ``Sem.Obj.arr #[a[7]!,a[8]!],stored,tags,
    arrayView := some newView,heapTyped := some newTyped,edges := some edges,
    originalView := some view,tag := some tag,after := some after}
  return (result,lengths)

end AchatesProof.Tv.JdkArraycopyCall
