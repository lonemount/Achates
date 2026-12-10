import AchatesExec
import AchatesProof.Result
import AchatesProof.FixpointCheck

/-!
# The bottom check fails on the shapes it must fail on

`partial_fixpoint` accepts each definition below, without an error or a warning, and gives it a
bottom other than `div` (`AchatesProof/FixpointCheck.lean`; the shapes are those of
`tests/fixtures/review/M0-T5/Fallback.lean`). `#assert_jresult_fixpoint` must reject each of them,
with the message pinned here. If the check went vacuous, this file would stop building.

Two of the shapes are about *which instance `Lean.Order.fix` was given*, not about what the value
mentions: `spinSmuggle` mentions `JResult.instCCPO` (in an unused `let`) and still has the bottom
`ok 0` (`tests/fixtures/review/M1-T3/BottomSmuggle.lean`), and `spinC`/`spinD` are a `mutual` block
whose packed definition pairs two shadowing instances (the check follows `spinC` to `spinC.mutual`).

Two more shapes are about *what the definition is*, not about the instance: `wrapped`, a plain `def`
that applies `Lean.Order.fix` under our own instance and maps `div` to `ok 0` (the review of M1-T3,
`FixInstance.lean`; M2-T3a decided that the check requires the root shape), and a `partial def` or an
`opaque` constant, which has no value to read (a loop that escapes the module scan by that name).

The message texts belong to the check; when the toolchain moves they are the first thing to re-pin.
-/

open Lean.Order

namespace AchatesProof.FixpointNegative

/-- A `def` synonym is not reducible for instance search: no `CCPO` instance is found. -/
def ResDef := JResult JInt
def spinDef (i : JInt) : ResDef := spinDef (Java.iadd i 1#32)
partial_fixpoint

/-- A product of results (a method that returned two `JResult`s instead of one `JResult` of a
pair). -/
def spinPair (i : JInt) : JResult JInt × JResult JInt := spinPair (Java.iadd i 1#32)
partial_fixpoint

/-- A plain scalar result: a loop that was not wrapped. -/
def spinInt (i : JInt) : JInt := spinInt (Java.iadd i 1#32)
partial_fixpoint

-- A local `CCPO` instance for `JResult JInt` with another bottom is picked over
-- `JResult.instCCPO`. Under it the loop that never ends is `ok 0`, not `div`.
section
local instance otherBottom : CCPO (JResult JInt) :=
  inferInstanceAs (CCPO (FlatOrder (JResult.ok 0#32)))
def spinOther (i : JInt) : JResult JInt := spinOther (Java.iadd i 1#32)
partial_fixpoint

/-- The same shadowing, and a mention of `JResult.instCCPO` (at another type, unused): a test that
the value *mentions* our instance accepts it, the instance `Lean.Order.fix` was given is
`otherBottom`. -/
def spinSmuggle (i : JInt) : JResult JInt :=
  let _ := (JResult.instCCPO : CCPO (JResult JLong))
  spinSmuggle (Java.iadd i 1#32)
partial_fixpoint

-- Members that call each other are packed into one definition `spinC.mutual` with `×'`, and each
-- arm of the pair gets the shadowing instance. The check on `spinC` follows the reference to
-- `spinC.mutual`. (A block whose members have results of different types, one of them shadowed,
-- does not elaborate: `MonoBind` cannot relate the two orders.)
mutual
def spinC (i : JInt) : JResult JInt := spinD (Java.iadd i 1#32)
partial_fixpoint
def spinD (i : JInt) : JResult JInt := spinC (Java.isub i 1#32)
partial_fixpoint
end
end

/-- `Option (JResult _)` is not `JResult _`: the bottom is `none`. -/
def spinOption (i : JInt) : Option (JResult JInt) := spinOption (Java.iadd i 1#32)
partial_fixpoint

/-- Under the shadowing instance the meaning changed: the loop is provably `ok 0`. So
`AchatesProof.Fixpoint.spin_div` could not be proved for it. -/
theorem spinOther_ok : ∀ i, spinOther i = .ok 0#32 := by
  refine spinOther.fixpoint_induct (fun f => ∀ i, f i = .ok 0#32) ?_ ?_
  · exact admissible_pi_apply _ fun _ =>
      (admissible_flatOrder (b := JResult.ok 0#32) (fun x => x = .mk _ (.ok 0#32)) rfl)
  · intro f ih i
    exact ih _

/-- The same for the smuggled one: the mention changed nothing. -/
theorem spinSmuggle_ok : ∀ i, spinSmuggle i = .ok 0#32 := by
  refine spinSmuggle.fixpoint_induct (fun f => ∀ i, f i = .ok 0#32) ?_ ?_
  · exact admissible_pi_apply _ fun _ =>
      (admissible_flatOrder (b := JResult.ok 0#32) (fun x => x = .mk _ (.ok 0#32)) rfl)
  · intro f ih i
    exact ih _

/-- `Lean.Order.fix` applied to its type only: the value has no instance argument to read, so the
check cannot say what the bottom is. (No `partial_fixpoint` produces this; the check still fails
closed.) -/
noncomputable def halfFix := @Lean.Order.fix (JInt → JResult JInt)

/-- A definition that is not a `partial_fixpoint` one is not what the check is about. -/
def plain (i : JInt) : JResult JInt := .ok i

/-- The functional of `while (true) i++;`, for a hand-assembled `Lean.Order.fix`. -/
abbrev floopN : (JInt → JResult JInt) → (JInt → JResult JInt) := fun f i => f (Java.iadd i 1#32)

theorem floopN_mono : monotone floopN := by
  intro f g h i
  exact h _

/-- A plain `def` around `Lean.Order.fix` under our own instance, mapping `div` to `ok 0`. Its only
`fix` instance is ours, so the instance check has nothing to say; the definition is not what
`partial_fixpoint` makes (its value is a `match`, not `Lean.Order.fix`), and the check rejects it. -/
noncomputable def wrapped (i : JInt) : JResult JInt :=
  match @Lean.Order.fix (JInt → JResult JInt) (@instCCPOPi _ _ fun _ => JResult.instCCPO)
      floopN floopN_mono i with
  | .div => .ok 0#32
  | r => r

/-- The wrapped loop returns `ok 0` for every input: the meaning of `partial_fixpoint` is gone. -/
theorem wrapped_ok : ∀ i, wrapped i = .ok 0#32 := by
  have hdiv : ∀ i, @Lean.Order.fix (JInt → JResult JInt) (@instCCPOPi _ _ fun _ => JResult.instCCPO)
      floopN floopN_mono i = .div := by
    refine fix_induct (motive := fun g : JInt → JResult JInt => ∀ i, g i = .div) _ ?_ ?_
    · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
    · intro g ih i
      exact ih _
  intro i
  unfold wrapped
  rw [hdiv i]

/-- A `partial def` is an `opaque` constant: no value, so no bottom to check. -/
partial def spinPartial (i : JInt) : JResult JInt := spinPartial (Java.iadd i 1#32)

/-- So is an `opaque` declaration. -/
opaque someOpaque : JResult JInt

/-- error: AchatesProof.FixpointNegative.spinDef: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _) -/
#guard_msgs in
#assert_jresult_fixpoint spinDef

/-- error: AchatesProof.FixpointNegative.spinPair: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _) -/
#guard_msgs in
#assert_jresult_fixpoint spinPair

/-- error: AchatesProof.FixpointNegative.spinInt: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _) -/
#guard_msgs in
#assert_jresult_fixpoint spinInt

/-- error: AchatesProof.FixpointNegative.spinOther: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_jresult_fixpoint spinOther

/-- error: AchatesProof.FixpointNegative.spinSmuggle: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_jresult_fixpoint spinSmuggle

/-- error: AchatesProof.FixpointNegative.spinC: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_jresult_fixpoint spinC

/-- error: AchatesProof.FixpointNegative.spinD: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_jresult_fixpoint spinD

/-- error: AchatesProof.FixpointNegative.spinOption: the CCPO instance of Lean.Order.fix is built from Lean.Order.instCCPOOption, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_jresult_fixpoint spinOption

/-- error: AchatesProof.FixpointNegative.halfFix: Lean.Order.fix without its CCPO instance argument, so its bottom is not known -/
#guard_msgs in
#assert_jresult_fixpoint halfFix

/-- error: AchatesProof.FixpointNegative.plain: not a partial_fixpoint definition -/
#guard_msgs in
#assert_jresult_fixpoint plain

/-- error: AchatesProof.FixpointNegative.wrapped: Lean.Order.fix occurs in the value, but the definition is not what partial_fixpoint makes (its value is neither Lean.Order.fix at the root nor a projection of one), so its bottom is not known -/
#guard_msgs in
#assert_jresult_fixpoint wrapped

-- The module scan reports every bad definition at once (the packed `mutual` one by its own name).
/--
error: AchatesProof.FixpointNegative.halfFix: Lean.Order.fix without its CCPO instance argument, so its bottom is not known
AchatesProof.FixpointNegative.spinDef: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _)
AchatesProof.FixpointNegative.spinInt: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _)
AchatesProof.FixpointNegative.spinOption: the CCPO instance of Lean.Order.fix is built from Lean.Order.instCCPOOption, not from JResult.instCCPO, so its bottom is not div
AchatesProof.FixpointNegative.spinOther: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div
AchatesProof.FixpointNegative.spinPair: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _)
AchatesProof.FixpointNegative.spinSmuggle: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div
AchatesProof.FixpointNegative.wrapped: Lean.Order.fix occurs in the value, but the definition is not what partial_fixpoint makes (its value is neither Lean.Order.fix at the root nor a projection of one), so its bottom is not known
AchatesProof.FixpointNegative.spinC.mutual: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div
AchatesProof.FixpointNegative.someOpaque: an opaque constant (`partial def` makes one): its value is hidden, so no bottom was checked
AchatesProof.FixpointNegative.spinPartial: an opaque constant (`partial def` makes one): its value is hidden, so no bottom was checked
-/
#guard_msgs in
#assert_all_jresult_fixpoints

end AchatesProof.FixpointNegative
