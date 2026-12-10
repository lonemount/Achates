import ProofRegression.PopTricks
-- Each should fail in hole/witness validation before any proof can weaken it.
namespace Controls
achates_theorem exnFree normal (x : JInt) where
  (pre := fun x => _root_.tricky.AlgoPopCount.popTricks x = .ok x) (model := _root_.tricky.AlgoPopCount.popTricks) := by
  exact ⟨_, ProofRegression.PopTricks.popTricks_counts_set_bits x hpre⟩
achates_witness exnFree normal 0#32
end Controls
