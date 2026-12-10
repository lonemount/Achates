import AchatesProof.Templates
import AchatesProof.Models.Funs
import AchatesProof.TemplateChecks

namespace AchatesProof.TemplatesTest
open Models

-- Honest instances: all parameter names and hpre resolve in the proof.
def mine (_x : JInt) : JResult JInt := .ok 0#32

achates_theorem exnFree honestExn (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by
  have hx : x = 0#32 := hpre
  subst x
  exact ⟨0#32, rfl⟩
achates_witness exnFree honestExn 0#32

achates_theorem funCorrect honestCorrect (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  spec := (fun _ => 0#32) := by
  have hx : x = 0#32 := hpre
  subst x
  rfl
achates_witness funCorrect honestCorrect 0#32

achates_theorem equivModel honestEquiv (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  fn := (mine) := by
  have hx : x = 0#32 := hpre
  subst x
  rfl
achates_witness equivModel honestEquiv 0#32

achates_theorem loopInv honestInv (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  post := (fun x r => r = x) witness := (0#32) := by
  constructor
  · intro a hpre r hr
    subst a
    cases hr
    rfl
  · exact ⟨0#32, rfl⟩
achates_witness loopInv honestInv 0#32


/-- info: AchatesProof.TemplatesTest.honestExn (x : JInt) (hpre : x = 0#32) : ∃ r, g x = JResult.ok r -/
#guard_msgs in
#check honestExn

/-- info: AchatesProof.TemplatesTest.honestCorrect (x : JInt) (hpre : x = 0#32) : g x = JResult.ok 0#32 -/
#guard_msgs in
#check honestCorrect

/-- info: AchatesProof.TemplatesTest.honestEquiv (x : JInt) (hpre : x = 0#32) : mine x = g x -/
#guard_msgs in
#check honestEquiv

/-- info: AchatesProof.TemplatesTest.honestInv :
  (∀ (x : JInt), x = 0#32 → ∀ (r : JInt), g x = JResult.ok r → r = x) ∧ ∃ r, g 0#32 = JResult.ok r -/
#guard_msgs in
#check honestInv

-- Every schema also builds with no parameters: pre is a Prop, witness empty.
def sevenConsumer : JResult JInt := .ok 7#32

achates_theorem exnFree zeroExn where
  (pre := True) (model := _root_.AchatesProof.Models.seven) := by
  have : True := hpre
  exact ⟨7#32, rfl⟩
achates_witness exnFree zeroExn

achates_theorem funCorrect zeroCorrect where
  (pre := True) (model := _root_.AchatesProof.Models.seven)
  spec := (7#32) := by
  have : True := hpre
  rfl
achates_witness funCorrect zeroCorrect

achates_theorem equivModel zeroEquiv where
  (pre := True) (model := _root_.AchatesProof.Models.seven)
  fn := (sevenConsumer) := by
  have : True := hpre
  rfl
achates_witness equivModel zeroEquiv

achates_theorem loopInv zeroInv where
  (pre := True) (model := _root_.AchatesProof.Models.seven)
  post := (fun r => r = 7#32) witness := () := by
  constructor
  · intro hpre r hr
    have : True := hpre
    exact JResult.ok.inj hr.symm
  · exact ⟨7#32, rfl⟩
achates_witness loopInv zeroInv

/-- info: AchatesProof.TemplatesTest.zeroExn (hpre : True) : ∃ r, seven = JResult.ok r -/
#guard_msgs in
#check zeroExn

/-- info: AchatesProof.TemplatesTest.zeroCorrect (hpre : True) : seven = JResult.ok 7#32 -/
#guard_msgs in
#check zeroCorrect

/-- info: AchatesProof.TemplatesTest.zeroEquiv (hpre : True) : sevenConsumer = seven -/
#guard_msgs in
#check zeroEquiv

/-- info: AchatesProof.TemplatesTest.zeroInv : (True → ∀ (r : JInt), seven = JResult.ok r → r = 7#32) ∧ ∃ r, seven = JResult.ok r -/
#guard_msgs in
#check zeroInv

-- These exact types also pin every schema instance through the kernel.
example : ∀ x, (fun x => x = 0#32) x → ∃ r, g x = JResult.ok r := honestExn
example : ∀ x, (fun x => x = 0#32) x → g x = JResult.ok ((fun _ => 0#32) x) := honestCorrect
example : ∀ x, (fun x => x = 0#32) x → mine x = g x := honestEquiv
example : (∀ x, x = 0#32 → ∀ r, g x = JResult.ok r → r = x) ∧
    ∃ r, g 0#32 = JResult.ok r := honestInv

-- Admitted weak forms, deliberately: one input; True pre/post; constant spec;
-- and a consumer alias of a *different* model, as disclosed by the design.
abbrev always (_ : JInt) : Prop := True
def identitySpec (x : JInt) : JInt := x
def aliasOfOther := h
achates_theorem funCorrect constantHoles (x : JInt) where
  (pre := always) (model := _root_.AchatesProof.Models.h)
  spec := (identitySpec) := by rfl
achates_witness funCorrect constantHoles 1#32
achates_theorem loopInv weakPost (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h)
  post := (fun _ _ => True) witness := (0#32) := by
  exact ⟨fun _ _ _ _ => True.intro, 0#32, rfl⟩
achates_witness loopInv weakPost 0#32
achates_theorem equivModel aliasPermitted (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  fn := (aliasOfOther) := by
  have hx : x = 0#32 := hpre
  subst x
  rfl
achates_witness equivModel aliasPermitted 0#32

-- Array parameters and the two-input order are checked, too.
achates_theorem exnFree twoParams (x : JInt) (a : JArrayRef JInt) where
  (pre := fun _ _ => True) (model := _root_.AchatesProof.Models.two) := by
  exact ⟨x, rfl⟩
achates_witness exnFree twoParams 0#32, some ⟨[1#32], by decide⟩

-- Types' constructors and projections are data, even when the model uses them.
-- Exercise preconditions, specifications and witness inputs across that import.
achates_theorem exnFree objectWrite (c : Option Cell.«#T») (v : JInt) where
  (pre := fun c _ => c ≠ none) (model := _root_.AchatesProof.Models.Cell.write) := by
  cases c with
  | none => exact absurd rfl hpre
  | some c =>
    exact ⟨_, by simp only [Cell.write, Java.putfield, Java.putfield.holder.eq,
      Java.putfield.real, JField.storeField]; rfl⟩
achates_witness exnFree objectWrite some Cell.«#zero», 0#32

achates_theorem funCorrect objectRead (c : Option Cell.«#T») where
  (pre := fun c => c ≠ none) (model := _root_.AchatesProof.Models.Cell.read)
  spec := (fun c => match c with | some c => c.«#value» | none => 0#32) := by
  cases c with
  | none => exact absurd rfl hpre
  | some c =>
    simp only [Cell.read, Java.getfield, Java.getfield.holder.eq,
      Java.getfield.real, JField.loadField]
achates_witness funCorrect objectRead some Cell.«#zero»

-- Pin actual matcher sharing across the import, not just equal match syntax.
run_meta do
  let env ← Lean.getEnv
  let some info := env.find? ``matcherBorrower | throwError "missing borrower"
  let some value := info.value? | throwError "missing borrower body"
  unless value.getUsedConstants.contains ``matcherOwner.match_1 &&
      Lean.Meta.isMatcherCore env ``matcherOwner.match_1 do
    throwError "borrower must use owner's registered matcher"

def throughMatcherOwner := matcherOwner
def throughMatcherBorrower := matcherBorrower

achates_theorem equivModel sharedMatcherBorrower (c : Option Cell.«#T») where
  (pre := fun c => c = none) (model := _root_.AchatesProof.Models.matcherBorrower)
  fn := (throughMatcherOwner) := by subst c; rfl
achates_witness equivModel sharedMatcherBorrower none

/-- info: AchatesProof.TemplatesTest.sharedMatcherBorrower (c : Option Cell.«#T») (hpre : c = none) :
  throughMatcherOwner c = matcherBorrower c -/
#guard_msgs in
#check sharedMatcherBorrower

achates_theorem equivModel sharedMatcherOwner (c : Option Cell.«#T») where
  (pre := fun c => c = none) (model := _root_.AchatesProof.Models.matcherOwner)
  fn := (throughMatcherBorrower) := by subst c; rfl
achates_witness equivModel sharedMatcherOwner none

/-- info: AchatesProof.TemplatesTest.sharedMatcherOwner (c : Option Cell.«#T») (hpre : c = none) :
  throughMatcherBorrower c = matcherOwner c -/
#guard_msgs in
#check sharedMatcherOwner

-- Structural recursion keeps each body's functional under its own name.
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.fuelOdd._f -/
#guard_msgs in
achates_theorem exnFree refused (fuel : Nat) (x : JInt) where
  (pre := fun _ _ => let _f := fuelEven; True)
  (model := _root_.AchatesProof.Models.fuelOdd) := by trivial

-- Binder types are checked without locals, then inserted as expressions.
-- A context-sensitive tactic must not be rerun after introducing a.
achates_theorem funCorrect checkedBinders (a : JInt)
    (b : by first | (guard_hyp a; exact {v : JInt // v ≠ 0#32}) | exact JInt) where
  (pre := fun _ _ => True) (model := _root_.AchatesProof.Models.k)
  spec := (fun a b => a + b) := by rfl
achates_witness funCorrect checkedBinders 0#32, 0#32
example : ∀ a b : JInt, True → k a b = .ok (a + b) := checkedBinders

achates_theorem loopInv checkedInnerBinders (a : JInt)
    (b : by first | (guard_hyp a; exact {v : JInt // v ≠ 0#32}) | exact JInt) where
  (pre := fun _ _ => True) (model := _root_.AchatesProof.Models.k)
  post := (fun a b r => r = a + b) witness := (0#32, 0#32) := by
  exact ⟨fun _ _ _ _ hr => JResult.ok.inj hr.symm, 0#32, rfl⟩
achates_witness loopInv checkedInnerBinders 0#32, 0#32
example : (∀ a b : JInt, True → ∀ r, k a b = .ok r → r = a + b) ∧
    ∃ r, k 0#32 0#32 = .ok r := checkedInnerBinders

/-- info: AchatesProof.TemplatesTest.checkedInnerBinders :
  (∀ (a b : JInt), True → ∀ (r : JInt), k a b = JResult.ok r → r = a + b) ∧ ∃ r, k 0#32 0#32 = JResult.ok r -/
#guard_msgs in
#check checkedInnerBinders

-- Complete the two-parameter schema matrix with a consumer's own function.
def sumConsumer (a b : JInt) : JResult JInt := .ok (a + b)
achates_theorem equivModel twoEquiv (a : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.AchatesProof.Models.k)
  fn := (sumConsumer) := by rfl
achates_witness equivModel twoEquiv 0#32, 0#32

-- A prefix alone is no reason to reserve a binder's name.
achates_theorem funCorrect ordinaryAchatesName (achatesInput : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h)
  spec := (fun x => x) := by
  have : h achatesInput = .ok achatesInput := rfl
  exact this
achates_witness funCorrect ordinaryAchatesName 7#32

-- Both members of a mutual block remain models. A reference to its first
-- member reaches the shared implementation of the second (review O2).
achates_theorem funCorrect mutualMember (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.odd)
  spec := (fun _ => false) := by subst x; rw [odd.eq_1]; rfl
achates_witness funCorrect mutualMember 0#32

/-- error: hole reach rule: reaches model declaration AchatesProof.Models.even.mutual -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun _ => let _f := even; True) (model := _root_.AchatesProof.Models.odd) := by trivial

def throughMutualSibling := even

/-- error: hole reach rule: reaches model declaration AchatesProof.Models.even.mutual -/
#guard_msgs in
achates_theorem equivModel refused (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.odd)
  fn := (throughMutualSibling) := by trivial

-- Implementations of independent models are still allowed in holes.
achates_theorem exnFree independentBlock (x : JInt) where
  (pre := fun _ => let _f := even; True) (model := _root_.AchatesProof.Models.h) := by
  exact ⟨x, rfl⟩
achates_witness exnFree independentBlock 0#32

-- Helpers whose *values*, including an opaque definition and a theorem proof,
-- reveal model dependencies that a type-only or direct-name walk would miss.
def helper (x : JInt) : JInt := match g x with | .ok v => v | _ => 0#32
opaque opaqueHelper (x : JInt) : JInt := helper x
def okB : JResult JInt → Bool | .ok _ => true | _ => false
theorem aboutG (x : JInt) : ∃ v, g x = .ok v ∨ g x = .div := by
  by_cases hx : x = 0#32
  · exact ⟨0#32, Or.inl (by simp [g, hx])⟩
  · exact ⟨0#32, Or.inr (by simp [g, hx])⟩
theorem _root_.AchatesProof.Models.g.tag : True := True.intro
opaque proofHelper : True := by
  have _ := Models.g.tag
  exact True.intro

theorem someThm (x : JInt) (_hp : x = 0#32) : ∃ y : JInt, y = x := ⟨x, rfl⟩

abbrev MyInt := JInt
def aliasesG := g

section
variable (sectionX : JInt)

-- refusal subtype
/-- error: binders type rule: expected exactly JInt, got { v // v = 0#32 } -/
#guard_msgs in
achates_theorem exnFree refused (x : {v : JInt // v = 0#32}) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal fin
/-- error: binders type rule: expected exactly JInt, got Fin 1 -/
#guard_msgs in
achates_theorem exnFree refused (n : Fin 1) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal option
/-- error: binders type rule: expected exactly JInt, got Option JInt -/
#guard_msgs in
achates_theorem exnFree refused (x : Option JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal synonym
/-- error: binders type rule: expected exactly JInt, got MyInt -/
#guard_msgs in
achates_theorem exnFree refused (x : MyInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal reserved_r
/-- error: binders names rule: distinct names, not r or hpre -/
#guard_msgs in
achates_theorem exnFree refused (r : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal reserved_hpre
/-- error: binders names rule: distinct names, not r or hpre -/
#guard_msgs in
achates_theorem exnFree refused (hpre : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal reserved_root, in outer binders and loopInv's inner universal
/-- error: binders names rule: _root_ is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree refused («_root_» : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by trivial

/-- error: binders names rule: _root_ is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree refused («_root_».x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by trivial

/-- error: binders names rule: _root_ is reserved by the schema -/
#guard_msgs in
achates_theorem loopInv refused («_root_» : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h)
  post := (fun _ _ => True) witness := (0#32) := by trivial

-- refusal reserved_placeholder
/-- error: binders names rule: placeholder «achates.pre» is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree refused («achates.pre» : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

/-- error: binders names rule: placeholder «achates.pre» is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree refused (achates.pre : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by trivial

/-- error: binders names rule: placeholder «achates.T1» is reserved by the schema -/
#guard_msgs in
achates_theorem exnFree refused («achates.T1» : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by trivial

-- refusal too_few
/-- error: binders arity rule: expected 1, got 0 -/
#guard_msgs in
achates_theorem exnFree refused  where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal too_many
/-- error: binders arity rule: expected 1, got 2 -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) (y : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal duplicate
/-- error: binders names rule: distinct names, not r or hpre -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.k) := by exact ⟨0#32, rfl⟩

-- refusal local
/-- error: model module rule: model must be imported from AchatesProof.Models. -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.TemplatesTest.mine) := by exact ⟨0#32, rfl⟩

-- refusal loop
/-- error: model prefix rule: proper prefix AchatesProof.Models.k is a generated declaration -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.k.loop0) := by exact ⟨0#32, rfl⟩

-- refusal outline
/-- error: model prefix rule: proper prefix AchatesProof.Models.k is a generated declaration -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.k.outline1) := by exact ⟨0#32, rfl⟩

-- refusal join
/-- error: model prefix rule: proper prefix AchatesProof.Models.k is a generated declaration -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.k.join2) := by exact ⟨0#32, rfl⟩

-- refusal unrooted
/-- error: model rule: model must be named from _root_ -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := g) := by exact ⟨0#32, rfl⟩

-- refusal library
/-- error: model module rule: model must be imported from AchatesProof.Models. -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.id) := by exact ⟨0#32, rfl⟩

-- refusal bad_result
/-- error: model rule: not a model function -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.notModel) := by exact ⟨0#32, rfl⟩

-- refusal true_pre
/-- error: hole closed/typed rule: Type mismatch
  True
has type
  Prop
but is expected to have type
  JInt → Prop -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := True) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal captures_x
/-- error: hole closed/typed rule: Unknown identifier `x` -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun y => y = x) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal captures_section
/-- error: hole closed/typed rule: Unknown identifier `sectionX` -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun y => y = sectionX) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal unassigned
/-- error: hole closed/typed rule: hole closed rule: term must be closed with no metavariables -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := ?_) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal pre_reach
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32 ∨ okB (g x) = true) (model := _root_.AchatesProof.Models.g) := by exact ⟨0#32, rfl⟩

-- refusal helper
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_theorem funCorrect refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  spec := (helper) := by rfl

-- refusal opaque_helper
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_theorem funCorrect refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  spec := (opaqueHelper) := by rfl

-- refusal theorem_type
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_theorem funCorrect refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  spec := (fun x => Classical.choose (aboutG x)) := by rfl

-- refusal theorem_value
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g.tag -/
#guard_msgs in
achates_theorem funCorrect refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  spec := (fun _ => (fun (_ : True) => 0#32) proofHelper) := by rfl

-- refusal captures_hpre
/-- error: hole closed/typed rule: Unknown identifier `hpre` -/
#guard_msgs in
achates_theorem funCorrect refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  spec := (fun _ => Classical.choose (someThm 0#32 hpre)) := by rfl

-- refusal fn_captures_x
/-- error: hole closed/typed rule: Unknown identifier `x` -/
#guard_msgs in
achates_theorem equivModel refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  fn := (fun y => if y = x then .ok 1#32 else .div) := by rfl

-- refusal fn_lambda
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_theorem equivModel refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  fn := (fun a => g a) := by rfl

-- refusal fn_model
/-- error: fn module rule: expected a consumer constant outside models and libraries -/
#guard_msgs in
achates_theorem equivModel refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  fn := (h) := by rfl

-- refusal fn_library
/-- error: hole closed/typed rule: Type mismatch
  id
has type
  ?m.7 → ?m.7
but is expected to have type
  JInt → JResult JInt -/
#guard_msgs in
achates_theorem equivModel refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  fn := (id) := by rfl

-- refusal fn_reach
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_theorem equivModel refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  fn := (aliasesG) := by rfl

-- refusal post_reach
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_theorem loopInv refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  post := (fun x r => r = (match g x with | .ok v => v | _ => r))
  witness := (0#32) := by exact ⟨by intros; rfl, 0#32, rfl⟩

-- refusal witness_arity
/-- error: witness arity rule: expected 1, got 2 -/
#guard_msgs in
achates_theorem loopInv refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  post := (fun _ _ => True) witness := (0#32, 1#32) := by trivial

-- refusal witness_reach
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_theorem loopInv refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g)
  post := (fun _ _ => True) witness := (helper 0#32) := by trivial

-- refusal witness_mismatch
/-- error: loopInv witness differs from statement witness -/
#guard_msgs in
achates_witness loopInv honestInv 1#32

-- refusal missing_spec
/-- error: template holes rule: unexpected or missing hole for funCorrect -/
#guard_msgs in
achates_theorem funCorrect refused (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.g) := by rfl

-- refusal extra_spec
/-- error: template holes rule: unexpected or missing hole for exnFree -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) spec := (fun _ => 0#32) := by exact ⟨0#32, rfl⟩

end

structure WrappedPre where
  pre : JInt → Prop
instance : Coe WrappedPre (JInt → Prop) := ⟨WrappedPre.pre⟩
def wrappedPre : WrappedPre := ⟨fun _ => True⟩

-- refusal coercion
/-- error: hole closed/typed rule: coercions are not allowed -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := wrappedPre) (model := _root_.AchatesProof.Models.g) := by
  exact ⟨0#32, rfl⟩

-- refusal fn_library_module
/-- error: fn constant rule: expected a consumer constant -/
#guard_msgs in
achates_theorem equivModel refused (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.unit)
  fn := (Java.checkDivisor) := by rfl

-- A file cannot change which modules count as generated models.
/-- error: Unknown option `achates.modelModules` -/
#guard_msgs in
set_option achates.modelModules "AchatesProof"

-- Round 2: the provenance rule covers Lean-derived names and arbitrary names.
/-- error: model prefix rule: proper prefix AchatesProof.Models.k.loop0 is a generated declaration -/
#guard_msgs in
achates_theorem exnFree refused (a : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.AchatesProof.Models.k.loop0.mutual) := by trivial

/-- error: model prefix rule: proper prefix AchatesProof.Models.recursive is a generated declaration -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.recursive._unsafe_rec) := by trivial

/-- error: model prefix rule: proper prefix AchatesProof.Models.k is a generated declaration -/
#guard_msgs in
achates_theorem exnFree refused (a : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.AchatesProof.Models.k.handwritten) := by trivial

-- Importing a consumer's definition cannot turn it into a generated model.
/-- error: model module rule: model must be imported from AchatesProof.Models. -/
#guard_msgs in
achates_theorem exnFree refused (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.TemplateChecks.consumer) := by trivial

achates_theorem funCorrect methodNamedLoop (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.loop1)
  spec := (fun x => x) := by rfl
achates_witness funCorrect methodNamedLoop 0#32
/-- info: AchatesProof.TemplatesTest.methodNamedLoop (x : JInt) (hpre : True) : loop1 x = JResult.ok x -/
#guard_msgs in
#check methodNamedLoop
example : ∀ x, True → loop1 x = JResult.ok x := methodNamedLoop

-- The two ReviewWitness inputs now take the same path as statement holes.
/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_witness exnFree honestExn (let f := g; 0#32)

/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
achates_witness exnFree honestExn helper 0#32

def boxed : {_x : JInt // True} := ⟨0#32, trivial⟩
/-- error: hole closed/typed rule: coercions are not allowed -/
#guard_msgs in
achates_witness exnFree honestExn boxed

-- Statement witnesses also use the validator, including coercion rejection.
/-- error: hole closed/typed rule: coercions are not allowed -/
#guard_msgs in
achates_theorem loopInv refused (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.g)
  post := (fun _ _ => True) witness := (boxed) := by trivial

section
variable (sectionX : JInt)
/-- error: hole closed/typed rule: Unknown identifier `sectionX` -/
#guard_msgs in
achates_witness exnFree honestExn sectionX
end

-- False-precondition statements still cannot acquire a decided witness.
achates_theorem exnFree vacuous (x : JInt) where
  (pre := fun _ => False) (model := _root_.AchatesProof.Models.g) := by exact False.elim hpre
/-- error: Tactic `decide` proved that the proposition
  False
is false -/
#guard_msgs in
achates_witness exnFree vacuous 0#32

/-- info: 'AchatesProof.TemplatesTest.honestExn' does not depend on any axioms -/
#guard_msgs in
#print axioms honestExn
/-- info: 'AchatesProof.TemplatesTest.honestCorrect' does not depend on any axioms -/
#guard_msgs in
#print axioms honestCorrect
/-- info: 'AchatesProof.TemplatesTest.honestEquiv' does not depend on any axioms -/
#guard_msgs in
#print axioms honestEquiv
/-- info: 'AchatesProof.TemplatesTest.honestInv' does not depend on any axioms -/
#guard_msgs in
#print axioms honestInv

open Lean Elab Command in
run_cmd do
  if (← getEnv).contains `AchatesProof.TemplatesTest.refused then
    throwError "a refused command left a declaration"

-- These declarations deliberately bypass achates_theorem/achates_witness.
-- The public setters must never suffice to turn their tags into evidence.
open Lean Meta Elab Command Term

set_option linter.unusedVariables false in
theorem forgedStatement (a b : JInt) : True := trivial

theorem forgedWitness : True := trivial

private def inTestEnvironment (test : TermElabM Unit) : TermElabM Unit := do
  let env ← getEnv
  try test finally setEnv env

private def checkForgedStatement (change : Templates.Instance → TermElabM Templates.Instance) : TermElabM Unit := inTestEnvironment do
  let some inst := Templates.templateAttr.getParam? (← getEnv) ``checkedBinders
    | throwError "missing control statement"
  let inst ← change inst
  setEnv (← ofExcept (Templates.templateAttr.setParam (← getEnv) ``forgedStatement inst))
  Templates.verify ``forgedStatement

/-- error: template funCorrect type rule for AchatesProof.TemplatesTest.forgedStatement:
expected: ∀ (a b : JInt), True → k a b = JResult.ok (a + b)
actual: ∀ (a b : JInt), True -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement pure

/-- error: hole reach rule: reaches model declaration AchatesProof.Models.k -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement fun inst => do
  let pre ← instantiateMVars (← elabTermEnsuringType (← `(fun a b : JInt => k a b = JResult.ok (a + b)))
    (mkForall `a .default (Lean.mkConst ``JInt) (mkForall `b .default (Lean.mkConst ``JInt) (mkSort .zero))))
  return { inst with pre }

/-- error: binders type rule: expected exactly JInt, got JLong -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement fun inst => do
  return { inst with binders := #[(`a, Lean.mkConst ``JLong), inst.binders[1]!] }

/-- error: witness type rule for AchatesProof.TemplatesTest.forgedWitness:
expected: (fun x => x = 0#32) 0#32
actual: True -/
#guard_msgs in
run_cmd liftTermElabM <| inTestEnvironment do
  let input ← instantiateMVars (← elabTermEnsuringType (← `(0#32)) (Lean.mkConst ``JInt))
  setEnv (← ofExcept (Templates.witnessAttr.setParam (← getEnv) ``forgedWitness
    { theoremName := ``honestExn, inputs := #[input] }))
  Templates.verify ``forgedWitness

-- A kernel-defeq type is insufficient for a statement: Expr.equal is strict.
-- Renaming a recorded binder changes the schema expression even though it
-- proves the same proposition. Check against an otherwise honest declaration.
theorem renamedStatement (z : JInt) (hpre : (fun x => x = 0#32) z) :
    ∃ r, g z = JResult.ok r := honestExn z hpre

/-- error: template exnFree type rule for AchatesProof.TemplatesTest.renamedStatement:
expected: ∀ (x : JInt), x = 0#32 → ∃ r, g x = JResult.ok r
actual: ∀ (z : JInt), z = 0#32 → ∃ r, g z = JResult.ok r -/
#guard_msgs in
run_cmd liftTermElabM <| inTestEnvironment do
  let some inst := Templates.templateAttr.getParam? (← getEnv) ``honestExn
    | throwError "missing control statement"
  setEnv (← ofExcept (Templates.templateAttr.setParam (← getEnv) ``renamedStatement inst))
  Templates.verify ``renamedStatement

/-- error: unknown Achates template or schema fingerprint -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement fun inst => do
  return { inst with fingerprint := "forged" }

/-- error: template holes rule: unexpected or missing hole for funCorrect -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement fun inst => do
  return { inst with post := some inst.pre }

/-- error: binders names rule: distinct names, not r or hpre -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement fun inst => do
  return { inst with binders := #[inst.binders[0]!, inst.binders[0]!] }

/-- error: binders names rule: distinct names, not r or hpre -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement fun inst => do
  return { inst with binders := #[(`r, inst.binders[0]!.2), inst.binders[1]!] }

/-- error: hole typed rule: expected JInt → JInt → JInt, got Prop -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement fun inst => do
  return { inst with spec := some (Lean.mkConst ``True) }

/-- error: hole closed rule: term must be closed with no metavariables -/
#guard_msgs in
run_cmd liftTermElabM <| checkForgedStatement fun inst => do
  withLocalDeclD `localValue (Lean.mkConst ``JInt) fun x =>
    return { inst with spec := some x }

/-- error: loopInv witness differs from statement witness -/
#guard_msgs in
run_cmd liftTermElabM <| inTestEnvironment do
  let input ← instantiateMVars (← elabTermEnsuringType (← `(1#32)) (Lean.mkConst ``JInt))
  setEnv (← ofExcept (Templates.witnessAttr.setParam (← getEnv) ``forgedWitness
    { theoremName := ``honestInv, inputs := #[input] }))
  Templates.verify ``forgedWitness

/-- error: hole reach rule: reaches model declaration AchatesProof.Models.g -/
#guard_msgs in
run_cmd liftTermElabM <| inTestEnvironment do
  let input ← instantiateMVars (← elabTermEnsuringType (← `(helper 0#32)) (Lean.mkConst ``JInt))
  setEnv (← ofExcept (Templates.witnessAttr.setParam (← getEnv) ``forgedWitness
    { theoremName := ``honestExn, inputs := #[input] }))
  Templates.verify ``forgedWitness

-- Keyword and qualified binder names must reconstruct as the same identifiers.
achates_theorem exnFree quotedBinder («end» : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by
  exact ⟨«end», rfl⟩
achates_witness exnFree quotedBinder 0#32

-- Recheck the entire local instance/witness matrix through the public API.
run_cmd liftTermElabM <| inTestEnvironment do
  let env ← getEnv
  for (n, _) in env.constants.toList do
    if n.getPrefix == `AchatesProof.TemplatesTest &&
        ((Templates.templateAttr.getParam? env n).isSome ||
         (Templates.witnessAttr.getParam? env n).isSome) then
      Templates.verify n
  if (Templates.templateAttr.getParam? env ``forgedStatement).isSome ||
      (Templates.witnessAttr.getParam? env ``forgedWitness).isSome then
    throwError "a rejected tag escaped the guarded command"

end AchatesProof.TemplatesTest
