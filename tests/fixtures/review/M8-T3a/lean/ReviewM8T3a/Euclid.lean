import ProofRegression.GcdIter
import ProofRegression.GcdSubtract

/-!
# What `euclid` computes, proved by the reviewer (review set M8-T3a)

`gcdSubtract_eq_gcdEuclid` relates the model `tricky.AlgoGcdIter.gcdSubtract` to `ProofRegression.GcdSubtract.euclid`, a
function of the statement's module (`proof-templates.md` 3.4, `$fn`). The prover's fact about `euclid` is a `have` inside the
proof, so nothing outside it says what `euclid` returns. This module proves it on its own, by `euclid`'s functional induction:
`euclid a b` is `Nat.gcd` of the two values read unsigned, for every `a b`. The oracle (step 2) uses it to get the JVM's result of
`gcdSubtract` from the equivalence; below, with the theorem and `gcdEuclid_correct`, it gives what the theorem's name says:
the two Java methods `gcdEuclid` and `gcdSubtract` agree on positive ints. The theorem relates `gcdSubtract` to `euclid`, not to the
model `gcdEuclid` (a model is not a `fn`, section 2), so the name's reading is this corollary, not the theorem itself.
-/

namespace ReviewM8T3a

open ProofRegression.GcdSubtract in
theorem euclid_gcd (a b : JInt) : euclid a b = .ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat)) := by
  induction a, b using euclid.induct with
  | case1 a => rw [euclid.eq_1]; simp
  | case2 a b hb ih =>
    rw [euclid.eq_1]
    simp only [hb, ↓reduceIte, ih, BitVec.toNat_umod]
    exact congrArg _ (congrArg _ ((Nat.gcd_comm _ _).trans ((Nat.gcd_rec _ _).symm.trans (Nat.gcd_comm _ _))))

-- What the theorem's name says, from the suite's theorems and the one above.
theorem gcdEuclid_eq_gcdSubtract : ∀ (a b : JInt), (0 < a.toInt ∧ 0 < b.toInt) →
    _root_.tricky.AlgoGcdIter.gcdEuclid a b = _root_.tricky.AlgoGcdIter.gcdSubtract a b :=
  fun a b h => (ProofRegression.GcdIter.gcdEuclid_correct a b ⟨Int.le_of_lt h.1, Int.le_of_lt h.2⟩).trans
    ((euclid_gcd a b).symm.trans (ProofRegression.GcdSubtract.gcdSubtract_eq_gcdEuclid a b h))

end ReviewM8T3a
