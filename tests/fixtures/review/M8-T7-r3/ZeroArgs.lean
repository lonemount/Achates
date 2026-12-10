-- F2: documented zero-parameter loopInv instance. Expected: elaborates and builds.
import AchatesProof
import ProofRegression.Models.ReviewR3
achates_theorem loopInv zeroArgs where
  (pre := True) (model := _root_.ReviewR3.zeroArgs)
  post := (fun (_ : JInt) => True) witness := () := by
  constructor
  · intro _ _ _; trivial
  · exact ⟨7#32, rfl⟩
achates_witness loopInv zeroArgs
