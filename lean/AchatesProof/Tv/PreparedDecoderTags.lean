import AchatesProof.Tv.PreparedSubclass
import AchatesProof.Tv.PreparedSuperclasses
import AchatesProof.Tv.ClassSegments
import AchatesProof.Tv.SourceAny
import AchatesProof.Tv.PreparedVariantMask

/-! Total-reader tag checks when some unrelated ancestry is incomplete.
Leaves consume named subclass/name-membership results; joins consume only
their immediate child predicates. No tag-column completeness is assumed. -/
namespace AchatesProof.Tv.PreparedDecoderTags
open Lean Meta

def namePredicate (target candidate : String) : Bool := target == candidate

def exactRow (doc : Sem.Ir.Doc) (target : String) (c : Sem.Ir.Class) : Bool :=
  !(Sem.subclass doc c.name target).getD false || c.name == target

def nodeRow (doc : Sem.Ir.Doc) (target : String) (names : List String)
    (c : Sem.Ir.Class) : Bool :=
  !(Sem.subclass doc c.name target).getD false ||
    (c.kind == "abstract" && c.sealed.isSome) || names.contains c.name

theorem exact_of_subclass (doc : Sem.Ir.Doc) (target : String) (c : Sem.Ir.Class)
    (result : Option Bool) (selected : Sem.subclass doc c.name target = result) :
    exactRow doc target c = (!result.getD false || c.name == target) := by
  simp only [exactRow, selected]

theorem exact_of_childless (doc : Sem.Ir.Doc) (target : String)
    (none : doc.classes.any (fun c => c.super == target) = false) :
    doc.classes.all (exactRow doc target) = true := by
  apply List.all_eq_true.mpr
  intro c _
  by_cases same : c.name = target
  · simp [exactRow, same]
  · simp [exactRow, PreparedSubclass.childless doc target c.name none same]

theorem node_of_subclass_member (doc : Sem.Ir.Doc) (target : String)
    (names : List String) (c : Sem.Ir.Class) (result : Option Bool) (member : Bool)
    (selected : Sem.subclass doc c.name target = result)
    (inside : names.any (namePredicate c.name) = member) :
    nodeRow doc target names c =
      (!result.getD false || (c.kind == "abstract" && c.sealed.isSome) || member) := by
  have listed : names.contains c.name = member := by
    rw [List.contains_eq_any_beq]
    exact inside
  simp only [nodeRow, selected, listed]

theorem node_of_subclass_contains (doc : Sem.Ir.Doc) (target : String)
    (names : List String) (c : Sem.Ir.Class) (result : Option Bool) (member : Bool)
    (selected : Sem.subclass doc c.name target = result)
    (inside : names.contains c.name = member) :
    nodeRow doc target names c =
      (!result.getD false || (c.kind == "abstract" && c.sealed.isSome) || member) := by
  simp only [nodeRow, selected, inside]

private def closed (input : Expr) : MetaM Unit := do
  if input.hasFVar || input.hasMVar || input.hasLooseBVars then
    throwError "tv.decoder.tags.open"

private def literalName (input : Expr) : MetaM Expr := do
  let value ← withTransparency .all <| whnf input
  let .lit (.strVal _) := value | throwError "tv.decoder.tags.name"
  return value

/-- Only the named row's projections and named scalar results are reduced.
In particular the unreduced predicate is never sent to a generic evaluator. -/
private def readRow (query : Expr) : MetaM (Expr × Expr) := do
  let args := query.getAppArgs
  let node := query.isAppOfArity ``nodeRow 4
  unless node || query.isAppOfArity ``exactRow 3 do throwError "tv.decoder.tags.predicate"
  let doc := args[0]!
  let target := args[1]!
  let row := args[if node then 3 else 2]!
  let name ← literalName (← mkAppM ``Sem.Ir.Class.name #[row])
  let below ← PreparedSubclass.get doc name target
  let step ← if node then do
      if let some member ← PreparedVariantMask.contains? doc args[2]! name then
        mkAppM ``node_of_subclass_contains
          #[doc, target, args[2]!, row, below.value, toExpr member.value,
            below.equation, member.equation]
      else
        let member ← SourceAny.get args[2]! (mkApp (mkConst ``namePredicate) name)
        mkAppM ``node_of_subclass_member
          #[doc, target, args[2]!, row, below.value, toExpr member.value,
            below.equation, member.equation]
    else
      mkAppM ``exact_of_subclass #[doc, target, row, below.value, below.equation]
  let rhs := (← inferType step).getAppArgs[2]!
  let value ← withTransparency .all <| Meta.reduce rhs
  unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do
    throwError "tv.decoder.tags.result"
  return (value, ← DocumentFacts.proof
    (← mkEqTrans step (← DocumentFacts.equation rhs value)))

def predicate (doc target : Expr) (names : Option Expr := none) : Expr :=
  match names with
  | none => mkAppN (mkConst ``exactRow) #[doc, target]
  | some names => mkAppN (mkConst ``nodeRow) #[doc, target, names]

def prepare (doc source target : Expr) (names : Option Expr := none) : MetaM SourcePredicate.Fact := do
  for input in #[doc, source, target] ++ names.toArray do closed input
  let .lit (.strVal _) := target | throwError "tv.decoder.tags.name"
  discard <| Source.get (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let node ← Source.get source
  unless node.element == mkConst ``Sem.Ir.Class do throwError "tv.decoder.tags.type"
  if let some names := names then
    unless (← Source.get names).element == mkConst ``String do throwError "tv.decoder.tags.names.type"
  ClassSegments.preparePredicate source (predicate doc target names) readRow

/-- Readers require the exact root fact; they never prepare missing rows. -/
def get (doc target : Expr) (names : Option Expr := none) : MetaM SourcePredicate.AllFact := do
  for input in #[doc, target] ++ names.toArray do closed input
  let target ← literalName target
  SourcePredicate.getAll (← mkAppM ``Sem.Ir.Doc.classes #[doc]) (predicate doc target names)

elab "achates_tv_decoder_childless " doc:term:max target:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let target := mkStrLit target.getString
    let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
    let some children ← PreparedSuperclasses.children? source target | throwError "tv.decoder.tags.children.unprepared"
    if children.value then throwError "tv.decoder.tags.children"
    let proof ← mkAppM ``exact_of_childless #[doc, target, children.equation]
    SourcePredicate.rememberAll source (predicate doc target) true proof

elab "achates_tv_decoder_exact " doc:term:max source:term:max target:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.Ir.Class))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars source) (mkStrLit target.getString)

elab "achates_tv_decoder_node " doc:term:max source:term:max target:str names:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.Ir.Class))
    let names ← Elab.Term.elabTermEnsuringType names
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars source)
      (mkStrLit target.getString) (some (← instantiateMVars names))

end AchatesProof.Tv.PreparedDecoderTags
