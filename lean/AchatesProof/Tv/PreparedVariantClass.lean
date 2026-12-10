import AchatesProof.Tv.PreparedVariants
import AchatesProof.Tv.PreparedClassChain

/-! Variant eligibility is assembled along named ancestry completions.
Each ancestor/target query checks one record and one predecessor fact. -/
namespace AchatesProof.Tv.PreparedVariantClass
open Lean Meta

def localGuard (c : Sem.Ir.Class) : Bool := c.sealed.isSome && c.fields.isEmpty

def parentPredicate (doc : Sem.Ir.Doc) (target : String) (c : Sem.Ir.Class) : Bool :=
  c.sealed.isSome && c.fields.isEmpty && ((Sem.variants doc c.name).getD []).contains target

def parents (doc : Sem.Ir.Doc) (target : String) (chain : Option (List Sem.Ir.Class)) : Bool :=
  match chain with | none => false | some cs => cs.all (parentPredicate doc target)

theorem parent_local (doc : Sem.Ir.Doc) (target : String) (c : Sem.Ir.Class)
    (guard : localGuard c = false) : parentPredicate doc target c = false := by
  have split : parentPredicate doc target c =
      (localGuard c && ((Sem.variants doc c.name).getD []).contains target) := by
    simp [parentPredicate, localGuard, Bool.and_assoc]
  rw [split, guard]
  rfl

theorem parent_variants (doc : Sem.Ir.Doc) (target : String) (c : Sem.Ir.Class)
    (result : Option (List String)) (guard member value : Bool)
    (localEq : localGuard c = guard) (selected : Sem.variants doc c.name = result)
    (inside : (result.getD []).contains target = member) (checked : (guard && member) = value) :
    parentPredicate doc target c = value := by
  have split : parentPredicate doc target c =
      (localGuard c && ((Sem.variants doc c.name).getD []).contains target) := by
    simp [parentPredicate, localGuard, Bool.and_assoc]
  rw [split, localEq, selected, inside, checked]

theorem parents_step (doc : Sem.Ir.Doc) (target : String) (c : Sem.Ir.Class)
    (rest chain : Option (List Sem.Ir.Class)) (own tail value : Bool)
    (mapped : rest.map (c :: ·) = chain) (row : parentPredicate doc target c = own)
    (prior : parents doc target rest = tail)
    (checked : (rest.isSome && own && tail) = value) : parents doc target chain = value := by
  rw [← mapped]
  cases rest with
  | none => simpa [parents] using checked
  | some cs =>
    simp only [parents] at prior
    simpa [parents, List.all_cons, row, prior] using checked

theorem variant_missing (doc : Sem.Ir.Doc) (c : Sem.Ir.Class)
    (chain : Sem.classChain doc c.name = none) : Sem.variantClass doc c = false := by
  simp [Sem.variantClass, chain]

theorem variant_nonfinal (doc : Sem.Ir.Doc) (c : Sem.Ir.Class)
    (kind : (c.kind == "final") = false) : Sem.variantClass doc c = false := by
  simp only [Sem.variantClass, kind, Bool.false_and]

theorem variant_empty (doc : Sem.Ir.Doc) (c : Sem.Ir.Class)
    (chain : Sem.classChain doc c.name = some []) : Sem.variantClass doc c = false := by
  simp [Sem.variantClass, chain]

theorem variant_single (doc : Sem.Ir.Doc) (c head : Sem.Ir.Class)
    (chain : Sem.classChain doc c.name = some [head]) : Sem.variantClass doc c = false := by
  simp [Sem.variantClass, chain]

theorem variant_some (doc : Sem.Ir.Doc) (c head : Sem.Ir.Class) (rest : List Sem.Ir.Class)
    (tail empty value : Bool) (chain : Sem.classChain doc c.name = some (head :: rest))
    (prior : parents doc c.name (some rest) = tail) (isEmpty : rest.isEmpty = empty)
    (checked : ((c.kind == "final") && !empty && tail) = value) :
    Sem.variantClass doc c = value := by
  cases rest with
  | nil => simpa [Sem.variantClass, chain, ← isEmpty] using checked
  | cons first rest =>
    have emptyValue : empty = false := isEmpty.symm
    subst empty
    simp only [Sem.variantClass, chain]
    change (c.kind == "final" && (first :: rest).all (parentPredicate doc c.name)) = value
    change (first :: rest).all (parentPredicate doc c.name) = tail at prior
    rw [prior]
    simpa using checked

open Sem.Ir (Doc Class)
open Sem (variants)
open Sem.Tv.VariantMask (has indexed indexed_nil has_and)

inductive ParentFilter where
  | all
  | mask (bits : Nat)

def ParentFilter.accepts (doc : Doc) (filter : ParentFilter) (target : String) : Bool :=
  match filter with
  | .all => true
  | .mask bits => has doc bits target

def ParentFilter.intersect (bits : Nat) : ParentFilter → ParentFilter
  | .all => .mask bits
  | .mask ancestor => .mask (bits &&& ancestor)

theorem ParentFilter.accepts_intersect (doc : Doc) (filter : ParentFilter) (bits : Nat)
    (target : String) :
    (filter.intersect bits).accepts doc target =
      (has doc bits target && filter.accepts doc target) := by
  cases filter <;> simp [ParentFilter.intersect, ParentFilter.accepts, has_and]

def ParentIndex (doc : Doc) (chain : Option (List Class)) (filter : ParentFilter) : Prop :=
  ∀ target, parents doc target chain = filter.accepts doc target

theorem parent_empty (doc : Doc) : ParentIndex doc (some []) .all := by
  intro target
  rfl

theorem parent_missing (doc : Doc) : ParentIndex doc none (.mask 0) := by
  intro target
  exact indexed_nil doc target

theorem local_false (doc : Doc) (c : Class) (guard : localGuard c = false) :
    ∀ target, parentPredicate doc target c = has doc 0 target := by
  intro target
  rw [AchatesProof.Tv.PreparedVariantClass.parent_local doc target c guard]
  exact indexed_nil doc target

theorem local_some (doc : Doc) (c : Class) (xs : List String) (bits : Nat)
    (guard : localGuard c = true) (selected : variants doc c.name = some xs)
    (index : indexed doc xs bits) :
    ∀ target, parentPredicate doc target c = has doc bits target := by
  intro target
  have result := AchatesProof.Tv.PreparedVariantClass.parent_variants doc target c (some xs)
    true (has doc bits target) (has doc bits target) guard selected (index target) (by simp)
  exact result

theorem parent_step (doc : Doc) (c : Class) (tail chain : List Class) (bits : Nat)
    (previous : ParentFilter) (mapped : c :: tail = chain)
    (localIndex : ∀ target, parentPredicate doc target c = has doc bits target)
    (inherited : ParentIndex doc (some tail) previous) :
    ParentIndex doc (some chain) (previous.intersect bits) := by
  intro target
  rw [← mapped, ParentFilter.accepts_intersect]
  simp only [parents, List.all_cons, localIndex]
  exact congrArg (fun b => has doc bits target && b) (inherited target)

structure ParentFact where
  chain : Expr
  value : Bool
  equation : Expr

structure Fact where
  value : Bool
  equation : Expr

private initialize parentFacts : EnvExtension (ClosedMetadata.Cache ParentFact) ←
  ClosedMetadata.register ParentFact
private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def parentKey (doc name target : Expr) : MetaM Expr := do
  mkAppM ``Prod.mk #[← mkAppM ``Sem.classChain #[doc, name], target]

private def key (doc c : Expr) : MetaM Expr := mkAppM ``Sem.variantClass #[doc, c]

private def closedInputs (inputs : List Expr) : MetaM Unit := do
  if inputs.any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.class.variant.open"

private def literal (input : Expr) : MetaM String := do
  let .lit (.strVal text) := input | throwError "tv.class.variant.name"
  return text

private structure IndexedParent where
  chain : Expr
  filter : Expr
  proof : Expr

private initialize parentIndexes : EnvExtension (ClosedMetadata.Cache IndexedParent) ←
  ClosedMetadata.register IndexedParent

private theorem local_none (doc : Doc) (c : Class) (selected : variants doc c.name = none) :
    ∀ target, parentPredicate doc target c = has doc 0 target := by
  intro target
  rw [parentPredicate, selected, ← indexed_nil doc target]
  simp

def prepareParentIndex (doc name : Expr) : MetaM Unit := do
  let query ← mkAppM ``Sem.classChain #[doc, name]
  if (← ClosedMetadata.find? parentIndexes query).isSome then return
  let text ← literal name
  let chain ← PreparedClassChain.get doc name
  let (filter, proof) ← if chain.value.isAppOfArity ``Option.none 1 then
      pure (mkApp (mkConst ``ParentFilter.mask) (mkNatLit 0), ← mkAppM ``parent_missing #[doc])
    else if text == "java.lang.Object" || text == "java.lang.Record" then
      pure (mkConst ``ParentFilter.all, ← mkAppM ``parent_empty #[doc])
    else do
      unless chain.value.isAppOfArity ``Option.some 2 do throwError "tv.class.variant.index.chain"
      let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
      let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Class) name)
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.variant.index.lookup"
      let c := selected.value.appArg!
      let super ← withTransparency .all <| whnf (mkApp (mkConst ``Class.super) c)
      let parent ← mkAppM ``Sem.classChain #[doc, super]
      let some prior ← ClosedMetadata.find? parentIndexes parent
        | throwError "tv.class.variant.index.parent.unprepared"
      unless prior.chain.isAppOfArity ``Option.some 2 do throwError "tv.class.variant.index.parent"
      let query ← mkAppM ``localGuard #[c]
      let guard ← withTransparency .all <| whnf query
      let guardEq ← DocumentFacts.equation query guard
      let (bits, localIndex) ← if guard.isConstOf ``Bool.false then do
          pure (mkNatLit 0, ← mkAppM ``local_false #[doc, c, guardEq])
        else do
          unless guard.isConstOf ``Bool.true do throwError "tv.class.variant.index.guard"
          let selected ← PreparedVariants.get doc name
          let expected ← mkAppM ``variants #[doc, mkApp (mkConst ``Class.name) c]
          let selectedEq := mkExpectedPropHint selected.equation (← mkEq expected selected.value)
          if selected.value.isAppOfArity ``Option.none 1 then
            pure (mkNatLit 0, ← mkAppM ``local_none #[doc, c, selectedEq])
          else do
            let names := selected.value.appArg!
            let mask ← PreparedVariantMask.get doc names
            let proof ← mkAppM ``local_some #[doc, c, names, mask.bits, guardEq, selectedEq, mask.proof]
            pure (mask.bits, proof)
      let tail := prior.chain.appArg!
      let rows := chain.value.appArg!
      let mapped ← DocumentFacts.equation (← mkAppM ``List.cons #[c, tail]) rows
      let filter ← withTransparency .all <| Meta.reduce (← mkAppM ``ParentFilter.intersect #[bits, prior.filter])
      let proof ← mkAppM ``parent_step #[doc, c, tail, rows, bits, prior.filter, mapped, localIndex, prior.proof]
      pure (filter, proof)
  let index ← mkAppM ``ParentIndex #[doc, chain.value, filter]
  let proof ← DocumentFacts.proof (mkExpectedPropHint proof index)
  ClosedMetadata.remember parentIndexes query {chain := chain.value, filter, proof}

def getParents (doc name target : Expr) : MetaM ParentFact := do
  if let some fact ← ClosedMetadata.find? parentFacts (← parentKey doc name target) then return fact
  let some index ← ClosedMetadata.find? parentIndexes (← mkAppM ``Sem.classChain #[doc, name])
    | throwError "tv.class.variant.parents.unprepared"
  let (value, answer) ← if index.filter.isConstOf ``ParentFilter.all then do
      let accept ← mkAppM ``ParentFilter.accepts #[doc, index.filter, target]
      pure (true, ← DocumentFacts.equation accept (toExpr true))
    else do
      unless index.filter.isAppOfArity ``ParentFilter.mask 1 do throwError "tv.class.variant.index.filter"
      PreparedVariantMask.test doc index.filter.appArg! target
  let equation ← DocumentFacts.proof (← mkEqTrans (mkApp index.proof target) answer)
  return {chain := index.chain, value, equation}

def get (doc c : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? facts (← key doc c)
    | throwError "tv.class.variant.unprepared"
  return fact

private def row (doc target c : Expr) : MetaM (Bool × Expr) := do
  let guardQuery ← mkAppM ``localGuard #[c]
  let guard ← withTransparency .all <| Meta.reduce guardQuery
  let guardEq ← DocumentFacts.equation guardQuery guard
  if guard.isConstOf ``Bool.false then
    return (false, ← DocumentFacts.proof (← mkAppM ``parent_local #[doc, target, c, guardEq]))
  unless guard.isConstOf ``Bool.true do throwError "tv.class.variant.guard"
  let nameQuery ← mkAppM ``Sem.Ir.Class.name #[c]
  let name ← withTransparency .all <| whnf nameQuery
  discard <| literal name
  let done ← PreparedVariants.get doc name
  let (member, inside) ← if done.value.isAppOfArity ``Option.none 1 then do
      let query ← mkAppM ``List.contains #[← mkListLit (mkConst ``String) [], target]
      pure (false, ← DocumentFacts.equation query (toExpr false))
    else if done.value.isAppOfArity ``Option.some 2 then do
      let inside ← SourceContains.get done.value.appArg! target
      pure (inside.value, inside.equation)
    else throwError "tv.class.variant.variants"
  let selected ← DocumentFacts.proof (mkExpectedPropHint done.equation
    (← mkEq (← mkAppM ``Sem.variants #[doc, nameQuery]) done.value))
  let checked ← DocumentFacts.equation (← mkAppM ``Bool.and #[guard, toExpr member]) (toExpr member)
  let proof ← mkAppM ``parent_variants #[doc, target, c, done.value,
    guard, toExpr member, toExpr member, guardEq, selected, inside, checked]
  return (member, ← DocumentFacts.proof proof)

/-- One ancestor record for one target, consuming a named predecessor check.
A missing chain is handled from its completed negative result. -/
def prepareParents (doc name target : Expr) : MetaM ParentFact := do
  closedInputs [doc, name, target]
  let text ← literal name
  discard <| literal target
  discard <| Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let cacheKey ← parentKey doc name target
  if let some fact ← ClosedMetadata.find? parentFacts cacheKey then return fact
  let chain ← PreparedClassChain.get doc name
  let query ← mkAppM ``parents #[doc, target, chain.value]
  let (value, equation) ← if chain.value.isAppOfArity ``Option.none 1 ||
      text == "java.lang.Object" || text == "java.lang.Record" then do
      let value := !chain.value.isAppOfArity ``Option.none 1
      pure (value, ← DocumentFacts.equation query (toExpr value))
    else do
      let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
      let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.variant.lookup"
      let c := selected.value.appArg!
      let parent ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Class.super #[c])
      discard <| literal parent
      let prior ← getParents doc parent target
      let (own, rowEq) ← row doc target c
      let value := prior.chain.isAppOfArity ``Option.some 2 && own && prior.value
      let cs ← mkAppM ``List #[mkConst ``Sem.Ir.Class]
      let mapper ← withLocalDeclD `items cs fun items => do
        mkLambdaFVars #[items] (← mkAppM ``List.cons #[c, items])
      let mapped ← DocumentFacts.equation (← mkAppM ``Option.map #[mapper, prior.chain]) chain.value
      let valueQuery ← mkAppM ``Bool.and #[← mkAppM ``Option.isSome #[prior.chain],
        ← mkAppM ``Bool.and #[toExpr own, toExpr prior.value]]
      let checked ← DocumentFacts.equation valueQuery (toExpr value)
      pure (value, ← mkAppM ``parents_step #[doc, target, c, prior.chain, chain.value,
        toExpr own, toExpr prior.value, toExpr value, mapped, rowEq, prior.equation, checked])
  let fact := {chain := chain.value, value, equation := ← DocumentFacts.proof equation}
  ClosedMetadata.remember parentFacts cacheKey fact
  return fact

/-- Eligibility of one record. Only the first cell of the prepared cons
chain is opened; the tail's all-query is a prepared parent fact. -/
def prepare (doc c : Expr) : MetaM Fact := do
  closedInputs [doc, c]
  discard <| Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let cacheKey ← key doc c
  if let some fact ← ClosedMetadata.find? facts cacheKey then return fact
  let kind ← mkAppM ``BEq.beq #[← mkAppM ``Sem.Ir.Class.kind #[c], mkStrLit "final"]
  let final ← withTransparency .all <| Meta.reduce kind
  if final.isConstOf ``Bool.false then
    let equation ← DocumentFacts.proof
      (← mkAppM ``variant_nonfinal #[doc, c, ← DocumentFacts.equation kind final])
    let fact := {value := false, equation}
    ClosedMetadata.remember facts cacheKey fact
    return fact
  let nameQuery ← mkAppM ``Sem.Ir.Class.name #[c]
  let name ← withTransparency .all <| whnf nameQuery
  discard <| literal name
  let chain ← PreparedClassChain.get doc name
  let chainEq ← DocumentFacts.proof (mkExpectedPropHint chain.equation
    (← mkEq (← mkAppM ``Sem.classChain #[doc, nameQuery]) chain.value))
  let (value, equation) ← if chain.value.isAppOfArity ``Option.none 1 then
      pure (false, ← mkAppM ``variant_missing #[doc, c, chainEq])
    else do
      unless chain.value.isAppOfArity ``Option.some 2 do throwError "tv.class.variant.chain"
      let spine ← withTransparency .all <| whnf chain.value.appArg!
      if spine.isAppOfArity ``List.nil 1 then
        pure (false, ← mkAppM ``variant_empty #[doc, c, chainEq])
      else do
        unless spine.isAppOfArity ``List.cons 3 do throwError "tv.class.variant.chain"
        let head := spine.getAppArgs[1]!
        let rest := spine.appArg!
        if (← withTransparency .all <| whnf rest).isAppOfArity ``List.nil 1 then
          pure (false, ← mkAppM ``variant_single #[doc, c, head, chainEq])
        else do
          let parent ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Class.super #[head])
          discard <| literal parent
          let prior ← getParents doc parent name
          unless prior.chain.isAppOfArity ``Option.some 2 do throwError "tv.class.variant.parent"
          let rest := prior.chain.appArg!
          let emptyQuery ← mkAppM ``List.isEmpty #[rest]
          let empty ← withTransparency .all <| whnf emptyQuery
          unless empty.isConstOf ``Bool.true || empty.isConstOf ``Bool.false do
            throwError "tv.class.variant.empty"
          let emptyEq ← DocumentFacts.equation emptyQuery empty
          let localQuery ← mkAppM ``Bool.and #[← mkAppM ``BEq.beq
            #[← mkAppM ``Sem.Ir.Class.kind #[c], mkStrLit "final"],
            ← mkAppM ``Bool.and #[← mkAppM ``Bool.not #[empty], toExpr prior.value]]
          let result ← withTransparency .all <| Meta.reduce localQuery
          unless result.isConstOf ``Bool.true || result.isConstOf ``Bool.false do
            throwError "tv.class.variant.result"
          let value := result.isConstOf ``Bool.true
          let checked ← DocumentFacts.equation localQuery result
          pure (value, ← mkAppM ``variant_some #[doc, c, head, rest, toExpr prior.value,
            empty, result, chainEq, prior.equation, emptyEq, checked])
  let fact := {value, equation := ← DocumentFacts.proof equation}
  ClosedMetadata.remember facts cacheKey fact
  return fact

elab "achates_tv_variant_parent_index " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareParentIndex (← instantiateMVars doc) (mkStrLit name.getString)

elab "achates_tv_variant_parent " doc:term:max name:str target:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareParents (← instantiateMVars doc) (mkStrLit name.getString) (mkStrLit target.getString)

elab "achates_tv_variant_class " doc:term:max c:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let c ← Elab.Term.elabTermEnsuringType c (mkConst ``Sem.Ir.Class)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars c)

elab "achates_tv_variant_selected " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
    let predicate ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name.getString)
    let selected ← SourceSelect.get source predicate
    unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.variant.lookup"
    discard <| prepare doc selected.value.appArg!

end AchatesProof.Tv.PreparedVariantClass
