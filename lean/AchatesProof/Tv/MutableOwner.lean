import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.ValueFrame

/-! The original dynamic-owner check, with its two tests commuted so a
proved non-value class need not traverse its superclass chain first. -/
namespace Sem.Tv
open Ir

def mutableOwnerGuarded (doc : Doc) (owner : String) : Bool :=
  doc.classes.all fun c => !valueClassGuarded doc c.name || !(subclass doc c.name owner).getD false

theorem mutableOwnerGuarded_eq (doc : Doc) (owner : String) :
    mutableOwnerGuarded doc owner = mutableOwner doc owner := by
  unfold mutableOwnerGuarded mutableOwner
  apply congrArg (List.all doc.classes)
  funext c
  rw [valueClassGuarded_eq]
  exact Bool.or_comm _ _


theorem owner_chain_no_children (doc : Doc) (owner : String)
    (noChild : ∀ c ∈ doc.classes, c.super ≠ owner) (fuel : Nat) (actual : String)
    (chain : List Class) (hc : classChain.go doc fuel actual = some chain)
    (ha : chain.any (fun c => c.name == owner) = true) : actual = owner := by
  induction fuel generalizing actual chain with
  | zero => simp [classChain.go] at hc
  | succ fuel ih =>
    simp only [classChain.go] at hc
    split at hc
    · cases hc
      simp at ha
    · obtain ⟨c,found,hc⟩ := Option.bind_eq_some_iff.mp hc
      obtain ⟨rest,hrest,hc⟩ := Option.bind_eq_some_iff.mp hc
      cases hc
      have cases' : (c.name == owner) = true ∨ rest.any (fun c => c.name == owner) = true := by
        simpa only [List.any_cons,Bool.or_eq_true] using ha
      rcases cases' with head | tail
      · exact (findClass_record doc actual c found).2.symm.trans (beq_iff_eq.mp head)
      · exact False.elim ((noChild c (findClass_record doc actual c found).1)
          (ih c.super rest hrest tail))

theorem owner_prefix_no_children (doc : Doc) (owner : String)
    (noChild : ∀ c ∈ doc.classes, c.super ≠ owner) (fuel : Nat) (actual : String)
    (hs : subclassPrefix doc owner fuel actual = some true) : actual = owner := by
  induction fuel generalizing actual with
  | zero => simp [subclassPrefix] at hs
  | succ fuel ih =>
    simp only [subclassPrefix] at hs
    split at hs
    · rename_i same
      exact beq_iff_eq.mp same
    · split at hs
      · cases hs
      · obtain ⟨c,found,below⟩ := Option.bind_eq_some_iff.mp hs
        exact False.elim ((noChild c (findClass_record doc actual c found).1)
          (ih c.super below))

theorem owner_subclass_no_children (doc : Doc) (owner actual : String)
    (noChild : ∀ c ∈ doc.classes, c.super ≠ owner)
    (hs : subclass doc actual owner = some true) : actual = owner := by
  simp only [subclass] at hs
  obtain ⟨_,_,hs⟩ := Option.bind_eq_some_iff.mp hs
  cases hchain : classChain doc actual with
  | none =>
    simp only [hchain] at hs
    exact owner_prefix_no_children doc owner noChild (doc.classes.length + 1) actual hs
  | some chain =>
    simp only [hchain] at hs
    exact owner_chain_no_children doc owner noChild (doc.classes.length + 1) actual chain
      hchain (Option.some.inj hs)

def ownerHasNoChildren (doc : Doc) (owner : String) : Bool :=
  doc.classes.all fun c => c.super != owner

theorem mutableOwner_of_leaf (doc : Doc) (owner : String)
    (leaf : ownerHasNoChildren doc owner = true) (notValue : valueClass doc owner = false) :
    mutableOwner doc owner = true := by
  have noChild : ∀ c ∈ doc.classes, c.super ≠ owner := by
    intro c hc heq
    have checked := List.all_eq_true.mp leaf c hc
    simp [heq] at checked
  unfold mutableOwner
  apply List.all_eq_true.mpr
  intro c _
  cases hs : subclass doc c.name owner with
  | none => simp
  | some result =>
    cases result with
    | false => simp
    | true =>
      have same := owner_subclass_no_children doc owner c.name noChild hs
      simp [same,notValue]

/-- An immutable owner with a successful self chain already witnesses the
failure of the original dynamic-owner check. Reflexivity is checked, not
assumed for malformed class tables. -/
theorem mutableOwner_false_of_value (doc : Doc) (owner : String)
    (value : valueClass doc owner = true) (self : subclass doc owner owner = some true) :
    mutableOwner doc owner = false := by
  cases found : findClass doc owner with
  | none => simp [subclass,found] at self
  | some c =>
    cases checked : mutableOwner doc owner with
    | false => rfl
    | true =>
      have all : doc.classes.all (fun c =>
          !(subclass doc c.name owner).getD false || !valueClass doc c.name) = true := checked
      have row := List.all_eq_true.mp all c (findClass_record doc owner c found).1
      have name := (findClass_record doc owner c found).2
      simp [name,value,self] at row

end Sem.Tv

namespace AchatesProof.Tv.MutableOwner
open Lean Meta Elab Tactic

private initialize cache : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

/-- Try the leaf proof only for the already cheap negative class cases.
An immutable owner's recursive classification keeps its original path. -/
private def leafProof? (doc owner : Expr) : MetaM (Option Expr) := do
  let selected ← ClassFacts.value (← mkAppM ``Sem.findClass #[doc,owner])
  unless selected.isAppOfArity ``Option.some 2 do return none
  let cls := selected.appArg!
  let unsealed ← mkAppM ``Option.isNone #[← mkAppM ``Sem.Ir.Class.sealed #[cls]]
  let fields ← mkAppM ``List.all
    #[← mkAppM ``Sem.Ir.Class.fields #[cls],mkConst ``Sem.Tv.valueFieldCandidate]
  let candidate ← withTransparency .all <| whnf (← mkAppM ``Bool.and #[unsealed,fields])
  unless candidate.isConstOf ``Bool.false do return none
  let (kind,notValue) ← ValueGraph.classEquation (mkApp2 (mkConst ``Sem.valueClass) doc owner)
  unless kind.isConstOf ``Bool.false do return none
  let check := mkApp2 (mkConst ``Sem.Tv.ownerHasNoChildren) doc owner
  let some leaf ← ValueGraph.closedEquation? check (mkConst ``Bool.true) | return none
  return some (← mkAppM ``Sem.Tv.mutableOwner_of_leaf #[doc,owner,leaf,notValue])

/-- The owner's own immutable row is a sufficient negative witness. -/
private def valueProof? (doc owner : Expr) : MetaM (Option Expr) := do
  let (kind,value) ← ValueGraph.classEquation (mkApp2 (mkConst ``Sem.valueClass) doc owner)
  unless kind.isConstOf ``Bool.true do return none
  let query ← mkAppM ``Sem.subclass #[doc,owner,owner]
  let result ← ClassFacts.value query
  unless result.isAppOfArity ``Option.some 2 do return none
  unless (← withTransparency .all <| whnf result.appArg!).isConstOf ``Bool.true do return none
  let expected ← mkAppM ``Option.some #[mkConst ``Bool.true]
  let type ← mkEq query expected
  let self ← ClassFacts.refl query
  unless ← isDefEq (← inferType self) type do return none
  return some (← mkAppM ``Sem.Tv.mutableOwner_false_of_value
    #[doc,owner,value,mkExpectedPropHint self type])

/-- Both outcomes certify the original query on the complete document and
owner. Open metadata keeps its original reduction; no heap or method proof
is part of the closed cache. -/
def equation (doc owner : Expr) : MetaM (Expr × Expr) := do
  let query := mkApp2 (mkConst ``Sem.Tv.mutableOwner) doc owner
  let closed := !query.hasFVar && !query.hasMVar && !query.hasLooseBVars
  if closed then
    if let some result ← ClosedMetadata.find? cache query then return result
    if let some proof ← leafProof? doc owner then
      let value := mkConst ``Bool.true
      ClosedMetadata.remember cache query (value,proof)
      return (value,proof)
    if let some proof ← valueProof? doc owner then
      let value := mkConst ``Bool.false
      ClosedMetadata.remember cache query (value,proof)
      return (value,proof)
    let guarded := mkApp2 (mkConst ``Sem.Tv.mutableOwnerGuarded) doc owner
    let same := mkApp2 (mkConst ``Sem.Tv.mutableOwnerGuarded_eq) doc owner
    for name in [``Bool.true,``Bool.false] do
      let value := mkConst name
      if let some proof ← ValueGraph.closedEquation? guarded value then
        let proof ← mkEqTrans (← mkEqSymm same) proof
        ClosedMetadata.remember cache query (value,proof)
        return (value,proof)
  let value ← withTransparency .all <| whnf query
  return (value,mkExpectedPropHint (← ClassFacts.refl value) (← mkEq query value))

end AchatesProof.Tv.MutableOwner
