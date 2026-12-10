import AchatesProof.Tv.ResultBoundary
import AchatesProof.Tv.ForestDescend
import AchatesProof.Tv.ValueGraph
import Lean

/-! Select actual forest occurrences for a reference result. Selection never
uses model values; removing a chosen occurrence prevents duplicate mutable
roots or constructor receivers from being manufactured by the tactic. -/
namespace AchatesProof.Tv.ResultRoots
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def list (xs : Array Expr) : MetaM Expr := mkListLit (mkConst ``Sem.Tv.LiveRoot) xs.toList

private partial def roots (xs : Expr) : MetaM (Array Expr) := do
  let xs ← reduce xs
  if xs.isAppOf ``List.nil then return #[]
  unless xs.isAppOfArity ``List.cons 3 do throwError "result forest is not a finite list"
  return #[xs.getAppArgs[1]!] ++ (← roots xs.getAppArgs[2]!)

/-- Return a permutation placing requested occurrences first, followed by
the unused occurrences. All equality checks are on raw semantic values. -/
private partial def select (available wanted : Array Expr) : MetaM (Array Expr × Expr) := do
  if wanted.isEmpty then
    let xs ← list available
    return (available,← mkAppM ``List.Perm.refl #[xs])
  let value := wanted[0]!
  let mut hit := none
  for i in [:available.size] do
    if ← isDefEq (← mkAppM ``Sem.Tv.LiveRoot.value #[available[i]!]) value then
      hit := some i
      break
  let some i := hit | throwError "reference result needs a separate live forest occurrence"
  let before := available.extract 0 i
  let after := available.extract (i+1) available.size
  let selected := available[i]!
  let (tail,permutation) ← select (before ++ after) (wanted.extract 1 wanted.size)
  let move ← mkAppOptM ``List.perm_middle
    #[some (mkConst ``Sem.Tv.LiveRoot),some selected,some (← list before),some (← list after)]
  let suffix ← mkAppM ``List.Perm.cons #[selected,permutation]
  return (#[selected] ++ tail,← mkAppM ``List.Perm.trans #[move,suffix])

/-- Scalar and void results keep exactly the original argument occurrences.
An allocation may have added other live roots; those are removed by a proved
permutation and prefix, never by pretending the whole forest is the entry. -/
def arguments (forest args : Expr) : MetaM (Expr × Expr) := do
  let original := (← inferType args).getAppArgs[2]!
  let mut values := #[]
  let mut rest ← reduce original
  repeat
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "result arguments are not a finite list"
    values := values.push rest.getAppArgs[1]!
    rest ← reduce rest.getAppArgs[2]!
  let a := (← inferType forest).getAppArgs
  let (allRoots,permutation) ← select (← roots a[6]!) values
  let selected ← list (allRoots.extract 0 values.size)
  let extras ← list (allRoots.extract values.size allRoots.size)
  let reordered ← mkAppM ``Sem.Tv.Forest.perm #[forest,permutation]
  let kept ← mkAppOptM ``Sem.Tv.Forest.prefix
    #[some a[0]!,some a[1]!,some a[2]!,some a[3]!,some a[4]!,some a[5]!,
      some selected,some extras,some reordered]
  let mapped ← mkAppM ``List.map #[mkConst ``Sem.Tv.LiveRoot.value,selected]
  let actual ← mkEqRefl mapped
  unless ← isDefEq (← inferType actual) (← mkEq mapped original) do
    throwError "selected forest has different original argument occurrences"
  let actual := mkExpectedPropHint actual (← mkEq mapped original)
  return (kept,← mkAppM ``Eq.trans #[actual,← mkEqSymm args])

/-- A result that is no root occurrence but is reached from one by its root
path takes that occurrence's place, when the root is not a building receiver
and the result is an actual reference. Its tree and separation are the
root's (`Forest.descend`). -/
private def descend? (doc raw forest : Expr) (paths : Std.HashMap Expr Expr) (typed : Option Expr) :
    MetaM (Option Expr) := do
  let some typed := typed | return none
  let some path := paths[raw.consumeMData]? <|> paths[(← reduce raw).consumeMData]? | return none
  let p := (← inferType path).getAppArgs
  let a := (← inferType forest).getAppArgs
  unless (← isDefEq p[1]! a[4]!) && (← isDefEq p[2]! a[6]!) && (← isDefEq p[5]! raw) do return none
  let building ← mkAppM ``Sem.Tv.LiveRoot.building #[p[4]!]
  unless (← reduce building).isConstOf ``Bool.false do return none
  let reference ← reduce raw
  unless reference.isAppOfArity ``Sem.Val.ref 1 do return none
  let identity ← reduce reference.appArg!
  unless identity.isAppOfArity ``Option.some 2 do return none
  let rawEq := mkExpectedPropHint (← mkEqRefl raw) (← mkEq raw (← mkAppM ``Sem.Val.ref #[identity]))
  let nonnull ← mkAppM ``Sem.Tv.call_reference_nonnull #[raw,identity.appArg!,rawEq]
  let notBuilding := mkExpectedPropHint (← mkEqRefl building) (← mkEq building (mkConst ``Bool.false))
  return some (← mkAppM ``Sem.Tv.Forest.descend
    #[forest,path,notBuilding,nonnull,typed,← ValueGraph.buildLayout doc])

/-- The selected forest contains declared arguments in their original order,
then a distinct occurrence for the reference result. Extra live roots are
dropped by a proved sublist, preserving every forest clause. -/
def shape (doc method entry heap statics raw forest slots origin args : Expr)
    (paths : Std.HashMap Expr Expr := {}) (typed : Option Expr := none) : MetaM Expr := do
  let original := (← inferType args).getAppArgs[2]!
  let mut values : Array Expr := #[]
  let mut rest ← reduce original
  repeat
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "result arguments are not a finite list"
    values := values.push rest.getAppArgs[1]!
    rest ← reduce rest.getAppArgs[2]!
  if (← reduce (← mkAppM ``Sem.isCtor #[method])).isConstOf ``Bool.true then
    values := values.extract 1 values.size
  values := values.push raw
  let mut forest := forest
  let held ← (← roots (← inferType forest).getAppArgs[6]!).anyM fun r => do
    isDefEq (← mkAppM ``Sem.Tv.LiveRoot.value #[r]) raw
  unless held do
    if let some descended ← descend? doc raw forest paths typed then forest := descended
  let a := (← inferType forest).getAppArgs
  let (allRoots,permutation) ← select (← roots a[6]!) values
  let selected ← list (allRoots.extract 0 values.size)
  let extras ← list (allRoots.extract values.size allRoots.size)
  let reordered ← mkAppM ``Sem.Tv.Forest.perm #[forest,permutation]
  let kept ← mkAppOptM ``Sem.Tv.Forest.prefix
    #[some doc,some a[1]!,some entry,some a[3]!,some heap,some statics,
      some selected,some extras,some reordered]
  let mapped ← mkAppM ``List.map #[mkConst ``Sem.Tv.LiveRoot.value,selected]
  let expected ← mkAppM ``List.append #[← mkAppM ``Sem.declaredArgs #[method,entry],
    ← mkListLit (mkConst ``Sem.Val) [raw]]
  -- Reindex through the actual entry equation rather than reducing its
  -- opaque args projection. This rewrite is local to the boundary.
  let desired ← mkEq mapped expected
  let copied := mkAppN (mkConst ``Sem.Entry.mk)
    #[original,← mkAppM ``Sem.Entry.heap #[entry],← mkAppM ``Sem.Entry.statics #[entry]]
  let concrete ← mkAppM ``List.append #[← mkAppM ``Sem.declaredArgs #[method,copied],
    ← mkListLit (mkConst ``Sem.Val) [raw]]
  let concreteEq ← mkEqRefl mapped
  unless ← isDefEq (← inferType concreteEq) (← mkEq mapped concrete) do
    throwError "selected forest has different argument or result occurrences"
  -- The explicit lemma below transports only the argument list equality.
  let valuesEq ← mkAppM ``Sem.Tv.result_values_entry_args #[method,entry,original,selected,raw,args,concreteEq]
  unless ← isDefEq (← inferType valuesEq) desired do throwError "result forest differs from its entry"
  return ← mkAppM ``Sem.Tv.shape_forest_result
    #[doc,method,entry,a[3]!,heap,statics,selected,raw,valuesEq,kept,origin,slots]

end AchatesProof.Tv.ResultRoots
