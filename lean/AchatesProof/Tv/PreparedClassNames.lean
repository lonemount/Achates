import AchatesProof.Tv.PreparedClassChain

/-! Map an ancestry chain through one class and one named predecessor.
The resulting names retain a bounded source tree for subsequent tag queries. -/
namespace AchatesProof.Tv.PreparedClassNames
open Lean Meta

def nameChars (c : Sem.Ir.Class) : List Char := c.name.toList

theorem names_cons (c : Sem.Ir.Class) (chain : List Sem.Ir.Class)
    (chars : List Char) (parents : List (List Char))
    (encoded : nameChars c = chars) (tail : chain.map nameChars = parents) :
    (c :: chain).map nameChars = chars :: parents := by
  simp only [List.map_cons, encoded, tail]

structure Fact where
  chain : Expr
  names : Expr
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def key (doc name : Expr) : MetaM Expr := mkAppM ``Sem.classChain #[doc, name]

def get (doc name : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? facts (← key doc name)
    | throwError "tv.class.names.unprepared"
  return fact

def prepare (doc name : Expr) : MetaM Fact := do
  let query ← key doc name
  if query.hasFVar || query.hasMVar || query.hasLooseBVars then throwError "tv.class.names.open"
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let .lit (.strVal text) := name | throwError "tv.class.names.name"
  let done ← PreparedClassChain.get doc name
  unless done.value.isAppOfArity ``Option.some 2 do throwError "tv.class.names.incomplete"
  let chain := done.value.appArg!
  let mapped ← mkAppM ``List.map #[mkConst ``nameChars, chain]
  let charsType ← mkAppM ``List #[mkConst ``Char]
  let (names, checked) ← if text == "java.lang.Object" || text == "java.lang.Record" then do
      let names ← DocumentFacts.namedValue (← mkListLit charsType [])
      discard <| Source.prepare names
      pure (names, ← DocumentFacts.equation mapped names)
    else do
      let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
      let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.names.lookup"
      let c := selected.value.appArg!
      let parent ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Class.super #[c])
      let .lit (.strVal _) := parent | throwError "tv.class.names.parent"
      let tail ← get doc parent
      let className ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Class.name #[c])
      let .lit (.strVal classText) := className | throwError "tv.class.names.member"
      let chars ← DocumentFacts.namedValue (toExpr classText.toList)
      let encoded ← DocumentFacts.equation (mkApp (mkConst ``nameChars) c) chars
      let singleton ← DocumentFacts.namedValue (← mkListLit charsType [chars])
      discard <| Source.prepare singleton
      let parts ← mkListLit (← mkAppM ``List #[charsType]) [singleton, tail.names]
      let names ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[parts])
      discard <| Source.prepare names
      let proof ← mkAppM ``names_cons #[c, tail.chain, chars, tail.names, encoded, tail.equation]
      pure (names, ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq mapped names)))
  let fact := {chain, names, equation := checked}
  ClosedMetadata.remember facts query fact
  return fact

elab "achates_tv_class_names " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedClassNames
