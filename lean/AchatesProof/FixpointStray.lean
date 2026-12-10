import AchatesExec
import AchatesProof.Fixpoint
import AchatesProof.FixpointCheck

/-!
# A member of a good block that lives in another module (a stray that passes)

`strayGood` applies `Fixpoint.spinFun.mutual` (a block whose bottom is `div`) to its own parameters.
The scan of this module alone counts it as a `partial_fixpoint` function and checks it through its
block; it passes, and the count of definitions checked includes it (`FixpointScan.lean`).
-/

namespace AchatesProof.FixpointStray

/-- A member of `Fixpoint.spinFun.mutual`. -/
noncomputable def strayGood (i j : JInt) : JResult JInt :=
  AchatesProof.Fixpoint.spinFun.mutual j i

-- The scan of the current module checks it through its block, which is in an imported module: it
-- passes, and counts as one definition checked.
/-- info: jresult fixpoints checked: 1 -/
#guard_msgs in
#assert_all_jresult_fixpoints

end AchatesProof.FixpointStray
