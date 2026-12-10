import ProofRegression.PopTricks
namespace ReviewWitness
achates_theorem exnFree returns (x : JInt) where
  (pre := fun _ => True) (model := _root_.tricky.AlgoPopCount.popTricks) := by
  exact ⟨_, ProofRegression.PopTricks.popTricks_counts_set_bits x hpre⟩
-- This closed witness refers to the model through a discarded let.
achates_witness exnFree returns (let f := _root_.tricky.AlgoPopCount.popTricks; 0#32)
-- This witness needs a coercion, forbidden for every hole by section 2.
def boxed : {x : JInt // True} := ⟨0#32, trivial⟩
achates_witness exnFree returns boxed
end ReviewWitness
