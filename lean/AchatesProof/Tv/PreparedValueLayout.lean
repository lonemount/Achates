import AchatesProof.Tv.ClassFacts

/-! Class-source predicates use achates_tv_class_predicate with the named
noValueRow, fieldTargetRow and layoutRow predicates. Inherited field checks
are folded one class at a time, consuming the named parent's field check. -/
namespace AchatesProof.Tv.PreparedValueLayout
open Lean Meta

/-- Recursion is confined to the bounded tree produced from ONE record's
own fields. An inherited source is never passed to this helper. -/
private partial def prepareOwn (source predicate : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .leaf _ => pure ()
  | .link child => prepareOwn child predicate
  | .join children => for child in children do prepareOwn child predicate
  discard <| SourcePredicate.prepare source predicate ClassFacts.equation

def prepareFields (doc name : Expr) : MetaM Unit := do
  if #[doc, name].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.value.fields.open"
  let .lit (.strVal text) := name | throwError "tv.value.fields.name"
  discard <| Source.get (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let fact ← PreparedFields.get doc name
  if fact.value.isAppOfArity ``Option.none 1 then return
  unless fact.value.isAppOfArity ``Option.some 2 do throwError "tv.value.fields.result"
  let source := fact.value.appArg!
  let predicate ← mkAppM ``Sem.Tv.closedFieldRow #[doc]
  if (← SourcePredicate.find? source predicate).isSome then return
  let node ← Source.get source
  if text == "java.lang.Object" || text == "java.lang.Record" then
    let .leaf items := node.shape | throwError "tv.value.fields.root"
    unless items.isEmpty do throwError "tv.value.fields.root"
  else
    let .join children := node.shape | throwError "tv.value.fields.form"
    unless children.size == 2 do throwError "tv.value.fields.form"
    -- Refuse a missing inherited fact before preparing this record's rows.
    discard <| SourcePredicate.get children[1]! predicate
    prepareOwn children[0]! predicate
  discard <| SourcePredicate.prepare source predicate ClassFacts.equation

elab "achates_tv_value_fields " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareFields (← instantiateMVars doc) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedValueLayout
