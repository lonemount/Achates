import AchatesProof.Tv.Source

/-! Membership over an explicitly prepared list tree. Each command checks one
bounded leaf or combines its immediate children's named Boolean equations.
Neither a join nor a reader enumerates the flattened list. -/
namespace AchatesProof.Tv.SourceContains
open Lean Meta

inductive Results (key : String) : List (List String) → List Bool → Prop where
  | nil : Results key [] []
  | cons {part : List String} {parts : List (List String)} {result : Bool}
      {results : List Bool} (head : part.contains key = result)
      (tail : Results key parts results) :
      Results key (part :: parts) (result :: results)

theorem contains_flatten (key : String) (parts : List (List String))
    (results : List Bool) (checked : Results key parts results) :
    parts.flatten.contains key = results.any id := by
  induction checked with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.flatten_cons, List.contains_append, List.any_cons, head, ih, id_eq]

structure Fact where
  value : Bool
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def query (source key : Expr) : MetaM Expr := mkAppM ``List.contains #[source, key]

def get (source key : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? facts (← query source key)
    | throwError "tv.contains.unprepared"
  return fact

/-- Install positive membership proved by a named producer. In particular,
semantic activation has a certificate and no source that can be enumerated. -/
theorem contains_of_member (source : List String) (key : String) (member : key ∈ source) :
    source.contains key = true := List.contains_iff_mem.mpr member

def certifyMember (source key member : Expr) : MetaM Unit := do
  let keyQuery ← query source key
  if #[keyQuery, member].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.contains.open"
  let proof ← mkAppM ``contains_of_member #[source, key, member]
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq keyQuery (toExpr true)))
  if let some fact ← ClosedMetadata.find? facts keyQuery then
    unless fact.value do throwError "tv.contains.disagrees"
    return
  ClosedMetadata.remember facts keyQuery {value := true, equation}

def prepare (source key : Expr) : MetaM Fact := do
  let keyQuery ← query source key
  if keyQuery.hasFVar || keyQuery.hasMVar || keyQuery.hasLooseBVars then
    throwError "tv.contains.open"
  if let some fact ← ClosedMetadata.find? facts keyQuery then return fact
  let .lit (.strVal _) := key | throwError "tv.contains.key"
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.contains.type"
  let (value, proof) ← match node.shape with
    | .leaf items =>
      let mut literals := []
      for item in items do
        let literal ← withTransparency .all <| whnf item
        let .lit (.strVal _) := literal | throwError "tv.contains.member"
        literals := literal :: literals
      let literal ← mkListLit (mkConst ``String) literals.reverse
      let linked ← DocumentFacts.equation node.body literal
      let congr ← withLocalDeclD `items (← inferType source) fun items => do
        mkCongrArg (← mkLambdaFVars #[items] (← query items key)) linked
      let (value, proof) ← LiteralString.contains literal key
      pure (value, ← mkEqTrans congr proof)
    | .link child =>
      let fact ← get child key
      pure (fact.value, fact.equation)
    | .join children =>
      let partType := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
      let mut parts ← mkListLit partType []
      let mut values ← mkListLit (mkConst ``Bool) []
      let mut checked := mkApp (mkConst ``Results.nil) key
      let mut value := false
      for child in children.toList.reverse do
        let fact ← get child key
        parts ← mkAppM ``List.cons #[child, parts]
        values ← mkAppM ``List.cons #[toExpr fact.value, values]
        checked ← mkAppM ``Results.cons #[fact.equation, checked]
        value := fact.value || value
      let flattened ← mkAppM ``contains_flatten #[key, parts, values, checked]
      let rhs := (← inferType flattened).getAppArgs[2]!
      pure (value, ← mkEqTrans flattened (← DocumentFacts.equation rhs (toExpr value)))
  let transported ← withLocalDeclD `items (← inferType source) fun items => do
    mkCongrArg (← mkLambdaFVars #[items] (← query items key)) node.equation
  let equation ← DocumentFacts.proof (← mkEqTrans transported proof)
  let fact := {value, equation}
  ClosedMetadata.remember facts keyQuery fact
  return fact

elab "achates_tv_contains " source:term:max key:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars source) (mkStrLit key.getString)

end AchatesProof.Tv.SourceContains
