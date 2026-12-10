import AchatesProof.Tv.Source

/-! Ordered predicates over a bounded source node. Leaves check their own
records; joins require named child facts. The filtered result is another
bounded source tree, so consumers never need to flatten it to inspect it. -/
namespace AchatesProof.Tv.SourcePredicate
open Lean Meta

inductive Results {α : Type} (predicate : α → Bool) :
    List (List α) → List Bool → List (List α) → Prop where
  | nil : Results predicate [] [] []
  | cons {part : List α} {parts : List (List α)} {result : Bool}
      {results : List Bool} {kept : List α} {kepts : List (List α)}
      (all : part.all predicate = result) (filtered : part.filter predicate = kept)
      (tail : Results predicate parts results kepts) :
      Results predicate (part :: parts) (result :: results) (kept :: kepts)

theorem all_flatten {α : Type} (predicate : α → Bool)
    (parts : List (List α)) (results : List Bool) (kepts : List (List α))
    (checked : Results predicate parts results kepts) :
    parts.flatten.all predicate = results.all id := by
  induction checked with
  | nil => rfl
  | cons all _ _ ih =>
    simp only [List.flatten_cons, List.all_append, List.all_cons, all, ih, id_eq]

theorem filter_flatten {α : Type} (predicate : α → Bool)
    (parts : List (List α)) (results : List Bool) (kepts : List (List α))
    (checked : Results predicate parts results kepts) :
    parts.flatten.filter predicate = kepts.flatten := by
  induction checked with
  | nil => rfl
  | cons _ filtered _ ih =>
    simp only [List.flatten_cons, List.filter_append, filtered, ih]

theorem all_cons {α : Type} (predicate : α → Bool) (head : α) (tail : List α)
    (yes rest : Bool) (checked : predicate head = yes) (remaining : tail.all predicate = rest) :
    (head :: tail).all predicate = (yes && rest) := by
  simp only [List.all_cons, checked, remaining]

theorem filter_cons {α : Type} (predicate : α → Bool) (head : α) (tail kept : List α)
    (yes : Bool) (checked : predicate head = yes) (remaining : tail.filter predicate = kept) :
    (head :: tail).filter predicate = if yes then head :: kept else kept := by
  simp only [List.filter_cons, checked, remaining]

/-- One leaf certificate carries the checked result of each row. Its
    intermediate suffixes are terms inside the final two proofs. -/
private inductive Rows {α : Type} (predicate : α → Bool) : List α → Bool → List α → Prop where
  | nil : Rows predicate [] true []
  | keep {item : α} {items kept : List α} {all : Bool}
      (checked : predicate item = true) (rest : Rows predicate items all kept) :
      Rows predicate (item :: items) all (item :: kept)
  | drop {item : α} {items kept : List α} {all : Bool}
      (checked : predicate item = false) (rest : Rows predicate items all kept) :
      Rows predicate (item :: items) false kept

private theorem rows_all {α : Type} {predicate : α → Bool} {items kept : List α} {all : Bool}
    (checked : Rows predicate items all kept) : items.all predicate = all := by
  induction checked with
  | nil => rfl
  | keep head _ ih => simp only [List.all_cons, head, ih, Bool.true_and]
  | drop head _ _ => simp only [List.all_cons, head, Bool.false_and]

private theorem rows_filter {α : Type} {predicate : α → Bool} {items kept : List α} {all : Bool}
    (checked : Rows predicate items all kept) : items.filter predicate = kept := by
  induction checked with
  | nil => rfl
  | keep head _ ih => simp [head, ih]
  | drop head _ ih => simp [head, ih]

structure Fact where
  all : Bool
  allEquation : Expr
  filtered : Expr
  filterEquation : Expr

structure AllFact where
  all : Bool
  allEquation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private initialize allFacts : EnvExtension (ClosedMetadata.Cache AllFact) ←
  ClosedMetadata.register AllFact

private def key (source predicate : Expr) : MetaM Expr :=
  mkAppM ``List.all #[source, predicate]

def find? (source predicate : Expr) : MetaM (Option Fact) := do
  ClosedMetadata.find? facts (← key source predicate)

def get (source predicate : Expr) : MetaM Fact := do
  let some fact ← find? source predicate
    | throwError "tv.predicate.unprepared"
  return fact

def getAll (source predicate : Expr) : MetaM AllFact := do
  let query ← key source predicate
  if let some fact ← ClosedMetadata.find? allFacts query then return fact
  let fact ← get source predicate
  return {all := fact.all, allEquation := fact.allEquation}

/-- Register a checked whole-source equation from a prepared index. -/
def rememberAll (source predicate : Expr) (all : Bool) (proof : Expr) : MetaM Unit := do
  let query ← key source predicate
  let expected ← mkEq query (toExpr all)
  let checked ← DocumentFacts.proof (mkExpectedPropHint proof expected)
  ClosedMetadata.remember allFacts query {all, allEquation := checked}

/-- The caller's row reader must check only that record and its prepared
dependencies. It is never called for a link or a join. -/
def prepare (source predicate : Expr) (read : Expr → MetaM (Expr × Expr)) : MetaM Fact := do
  let query ← key source predicate
  if query.hasFVar || query.hasMVar || query.hasLooseBVars then throwError "tv.predicate.open"
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let node ← Source.getStaged source
  let (all, allEquation, filtered, filterEquation) ← match node.shape with
    | .leaf items =>
      let mut checkedRows : Array (Expr × Bool × Expr) := #[]
      for item in items do
        let (value, checked) ← read (mkApp predicate item)
        unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do
          throwError "tv.predicate.result"
        checkedRows := checkedRows.push (item, value.isConstOf ``Bool.true, checked)
      let mut rest ← mkListLit node.element []
      let mut kept := rest
      let mut all := true
      let mut certificate := mkAppN (mkConst ``Rows.nil) #[node.element, predicate]
      for (item, yes, checked) in checkedRows.reverse do
        let step := if yes then ``Rows.keep else ``Rows.drop
        certificate := mkAppN (mkConst step)
          #[node.element, predicate, item, rest, kept, toExpr all, checked, certificate]
        if yes then kept ← mkAppM ``List.cons #[item, kept]
        all := yes && all
        rest ← mkAppM ``List.cons #[item, rest]
      let allEquation := mkAppN (mkConst ``rows_all)
        #[node.element, predicate, rest, kept, toExpr all, certificate]
      let filterEquation := mkAppN (mkConst ``rows_filter)
        #[node.element, predicate, rest, kept, toExpr all, certificate]
      let filtered ← DocumentFacts.namedValue kept
      pure (all, allEquation, filtered, filterEquation)
    | .link child =>
      let fact ← get child predicate
      pure (fact.all, fact.allEquation, fact.filtered, fact.filterEquation)
    | .join children =>
      let partType := mkApp (mkConst ``List [Level.zero]) node.element
      let mut parts ← mkListLit partType []
      let mut results ← mkListLit (mkConst ``Bool) []
      let mut kepts ← mkListLit partType []
      let mut checked := mkAppN (mkConst ``Results.nil) #[node.element, predicate]
      let mut all := true
      for child in children.toList.reverse do
        let fact ← get child predicate
        parts ← mkAppM ``List.cons #[child, parts]
        results ← mkAppM ``List.cons #[toExpr fact.all, results]
        kepts ← mkAppM ``List.cons #[fact.filtered, kepts]
        checked ← mkAppM ``Results.cons #[fact.allEquation, fact.filterEquation, checked]
        all := fact.all && all
      let allStep ← mkAppM ``all_flatten #[predicate, parts, results, kepts, checked]
      let rhs := (← inferType allStep).getAppArgs[2]!
      let allEquation ← DocumentFacts.proof (← mkEqTrans allStep
        (← DocumentFacts.equation rhs (toExpr all)))
      let filterEquation ← mkAppM ``filter_flatten #[predicate, parts, results, kepts, checked]
      let filtered ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[kepts])
      pure (all, allEquation, filtered, filterEquation)
  let allTransport ← withLocalDeclD `items (← inferType source) fun items => do
    mkCongrArg (← mkLambdaFVars #[items] (← key items predicate)) node.equation
  let filterTransport ← mkCongrArg (← mkAppM ``List.filter #[predicate]) node.equation
  let allEquation ← DocumentFacts.proof (mkExpectedPropHint
    (← mkEqTrans allTransport allEquation) (← mkEq query (toExpr all)))
  let filterEquation ← DocumentFacts.proof (mkExpectedPropHint
    (← mkEqTrans filterTransport filterEquation)
    (← mkEq (← mkAppM ``List.filter #[predicate, source]) filtered))
  discard <| Source.prepare filtered
  let fact := {all, allEquation, filtered, filterEquation}
  ClosedMetadata.remember facts query fact
  return fact

/-- Install the fact of an equal checked view under the original source. -/
def transport (source predicate equality : Expr) (fact : Fact) : MetaM Fact := do
  let query ← key source predicate
  if let some saved ← ClosedMetadata.find? facts query then return saved
  let allTransport ← withLocalDeclD `items (← inferType source) fun items => do
    mkCongrArg (← mkLambdaFVars #[items] (← key items predicate)) equality
  let filterTransport ← mkCongrArg (← mkAppM ``List.filter #[predicate]) equality
  let allEquation ← DocumentFacts.proof (mkExpectedPropHint
    (← mkEqTrans allTransport fact.allEquation) (← mkEq query (toExpr fact.all)))
  let filterEquation ← DocumentFacts.proof (mkExpectedPropHint
    (← mkEqTrans filterTransport fact.filterEquation)
    (← mkEq (← mkAppM ``List.filter #[predicate, source]) fact.filtered))
  let transported := {fact with allEquation, filterEquation}
  ClosedMetadata.remember facts query transported
  return transported

end AchatesProof.Tv.SourcePredicate
