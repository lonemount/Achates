import AchatesExec
import AchatesProof.FixpointCheck
import AchatesProof.Fixpoint
import AchatesProof.FixpointNegative
import AchatesProof.FixpointStray
import AchatesProof.FixpointStrayBad

/-!
# The scan of imported modules

The build of a generated package (M2-T3c) cannot end `Funs` with `#assert_all_jresult_fixpoints`: a
generated module imports `AchatesExec` only (D7). It runs a file of its own that imports `Funs` and
`AchatesProof.FixpointCheck` and says `#assert_all_jresult_fixpoints_in Funs`. This file is that
check on the modules of this library: the scan of an imported module finds what the scan of the
current module finds (`AchatesProof/Fixpoint.lean` and `FixpointNegative.lean` pin those), the count
of functions is the number of `partial_fixpoint` lines, and a module that is not imported is an error.
-/

-- `Fixpoint.lean` has 10 `partial_fixpoint` lines (`grep -c '^partial_fixpoint'`): nine definitions
-- mention `Lean.Order.fix` (the mutual pair and `spinFun` each have a packed definition), and the
-- functions of the pair and `spinFun` itself count as functions beside the plain loops. `passes` and
-- `callsLoop`, which call a loop, are neither checked nor counted.
/-- info: jresult fixpoints checked: 9 in AchatesProof.Fixpoint; partial_fixpoint functions: 10 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in AchatesProof.Fixpoint

-- Two modules at once add up: `AchatesProof.Result` has no loop.
/-- info: jresult fixpoints checked: 9 in AchatesProof.Fixpoint, AchatesProof.Result; partial_fixpoint functions: 10 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in AchatesProof.Fixpoint AchatesProof.Result

-- The shape of each kind of definition (`FixpointCheck.shapeOf`): a loop is the root `fix`; the functions
-- of a `mutual` block, and a function whose arguments were reordered, are applications of the packed
-- definition to their own variables; a plain `def` and a `def` that wraps a `fix` are neither.
open Lean Elab Command in
elab "#shape " id:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  match ← AchatesProof.FixpointCheck.shapeOf c with
  | .root => logInfo m!"{c}: root"
  | .member d => logInfo m!"{c}: member of {d}"
  | .other => logInfo m!"{c}: other"

/-- info: AchatesProof.Fixpoint.spin: root -/
#guard_msgs in #shape AchatesProof.Fixpoint.spin
/-- info: AchatesProof.Fixpoint.search: root -/
#guard_msgs in #shape AchatesProof.Fixpoint.search
/-- info: AchatesProof.Fixpoint.isEven.mutual: root -/
#guard_msgs in #shape AchatesProof.Fixpoint.isEven.mutual
/-- info: AchatesProof.Fixpoint.isEven: member of AchatesProof.Fixpoint.isEven.mutual -/
#guard_msgs in #shape AchatesProof.Fixpoint.isEven
/-- info: AchatesProof.Fixpoint.isOdd: member of AchatesProof.Fixpoint.isEven.mutual -/
#guard_msgs in #shape AchatesProof.Fixpoint.isOdd
/-- info: AchatesProof.Fixpoint.spinFun: member of AchatesProof.Fixpoint.spinFun.mutual -/
#guard_msgs in #shape AchatesProof.Fixpoint.spinFun
/-- info: AchatesProof.Fixpoint.passes: other -/
#guard_msgs in #shape AchatesProof.Fixpoint.passes
/-- info: AchatesProof.Fixpoint.callsLoop: other -/
#guard_msgs in #shape AchatesProof.Fixpoint.callsLoop
/-- info: AchatesProof.Fixpoint.hand: other -/
#guard_msgs in #shape AchatesProof.Fixpoint.hand
/-- info: AchatesProof.Fixpoint.fake: other -/
#guard_msgs in #shape AchatesProof.Fixpoint.fake
/-- info: AchatesProof.FixpointNegative.plain: other -/
#guard_msgs in #shape AchatesProof.FixpointNegative.plain
/-- info: AchatesProof.FixpointNegative.wrapped: other -/
#guard_msgs in #shape AchatesProof.FixpointNegative.wrapped

-- `FixpointNegative.lean`, scanned from outside, gives the verdicts of the scan from inside: every
-- shape that must fail fails, in one message, with the opaque constants last.
/--
error: AchatesProof.FixpointNegative.halfFix: Lean.Order.fix without its CCPO instance argument, so its bottom is not known
AchatesProof.FixpointNegative.spinDef: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _)
AchatesProof.FixpointNegative.spinInt: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _)
AchatesProof.FixpointNegative.spinOption: the CCPO instance of Lean.Order.fix is built from Lean.Order.instCCPOOption, not from JResult.instCCPO, so its bottom is not div
AchatesProof.FixpointNegative.spinOther: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div
AchatesProof.FixpointNegative.spinPair: the bottom is Classical.ofNonempty, not div (declare the result type as JResult _)
AchatesProof.FixpointNegative.spinSmuggle: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div
AchatesProof.FixpointNegative.wrapped: Lean.Order.fix occurs in the value, but the definition is not what partial_fixpoint makes (its value is neither Lean.Order.fix at the root nor a projection of one), so its bottom is not known
AchatesProof.FixpointNegative.spinC.mutual: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointNegative.otherBottom, not from JResult.instCCPO, so its bottom is not div
AchatesProof.FixpointNegative.someOpaque: an opaque constant (`partial def` makes one): its value is hidden, so no bottom was checked
AchatesProof.FixpointNegative.spinPartial: an opaque constant (`partial def` makes one): its value is hidden, so no bottom was checked
-/
#guard_msgs in
#assert_all_jresult_fixpoints_in AchatesProof.FixpointNegative

-- The strays: a member of a packed block, in a module whose block the scan was not told to read, has
-- no `Lean.Order.fix` of its own, and is counted as a `partial_fixpoint` function. It is checked
-- through its block, wherever the block is (the review of M2-T3a, round 1). `FixpointStrayBad` holds
-- a member of a block whose bottom is `ok 0` (`strayBad_ok`), `FixpointStray` one of `Fixpoint.spinFun`.
/-- info: AchatesProof.FixpointStrayBad.strayBad: member of AchatesProof.FixpointStrayBlock.badFun.mutual -/
#guard_msgs in #shape AchatesProof.FixpointStrayBad.strayBad
/-- info: AchatesProof.FixpointStray.strayGood: member of AchatesProof.Fixpoint.spinFun.mutual -/
#guard_msgs in #shape AchatesProof.FixpointStray.strayGood

/-- error: AchatesProof.FixpointStrayBad.strayBad: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointStrayBlock.otherBottom, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_all_jresult_fixpoints_in AchatesProof.FixpointStrayBad

-- With the block in the scan too, the block's message covers its member: one line, not two.
/-- error: AchatesProof.FixpointStrayBlock.badFun.mutual: the CCPO instance of Lean.Order.fix is built from AchatesProof.FixpointStrayBlock.otherBottom, not from JResult.instCCPO, so its bottom is not div -/
#guard_msgs in
#assert_all_jresult_fixpoints_in AchatesProof.FixpointStrayBlock AchatesProof.FixpointStrayBad

-- A stray of a good block passes, is one function, and is one definition checked.
/-- info: jresult fixpoints checked: 1 in AchatesProof.FixpointStray; partial_fixpoint functions: 1 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in AchatesProof.FixpointStray

-- A module that this file does not import (`AchatesProof.Runtime` is in the library but not above):
-- the check cannot scan it, and says so instead of finding nothing.
/-- error: the module AchatesProof.Runtime is not imported by this file -/
#guard_msgs in
#assert_all_jresult_fixpoints_in AchatesProof.Runtime

-- A module with no loop at all is scanned and has nothing to find: the count is 0, so a caller that
-- expects loops compares it with the text.
/-- info: jresult fixpoints checked: 0 in AchatesProof.Result; partial_fixpoint functions: 0 -/
#guard_msgs in
#assert_all_jresult_fixpoints_in AchatesProof.Result
