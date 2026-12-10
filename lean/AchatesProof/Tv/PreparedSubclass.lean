import AchatesProof.Tv.PreparedNodeMembership
import AchatesProof.Tv.PreparedSubclassIndex

/-! Known prefixes terminate before a missing ancestor or a cycle when they
reach the target. Each command reads one edge or named completion only. -/
namespace AchatesProof.Tv.PreparedSubclass
open Lean Meta

private theorem childless_step (doc : Sem.Ir.Doc) (target name : String)
    (none : doc.classes.any (fun c => c.super == target) = false)
    (c : Sem.Ir.Class) (found : Sem.findClass doc name = some c) : c.super ≠ target := by
  intro same
  have picked : doc.classes.find? (fun row => row.name == name) = some c := found
  have present : doc.classes.any (fun row => row.super == target) = true :=
    List.any_eq_true.mpr ⟨c, List.mem_of_find?_eq_some picked, by simp [same]⟩
  simp [none] at present

private theorem childless_chain (doc : Sem.Ir.Doc) (target : String)
    (none : doc.classes.any (fun c => c.super == target) = false) :
    ∀ fuel name, name ≠ target → ∀ chain, Sem.classChain.go doc fuel name = some chain →
      chain.any (fun c => c.name == target) = false := by
  intro fuel
  induction fuel with
  | zero => simp [Sem.classChain.go]
  | succ fuel ih =>
    intro name different chain computed
    rw [Sem.classChain.go] at computed
    split at computed
    · cases computed
      rfl
    · cases found : Sem.findClass doc name with
      | none => simp [found] at computed
      | some c =>
        have picked : doc.classes.find? (fun row => row.name == name) = some c := found
        have key : c.name = name := eq_of_beq (List.find?_some (p := fun row : Sem.Ir.Class => row.name == name) (a := c) picked)
        cases rest : Sem.classChain.go doc fuel c.super with
        | none => simp [found, rest] at computed
        | some tail =>
          simp [found, rest] at computed
          subst chain
          simp [key, different, ih c.super (childless_step doc target name none c found) tail rest]

private theorem childless_prefix (doc : Sem.Ir.Doc) (target : String)
    (none : doc.classes.any (fun c => c.super == target) = false) :
    ∀ fuel name, name ≠ target → (Sem.subclassPrefix doc target fuel name).getD false = false := by
  intro fuel
  induction fuel with
  | zero => simp [Sem.subclassPrefix]
  | succ fuel ih =>
    intro name different
    simp only [Sem.subclassPrefix, show (name == target) = false by simp [different], Bool.false_eq_true, ite_false]
    split
    · rfl
    · cases found : Sem.findClass doc name with
      | none => rfl
      | some c => simpa [found] using ih c.super (childless_step doc target name none c found)

/-- A superclass index with no incoming edge to the target rules out every
strict subclass, including a hit in an incomplete ancestor prefix. -/
theorem childless (doc : Sem.Ir.Doc) (target name : String)
    (none : doc.classes.any (fun c => c.super == target) = false)
    (different : name ≠ target) : (Sem.subclass doc name target).getD false = false := by
  unfold Sem.subclass
  cases found : Sem.findClass doc target with
  | none => simp
  | some c =>
    cases chain : Sem.classChain doc name with
    | none => simpa [chain] using childless_prefix doc target none (doc.classes.length + 1) name different
    | some rows => simpa [chain] using childless_chain doc target none (doc.classes.length + 1) name different rows chain

def Complete (doc : Sem.Ir.Doc) (actual expected : String) (steps : Nat)
    (result : Option Bool) : Prop :=
  ∀ fuel, steps ≤ fuel → Sem.subclassPrefix doc expected fuel actual = result

theorem complete_same (doc : Sem.Ir.Doc) (actual expected : String)
    (same : (actual == expected) = true) : Complete doc actual expected 1 (some true) := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n => simp [Sem.subclassPrefix, same]

theorem complete_root (doc : Sem.Ir.Doc) (actual expected : String)
    (different : (actual == expected) = false)
    (root : (actual == "java.lang.Object" || actual == "java.lang.Record") = true) :
    Complete doc actual expected 1 (some false) := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n => simp [Sem.subclassPrefix, different, root]

theorem complete_missing (doc : Sem.Ir.Doc) (actual expected : String)
    (different : (actual == expected) = false)
    (root : (actual == "java.lang.Object" || actual == "java.lang.Record") = false)
    (missing : Sem.findClass doc actual = none) : Complete doc actual expected 1 none := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n => simp [Sem.subclassPrefix, different, root, missing]

theorem complete_step (doc : Sem.Ir.Doc) (actual expected : String) (c : Sem.Ir.Class)
    (steps : Nat) (result : Option Bool)
    (different : (actual == expected) = false)
    (root : (actual == "java.lang.Object" || actual == "java.lang.Record") = false)
    (found : Sem.findClass doc actual = some c)
    (tail : Complete doc c.super expected steps result) :
    Complete doc actual expected (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n =>
    simpa only [Sem.subclassPrefix, different, root, Bool.false_eq_true,
      ↓reduceIte, found, bind, Option.bind_some] using tail n (by omega)

/-- A closed bad-chain source that excludes the target never reaches it.
The induction uses the named closure, not an enumeration of that source. -/
theorem complete_bad (doc : Sem.Ir.Doc) (bad : List String)
    (closed : PreparedClassChain.ClosedBad doc bad bad) (actual expected : String)
    (inside : bad.contains actual = true) (outside : bad.contains expected = false) :
    Complete doc actual expected 0 none := by
  have all : ∀ fuel name, name ∈ bad → Sem.subclassPrefix doc expected fuel name = none := by
    intro fuel
    induction fuel with
    | zero => intros; rfl
    | succ fuel ih =>
      intro name member
      obtain ⟨c, root, found, next⟩ := closed name member
      have different : (name == expected) = false := by
        apply beq_eq_false_iff_ne.mpr
        intro same
        subst name
        have yes : bad.contains expected = true := List.contains_iff_mem.mpr member
        rw [outside] at yes
        cases yes
      simpa only [Sem.subclassPrefix, different, root, Bool.false_eq_true,
        ↓reduceIte, found, bind, Option.bind_some] using
        ih c.super (List.contains_iff_mem.mp next)
  intro fuel _
  exact all fuel actual (List.contains_iff_mem.mp inside)

theorem subclass_missing (doc : Sem.Ir.Doc) (actual expected : String)
    (missing : Sem.findClass doc expected = none) : Sem.subclass doc actual expected = none := by
  simp [Sem.subclass, missing]

theorem subclass_chain (doc : Sem.Ir.Doc) (actual expected : String) (c : Sem.Ir.Class)
    (chain : List Sem.Ir.Class) (member : Bool)
    (found : Sem.findClass doc expected = some c)
    (selected : Sem.classChain doc actual = some chain)
    (checked : PreparedNodeMembership.contains expected (some chain) = member) :
    Sem.subclass doc actual expected = some member := by
  simpa [Sem.subclass, found, selected, PreparedNodeMembership.contains] using
    congrArg some checked

theorem subclass_prefix (doc : Sem.Ir.Doc) (actual expected : String) (c : Sem.Ir.Class)
    (result : Option Bool) (found : Sem.findClass doc expected = some c)
    (selected : Sem.classChain doc actual = none)
    (checked : Sem.subclassPrefix doc expected (doc.classes.length + 1) actual = result) :
    Sem.subclass doc actual expected = result := by
  simp only [Sem.subclass, found, bind, Option.bind_some, selected, checked]

structure PrefixFact where
  steps : Nat
  value : Expr
  complete : Expr

structure Fact where
  value : Expr
  equation : Expr

private initialize prefixes : EnvExtension (ClosedMetadata.Cache PrefixFact) ←
  ClosedMetadata.register PrefixFact
private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def key (doc actual expected : Expr) : MetaM Expr :=
  mkAppM ``Sem.subclass #[doc, actual, expected]

private def inputs (doc actual expected : Expr) : MetaM Unit := do
  if #[doc, actual, expected].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.subclass.open"
  let .lit (.strVal _) := actual | throwError "tv.subclass.name"
  let .lit (.strVal _) := expected | throwError "tv.subclass.name"
  discard <| Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])

def getPrefix (doc actual expected : Expr) : MetaM PrefixFact := do
  let some fact ← ClosedMetadata.find? prefixes (← key doc actual expected)
    | throwError "tv.subclass.prefix.unprepared"
  return fact

/-- Compose the selected target with the prepared ancestry of the actual class. -/
def find? (doc actual expected : Expr) : MetaM (Option Fact) := do
  if let some fact ← ClosedMetadata.find? facts (← key doc actual expected) then return some fact
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let some selected ← SourceSelect.find? source
    (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) expected) | return none
  let found := mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, expected]) selected.value)
  if selected.value.isAppOfArity ``Option.none 1 then
    let value ← mkAppOptM ``Option.none #[some (mkConst ``Bool)]
    let equation ← mkAppM ``subclass_missing #[doc, actual, expected, found]
    return some {value, equation}
  unless selected.value.isAppOfArity ``Option.some 2 do return none
  let some chain ← PreparedClassChain.find? doc actual | return none
  let c := selected.value.appArg!
  if chain.value.isAppOfArity ``Option.some 2 then
    let some member ← PreparedNodeMembership.find? doc actual expected | return none
    let answer := toExpr member.value
    let equation ← mkAppM ``subclass_chain #[doc, actual, expected, c,
      chain.value.appArg!, answer, found, chain.equation, member.equation]
    return some {value := ← mkAppM ``Option.some #[answer], equation}
  unless chain.value.isAppOfArity ``Option.none 1 do return none
  let fuel ← mkAppM ``HAdd.hAdd #[← mkAppM ``List.length #[source], mkNatLit 1]
  let some (value, prior) ← PreparedSubclassIndex.equationAt? doc expected fuel actual | return none
  let equation ← mkAppM ``subclass_prefix #[doc, actual, expected, c, value, found, chain.equation, prior]
  return some {value, equation}

def get (doc actual expected : Expr) : MetaM Fact := do
  let some fact ← find? doc actual expected
    | throwError "tv.subclass.unprepared"
  return fact

private def savePrefix (doc actual expected : Expr) (steps : Nat) (value proof : Expr) :
    MetaM PrefixFact := do
  let count ← Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  unless steps ≤ count.size + 1 do throwError "tv.subclass.prefix.bound"
  let proof ← DocumentFacts.proof (mkExpectedPropHint proof
    (← mkAppM ``Complete #[doc, actual, expected, mkNatLit steps, value]))
  let fact := {steps, value, complete := proof}
  ClosedMetadata.remember prefixes (← key doc actual expected) fact
  return fact

def equationAt (doc expected fuel actual : Expr) : MetaM (Expr × Expr) := do
  let some fact ← ClosedMetadata.find? prefixes (← key doc actual expected)
    | do
      if let some fact ← PreparedSubclassIndex.equationAt? doc expected fuel actual then return fact
      throwError "tv.subclass.prefix.unprepared"
  let bound ← PreparedClassFuel.bound doc fact.steps fuel
  return (fact.value, ← DocumentFacts.proof (mkAppN fact.complete #[fuel, bound]))

/-- Equality and roots precede lookup, just as in the executable semantics. -/
def preparePrefix (doc actual expected : Expr) : MetaM PrefixFact := do
  inputs doc actual expected
  if let some fact ← ClosedMetadata.find? prefixes (← key doc actual expected) then return fact
  let .lit (.strVal text) := actual | throwError "tv.subclass.name"
  let same := actual == expected
  let equality ← DocumentFacts.equation (← mkAppM ``BEq.beq #[actual, expected]) (toExpr same)
  let root := text == "java.lang.Object" || text == "java.lang.Record"
  let rootEq ← DocumentFacts.equation (← mkAppM ``Bool.or
    #[← mkAppM ``BEq.beq #[actual, mkStrLit "java.lang.Object"],
      ← mkAppM ``BEq.beq #[actual, mkStrLit "java.lang.Record"]]) (toExpr root)
  if same then
    return ← savePrefix doc actual expected 1 (← mkAppM ``Option.some #[toExpr true])
      (← mkAppM ``complete_same #[doc, actual, expected, equality])
  if root then
    return ← savePrefix doc actual expected 1 (← mkAppM ``Option.some #[toExpr false])
      (← mkAppM ``complete_root #[doc, actual, expected, equality, rootEq])
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let selected ← SourceSelect.get source
    (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) actual)
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, actual]) selected.value))
  if selected.value.isAppOfArity ``Option.none 1 then
    return ← savePrefix doc actual expected 1
      (← mkAppOptM ``Option.none #[some (mkConst ``Bool)])
      (← mkAppM ``complete_missing #[doc, actual, expected, equality, rootEq, found])
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.subclass.lookup"
  let c := selected.value.appArg!
  let parentQuery ← mkAppM ``Sem.Ir.Class.super #[c]
  let parent ← withTransparency .all <| whnf parentQuery
  let .lit (.strVal _) := parent | throwError "tv.subclass.parent"
  let tail ← getPrefix doc parent expected
  let fn ← withLocalDeclD `parent (mkConst ``String) fun parent => do
    mkLambdaFVars #[parent] (← mkAppM ``Complete
      #[doc, parent, expected, mkNatLit tail.steps, tail.value])
  let prior ← mkEqMP (← mkEqSymm (← mkCongrArg fn
    (← DocumentFacts.equation parentQuery parent))) tail.complete
  savePrefix doc actual expected (tail.steps + 1) tail.value
    (← mkAppM ``complete_step #[doc, actual, expected, c, mkNatLit tail.steps,
      tail.value, equality, rootEq, found, prior])

def prepareBad (doc bad actual expected : Expr) : MetaM PrefixFact := do
  inputs doc actual expected
  let closed ← PreparedClassChain.getClosed doc bad bad
  let inside ← SourceContains.get bad actual
  let outside ← SourceContains.get bad expected
  unless inside.value do throwError "tv.subclass.prefix.outside"
  if outside.value then throwError "tv.subclass.prefix.target.inside"
  savePrefix doc actual expected 0 (← mkAppOptM ``Option.none #[some (mkConst ``Bool)])
    (← mkAppM ``complete_bad #[doc, bad, closed, actual, expected,
      inside.equation, outside.equation])

def prepare (doc actual expected : Expr) : MetaM Fact := do
  inputs doc actual expected
  let query ← key doc actual expected
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let selected ← SourceSelect.get source
    (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) expected)
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, expected]) selected.value))
  let (value, checked) ← if selected.value.isAppOfArity ``Option.none 1 then
      pure (← mkAppOptM ``Option.none #[some (mkConst ``Bool)],
        ← mkAppM ``subclass_missing #[doc, actual, expected, found])
    else do
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.subclass.lookup"
      let c := selected.value.appArg!
      let chain ← PreparedClassChain.get doc actual
      let member ← PreparedNodeMembership.prepare doc actual expected
      if chain.value.isAppOfArity ``Option.some 2 then
        pure (← mkAppM ``Option.some #[toExpr member.value],
          ← mkAppM ``subclass_chain #[doc, actual, expected, c, chain.value.appArg!,
            toExpr member.value, found, chain.equation, member.equation])
      else
        unless chain.value.isAppOfArity ``Option.none 1 do throwError "tv.subclass.chain"
        let fuel ← mkAppM ``HAdd.hAdd #[← mkAppM ``List.length #[source], mkNatLit 1]
        let (value, prior) ← equationAt doc expected fuel actual
        pure (value, ← mkAppM ``subclass_prefix
          #[doc, actual, expected, c, value, found, chain.equation, prior])
  let fact := {value, equation := ← DocumentFacts.proof checked}
  ClosedMetadata.remember facts query fact
  return fact

elab "achates_tv_subclass_prefix " doc:term:max actual:str expected:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| preparePrefix (← instantiateMVars doc)
      (mkStrLit actual.getString) (mkStrLit expected.getString)

elab "achates_tv_subclass_prefix_bad " doc:term:max bad:term:max actual:str expected:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let bad ← Elab.Term.elabTermEnsuringType bad
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareBad (← instantiateMVars doc) (← instantiateMVars bad)
      (mkStrLit actual.getString) (mkStrLit expected.getString)

elab "achates_tv_subclass " doc:term:max actual:str expected:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc)
      (mkStrLit actual.getString) (mkStrLit expected.getString)

end AchatesProof.Tv.PreparedSubclass
