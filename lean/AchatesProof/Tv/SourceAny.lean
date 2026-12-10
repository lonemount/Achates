import AchatesProof.Tv.Source

/-! Boolean predicates over one bounded source node. Joins consume named
child results; a missing child never triggers a recursive traversal. -/
namespace AchatesProof.Tv.SourceAny
open Lean Meta

inductive Results {α : Type} (predicate : α → Bool) :
    List (List α) → List Bool → Prop where
  | nil : Results predicate [] []
  | cons {part : List α} {parts : List (List α)} {result : Bool} {results : List Bool}
      (head : part.any predicate = result) (tail : Results predicate parts results) :
      Results predicate (part :: parts) (result :: results)

theorem any_flatten {α : Type} (predicate : α → Bool)
    (parts : List (List α)) (results : List Bool) (checked : Results predicate parts results) :
    parts.flatten.any predicate = results.any id := by
  induction checked with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.flatten_cons, List.any_append, List.any_cons, head, ih, id_eq]

structure Fact where
  value : Bool
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def query (source predicate : Expr) : MetaM Expr := mkAppM ``List.any #[source, predicate]

def get (source predicate : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? facts (← query source predicate)
    | throwError "tv.any.unprepared"
  return fact

theorem any_of_find {α : Type} {source : List α} {predicate : α → Bool} {selected : Option α}
    (check : source.find? predicate = selected) : source.any predicate = selected.isSome := by
  rw [← List.isSome_find?, check]

def prepareFromFind (source predicate result equation : Expr) : MetaM Unit := do
  let key ← query source predicate
  if (← ClosedMetadata.find? facts key).isSome then return
  let value := result.isAppOfArity ``Option.some 2
  let proof ← mkAppM ``any_of_find #[equation]
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq key (toExpr value)))
  ClosedMetadata.remember facts key {value, equation}

def prepare (source predicate : Expr) : MetaM Fact := do
  let key ← query source predicate
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.any.open"
  if let some fact ← ClosedMetadata.find? facts key then return fact
  let node ← Source.getStaged source
  let (value, proof) ← match node.shape with
    | .leaf _ =>
      let reduced ← withTransparency .all <| Meta.reduce (← query node.body predicate)
      unless reduced.isConstOf ``Bool.true || reduced.isConstOf ``Bool.false do
        throwError "tv.any.result"
      let value := reduced.isConstOf ``Bool.true
      pure (value, ← DocumentFacts.equation (← query node.body predicate) (toExpr value))
    | .link child =>
      let fact ← get child predicate
      pure (fact.value, fact.equation)
    | .join children =>
      let partType := mkApp (mkConst ``List [Level.zero]) node.element
      let mut parts ← mkListLit partType []
      let mut values ← mkListLit (mkConst ``Bool) []
      let mut checked := mkAppN (mkConst ``Results.nil) #[node.element, predicate]
      let mut value := false
      for child in children.toList.reverse do
        let fact ← get child predicate
        parts ← mkAppM ``List.cons #[child, parts]
        values ← mkAppM ``List.cons #[toExpr fact.value, values]
        checked ← mkAppM ``Results.cons #[fact.equation, checked]
        value := fact.value || value
      let flattened ← mkAppM ``any_flatten #[predicate, parts, values, checked]
      let rhs := (← inferType flattened).getAppArgs[2]!
      pure (value, ← mkEqTrans flattened (← DocumentFacts.equation rhs (toExpr value)))
  let transported ← withLocalDeclD `items (← inferType source) fun items => do
    mkCongrArg (← mkLambdaFVars #[items] (← query items predicate)) node.equation
  let equation ← DocumentFacts.proof (← mkEqTrans transported proof)
  let fact := {value, equation}
  ClosedMetadata.remember facts key fact
  return fact

elab "achates_tv_any " source:term:max predicate:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let predicate ← Elab.Term.elabTerm predicate none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars source) (← instantiateMVars predicate)

end AchatesProof.Tv.SourceAny
