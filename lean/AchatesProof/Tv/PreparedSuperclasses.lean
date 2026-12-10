import AchatesProof.Tv.SourceAny
import AchatesProof.Tv.CheckedNameSet

/-! A shared superclass index. Writer leaves update the ordered set.
Writer joins certify the concatenation of the already checked updates. -/
namespace AchatesProof.Tv.PreparedSuperclasses
open Lean Meta
open Sem.Ir (Class)

def predicate (name : String) (c : Class) : Bool := c.super == name

open CheckedNameSet (Names empty initial contains)

private def Transition (before after : Names) (part : List Class) : Prop :=
  ∀ name, contains after name = (contains before name || part.any (predicate name))

private theorem nil (s : Names) : Transition s s [] := by
  intro name
  simp

private theorem cons (before mid after : Names) (c : Class) (part : List Class)
    (wf : before.WF) (update : CheckedNameSet.insert before c.super = mid)
    (rest : Transition mid after part) : Transition before after (c :: part) := by
  intro name
  rw [rest, CheckedNameSet.contains_insert before mid c.super name wf update]
  simp only [predicate, List.any_cons]
  cases contains before name <;> cases (c.super == name) <;> rfl

private inductive Transitions : Names → Names → List (List Class) → Prop where
  | nil (s : Names) : Transitions s s []
  | cons {before mid after : Names} {part : List Class} {parts : List (List Class)}
      (head : Transition before mid part) (tail : Transitions mid after parts) :
      Transitions before after (part :: parts)

private theorem flatten (before after : Names) (parts : List (List Class))
    (checked : Transitions before after parts) : Transition before after parts.flatten := by
  induction checked with
  | nil => exact nil _
  | cons head tail ih =>
    intro name
    rw [ih name, head name]
    simp only [List.flatten_cons, List.any_append, Bool.or_assoc]

private theorem read (after : Names) (part : List Class) (name : String) (hasChild : Bool)
    (checked : Transition empty after part) (lookup : contains after name = hasChild) :
    part.any (predicate name) = hasChild := by
  rw [checked] at lookup
  simpa using lookup

private structure Fact where
  part : Expr
  before : CheckedNameSet.State
  after : CheckedNameSet.State
  transition : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private initialize slices : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

def sliceWidth : Nat := 8

private def sliceKey (source : Expr) (first : Nat) : MetaM Expr :=
  mkAppM ``Prod.mk #[source, mkNatLit first]

private def getSlice (source : Expr) (first : Nat) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? slices (← sliceKey source first)
    | throwError "tv.super.index.slice.unprepared"
  return fact

private def get (source : Expr) : CoreM Fact := do
  let some fact ← ClosedMetadata.find? facts source
    | throwError "tv.super.index.unprepared"
  return fact

private def leaf (before : CheckedNameSet.State) (classes : Array Expr) : MetaM Fact := do
  let mut rows := #[]
  let mut after := before
  for c in classes do
    let (next, equation) ← CheckedNameSet.append after (mkApp (mkConst ``Sem.Ir.Class.super) c)
    rows := rows.push (c, after, next, equation)
    after := next
  let mut rest ← mkListLit (mkConst ``Class) []
  let mut transition := mkApp (mkConst ``nil) after.value
  for (c, start, next, equation) in rows.reverse do
    transition := mkAppN (mkConst ``cons)
      #[start.value, next.value, after.value, c, rest, start.wf, equation, transition]
    rest ← mkAppM ``List.cons #[c, rest]
  let part ← DocumentFacts.namedValue rest
  transition ← DocumentFacts.proof (mkExpectedPropHint transition
    (mkApp3 (mkConst ``Transition) before.value after.value part))
  return {part, before, after, transition}

private def join (children : Array Fact) : MetaM Fact := do
  let some last := children.back? | return ← leaf initial #[]
  let after := last.after
  let mut before := after
  let mut parts ← mkListLit (mkApp (mkConst ``List [Level.zero]) (mkConst ``Class)) []
  let mut checked := mkApp (mkConst ``Transitions.nil) after.value
  for fact in children.reverse do
    unless before.value == fact.after.value do throwError "tv.super.index.discontinuous"
    checked := mkAppN (mkConst ``Transitions.cons) #[fact.before.value, before.value,
      after.value, fact.part, parts, fact.transition, checked]
    parts ← mkAppM ``List.cons #[fact.part, parts]
    before := fact.before
  let part ← mkAppM ``List.flatten #[parts]
  let transition := mkAppN (mkConst ``flatten) #[before.value, after.value, parts, checked]
  return {part, before, after, transition}

def prepareSlice (source : Expr) (first : Nat) (previous : Option Expr) : MetaM Unit := do
  let node ← Source.getStaged source
  unless node.element.isConstOf ``Class do throwError "tv.super.index.type"
  let .leaf items := node.shape | throwError "tv.super.index.slice.leaf"
  unless first % sliceWidth == 0 && (first < items.size || first == 0) do
    throwError "tv.super.index.slice.bound"
  let query ← sliceKey source first
  if (← ClosedMetadata.find? slices query).isSome then return
  let before ← if first == 0 then
    match previous with
    | none => pure initial
    | some prior => pure (← get prior).after
  else do
    if previous.isSome then throwError "tv.super.index.slice.previous"
    pure (← getSlice source (first - sliceWidth)).after
  let fact ← leaf before (items.extract first (first + sliceWidth))
  ClosedMetadata.remember slices query fact

def prepare (source : Expr) : MetaM Unit := do
  if (← ClosedMetadata.find? facts source).isSome then return
  let node ← Source.getStaged source
  unless node.element.isConstOf ``Class do throwError "tv.super.index.type"
  let fact ← match node.shape with
    | .leaf items =>
      if items.isEmpty then
        if let some fact ← ClosedMetadata.find? slices (← sliceKey source 0) then pure fact
        else leaf initial #[]
      else do
        let mut parts := #[]
        for first in [:items.size:sliceWidth] do
          parts := parts.push (← getSlice source first)
        join parts
    | .link child => get child
    | .join children => join (← children.mapM fun child => get child)
  let fn ← withLocalDeclD `part (← inferType source) fun part => do
    mkLambdaFVars #[part] (mkApp3 (mkConst ``Transition) fact.before.value fact.after.value part)
  let equality ← mkCongrArg fn node.equation
  let expected := mkApp3 (mkConst ``Transition) fact.before.value fact.after.value node.body
  let proof ← mkEqMP (← mkEqSymm equality) (mkExpectedPropHint fact.transition expected)
  let transition ← DocumentFacts.proof proof
  ClosedMetadata.remember facts source {fact with part := source, transition}

private initialize reads : EnvExtension (ClosedMetadata.Cache SourceAny.Fact) ←
  ClosedMetadata.register SourceAny.Fact

def children? (source name : Expr) : MetaM (Option SourceAny.Fact) := do
  let test := mkApp (mkConst ``predicate) name
  let query ← mkAppM ``List.any #[source, test]
  if let some fact ← ClosedMetadata.find? reads query then return some fact
  let some fact ← ClosedMetadata.find? facts source | return none
  unless fact.before.value == initial.value do throwError "tv.super.index.root"
  let (value, checked) ← CheckedNameSet.lookup fact.after name
  let equation ← DocumentFacts.proof (mkAppN (mkConst ``read)
    #[fact.after.value, source, name, toExpr value, fact.transition, checked])
  let result := {value, equation}
  ClosedMetadata.remember reads query result
  return some result

private def elaborateSlice (source : Syntax) (first : Nat) (prior : Option Syntax) :
    Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let prior ← prior.mapM fun part => Elab.Term.elabTerm part none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareSlice (← instantiateMVars source) first (← prior.mapM instantiateMVars)

elab "achates_tv_super_slice " source:term:max first:num : command =>
  elaborateSlice source first.getNat none

elab "achates_tv_super_slice_after " source:term:max first:num prior:term:max : command =>
  elaborateSlice source first.getNat (some prior)

elab "achates_tv_super_index " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepare (← instantiateMVars source)

end AchatesProof.Tv.PreparedSuperclasses
