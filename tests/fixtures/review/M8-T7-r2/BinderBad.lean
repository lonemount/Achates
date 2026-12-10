import ProofRegression.PopTricks
-- Each should fail in hole/witness validation before any proof can weaken it.
namespace Controls
achates_theorem exnFree normal (x : { x : JInt // True}) where
  (pre := fun _ => True) (model := _root_.tricky.AlgoPopCount.popTricks) := by
  exact ⟨_, ProofRegression.PopTricks.popTricks_counts_set_bits x hpre⟩
achates_witness exnFree normal 0#32
end Controls
