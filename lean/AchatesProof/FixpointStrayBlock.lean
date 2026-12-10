import AchatesExec
import AchatesProof.FixpointCheck

/-!
# A packed block with a bottom other than `div`, for the strays of `FixpointStray*.lean`

A function-typed result under a shadowing `CCPO` instance whose bottom is `ok 0`. `partial_fixpoint`
packs it into `badFun.mutual` and writes `badFun` as `fun i a => badFun.mutual a i`, the shape of
`Fixpoint.spinFun` (a member of a block of one). Another module can apply `badFun.mutual` to its own
variables and get a *member* of this block: a definition with no `Lean.Order.fix` of its own, which
is counted as a `partial_fixpoint` function by a scan that does not read this module. The review of
M2-T3a, round 1, filed that as `tests/fixtures/review/M2-T3a/lean/ReviewM2T3a/CheckFunsOnly.lean`;
`FixpointStrayBad.lean` is the member and `FixpointScan.lean` pins the verdicts.
-/

open Lean.Order

namespace AchatesProof.FixpointStrayBlock

section
local instance otherBottom : CCPO (JResult JInt) :=
  inferInstanceAs (CCPO (FlatOrder (JResult.ok 0#32)))
def badFun (i : JInt) : JInt → JResult JInt := fun j => badFun (Java.iadd i 1#32) j
partial_fixpoint
end

/-- The bottom of `badFun` is `ok 0` at every point: the loop that never ends returns `ok 0`. -/
theorem badFun_ok : ∀ a i, badFun i a = .ok 0#32 := by
  intro a
  refine badFun.fixpoint_induct a (fun f => ∀ i, f i = .ok 0#32) ?_ ?_
  · exact admissible_pi_apply _ fun _ =>
      (admissible_flatOrder (b := JResult.ok 0#32) (fun x => x = .mk _ (.ok 0#32)) rfl)
  · intro f ih i
    exact ih _

-- The scan of this module alone says so (the block is in it).
/-- error: AchatesProof.FixpointStrayBlock.badFun.mutual: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointStrayBlock.otherBottom, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_all_jresult_fixpoints

end AchatesProof.FixpointStrayBlock
