import AchatesProof
import ProofRegression.Models.java.tricky.AlgoPopCount.Funs

namespace ProofRegression.Hidden
achates_theorem exnFree noWitness (x : JInt) where
  (pre := fun _ => False) (model := _root_.tricky.AlgoPopCount.popTricks) := by
  contradiction
end ProofRegression.Hidden
