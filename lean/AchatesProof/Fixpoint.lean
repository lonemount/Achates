import AchatesExec
import AchatesProof.Result
import AchatesProof.FixpointCheck
import AchatesProof.SealedEquations

/-!
# Loops over `JResult` have `div` as their bottom

`spin_div` is the check of PLAN D2 that `partial_fixpoint` used `JResult`'s `CCPO` instance: a loop
that never ends is provably `div`. It holds only for the instance with `div` at the bottom, so it
fails under the fallback bottom that `partial_fixpoint` takes silently when it finds no instance
(`AchatesProof/FixpointCheck.lean`, which checks the elaborated value of any definition directly).

The loops here have the shapes M1 and M2 emit, over the operations of `AchatesExec`: one parameter,
none, several results with an exit tag, a throw from `Java.idiv` inside the loop, and mutual
recursion. Each of them passes `#assert_jresult_fixpoint`, and the file ends with
`#assert_all_jresult_fixpoints`, so a shape added here cannot skip the check.
`AchatesProof/FixpointNegative.lean` has the shapes that must fail.
-/

open Lean.Order

namespace AchatesProof.Fixpoint

/-- `while (true) i++;`: never ends. -/
def spin (i : JInt) : JResult JInt := spin (Java.iadd i 1#32)
partial_fixpoint

/-- **A loop that never ends is `div`.** The least fixpoint of `spin` is the constant `div`. -/
theorem spin_div : ∀ i, spin i = .div := by
  refine spin.fixpoint_induct (fun f => ∀ i, f i = .div) ?_ ?_
  · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i
    exact ih _

/-- The same for a `long` counter and a loop that returns nothing. -/
def spinLong (i : JLong) : JResult Unit := spinLong (Java.ladd i 1#64)
partial_fixpoint

theorem spinLong_div : ∀ i, spinLong i = .div := by
  refine spinLong.fixpoint_induct (fun f => ∀ i, f i = .div) ?_ ?_
  · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i
    exact ih _

/-- No parameters at all (`static void m() { while (true) {} }`): the principle has no
function-valued motive. -/
def spinUnit : JResult Unit := spinUnit
partial_fixpoint

theorem spinUnit_div : spinUnit = .div := by
  refine spinUnit.fixpoint_induct (fun r => r = .div) ?_ ?_
  · exact JResult.admissible_eq_div
  · intro r ih
    exact ih

/-- A loop whose body can throw before it recurses: `while (i < n) { q = acc / i; ...; i++ }`, with
two exits and an exit tag (0 for the loop condition, 1 for the `break`). -/
def search (n i acc : JInt) : JResult (JInt × JInt × JInt) := do
  if i.slt n then
    let q ← Java.idiv acc i
    if q.slt 0#32 then
      .ok (acc, i, 1#32)
    else
      search n (Java.iadd i 1#32) (Java.iadd acc q)
  else
    .ok (acc, i, 0#32)
partial_fixpoint

/-- Fixpoint induction says what a loop returns *if it returns*: its exit tag is 0 or 1. -/
theorem search_tag : ∀ (n i acc acc' i' t : JInt),
    search n i acc = .ok (acc', i', t) → t = 0#32 ∨ t = 1#32 := by
  intro n
  refine search.fixpoint_induct n
    (fun f => ∀ i acc acc' i' t, f i acc = .ok (acc', i', t) → t = 0#32 ∨ t = 1#32) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
      admissible_pi _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
        JResult.admissible_eq_ok _ _
  · intro f ih i acc acc' i' t h
    dsimp only at h
    split at h
    · simp only [JResult.bind_eq_ok_iff] at h
      obtain ⟨q, -, h⟩ := h
      split at h
      · cases h
        simp
      · exact ih _ _ _ _ _ h
    · cases h
      simp

/-- A loop whose only exit is the exception of `Java.idiv`: it throws for every input, so it is
not `div`. -/
def alwaysThrow (i : JInt) : JResult JInt := do
  let q ← Java.idiv i 0#32
  alwaysThrow q
partial_fixpoint

theorem alwaysThrow_throws : ∀ i, alwaysThrow i = .throw JExn.arithmeticException := by
  intro i
  rw [alwaysThrow.eq_1]
  simp [Java.idiv_def]

-- Mutual recursion: the functions are packed into `isEven.mutual`.
mutual
def isEven (n : JInt) : JResult Bool :=
  if n = 0#32 then .ok true else isOdd (Java.isub n 1#32)
partial_fixpoint
def isOdd (n : JInt) : JResult Bool :=
  if n = 0#32 then .ok false else isEven (Java.isub n 1#32)
partial_fixpoint
end

/-- `abbrev` is reducible, so instance search still sees `JResult`. -/
abbrev ResAbbrev := JResult JInt
def spinAbbrev (i : JInt) : ResAbbrev := spinAbbrev (Java.iadd i 1#32)
partial_fixpoint

/-- A result that is a function, written as a lambda. `partial_fixpoint` packs it into
`spinFun.mutual` and reorders the arguments: the value is `fun i a => spinFun.mutual a i`, a function of
a packed definition without a projection (the shapes of `AchatesProof/FixpointCheck.lean`, `shapeOf`). -/
def spinFun (i : JInt) : JInt → JResult JInt := fun j => spinFun (Java.iadd i 1#32) j
partial_fixpoint

/-- A recursive method of one parameter, for `passes` below. -/
def search2 (n : JInt) : JResult JInt :=
  if n = 0#32 then .ok 0#32 else search2 (Java.isub n 1#32)
partial_fixpoint

/-- A method that passes its parameters on to a recursive method, and one that calls a loop with a
computed argument. Neither is a `partial_fixpoint` function: the scan checks the loop they call, once,
and does not count them. -/
def passes (n : JInt) : JResult JInt := search2 n
def callsLoop (i : JInt) : JResult JInt := spin (Java.iadd i 1#32)
/-- A hand-written application of a packed definition to a computed argument: not a member either (a
member applies the block to its own parameters and nothing else). -/
noncomputable def hand (i : JInt) : JResult JInt := spinFun.mutual (Java.iadd i 1#32) i

/-- A definition that is named like a packed block and is not one, and a function that applies it to its
own parameter: the block has no `Lean.Order.fix`, so the function is not a member. -/
def fake.mutual (i : JInt) : JResult JInt := .ok i
def fake (i : JInt) : JResult JInt := fake.mutual i

#assert_jresult_fixpoint spin spinLong spinUnit search alwaysThrow isEven isOdd spinAbbrev spinFun

/-- info: jresult fixpoints checked: 9 -/
#guard_msgs in
#assert_all_jresult_fixpoints

/-- info: 'AchatesProof.Fixpoint.spin_div' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms spin_div

end AchatesProof.Fixpoint
