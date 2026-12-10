import AchatesProof.Tv.Source

/-! Checked record-local rows, composed without evaluating a document-wide
flatMap. Record commands calculate only the record they name; source commands
combine its immediate record/child facts, keeping the data tree bounded too. -/
namespace AchatesProof.Tv.SourceRows
open Lean Meta

inductive Rows {α β : Type} (row : α → List β) : List α → List (List β) → Prop where
  | nil : Rows row [] []
  | cons {item : α} {items : List α} {values : List β} {rest : List (List β)}
      (head : row item = values) (tail : Rows row items rest) :
      Rows row (item :: items) (values :: rest)

theorem flatMap_rows {α β : Type} (row : α → List β)
    (items : List α) (values : List (List β)) (checked : Rows row items values) :
    items.flatMap row = values.flatten := by
  induction checked with
  | nil => rfl
  | cons head tail ih => simp only [List.flatMap_cons, List.flatten_cons, head, ih]

theorem flatMap_flatten {α β : Type} (row : α → List β) (parts : List (List α)) :
    parts.flatten.flatMap row = parts.flatMap (fun part => part.flatMap row) := by
  induction parts with
  | nil => rfl
  | cons head tail ih => simp only [List.flatten_cons, List.flatMap_append, List.flatMap_cons, ih]

inductive Empty {α : Type} : List (List α) → Prop where
  | nil : Empty []
  | cons {part : List α} {parts : List (List α)}
      (head : part = []) (tail : Empty parts) : Empty (part :: parts)

theorem flatten_empty {α : Type} (parts : List (List α)) (checked : Empty parts) :
    parts.flatten = [] := by
  induction checked with
  | nil => rfl
  | cons head tail ih => simp only [List.flatten_cons, head, List.nil_append, ih]

structure Fact where
  value : Expr
  equation : Expr
  /-- A completed compositional empty-list check; no reduction of the tree
  is needed to recognize a document with no static reads. -/
  empty : Option Expr := none

private initialize records : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private initialize sources : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def closed (e : Expr) : Bool :=
  !e.hasFVar && !e.hasMVar && !e.hasLooseBVars

private def query (source row : Expr) : MetaM Expr := mkAppM ``List.flatMap #[row, source]

def record (item row : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? records (mkApp row item)
    | throwError "tv.rows.record.unprepared"
  return fact

def find? (source row : Expr) : MetaM (Option Fact) := do
  ClosedMetadata.find? sources (← query source row)

def get (source row : Expr) : MetaM Fact := do
  let some fact ← find? source row
    | throwError "tv.rows.source.unprepared"
  return fact

/-- Install a source-level consequence of named facts, without evaluating its
mapper or enumerating records. The exact equation and optional emptiness
proof are checked by the same auxiliary-lemma path as composed rows. -/
def certify (source row value proof : Expr) (empty : Option Expr := none) : MetaM Fact := do
  let key ← query source row
  unless #[key, value, proof].all closed && empty.all closed do throwError "tv.rows.open"
  discard <| Source.getStaged source
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq key value))
  let empty ← empty.mapM fun proof => do
    let type ← whnf (← inferType value)
    unless type.isAppOfArity ``List 1 do throwError "tv.rows.type"
    let nil ← mkListLit type.appArg! []
    DocumentFacts.proof (mkExpectedPropHint proof (← mkEq value nil))
  if let some fact ← ClosedMetadata.find? sources key then
    -- A source value may be a whole-document tree. Cache consistency must
    -- not unfold that tree; preparers reuse an exact already prepared fact.
    unless fact.value == value do throwError "tv.rows.disagrees"
    return fact
  discard <| Source.prepare value
  let fact := {value, equation, empty}
  ClosedMetadata.remember sources key fact
  return fact

/-- Register a derived row only after naming its exact checked equation.
This lets selectors use an already prepared membership fact instead of
evaluating a potentially document/component-wide predicate in the mapper. -/
def certifyRecord (item row value proof : Expr) (empty : Option Expr := none) : MetaM Fact := do
  let key := mkApp row item
  unless #[key, value, proof].all closed && empty.all closed do throwError "tv.rows.open"
  let type ← mkEq key value
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof type)
  let empty ← empty.mapM fun proof => do
    let type ← whnf (← inferType value)
    unless type.isAppOfArity ``List 1 do throwError "tv.rows.type"
    let nil ← mkListLit type.appArg! []
    DocumentFacts.proof (mkExpectedPropHint proof (← mkEq value nil))
  if let some fact ← ClosedMetadata.find? records key then
    unless ← isDefEq fact.value value do throwError "tv.rows.disagrees"
    return fact
  discard <| Source.prepare value
  let fact := {value, equation, empty}
  ClosedMetadata.remember records key fact
  return fact

/-- This is the only row evaluator. The emitter invokes it for one source
record, before any source command that combines its result. -/
def prepareRecord (item row : Expr) : MetaM Fact := do
  let key := mkApp row item
  unless closed key do throwError "tv.rows.open"
  if let some fact ← ClosedMetadata.find? records key then return fact
  let result ← withTransparency .all <| Meta.reduce key
  let type ← whnf (← inferType result)
  unless type.isAppOfArity ``List 1 do throwError "tv.rows.type"
  -- This traversal is record-local. Source/part commands never enumerate a
  -- child output, even when one record contributes more than 256 rows.
  let mut rest := result
  let mut items := #[]
  while rest.isAppOfArity ``List.cons 3 do
    items := items.push rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
  unless rest.isAppOfArity ``List.nil 1 do throwError "tv.rows.record.form"
  let value ← Source.namedRecordList type.appArg! items
  let equation ← DocumentFacts.equation key value
  let empty ← if result.isAppOfArity ``List.nil 1 then
      pure (some (← DocumentFacts.equation value result))
    else pure none
  let fact := {value, equation, empty}
  ClosedMetadata.remember records key fact
  return fact

private def combine (input output row : Expr) (items values proofs : Array Expr) : MetaM Expr := do
  let mut itemsList ← mkListLit input []
  let outputList := mkApp (mkConst ``List [Level.zero]) output
  let mut valueList ← mkListLit outputList []
  let mut checked := mkAppN (mkConst ``Rows.nil) #[input, output, row]
  for i in (List.range items.size).reverse do
    checked ← mkAppM ``Rows.cons #[proofs[i]!, checked]
    itemsList ← mkAppM ``List.cons #[items[i]!, itemsList]
    valueList ← mkAppM ``List.cons #[values[i]!, valueList]
  mkAppM ``flatMap_rows #[row, itemsList, valueList, checked]

private def emptyProof (output : Expr) (facts : Array Fact) : MetaM (Option Expr) := do
  if facts.any (·.empty.isNone) then return none
  let outputList := mkApp (mkConst ``List [Level.zero]) output
  let mut parts ← mkListLit outputList []
  let mut checked := mkApp (mkConst ``Empty.nil) output
  for fact in facts.toList.reverse do
    checked ← mkAppM ``Empty.cons #[fact.empty.get!, checked]
    parts ← mkAppM ``List.cons #[fact.value, parts]
  return some (← mkAppM ``flatten_empty #[parts, checked])

/-- A node's result is a flatten over at most 256 named row lists. No
aggregate reduction is used to check the result or its provenance. -/
def prepare (source row : Expr) : MetaM Fact := do
  let key ← query source row
  unless closed key do throwError "tv.rows.open"
  if let some fact ← ClosedMetadata.find? sources key then return fact
  let node ← Source.getStaged source
  let resultType ← whnf (← inferType key)
  unless resultType.isAppOfArity ``List 1 do throwError "tv.rows.type"
  let output := resultType.appArg!
  let (value, proof, empty) ← match node.shape with
    | .link child =>
      let fact ← get child row
      pure (fact.value, fact.equation, fact.empty)
    | .leaf items =>
      let mut values := #[]
      let mut proofs := #[]
      let mut facts := #[]
      for item in items do
        let fact ← record item row
        values := values.push fact.value
        proofs := proofs.push fact.equation
        facts := facts.push fact
      let rows ← mkListLit resultType values.toList
      let value ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[rows])
      let proof ← combine node.element output row items values proofs
      pure (value, proof, ← emptyProof output facts)
    | .join children =>
      let mut values := #[]
      let mut proofs := #[]
      let mut facts := #[]
      for child in children do
        let fact ← get child row
        values := values.push fact.value
        proofs := proofs.push fact.equation
        facts := facts.push fact
      let rows ← mkListLit resultType values.toList
      let value ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[rows])
      let partType := mkApp (mkConst ``List [Level.zero]) node.element
      let partRow ← withLocalDeclD `part partType fun part => do
        mkLambdaFVars #[part] (← query part row)
      let combined ← combine partType output partRow children values proofs
      let parts ← mkListLit partType children.toList
      let reshaped ← mkAppM ``flatMap_flatten #[row, parts]
      pure (value, ← mkEqTrans reshaped combined, ← emptyProof output facts)
  let listType := mkApp (mkConst ``List [Level.zero]) node.element
  let transported ← withLocalDeclD `items listType fun items => do
    mkCongrArg (← mkLambdaFVars #[items] (← query items row)) node.equation
  let type ← mkEq key value
  let equation ← DocumentFacts.proof <| mkExpectedPropHint (← mkEqTrans transported proof) type
  let empty ← empty.mapM fun proof => do
    let nil ← mkListLit output []
    let type ← mkEq value nil
    DocumentFacts.proof (mkExpectedPropHint proof type)
  discard <| Source.prepare value
  let fact := {value, equation, empty}
  ClosedMetadata.remember sources key fact
  return fact

elab "achates_tv_row " row:term:max item:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let row ← Elab.Term.elabTerm row none
    let item ← Elab.Term.elabTerm item none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareRecord (← instantiateMVars item) (← instantiateMVars row)

elab "achates_tv_rows " row:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let row ← Elab.Term.elabTerm row none
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars source) (← instantiateMVars row)

end AchatesProof.Tv.SourceRows
