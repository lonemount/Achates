import AchatesProof.Tv.PreparedClassChain

/-! Last-class and tree-root facts use one selected record and one prepared
predecessor. No command evaluates the last element of an ancestor list. -/
namespace AchatesProof.Tv.PreparedTreeRoot
open Lean Meta

def lastOf (chain : Option (List Sem.Ir.Class)) : Option Sem.Ir.Class :=
  chain.bind List.getLast?

theorem last_step (c : Sem.Ir.Class) (rest chain : Option (List Sem.Ir.Class))
    (parent last : Option Sem.Ir.Class) (mapped : rest.map (c :: ·) = chain)
    (checked : lastOf rest = parent)
    (value : rest.map (fun _ => parent.getD c) = last) : lastOf chain = last := by
  rw [← mapped]
  cases rest with
  | none => simpa [lastOf] using value
  | some cs =>
    simp only [lastOf, Option.bind_some] at checked
    simpa [lastOf, List.getLast?_cons, checked] using value

def rootOf (last : Option Sem.Ir.Class) : Option Sem.Ir.Class := do
  let root ← last
  if root.super == "java.lang.Object" then some root else none

theorem root_selected (doc : Sem.Ir.Doc) (name : String)
    (chain : Option (List Sem.Ir.Class)) (last result : Option Sem.Ir.Class)
    (selected : Sem.classChain doc name = chain) (checked : lastOf chain = last)
    (root : rootOf last = result) : Sem.treeRoot doc name = result := by
  have bridge : Sem.treeRoot doc name = rootOf (lastOf chain) := by
    unfold Sem.treeRoot
    rw [selected]
    cases chain with
    | none => rfl
    | some cs =>
      unfold lastOf rootOf
      simp only [bind, Option.bind_some]
  rw [bridge, checked, root]

structure LastFact where
  chain : Expr
  value : Expr
  equation : Expr

structure RootFact where
  value : Expr
  equation : Expr

private initialize lasts : EnvExtension (ClosedMetadata.Cache LastFact) ←
  ClosedMetadata.register LastFact
private initialize roots : EnvExtension (ClosedMetadata.Cache RootFact) ←
  ClosedMetadata.register RootFact

private def lastKey (doc name : Expr) : MetaM Expr := mkAppM ``Sem.classChain #[doc, name]
private def rootKey (doc name : Expr) : MetaM Expr := mkAppM ``Sem.treeRoot #[doc, name]

private def inputs (doc name : Expr) : MetaM Unit := do
  if #[doc, name].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.class.root.open"
  let .lit (.strVal _) := name | throwError "tv.class.root.name"
  discard <| Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])

def getLast (doc name : Expr) : MetaM LastFact := do
  let some fact ← ClosedMetadata.find? lasts (← lastKey doc name)
    | throwError "tv.class.last.unprepared"
  return fact

def get (doc name : Expr) : MetaM RootFact := do
  let some fact ← ClosedMetadata.find? roots (← rootKey doc name)
    | throwError "tv.class.root.unprepared"
  return fact

/-- One chain completion and, for a non-root successful chain, one selected
class and its named predecessor last fact. No chain spine is inspected. -/
def prepareLast (doc name : Expr) : MetaM LastFact := do
  inputs doc name
  let key ← lastKey doc name
  if let some fact ← ClosedMetadata.find? lasts key then return fact
  let chain ← PreparedClassChain.get doc name
  let query ← mkAppM ``lastOf #[chain.value]
  let .lit (.strVal text) := name | throwError "tv.class.root.name"
  let (value, checked) ← if chain.value.isAppOfArity ``Option.none 1 ||
      text == "java.lang.Object" || text == "java.lang.Record" then do
      let value ← mkAppOptM ``Option.none #[some (mkConst ``Sem.Ir.Class)]
      pure (value, ← DocumentFacts.equation query value)
    else do
      unless chain.value.isAppOfArity ``Option.some 2 do throwError "tv.class.last.chain"
      let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
      let selected ← SourceSelect.get source
        (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.last.lookup"
      let c := selected.value.appArg!
      let parent ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Class.super #[c])
      let .lit (.strVal _) := parent | throwError "tv.class.last.parent"
      let tail ← getLast doc parent
      let value ← if tail.value.isAppOfArity ``Option.some 2 then pure tail.value
        else if tail.value.isAppOfArity ``Option.none 1 then mkAppM ``Option.some #[c]
        else throwError "tv.class.last.value"
      let mapper ← withLocalDeclD `cs (← mkAppM ``List #[mkConst ``Sem.Ir.Class]) fun cs => do
        mkLambdaFVars #[cs] (← mkAppM ``List.cons #[c, cs])
      let mapped ← DocumentFacts.equation (← mkAppM ``Option.map #[mapper, tail.chain]) chain.value
      let fn ← withLocalDeclD `cs (← mkAppM ``List #[mkConst ``Sem.Ir.Class]) fun cs => do
        mkLambdaFVars #[cs] (← mkAppM ``Option.getD #[tail.value, c])
      let final ← DocumentFacts.equation (← mkAppM ``Option.map #[fn, tail.chain]) value
      pure (value, ← mkAppM ``last_step #[c, tail.chain, chain.value,
        tail.value, value, mapped, tail.equation, final])
  let fact := {chain := chain.value, value, equation := ← DocumentFacts.proof checked}
  ClosedMetadata.remember lasts key fact
  return fact

/-- The only reduced record projection here belongs to the prepared last
class, never to an unprepared ancestor. -/
def prepare (doc name : Expr) : MetaM RootFact := do
  inputs doc name
  let key ← rootKey doc name
  if let some fact ← ClosedMetadata.find? roots key then return fact
  let chain ← PreparedClassChain.get doc name
  let last ← getLast doc name
  let query ← mkAppM ``rootOf #[last.value]
  let value ← withTransparency .all <| whnf query
  unless value.isAppOfArity ``Option.some 2 || value.isAppOfArity ``Option.none 1 do
    throwError "tv.class.root.value"
  let checked ← DocumentFacts.equation query value
  let proof ← DocumentFacts.proof (← mkAppM ``root_selected #[doc, name, chain.value,
    last.value, value, chain.equation, last.equation, checked])
  let fact := {value, equation := proof}
  ClosedMetadata.remember roots key fact
  return fact

elab "achates_tv_class_last " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareLast (← instantiateMVars doc) (mkStrLit name.getString)

elab "achates_tv_tree_root " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedTreeRoot
