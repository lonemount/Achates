import AchatesProof.Tv.SourceOrder

/-! A first-match query is prepared one source node at a time. A join uses
only the already checked results of its immediate children. In particular,
duplicate ids and a refused method preceding a lifted method keep their
ordinary List.find? meaning. -/
namespace AchatesProof.Tv.SourceSelect
open Lean Meta

inductive Results {α : Type} (predicate : α → Bool) :
    List (List α) → List (Option α) → Prop where
  | nil : Results predicate [] []
  | cons {part : List α} {parts : List (List α)} {result : Option α}
      {results : List (Option α)} (head : part.find? predicate = result)
      (tail : Results predicate parts results) :
      Results predicate (part :: parts) (result :: results)

theorem find_flatten {α : Type} (predicate : α → Bool)
    (parts : List (List α)) (results : List (Option α))
    (checked : Results predicate parts results) :
    parts.flatten.find? predicate = results.findSome? id := by
  induction checked with
  | nil => rfl
  | @cons part parts result results head tail ih =>
    simp only [List.flatten_cons, List.find?_append, List.findSome?_cons, head]
    cases result <;> simp_all

private def methodKey (record : Sem.Ir.MethodRecord) : Option String := some record.id
private def classKey (record : Sem.Ir.Class) : Option String := some record.name

def keyPredicate {α : Type} (project : α → Option String) (key : String) (record : α) : Bool :=
  (project record).any (· == key)

def methodPredicate (id : String) : Sem.Ir.MethodRecord → Bool := keyPredicate methodKey id
def classPredicate (name : String) : Sem.Ir.Class → Bool := keyPredicate classKey name

private theorem find_hit {α : Type} (test : α → Bool) (head : α) (tail : List α)
    (checked : test head = true) : (head :: tail).find? test = some head := by
  simp [checked]

private theorem find_miss {α : Type} (test : α → Bool) (head : α) (tail : List α)
    (result : Option α) (checked : test head = false) (rest : tail.find? test = result) :
    (head :: tail).find? test = result := by
  simp [checked, rest]

structure Fact where
  value : Expr
  equation : Expr
  deriving Inhabited

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def query (source predicate : Expr) : MetaM Expr :=
  mkAppM ``List.find? #[predicate, source]

/-- Explicit unordered sources have first-match semantics even with duplicate
keys. Check predicates on individual records, then assemble their result. -/
private def prepareLeaf (node : Source.Node) (predicate : Expr) (items : Array Expr) :
    MetaM (Expr × Expr) := do
  let mut skipped := #[]
  let mut tail ← mkListLit node.element []
  let mut value ← mkAppOptM ``Option.none #[some node.element]
  let mut proof ← mkEqRefl value
  for i in [:items.size] do
    let head := items[i]!
    let test := mkApp predicate head
    let checked ← withTransparency .all <| whnf test
    if checked.isConstOf ``Bool.true then
      tail ← mkListLit node.element (items.extract i items.size).toList
      value ← mkAppM ``Option.some #[head]
      let rest ← mkListLit node.element (items.extract (i + 1) items.size).toList
      proof := mkAppN (mkConst ``find_hit) #[node.element, predicate, head, rest,
        ← DocumentFacts.equation test checked]
      break
    unless checked.isConstOf ``Bool.false do throwError "tv.select.result"
    skipped := skipped.push (head, ← DocumentFacts.equation test checked)
  for (head, checked) in skipped.reverse do
    proof := mkAppN (mkConst ``find_miss) #[node.element, predicate, head, tail, value,
      checked, proof]
    tail ← mkAppM ``List.cons #[head, tail]
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq (← query node.body predicate) value))
  return (value, equation)

def find? (source predicate : Expr) : MetaM (Option Fact) := do
  ClosedMetadata.find? facts (← query source predicate)

def get (source predicate : Expr) : MetaM Fact := do
  let some fact ← find? source predicate
    | throwError "tv.select.unprepared"
  return fact

private def sourceNode (source : Expr) : CoreM Source.Node := do
  if let some node ← Source.findWriter? source then return node
  Source.get source

/-- No recursive call: the explicit command schedule prepares children.
All reductions are over a bounded literal or a bounded list of results. -/
def prepare (source predicate : Expr) : MetaM Fact := do
  let key ← query source predicate
  if #[key, predicate].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.select.open"
  if let some fact ← ClosedMetadata.find? facts key then return fact
  let node ← sourceNode source
  let (value, proof) ← match node.shape with
    | .leaf items => prepareLeaf node predicate items
    | .link child =>
      let fact ← get child predicate
      pure (fact.value, fact.equation)
    | .join children =>
      let optionType := mkApp (mkConst ``Option [Level.zero]) node.element
      let partType := mkApp (mkConst ``List [Level.zero]) node.element
      let mut parts ← mkListLit partType []
      let mut results ← mkListLit optionType []
      let mut checked := mkAppN (mkConst ``Results.nil) #[node.element, predicate]
      let mut value ← mkAppOptM ``Option.none #[some node.element]
      for i in (List.range children.size).reverse do
        let fact ← get children[i]! predicate
        checked ← mkAppM ``Results.cons #[fact.equation, checked]
        parts ← mkAppM ``List.cons #[children[i]!, parts]
        results ← mkAppM ``List.cons #[fact.value, results]
        if fact.value.isAppOfArity ``Option.some 2 then value := fact.value
      let flattened ← mkAppM ``find_flatten #[predicate, parts, results, checked]
      let identity ← withLocalDeclD `result optionType fun result => mkLambdaFVars #[result] result
      let chosen ← mkAppM ``List.findSome? #[identity, results]
      let reduced ← DocumentFacts.equation chosen value
      pure (value, ← mkEqTrans flattened reduced)
  let listType := mkApp (mkConst ``List [Level.zero]) node.element
  let transported ← withLocalDeclD `items listType fun items => do
    mkCongrArg (← mkLambdaFVars #[items] (← query items predicate)) node.equation
  let equation ← DocumentFacts.proof (← mkEqTrans transported proof)
  let fact := {value, equation}
  ClosedMetadata.remember facts key fact
  return fact

/-- The id predicate is shared exactly by preparation and its readers. -/
def predicate (element : Expr) (id : Expr) : MetaM Expr := do
  if element == mkConst ``Sem.Ir.MethodRecord then return mkApp (mkConst ``methodPredicate) id
  if element == mkConst ``Sem.Ir.Class then return mkApp (mkConst ``classPredicate) id
  throwError "tv.select.type"

def prepareOrdered (source predicate : Expr) (wanted : SourceOrder.Key) (keyOfHit : Expr) :
    MetaM Fact := do
  let key ← query source predicate
  if let some fact ← ClosedMetadata.find? facts key then return fact
  let project ← SourceOrder.projection source
  let (value, proof) ← SourceOrder.select project source predicate wanted keyOfHit
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq key value))
  let fact := {value, equation}
  ClosedMetadata.remember facts key fact
  return fact

elab "achates_tv_select_ordered " source:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let source ← instantiateMVars source
    let node ← Source.getStaged source
    let id := id.getString
    let predicate ← predicate node.element (mkStrLit id)
    let project ← SourceOrder.projection source
    let keyOfHit ← mkAppM ``SourceOrder.single_hit #[project.appArg!, mkStrLit id]
    discard <| prepareOrdered source predicate [id] keyOfHit

elab "achates_tv_select " source:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let source ← instantiateMVars source
    let node ← sourceNode source
    discard <| prepare source (← predicate node.element (mkStrLit id.getString))

end AchatesProof.Tv.SourceSelect
