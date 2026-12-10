import AchatesProof.Tv.PreparedSuperclasses
import AchatesProof.Tv.SourceSelect
import AchatesProof.Tv.ExpectedWords

/-! Word-search class facts and fuel are assembled from bounded sources.
Lookup remains first-match; superclass presence is independent of lookup.
The additive weight has no initial one until the final fuel equation. -/
namespace AchatesProof.Tv.PreparedClassWords
open Lean Meta

abbrev superPredicate := PreparedSuperclasses.predicate

def children (source name : Expr) : MetaM SourceAny.Fact := do
  if let some fact ← PreparedSuperclasses.children? source name then return fact
  SourceAny.get source (mkApp (mkConst ``superPredicate) name)

inductive Weights : List (List Sem.Ir.Class) → List Nat → Prop where
  | nil : Weights [] []
  | cons {part : List Sem.Ir.Class} {parts : List (List Sem.Ir.Class)} {size : Nat}
      {sizes : List Nat} (head : Sem.Tv.ExpectedWords.classWeight part = size)
      (tail : Weights parts sizes) : Weights (part :: parts) (size :: sizes)

theorem weight_flatten (parts : List (List Sem.Ir.Class)) (sizes : List Nat)
    (checked : Weights parts sizes) :
    Sem.Tv.ExpectedWords.classWeight parts.flatten = sizes.sum := by
  induction checked with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.flatten_cons, Sem.Tv.ExpectedWords.classWeight_append,
      List.sum_cons, head, ih]

theorem fuel_of_lengths (doc : Sem.Ir.Doc) (seeds : List String)
    (seedCount count weight : Nat) (seedLength : seeds.length = seedCount)
    (classLength : doc.classes.length = count)
    (classWeight : Sem.Tv.ExpectedWords.classWeight doc.classes = weight) :
    Sem.wordsClosureFuel doc seeds = seedCount + count + (1 + weight) := by
  rw [Sem.Tv.ExpectedWords.fuel_of_facts doc seeds count weight classLength classWeight,
    seedLength]

structure Weight where
  size : Nat
  value : Expr
  equation : Expr

private initialize weights : EnvExtension (ClosedMetadata.Cache Weight) ←
  ClosedMetadata.register Weight

private def weightQuery (source : Expr) : MetaM Expr :=
  mkAppM ``Sem.Tv.ExpectedWords.classWeight #[source]

def getWeight (source : Expr) : MetaM Weight := do
  let some fact ← ClosedMetadata.find? weights (← weightQuery source)
    | throwError "tv.words.weight.unprepared"
  return fact

def prepareWeight (source : Expr) : MetaM Weight := do
  let key ← weightQuery source
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.words.weight.open"
  if let some fact ← ClosedMetadata.find? weights key then return fact
  let node ← Source.getStaged source
  unless node.element == mkConst ``Sem.Ir.Class do throwError "tv.words.weight.type"
  let (size, value, proof) ← match node.shape with
    | .leaf _ =>
      let computation ← weightQuery node.body
      let some size ← getNatValue? (← withTransparency .all <| Meta.reduce computation)
        | throwError "tv.words.weight.result"
      let value ← DocumentFacts.namedValue (mkNatLit size)
      pure (size, value, ← DocumentFacts.equation computation value)
    | .link child =>
      let fact ← getWeight child
      pure (fact.size, fact.value, fact.equation)
    | .join children =>
      let partType := mkApp (mkConst ``List [Level.zero]) node.element
      let mut parts ← mkListLit partType []
      let mut sizes ← mkListLit (mkConst ``Nat) []
      let mut checked := mkConst ``Weights.nil
      let mut size := 0
      for child in children.toList.reverse do
        let fact ← getWeight child
        parts ← mkAppM ``List.cons #[child, parts]
        sizes ← mkAppM ``List.cons #[fact.value, sizes]
        checked ← mkAppM ``Weights.cons #[fact.equation, checked]
        size := size + fact.size
      let value ← DocumentFacts.namedValue (mkNatLit size)
      let flattened ← mkAppM ``weight_flatten #[parts, sizes, checked]
      let reduced ← DocumentFacts.equation (← mkAppM ``List.sum #[sizes]) value
      pure (size, value, ← mkEqTrans flattened reduced)
  let transported ← withLocalDeclD `classes (← inferType source) fun classes => do
    mkCongrArg (← mkLambdaFVars #[classes] (← weightQuery classes)) node.equation
  let equation ← DocumentFacts.proof (← mkEqTrans transported proof)
  let fact := {size, value, equation}
  ClosedMetadata.remember weights key fact
  return fact

structure ClassFact where
  selected : SourceSelect.Fact
  isLeaf : Bool
  leafEquation : Expr
  deriving Inhabited

private initialize classes : EnvExtension (ClosedMetadata.Cache ClassFact) ←
  ClosedMetadata.register ClassFact

def getClass (doc name : Expr) : MetaM ClassFact := do
  let some fact ← ClosedMetadata.find? classes (← mkAppM ``Sem.wordsIsLeaf #[doc, name])
    | throwError "tv.words.class.unprepared"
  return fact

/-- Consume exactly the class selection and superclass-presence roots for
this name. Every predicate over a class source is prepared separately. -/
def prepareClass (doc name : Expr) : MetaM ClassFact := do
  let key ← mkAppM ``Sem.wordsIsLeaf #[doc, name]
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.words.class.open"
  if let some fact ← ClosedMetadata.find? classes key then return fact
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let selected ← SourceSelect.get source
    (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  let lookup ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
  let (isLeaf, proof) ← if selected.value.isAppOfArity ``Option.none 1 then do
    pure (false, ← mkAppM ``Sem.Tv.ExpectedWords.isLeaf_missing #[doc, name, lookup])
  else do
    unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.words.class.result"
    let c := selected.value.appArg!
    let children ← children source name
    let proof ← mkAppM ``Sem.Tv.ExpectedWords.isLeaf_of_class
      #[doc, name, c, toExpr children.value, lookup, children.equation]
    let rhs := (← inferType proof).getAppArgs[2]!
    let reduced ← withTransparency .all <| Meta.reduce rhs
    unless reduced.isConstOf ``Bool.true || reduced.isConstOf ``Bool.false do
      throwError "tv.words.class.result"
    let isLeaf := reduced.isConstOf ``Bool.true
    pure (isLeaf, ← mkEqTrans proof (← DocumentFacts.equation rhs (toExpr isLeaf)))
  let leafEquation ← DocumentFacts.proof proof
  let selected := {selected with equation := lookup}
  let fact := {selected, isLeaf, leafEquation}
  ClosedMetadata.remember classes key fact
  return fact

/-- The bound is an arithmetic check over three named counts. Neither the
seed list nor the class source is traversed here. -/
def fuel (doc seeds : Expr) : MetaM (Nat × Expr) := do
  let seed ← Source.get seeds
  let classSource ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let counted ← Source.getStaged classSource
  let weighed ← getWeight classSource
  let proof ← mkAppM ``fuel_of_lengths #[doc, seeds, seed.length, counted.length,
    weighed.value, seed.lengthEquation, counted.lengthEquation, weighed.equation]
  let value := seed.size + counted.size + (1 + weighed.size)
  let rhs := (← inferType proof).getAppArgs[2]!
  let equation ← DocumentFacts.proof (← mkEqTrans proof
    (← DocumentFacts.equation rhs (mkNatLit value)))
  return (value, equation)

elab "achates_tv_word_weight " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareWeight (← instantiateMVars source)

elab "achates_tv_word_class " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareClass (← instantiateMVars doc) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedClassWords
