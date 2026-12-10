import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.ScalarCall
import AchatesProof.Tv.ReferenceEval
import AchatesProof.Tv.Walk

/-! Scalar-call certificates for the heap walk. The method table and the
universally quantified body certificates are indexed independently of the
caller's live locals. A certificate is checked against the actual narrowed
call entry, never against equality of model arguments alone. -/
namespace AchatesProof.Tv.ReferenceScalarCall
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

-- A model function may itself live in Java's namespace. Only the actual
-- runtime operations can stand for a subsequent primitive after an erased
-- transparent helper; namespace prefixes are not evidence of that shape.
private def primitive (name : Name) : Bool := name ∈ [
  ``Java.putfield,``Java.putfieldZ,``Java.putfieldB,``Java.putfieldS,``Java.putfieldC,
  ``Java.getfield,``Java.getfieldZ,``Java.getfieldB,``Java.getfieldS,``Java.getfieldC,
  ``Java.iaload,``Java.laload,``Java.zaload,``Java.baload,``Java.saload,``Java.caload,``Java.aaload,
  ``Java.iastore,``Java.lastore,``Java.zastore,``Java.bastore,``Java.sastore,``Java.castore,
  ``Java.checkNonnull,``Java.checkIndex,``Java.checkNewsize,``Java.checkDivisor,
  ``Java.idiv,``Java.ldiv,``Java.irem,``Java.lrem]

inductive MethodTable where
  | prepared (doc : Expr)
  | legacy (methods : Std.HashMap String Expr)

structure Cache where
  methods : Option MethodTable := none
  bodies : Std.HashMap (String × Expr) Expr := {}
  selections : Std.HashMap String Expr := {}

def methodTable (doc : Expr) : MetaM MethodTable := do
  if ← MethodLookup.hasSource (← mkAppM ``Sem.Ir.Doc.methods #[doc]) then
    return .prepared doc
  let mut rest ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let mut table := {}
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid method table"
    let record ← reduce rest.getAppArgs[1]!
    if record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 then
      let m := record.appArg!
      let .lit (.strVal id) ← reduce (← mkAppM ``Sem.Ir.Method.id #[m])
        | throwError "nonliteral callee id"
      if !table.contains id then table := table.insert id m
    rest := rest.getAppArgs[2]!
  return .legacy table

/-- Production calls select one exact prepared id. Passing the reader into
nested proofs does not enumerate the document or construct a lifted table. -/
def method? (table : MethodTable) (id : String) : MetaM (Option Expr) := do
  match table with
  | .legacy methods => return methods[id]?
  | .prepared doc =>
    let selected ← MethodLookup.value doc (mkStrLit id)
    if selected.isAppOfArity ``Option.none 1 then return none
    unless selected.isAppOfArity ``Option.some 2 do throwError "invalid method selection"
    let record ← reduce selected.appArg!
    if record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 then return some record.appArg!
    return none

partial def arguments (doc state args : Expr) (locals : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) : MetaM (Expr × Expr) := do
  let args ← reduce args
  if args.isAppOf ``List.nil then
    return (← mkListLit (mkConst ``Sem.Val) [],← mkAppM ``Sem.Tv.Convergence.args_nil #[doc,state])
  unless args.isAppOfArity ``List.cons 3 do throwError "invalid call arguments"
  let e := args.getAppArgs[1]!
  let tail := args.getAppArgs[2]!
  let (v,hv) ← ReferenceEval.expression doc state e locals facts
  let (vs,hvs) ← arguments doc state tail locals facts
  return (← mkAppM ``List.cons #[v,vs],
    ← mkAppM ``Sem.Tv.Convergence.args_cons #[doc,state,e,tail,v,vs,hv,hvs])

private def scalarType (ty : Expr) : MetaM Expr := do
  match (← reduce ty).getAppFn.constName! with
  | ``Sem.Ty.I => return mkConst ``JInt
  | ``Sem.Ty.J => return mkConst ``JLong
  | ``Sem.Ty.Z => return mkConst ``Bool
  | ``Sem.Ty.B => return mkConst ``JByte
  | ``Sem.Ty.S => return mkConst ``JShort
  | ``Sem.Ty.C => return mkConst ``JChar
  | _ => throwError "callee needs its reference result relation"

/-- Recover only a transparent identity helper when its bind is absent from
the model. The ordinary scalar prover checks this candidate universally;
the return-only shape is a routing hint, never a semantic premise. -/
private def identityModel (callee : Expr) : MetaM Expr := do
  let body ← reduce (← mkAppM ``Sem.Ir.Method.body #[callee])
  unless body.isAppOfArity ``List.cons 3 && (← reduce body.getAppArgs[2]!).isAppOf ``List.nil do
    throwError "model has no scalar call binding"
  let stmt ← reduce body.getAppArgs[1]!
  unless stmt.isAppOfArity ``Sem.Ir.Stmt.ret 1 do throwError "model has no scalar call binding"
  let result ← reduce stmt.appArg!
  unless result.isAppOfArity ``Option.some 2 do throwError "model has no scalar call binding"
  let e ← reduce result.appArg!
  unless e.isAppOfArity ``Sem.Ir.Expr.load 1 do throwError "model has no scalar call binding"
  let p ← reduce e.appArg!
  unless p.isAppOfArity ``Sem.Ir.Place.local 1 do throwError "model has no scalar call binding"
  let name ← reduce p.appArg!
  let mut params ← mkAppM ``Sem.ordinaryParams #[callee]
  let mut types := #[]
  let mut selected : Option Nat := none
  repeat
    params ← reduce params
    if params.isAppOf ``List.nil then break
    unless params.isAppOfArity ``List.cons 3 do throwError "invalid callee parameters"
    let param := params.getAppArgs[1]!
    if (← reduce (← mkAppM ``Sem.Ir.Param.name #[param])) == name then selected := some types.size
    types := types.push (← scalarType (← mkAppM ``Sem.Ir.Param.ty #[param]))
    params := params.getAppArgs[2]!
  let some selectedIndex := selected | throwError "identity helper returns a nonparameter"
  let ret ← scalarType (← mkAppM ``Sem.Ir.Ret.ty #[← mkAppM ``Sem.Ir.Method.ret #[callee]])
  unless ← isDefEq ret types[selectedIndex]! do throwError "identity helper changes descriptor type"
  let rec binders (remaining : List Expr) (xs : Array Expr) : MetaM Expr := do
    match remaining with
    | [] => mkLambdaFVars xs (← mkAppM ``JResult.ok #[xs[selectedIndex]!])
    | type :: rest =>
      withLocalDeclD (Name.mkSimple s!"arg{xs.size}") type fun x => binders rest (xs.push x)
  binders types.toList #[]

structure Call where
  destination : Expr
  target : Expr
  args : Expr
  values : Expr
  evaluated : Expr
  callee : Expr
  entry : Expr
  selected : Expr
  bound : Expr
  encode : Expr
  op : Expr
  next : Expr
  certificate : Expr

def build (goal : MVarId) (doc calls state stmt model : Expr) (locals : Option ReferenceEval.Locals)
    (facts : ReferenceEval.Facts) (cache : Cache) : MetaM (MVarId × Call × Cache) := goal.withContext do
  let node ← reduce (← mkAppM ``Sem.callNode #[stmt])
  unless node.isAppOfArity ``Option.some 2 do throwError "expected a call node"
  let node ← reduce node.appArg!
  let destination := node.getAppArgs[2]!
  let pair ← reduce node.getAppArgs[3]!
  let target ← reduce pair.getAppArgs[2]!
  let args := pair.getAppArgs[3]!
  let .lit (.strVal id) := target | throwError "nonliteral callee id"
  let table ← match cache.methods with | some table => pure table | none => methodTable doc
  let some callee ← method? table id | throwError "callee is not a lifted method"
  let (values,evaluated) ← arguments doc state args locals facts
  let head ← ReferenceEval.modelHead model
  let explicit := head.isAppOfArity ``Bind.bind 6 &&
    !(head.getAppArgs[4]!.getAppFn.constName?.any primitive)
  let fn ← if explicit then pure head.getAppArgs[4]!.getAppFn else identityModel callee
  let fnType ← reduce (← inferType fn)
  let dummy := fnType.isForall && fnType.bindingDomain!.isConstOf ``Unit
  let bodyFn := if dummy then mkApp fn (mkConst ``Unit.unit) else fn
  let (goal,body) ← match cache.bodies[(id,bodyFn)]? with
    | some proof => pure (goal,proof)
    | none => do
      let proof ← Walk.buildTyped doc callee bodyFn
      let (localBody,goal) ← (← goal.define `tv_scalar_callee (← inferType proof) proof).intro `tv_scalar_callee
      pure (goal,mkFVar localBody)
  goal.withContext do
    let heap ← mkAppM ``Sem.St.heap #[state]
    let statics ← mkAppM ``Sem.St.statics #[state]
    let (op,next,xs) ← if explicit then do
        let op := head.getAppArgs[4]!
        if dummy then
          unless ← isDefEq op bodyFn do throwError "nullary scalar call has a different dummy argument"
        let xs := if dummy then #[] else op.getAppArgs
        pure (op,head.getAppArgs[5]!,xs)
      else do
        let entered ← reduce (← mkAppM ``Sem.callEntry #[doc,state,callee,values])
        unless entered.isAppOfArity ``Option.some 2 do throwError "scalar call entry rejected its arguments"
        let mut raw ← reduce (← mkAppM ``Sem.St.locals #[entered.appArg!])
        let mut xs := #[]
        repeat
          if raw.isAppOf ``List.nil then break
          unless raw.isAppOfArity ``List.cons 3 do throwError "invalid callee locals"
          let binding ← reduce raw.getAppArgs[1]!
          let value ← reduce binding.getAppArgs[3]!
          unless value.getAppFn.constName! ∈ [``Sem.Val.int,``Sem.Val.long,``Sem.Val.bool,
              ``Sem.Val.byte,``Sem.Val.short,``Sem.Val.char] do throwError "non-scalar callee argument"
          xs := xs.push value.appArg!
          raw ← reduce raw.getAppArgs[2]!
        let op := mkAppN fn xs
        let next ← withLocalDeclD `ignored (← reduce (← inferType op)).appArg! fun x => mkLambdaFVars #[x] model
        pure (op,next,xs)
    let proof ← mkAppM ``And.left #[mkAppN body (xs ++ #[heap,statics])]
    let eq ← reduce (← inferType proof)
    unless eq.isAppOfArity ``Eq 3 do throwError "scalar callee has no checked equality"
    let run := eq.getAppArgs[1]!
    unless run.isAppOfArity ``Sem.runMethod 3 do throwError "invalid scalar callee execution"
    let entry := run.getAppArgs[1]!
    let packed := eq.getAppArgs[2]!
    unless packed.isAppOfArity ``Sem.Tv.pack 5 do throwError "scalar callee has no packed boundary"
    let encode := packed.getAppArgs[1]!
    let actual ← mkAppM ``Sem.callEntry #[doc,state,callee,values]
    unless ← isDefEq actual (← mkAppM ``Option.some #[entry]) do
      throwError "callee arguments differ from the model call"
    unless ← isDefEq (mkApp2 calls entry callee) run do
      throwError "scalar call needs its directional method induction hypothesis"
    let (goal,selected) ← match cache.selections[id]? with
      | some selected => pure (goal,selected)
      | none => do
        let lookup ← mkAppM ``Sem.findMethod #[doc,target]
        let expected ← mkAppM ``Option.some #[← mkAppM ``Sem.Ir.MethodRecord.lifted #[callee]]
        let some proof ← MethodLookup.checked? doc target expected
          | throwError "callee method table disagrees with lookup"
        let type ← mkEq lookup expected
        let proof := mkExpectedPropHint proof type
        let (selected,goal) ← (← goal.define `tv_scalar_lookup type proof).intro `tv_scalar_lookup
        pure (goal,mkFVar selected)
    goal.withContext do
      let call : Call := {
        destination := destination, target := target, args := args,
        values := values, evaluated := evaluated, callee := callee, entry := entry,
        selected := selected, bound := (← mkEqRefl actual),
        encode := encode, op := op, next := next, certificate := proof}
      return (goal,call,
        {cache with
          methods := some table,bodies := cache.bodies.insert (id,bodyFn) body,
          selections := cache.selections.insert id selected})

end AchatesProof.Tv.ReferenceScalarCall
