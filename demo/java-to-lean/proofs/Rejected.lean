import Funs
import AchatesProof.SealedEquations
import Std.Tactic.BVDecide

/-!
# A claim that is false, and Lean refusing it

This file is NOT part of the Lake package's build (`lakefile.toml` builds `Proofs` only). The walkthrough (step 8b)
and `run.sh --batch` run it with `lake env lean Rejected.lean` and expect Lean to REFUSE it: a proof that a false
claim holds cannot exist, and `bv_decide`, which decides statements about bit vectors, says why with an input for
which the claim fails.

The claim: "adding a positive int makes it larger", stated about the generated `demo.Demo.add`, with the signed
comparisons of `BitVec` (`0 < b` is `(0#32).slt b`, `a < r` is `a.slt r`).
-/

open Java

theorem add_makes_larger (a b : JInt) (h : (0#32).slt b = true) :
    ∃ r, demo.Demo.add a b = .ok r ∧ a.slt r = true := by
  simp only [demo.Demo.add, Java.iadd_def]
  refine ⟨a + b, rfl, ?_⟩
  bv_decide
