-- The tactic probes of docs/notes/d2-spike.md, "What breaks in AchatesProof". Not part of any library: run with `cd lean && lake env lean ../docs/notes/d2-spike/tactic-probes.lean`; the examples that `docs/notes/d2-spike.md` lists as failing fail on purpose (six errors).
import Std.Tactic.BVDecide
import AchatesExec
import AchatesProof.SealedEquations
open Java

-- (a) closed term by `decide`: the kernel cannot see through the primitive
example : iadd 3#32 4#32 = 7#32 := by decide
-- (b) with the equation
example : iadd 3#32 4#32 = 7#32 := by simp [iadd_def]
example : iadd 3#32 4#32 = 7#32 := by rw [iadd_def]; decide
-- (c) `rfl`
example : iadd 3#32 4#32 = 7#32 := rfl
-- (d) bv_decide on the primitive itself, and after the equation
example (a b : JInt) : iadd a b = iadd b a := by bv_decide
example (a b : JInt) : iadd a b = iadd b a := by simp only [iadd_def]; bv_decide
-- (e) a model function unfolded by simp
def inc (a : JInt) : JResult JInt := do
  let r := iadd a 1#32
  .ok r
example (a : JInt) : inc a = .ok (a + 1#32) := by simp [inc]
example (a : JInt) : inc a = .ok (a + 1#32) := by simp [inc, iadd_def]
-- (f) the primitive is still a normal function for the elaborator: `unfold`, `simp [f]`
example (a b : JInt) : iadd a b = a + b := by unfold iadd; rfl
example (a b : JInt) : iadd a b = a + b := by simp [iadd]
-- (g) `native_decide`-free evaluation for tests: #guard uses compiled code
#guard iadd 3#32 4#32 == 7#32
#guard (idiv 7#32 0#32) == JResult.throw JExn.arithmeticException
