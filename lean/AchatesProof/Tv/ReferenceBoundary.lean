import AchatesProof.Tv.ReadBoundary
import AchatesProof.Array
import Lean

/-! Construct a successful unchanged-heap scalar boundary from the decoded
entry forest. Rows and values are checked against the concrete record. This
component never supplies a boundary for a changed heap or reference return. -/
namespace AchatesProof.Tv.ReferenceBoundary
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

/-- Only descriptor round trips at a scalar result are normalized. A
failed comparison remains a failure; the model continuation is never read. -/
private partial def scalarEquality (lhs rhs : Expr) : MetaM Expr := do
  if ← isDefEq lhs rhs then return ← mkEqRefl lhs
  -- A closed-tree test's recursor and the emitted exhaustive matcher have
  -- identical kernel reductions. Smart unfolding stops at their unknown
  -- discriminant; ordinary conversion checks only these scalar terms.
  if ← withOptions (fun opts => opts.setBool `smartUnfolding false) <|
      withTransparency .all <| isDefEq lhs rhs then
    return mkExpectedPropHint (← mkEqRefl lhs) (← mkEq lhs rhs)
  let left ← reduce lhs
  let right ← reduce rhs
  if left.isAppOfArity ``Option.some 2 && right.isAppOfArity ``Option.some 2 then
    let someFn ← mkAppOptM ``Option.some #[some left.getAppArgs[0]!]
    return ← mkCongrArg someFn (← scalarEquality left.appArg! right.appArg!)
  for (narrow,wide,law) in [(``Java.toByte,``Java.ofByte,``AchatesProof.Array.toByte_ofByte),
      (``Java.toShort,``Java.ofShort,``AchatesProof.Array.toShort_ofShort),
      (``Java.toChar,``Java.ofChar,``AchatesProof.Array.toChar_ofChar)] do
    if left.getAppNumArgs == 1 then
      if left.appArg!.getAppNumArgs == 1 then
        if (← isDefEq left.getAppFn (mkConst narrow)) &&
            (← isDefEq left.appArg!.getAppFn (mkConst wide)) then
          let value := left.appArg!.appArg!
          return ← mkEqTrans (← mkAppM law #[value]) (← scalarEquality value rhs)
    if right.getAppNumArgs == 1 then
      if right.appArg!.getAppNumArgs == 1 then
        if (← isDefEq right.getAppFn (mkConst narrow)) &&
            (← isDefEq right.appArg!.getAppFn (mkConst wide)) then
          let value := right.appArg!.appArg!
          return ← mkEqTrans (← scalarEquality lhs value) (← mkEqSymm (← mkAppM law #[value]))
  throwError "entry preservation is not reflexive"

/-- Library function instances reduce unchanged-heap preservation to reflexive
abstraction equalities. No local hypothesis or method proof is searched. -/
private partial def reflexive (type : Expr) : MetaM Expr := do
  let reduced ← reduce type
  if reduced.isForall then
    return ← forallTelescope reduced fun fields body => do mkLambdaFVars fields (← reflexive body)
  if reduced.isConstOf ``True then return mkConst ``True.intro
  if reduced.isAppOfArity ``And 2 then
    return ← mkAppM ``And.intro #[← reflexive reduced.getAppArgs[0]!,← reflexive reduced.getAppArgs[1]!]
  if reduced.isAppOfArity ``Eq 3 then
    return ← scalarEquality reduced.getAppArgs[1]! reduced.getAppArgs[2]!
  throwError "unsupported unchanged-heap boundary premise"

private def checkedRefl (term value : Expr) : MetaM Expr := do
  let proof ← mkEqRefl term
  unless ← isDefEq (← inferType proof) (← mkEq term value) do
    throwError "successful output differs from its declared row"
  return proof

/-- Reuse only the exact entry selection equation. The ordinary reflexive
check remains available to handwritten walks without an entry certificate. -/
def selection (doc id method : Expr) (known : Option Expr := none) : MetaM Expr := do
  let query ← mkAppM ``Sem.method #[doc,id]
  let value ← mkAppM ``Option.some #[method]
  if let some proof := known then
    unless ← isDefEq (← inferType proof) (← mkEq query value) do
      throwError "entry selection has a different method"
    return proof
  checkedRefl query value

/-- This is invoked only at an explicit successful terminal, after the node
walk has exposed its actual semantic return and its actual model value. -/
def build (doc method rel out model forest args : Expr)
    (selected : Option Expr := none) : MetaM Expr := do
  unless rel.isAppOfArity ``Sem.Tv.Reference.ResultRel 6 do
    throwError "missing successful output relation"
  let r := rel.getAppArgs
  let f := r[0]!
  let inst := r[1]!
  let entry := r[5]!
  let empty ← mkListLit (mkConst ``Nat) []
  unless ← isDefEq r[4]! empty do throwError "written-parameter boundary not supplied"
  let hc ← mkAppM ``Sem.isCtor #[method]
  unless (← reduce hc).isConstOf ``Bool.false do throwError "constructor output boundary not supplied"
  let out ← reduce out
  unless out.isAppOfArity ``Sem.Out.fine 2 do throwError "successful output is stuck"
  let tuple ← reduce out.appArg!
  let tail ← reduce tuple.getAppArgs[3]!
  let heap := tuple.getAppArgs[2]!
  let statics := tail.getAppArgs[2]!
  let returned ← reduce tail.getAppArgs[3]!
  unless ← isDefEq heap (← mkAppM ``Sem.Entry.heap #[entry]) do
    throwError "changed heap requires its updated root boundary"
  unless ← isDefEq statics (← mkAppM ``Sem.Entry.statics #[entry]) do
    throwError "changed statics require their preservation boundary"
  let roots := (← inferType forest).getAppArgs.back!
  let values ← mkAppM ``List.map #[mkConst ``Sem.Tv.LiveRoot.value,roots]
  let argType ← mkEq values (← mkAppM ``Sem.Entry.args #[entry])
  let hargs ← mkAppM ``Eq.symm #[args]
  unless ← isDefEq (← inferType hargs) argType do
    throwError "entry forest omits an argument occurrence"
  let hm ← selection doc r[3]! method selected
  let unchanged ← mkAppOptM ``Sem.Fn.unchangedAt
    #[some f,some inst,some doc,some method,some entry,some heap,some empty,some (mkNatLit 0)]
  let unchanged ← reflexive unchanged
  let ret ← mkAppM ``Sem.Ir.Ret.ty #[← mkAppM ``Sem.Ir.Method.ret #[method]]
  if returned.isAppOf ``Option.none then
    let rows ← mkAppOptM ``Sem.AbsRes.agrees
      #[some (← inferType model),some (← mkAppOptM ``Sem.Fn.resultAbs #[some f,some inst]),
        some doc,some heap,some (← mkListLit (mkConst ``Sem.Component) []),some model]
    return mkAppN (mkConst ``Sem.Tv.resultRel_entry_void)
      #[f,inst,doc,method,entry,roots,model,hm,← mkEqRefl hc,← checkedRefl ret (mkConst ``Sem.Ty.V),
        hargs,forest,← reflexive rows,unchanged]
  unless returned.isAppOfArity ``Option.some 2 do throwError "invalid semantic return"
  let value ← reduce returned.appArg!
  unless value.getAppFn.constName! ∈ [``Sem.Val.int,``Sem.Val.long,``Sem.Val.bool,
      ``Sem.Val.byte,``Sem.Val.short,``Sem.Val.char] do
    throwError "reference result requires its fresh-root boundary"
  let components ← mkAppM ``Sem.components #[method,empty,entry,returned]
  let rows ← reduce components
  unless rows.isAppOfArity ``Option.some 2 do throwError "return has no descriptor row"
  let rows := rows.appArg!
  let agrees ← mkAppOptM ``Sem.AbsRes.agrees
    #[some (← inferType model),some (← mkAppOptM ``Sem.Fn.resultAbs #[some f,some inst]),
      some doc,some heap,some rows,some model]
  -- A single scalar row has only existential metadata and a reflexive
  -- abstraction equation. Supply those exact witnesses, never simplify the
  -- rest of the method or enumerate values of its arguments.
  let retRecord ← mkAppM ``Sem.Ir.Method.ret #[method]
  let nullable ← mkAppM ``Sem.Ir.Ret.nullable #[retRecord]
  let agreesProof ← mkFreshExprMVar agrees
  let witnesses := #[ret,nullable,value]
  let mut goal := agreesProof.mvarId!
  for witness in witnesses do
    let type ← reduce (← goal.getType)
    unless type.isAppOfArity ``Exists 2 do throwError "scalar output has a different result carrier"
    let predicate := type.getAppArgs[1]!
    let next ← mkFreshExprMVar (← instantiateLambda predicate #[witness])
    goal.assign (← mkAppOptM ``Exists.intro
      #[some type.getAppArgs[0]!,some predicate,some witness,some next])
    goal := next.mvarId!
  goal.assign (← reflexive (← goal.getType))
  let scalar ← mkAppM ``Sem.Tv.scalarValue #[value]
  let scalar ← mkAppM ``Sem.Tv.scalar_noReach #[heap,value,← mkEqRefl scalar]
  let proof := mkAppN (mkConst ``Sem.Tv.resultRel_entry_scalar)
    #[f,inst,doc,method,entry,roots,value,model,hm,← mkEqRefl hc,hargs,
      forest,← mkEqRefl components,← instantiateMVars agreesProof,unchanged,scalar]
  unless ← isDefEq (← inferType proof) (mkApp2 rel out model) do
    throwError "successful scalar boundary does not match the current result"
  return proof

end AchatesProof.Tv.ReferenceBoundary
