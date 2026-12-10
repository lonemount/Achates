/- M8-T7 r9 F1: a renamed witness must not count for a false precondition.
   Lean-only checker probe; see README.md for evidence and its plain-name control. -/
import AchatesProof
import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs

achates_theorem funCorrect zeroRemainder (a : JInt) (b : JInt) where
  (pre := fun (a b : JInt) => b = 0#32)
  (model := _root_.tricky.AlgoGcdIter.gcdEuclid)
  spec := (fun (a b : JInt) => a) := by
  subst b
  unfold tricky.AlgoGcdIter.gcdEuclid
  rw [tricky.AlgoGcdIter.gcdEuclid.loop0.eq_1]
  simp [Java.icmpeq_def]

achates_theorem exnFree falsePrecondition (a : JInt) (b : JInt) where
  (pre := fun (_ _ : JInt) => False)
  (model := _root_.tricky.AlgoGcdIter.gcdEuclid) := by
  contradiction

namespace «x	zeroRemainder
module	zeroRemainder	zeroRemainder
witness	renamed	falsePrecondition
module	renamed	ProofRegression.RenamedWitness
#»
achates_witness funCorrect zeroRemainder 12#32, 0#32
end «x	zeroRemainder
module	zeroRemainder	zeroRemainder
witness	renamed	falsePrecondition
module	renamed	ProofRegression.RenamedWitness
#»
