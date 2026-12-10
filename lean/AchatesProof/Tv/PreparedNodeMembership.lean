import AchatesProof.Tv.PreparedClassChain
import AchatesProof.Tv.CheckedNameSet

/-! Ancestor membership for a node filter is staged along the completed
cons-chain, one selected record and one named predecessor per command. -/
namespace AchatesProof.Tv.PreparedNodeMembership
open Lean Meta

def contains (target : String) (chain : Option (List Sem.Ir.Class)) : Bool :=
  (chain.getD []).any (fun c => c.name == target)

theorem contains_step (target : String) (c : Sem.Ir.Class)
    (rest chain : Option (List Sem.Ir.Class)) (own tail value : Bool)
    (mapped : rest.map (c :: ·) = chain) (row : (c.name == target) = own)
    (prior : contains target rest = tail)
    (checked : (rest.isSome && (own || tail)) = value) : contains target chain = value := by
  rw [← mapped]
  cases rest with
  | none => simpa [contains] using checked
  | some cs =>
    change cs.any (fun c => c.name == target) = tail at prior
    simpa [contains, List.any_cons, row, prior] using checked

structure Fact where
  chain : Expr
  value : Bool
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def key (doc name target : Expr) : MetaM Expr := do
  mkAppM ``Prod.mk #[← mkAppM ``Sem.classChain #[doc, name], target]

private def Indexed (chain : Option (List Sem.Ir.Class)) (set : CheckedNameSet.Names) : Prop :=
  ∀ target, contains target chain = CheckedNameSet.contains set target

private theorem empty_index (chain : Option (List Sem.Ir.Class)) (empty : chain.getD [] = []) :
    Indexed chain CheckedNameSet.empty := by
  intro target
  simp [contains, empty]

private theorem cons_index (c : Sem.Ir.Class) (parent chain : List Sem.Ir.Class)
    (before after : CheckedNameSet.Names) (mapped : c :: parent = chain)
    (prior : Indexed (some parent) before) (wf : before.WF)
    (inserted : CheckedNameSet.insert before c.name = after) : Indexed (some chain) after := by
  intro target
  rw [CheckedNameSet.contains_insert before after c.name target wf inserted, ← prior target, ← mapped]
  simp [contains]

private structure Index where
  chain : Expr
  names : CheckedNameSet.State
  proof : Expr

private initialize indexes : EnvExtension (ClosedMetadata.Cache Index) ←
  ClosedMetadata.register Index

def prepareIndex (doc name : Expr) : MetaM Unit := do
  let query ← mkAppM ``Sem.classChain #[doc, name]
  if (← ClosedMetadata.find? indexes query).isSome then return
  let .lit (.strVal text) := name | throwError "tv.class.node.member.name"
  let chain ← PreparedClassChain.get doc name
  let (names, proof) ← if chain.value.isAppOfArity ``Option.none 1 ||
      text == "java.lang.Object" || text == "java.lang.Record" then do
      let items ← mkListLit (mkConst ``Sem.Ir.Class) []
      let contents ← mkAppM ``Option.getD #[chain.value, items]
      pure (CheckedNameSet.initial, ← mkAppM ``empty_index
        #[chain.value, ← DocumentFacts.equation contents items])
    else do
      let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
      let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.node.member.lookup"
      let c := selected.value.appArg!
      let parent ← withTransparency .all <| whnf (mkApp (mkConst ``Sem.Ir.Class.super) c)
      let some prior ← ClosedMetadata.find? indexes (← mkAppM ``Sem.classChain #[doc, parent])
        | throwError "tv.class.node.index.parent.unprepared"
      unless chain.value.isAppOfArity ``Option.some 2 && prior.chain.isAppOfArity ``Option.some 2 do
        throwError "tv.class.node.index.chain"
      let (names, inserted) ← CheckedNameSet.append prior.names (mkApp (mkConst ``Sem.Ir.Class.name) c)
      let parent := prior.chain.appArg!
      let items := chain.value.appArg!
      let cons ← mkAppM ``List.cons #[c, parent]
      let mapped ← DocumentFacts.equation cons items
      pure (names, ← mkAppM ``cons_index
        #[c, parent, items, prior.names.value, names.value, mapped, prior.proof, prior.names.wf, inserted])
  let proof ← DocumentFacts.proof proof
  ClosedMetadata.remember indexes query {chain := chain.value, names, proof}

def find? (doc name target : Expr) : MetaM (Option Fact) := do
  if let some fact ← ClosedMetadata.find? facts (← key doc name target) then return some fact
  let some index ← ClosedMetadata.find? indexes (← mkAppM ``Sem.classChain #[doc, name])
    | return none
  let (value, checked) ← CheckedNameSet.lookup index.names target
  let equation ← DocumentFacts.proof (← mkEqTrans (mkApp index.proof target) checked)
  return some {chain := index.chain, value, equation}

def get (doc name target : Expr) : MetaM Fact := do
  let some fact ← find? doc name target | throwError "tv.class.node.member.unprepared"
  return fact

def prepare (doc name target : Expr) : MetaM Fact := do
  if #[doc, name, target].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.class.node.member.open"
  let .lit (.strVal text) := name | throwError "tv.class.node.member.name"
  let .lit (.strVal _) := target | throwError "tv.class.node.member.name"
  discard <| Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let query ← key doc name target
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let chain ← PreparedClassChain.get doc name
  let call ← mkAppM ``contains #[target, chain.value]
  let (value, equation) ← if chain.value.isAppOfArity ``Option.none 1 ||
      text == "java.lang.Object" || text == "java.lang.Record" then
      pure (false, ← DocumentFacts.equation call (toExpr false))
    else do
      let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
      let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.node.member.lookup"
      let c := selected.value.appArg!
      let parent ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Class.super #[c])
      let .lit (.strVal _) := parent | throwError "tv.class.node.member.parent"
      let prior ← get doc parent target
      let ownQuery ← mkAppM ``BEq.beq #[← mkAppM ``Sem.Ir.Class.name #[c], target]
      let own ← withTransparency .all <| Meta.reduce ownQuery
      unless own.isConstOf ``Bool.true || own.isConstOf ``Bool.false do
        throwError "tv.class.node.member.row"
      let value := prior.chain.isAppOfArity ``Option.some 2 &&
        (own.isConstOf ``Bool.true || prior.value)
      let strings ← mkAppM ``List #[mkConst ``Sem.Ir.Class]
      let mapper ← withLocalDeclD `items strings fun items => do
        mkLambdaFVars #[items] (← mkAppM ``List.cons #[c, items])
      let mapped ← DocumentFacts.equation (← mkAppM ``Option.map #[mapper, prior.chain]) chain.value
      let valueQuery ← mkAppM ``Bool.and #[← mkAppM ``Option.isSome #[prior.chain],
        ← mkAppM ``Bool.or #[own, toExpr prior.value]]
      let checked ← DocumentFacts.equation valueQuery (toExpr value)
      pure (value, ← mkAppM ``contains_step #[target, c, prior.chain, chain.value,
        own, toExpr prior.value, toExpr value, mapped,
        ← DocumentFacts.equation ownQuery own, prior.equation, checked])
  let fact := {chain := chain.value, value, equation := ← DocumentFacts.proof equation}
  ClosedMetadata.remember facts query fact
  return fact

elab "achates_tv_class_node_member " doc:term:max name:str target:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit name.getString) (mkStrLit target.getString)

elab "achates_tv_class_node_index " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareIndex (← instantiateMVars doc) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedNodeMembership
