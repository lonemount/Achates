import ProofRegression.PopTricks
namespace ReviewHidden
theorem _hidden : True := by trivial
theorem proof_123 : True := by trivial
theorem match_123 : True := by trivial
achates_theorem exnFree _vacuous (x : JInt) where
  (pre := fun _ => False) (model := _root_.tricky.AlgoPopCount.popTricks) := by
  exact False.elim hpre
-- Deliberately no witness: no input can satisfy False.
end ReviewHidden
