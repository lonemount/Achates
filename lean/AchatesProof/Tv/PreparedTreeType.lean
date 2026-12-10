import AchatesProof.Tv.PreparedPositiveType
import AchatesProof.Tv.PreparedTypeList

/-! A sealed node consumes named tree-root/variant metadata, the filtered
node-field predicate and bounded all-typing completions over variant lists. -/
namespace AchatesProof.Tv.PreparedTreeType
open Lean Meta

def Optional (doc : Sem.Ir.Doc) (mode : Bool) (vs : List String) (steps : Nat)
    (value : Bool) : Prop :=
  ∀ fuel, steps ≤ fuel → (!mode || vs.all (Sem.classTypeAt doc fuel true)) = value

theorem optional_owned (doc : Sem.Ir.Doc) (vs : List String) : Optional doc false vs 0 true := by
  intro fuel _
  rfl

theorem optional_value (doc : Sem.Ir.Doc) (vs : List String) (steps : Nat) (value : Bool)
    (done : PreparedTypeList.Complete doc true vs steps value) : Optional doc true vs steps value := by
  intro fuel bound
  simpa using done fuel bound

theorem complete (doc : Sem.Ir.Doc) (mode : Bool) (name : String) (c root : Sem.Ir.Class)
    (children allVariants vs : List String) (nodes : List Sem.Ir.Class)
    (a b : Nat) (fields all own value : Bool) (valid : Sem.className name = true)
    (selected : Sem.findClass doc name = some c) (tree : c.sealed = some children)
    (parent : Sem.treeRoot doc name = some root)
    (allEq : Sem.variants doc root.name = some allVariants)
    (ownEq : Sem.variants doc name = some vs) (kept : ClassFacts.treeNodes doc root = nodes)
    (emptyFields : nodes.all ClassFacts.nodeFields = fields)
    (allDone : PreparedTypeList.Complete doc false allVariants a all)
    (ownDone : Optional doc mode vs b own) (joined : (fields && all && own) = value) :
    PreparedClassType.Complete doc mode name (max a b + 1) value := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n =>
    rw [ClassFacts.class_type_tree_ready doc n mode name c root children allVariants vs nodes
      valid selected tree parent allEq ownEq kept]
    change (nodes.all ClassFacts.nodeFields && allVariants.all (Sem.classTypeAt doc n false) &&
      (!mode || vs.all (Sem.classTypeAt doc n true))) = value
    rw [emptyFields, allDone n (by omega), ownDone n (by omega), joined]

theorem missing_root (doc : Sem.Ir.Doc) (mode : Bool) (name : String)
    (c : Sem.Ir.Class) (children : List String) (valid : Sem.className name = true)
    (selected : Sem.findClass doc name = some c) (tree : c.sealed = some children)
    (parent : Sem.treeRoot doc name = none) : PreparedClassType.Complete doc mode name 0 false := by
  intro fuel _
  cases fuel with
  | zero => rfl
  | succ n => rw [ClassFacts.class_type_tree doc n mode name c children valid selected tree, parent]

theorem missing_variants (doc : Sem.Ir.Doc) (mode : Bool) (name : String)
    (c root : Sem.Ir.Class) (children : List String) (all own : Option (List String))
    (valid : Sem.className name = true) (selected : Sem.findClass doc name = some c)
    (tree : c.sealed = some children) (parent : Sem.treeRoot doc name = some root)
    (allEq : Sem.variants doc root.name = all) (ownEq : Sem.variants doc name = own)
    (missing : (all.isNone || own.isNone) = true) :
    PreparedClassType.Complete doc mode name 0 false := by
  intro fuel _
  cases fuel with
  | zero => rfl
  | succ n =>
    rw [ClassFacts.class_type_tree doc n mode name c children valid selected tree, parent]
    simp only
    rw [allEq, ownEq]
    cases all <;> cases own <;> simp_all

/-- A command consumes a fixed number of prepared metadata roots. No whole
class, ancestor or variant list is opened by this completion. -/
def prepare (doc mode name : Expr) : MetaM PreparedClassType.Fact := do
  if #[doc, mode, name].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.class.type.open"
  unless mode.isConstOf ``Bool.true || mode.isConstOf ``Bool.false do throwError "tv.class.type.mode"
  let .lit (.strVal _) := name | throwError "tv.class.type.name"
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.get source
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.type.missing"
  let c := selected.value.appArg!
  let validQuery ← mkAppM ``Sem.className #[name]
  let validValue ← withTransparency .all <| Meta.reduce validQuery
  unless validValue.isConstOf ``Bool.true do throwError "tv.class.type.classname"
  let valid ← DocumentFacts.equation validQuery validValue
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
  let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[c]
  let sealedValue ← withTransparency .all <| whnf sealedQuery
  unless sealedValue.isAppOfArity ``Option.some 2 do throwError "tv.class.type.sealed"
  let children := sealedValue.appArg!
  let sealedEq ← DocumentFacts.equation sealedQuery sealedValue
  let parent ← PreparedTreeRoot.get doc name
  if parent.value.isAppOfArity ``Option.none 1 then
    return ← PreparedClassType.publish doc mode name 0 false (← mkAppM ``missing_root
      #[doc, mode, name, c, children, valid, found, sealedEq, parent.equation])
  unless parent.value.isAppOfArity ``Option.some 2 do throwError "tv.class.type.root"
  let root := parent.value.appArg!
  let rootNameQuery ← mkAppM ``Sem.Ir.Class.name #[root]
  let rootName ← withTransparency .all <| whnf rootNameQuery
  let .lit (.strVal _) := rootName | throwError "tv.class.type.root.name"
  let all ← PreparedVariants.get doc rootName
  let own ← PreparedVariants.get doc name
  let allEq ← DocumentFacts.proof (mkExpectedPropHint all.equation
    (← mkEq (← mkAppM ``Sem.variants #[doc, rootNameQuery]) all.value))
  if all.value.isAppOfArity ``Option.none 1 || own.value.isAppOfArity ``Option.none 1 then
    let missing ← DocumentFacts.equation (← mkAppM ``Bool.or
      #[← mkAppM ``Option.isNone #[all.value], ← mkAppM ``Option.isNone #[own.value]]) (toExpr true)
    return ← PreparedClassType.publish doc mode name 0 false (← mkAppM ``missing_variants
      #[doc, mode, name, c, root, children, all.value, own.value, valid, found,
        sealedEq, parent.equation, allEq, own.equation, missing])
  unless all.value.isAppOfArity ``Option.some 2 && own.value.isAppOfArity ``Option.some 2 do
    throwError "tv.class.type.variants"
  let (nodes, kept) ← ClassFacts.equation (← mkAppM ``ClassFacts.treeNodes #[doc, root])
  let fields ← SourcePredicate.get nodes (mkConst ``ClassFacts.nodeFields)
  let allDone ← PreparedTypeList.get doc (toExpr false) all.value.appArg!
  let (ownSteps, ownValue, ownDone) ← if mode.isConstOf ``Bool.false then
      pure (0, true, ← mkAppM ``optional_owned #[doc, own.value.appArg!])
    else do
      let done ← PreparedTypeList.get doc (toExpr true) own.value.appArg!
      pure (done.steps, done.value, ← mkAppM ``optional_value
        #[doc, own.value.appArg!, mkNatLit done.steps, toExpr done.value, done.complete])
  let result := fields.all && allDone.value && ownValue
  let expression ← mkAppM ``Bool.and #[toExpr fields.all,
    ← mkAppM ``Bool.and #[toExpr allDone.value, toExpr ownValue]]
  let joined ← DocumentFacts.equation expression (toExpr result)
  let proof ← mkAppM ``complete #[doc, mode, name, c, root, children, all.value.appArg!,
    own.value.appArg!, nodes, mkNatLit allDone.steps, mkNatLit ownSteps,
    toExpr fields.all, toExpr allDone.value, toExpr ownValue, toExpr result,
    valid, found, sealedEq, parent.equation, allEq, own.equation, kept,
    fields.allEquation, allDone.complete, ownDone, joined]
  PreparedClassType.publish doc mode name (max allDone.steps ownSteps + 1) result proof

elab "achates_tv_class_type_tree " doc:term:max mode:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let mode ← Elab.Term.elabTermEnsuringType mode (mkConst ``Bool)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars mode) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedTreeType
