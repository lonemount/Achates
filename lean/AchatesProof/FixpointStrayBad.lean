import AchatesExec
import AchatesProof.FixpointStrayBlock
import AchatesProof.FixpointCheck

/-!
# A member of a bad block that lives in another module (a stray)

`strayBad` applies the packed `FixpointStrayBlock.badFun.mutual` to its own parameters: the shape of
a function of a `partial_fixpoint` block (`#shape` in `FixpointScan.lean` says `member`). Its value
has no `Lean.Order.fix`, and the loop it calls has the bottom `ok 0` (`strayBad_ok`). A scan that
reads this module and not `FixpointStrayBlock` counts it as a `partial_fixpoint` function, and must
check it through its block (`FixpointCheck.Scan.strays`).
-/

namespace AchatesProof.FixpointStrayBad

/-- A member of `FixpointStrayBlock.badFun.mutual`. `noncomputable` as `Fixpoint.hand`. -/
noncomputable def strayBad (i j : JInt) : JResult JInt :=
  AchatesProof.FixpointStrayBlock.badFun.mutual j i

-- `strayBad` returns `ok 0` for every input: the loop that never ends is `ok 0`, not `div`.
-- (`badFun` is sealed by `partial_fixpoint`; unsealed, `badFun i j` is `badFun.mutual j i`, which is
-- `strayBad i j`.)
unseal AchatesProof.FixpointStrayBlock.badFun in
theorem strayBad_ok : ∀ i j, strayBad i j = .ok 0#32 := by
  intro i j
  exact AchatesProof.FixpointStrayBlock.badFun_ok j i

-- The scan of the current module checks it through its block, which is in an imported module.
/-- error: AchatesProof.FixpointStrayBad.strayBad: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointStrayBlock.otherBottom, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_all_jresult_fixpoints

end AchatesProof.FixpointStrayBad
