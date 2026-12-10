import AchatesProof.Templates
import ReviewM8T5i.Models.Funs
import ReviewM8T5i.Cmd

/-! M8-T5i review: statements the command must declare, as their schemas say (M8-T5:docs/promise/proof-templates.md at
b4d51dc37, sections 2 and 3; decision "M8-T5b", round 4, items 33 and 34). The module builds with no message.
Each statement is checked three ways: `#review_type` against the reviewer's own instance of the schema (alpha-equivalent
after beta reduction), the leading binders' names, and the `#check` line as Lean prints it. -/

-- Proofs name what they introduce, to show the order; some names go unused.
set_option linter.unusedVariables false

namespace ReviewM8T5i.Controls
open ReviewM8T5i.Models

/-! Zero parameters: `$binders*`, `$args*` and `$witness*` are empty, `$pre` is a `Prop`, `$spec` a value, `$post` of
type `R → Prop`, `$fn` of type `JResult R`; each schema binds `hpre` as a binder. -/

def sevenConsumer : JResult JInt := .ok 7#32

achates_theorem exnFree zExn where
  (pre := True) (model := _root_.ReviewM8T5i.Models.seven) := by
  exact ⟨7#32, rfl⟩
achates_witness exnFree zExn

achates_theorem funCorrect zCorrect where
  (pre := (2#32 + 2#32 = 4#32)) (model := _root_.ReviewM8T5i.Models.seven)
  spec := (7#32) := rfl
achates_witness funCorrect zCorrect

achates_theorem equivModel zEquiv where
  (pre := True) (model := _root_.ReviewM8T5i.Models.seven)
  fn := (sevenConsumer) := rfl
achates_witness equivModel zEquiv

-- The proof introduces hpre, r and the equation, in that order.
achates_theorem loopInv zInv where
  (pre := True) (model := _root_.ReviewM8T5i.Models.seven)
  post := (fun r => r = 7#32) witness := () := by
  refine ⟨?_, 7#32, rfl⟩
  intro (hpre : True) (r : JInt) (hr : seven = .ok r)
  exact (JResult.ok.inj hr).symm
achates_witness loopInv zInv

-- A result of type Unit, a post that holds of every value.
achates_theorem loopInv zTick where
  (pre := True) (model := _root_.ReviewM8T5i.Models.tick)
  post := (fun _ => True) witness := () := ⟨fun _ _ _ => trivial, (), rfl⟩
achates_witness loopInv zTick

#review_type zExn : True → ∃ r, seven = JResult.ok r
#review_type zCorrect : (2#32 + 2#32 = 4#32) → seven = JResult.ok 7#32
#review_type zEquiv : True → sevenConsumer = seven
#review_type zInv : (∀ (hpre : True), ∀ r, seven = JResult.ok r → (fun r => r = 7#32 : JInt → Prop) r) ∧
    ∃ r, seven = JResult.ok r
#review_type zTick : (∀ (hpre : True), ∀ r, tick = JResult.ok r → (fun (_ : Unit) => True) r) ∧ ∃ r, tick = JResult.ok r
#review_binders zExn : [hpre]
#review_binders zCorrect : [hpre]
#review_binders zEquiv : [hpre]
#review_binders zInv.1 : [hpre, r]
#review_binders zTick.1 : [hpre, r]

/-- info: ReviewM8T5i.Controls.zExn (hpre : True) : ∃ r, seven = JResult.ok r -/
#guard_msgs in #check zExn
/-- info: ReviewM8T5i.Controls.zCorrect (hpre : 2#32 + 2#32 = 4#32) : seven = JResult.ok 7#32 -/
#guard_msgs in #check zCorrect
/-- info: ReviewM8T5i.Controls.zEquiv (hpre : True) : sevenConsumer = seven -/
#guard_msgs in #check zEquiv
/-- info: ReviewM8T5i.Controls.zInv : (True → ∀ (r : JInt), seven = JResult.ok r → r = 7#32) ∧ ∃ r, seven = JResult.ok r -/
#guard_msgs in #check zInv

/-! Two parameters: the four schemas over `k a b = .ok (a + b)`. -/

def sumConsumer (a b : JInt) : JResult JInt := .ok (a + b)

achates_theorem exnFree tExn (a : JInt) (b : JInt) where
  (pre := fun a b => a = b) (model := _root_.ReviewM8T5i.Models.k) := ⟨a + b, rfl⟩
achates_witness exnFree tExn 3#32, 3#32

achates_theorem funCorrect tCorrect (a : JInt) (b : JInt) where
  (pre := fun a _ => a = 1#32) (model := _root_.ReviewM8T5i.Models.k)
  spec := (fun a b => b + a) := by rw [BitVec.add_comm]; rfl
achates_witness funCorrect tCorrect 1#32, 5#32

achates_theorem equivModel tEquiv (a : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  fn := (sumConsumer) := rfl
achates_witness equivModel tEquiv 0#32, 0#32

-- The proof introduces the inputs, hpre, r and the equation, in that order.
achates_theorem loopInv tInv (a : JInt) (b : JInt) where
  (pre := fun a b => a = b) (model := _root_.ReviewM8T5i.Models.k)
  post := (fun a b r => r = a + b) witness := (2#32, 2#32) := by
  refine ⟨?_, 4#32, rfl⟩
  intro (a : JInt) (b : JInt) (hpre : a = b) (r : JInt) (hr : k a b = .ok r)
  exact (JResult.ok.inj hr).symm
achates_witness loopInv tInv 2#32, 2#32

#review_type tExn : ∀ a b : JInt, a = b → ∃ r, k a b = JResult.ok r
#review_type tCorrect : ∀ a b : JInt, a = 1#32 → k a b = JResult.ok (b + a)
#review_type tEquiv : ∀ a b : JInt, True → sumConsumer a b = k a b
#review_type tInv : (∀ (a b : JInt) (hpre : a = b), ∀ r, k a b = JResult.ok r → r = a + b) ∧ ∃ r, k 2#32 2#32 = JResult.ok r
#review_binders tExn : [a, b, hpre]
#review_binders tCorrect : [a, b, hpre]
#review_binders tEquiv : [a, b, hpre]
#review_binders tInv.1 : [a, b, hpre, r]

/-- info: ReviewM8T5i.Controls.tExn (a b : JInt) (hpre : a = b) : ∃ r, k a b = JResult.ok r -/
#guard_msgs in #check tExn
/-- info: ReviewM8T5i.Controls.tInv :
  (∀ (a b : JInt), a = b → ∀ (r : JInt), k a b = JResult.ok r → r = a + b) ∧ ∃ r, k 2#32 2#32 = JResult.ok r -/
#guard_msgs in #check tInv

/-! Binder names. Reserved are exactly the placeholders the command writes into the schema's text at this arity
(`achates.T<i>` and `achates.w<i>` for i = 1 … n, `achates.model`, `.pre`, `.spec`, `.post`, `.fn`, `.proof`), with `r`,
`hpre` and a `_root_` head. Any other name, `achates`-prefixed or not, is an ordinary binder and keeps its name. -/

achates_theorem loopInv nPrefix (achatesInput : JInt) (achates : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  post := (fun a b r => r = a + b) witness := (1#32, 2#32) := by
  refine ⟨?_, 3#32, rfl⟩
  intro achatesInput achates _ r hr
  exact (JResult.ok.inj hr).symm
achates_witness loopInv nPrefix 1#32, 2#32
#review_binders nPrefix.1 : [achatesInput, achates, hpre, r]
/-- info: ReviewM8T5i.Controls.nPrefix :
  (∀ (achatesInput achates : JInt),
      True → ∀ (r : JInt), k achatesInput achates = JResult.ok r → r = achatesInput + achates) ∧
    ∃ r, k 1#32 2#32 = JResult.ok r -/
#guard_msgs in #check nPrefix

-- Not placeholders at arity 2: T3, w0, T0, a capital Pre, a placeholder with a suffix.
achates_theorem exnFree nOther («achates.T3» : JInt) («achates.w0» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k) := ⟨_, rfl⟩
achates_witness exnFree nOther 0#32, 0#32
#review_binders nOther : [«achates.T3», «achates.w0», hpre]

achates_theorem funCorrect nOther2 («achates.T0» : JInt) («achates.Pre» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  spec := (fun a b => a + b) := rfl
achates_witness funCorrect nOther2 0#32, 0#32
#review_binders nOther2 : [«achates.T0», «achates.Pre», hpre]

achates_theorem equivModel nOther3 («achates.w1x» : JInt) («achates.model2» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5i.Models.k)
  fn := (sumConsumer) := rfl
achates_witness equivModel nOther3 0#32, 0#32
#review_binders nOther3 : [«achates.w1x», «achates.model2», hpre]

-- At arity 1 the table holds T1 and w1 only: T2 and w2 are ordinary names.
achates_theorem loopInv nArity1 («achates.T2» : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5i.Models.h)
  post := (fun x r => r = x) witness := (5#32) := by
  refine ⟨?_, 5#32, rfl⟩
  intro x _ r hr
  exact (JResult.ok.inj hr).symm
achates_witness loopInv nArity1 5#32
#review_binders nArity1.1 : [«achates.T2», hpre, r]
#review_type nArity1 : (∀ (x : JInt), True → ∀ r, h x = JResult.ok r → r = x) ∧ ∃ r, h 5#32 = JResult.ok r

end ReviewM8T5i.Controls
