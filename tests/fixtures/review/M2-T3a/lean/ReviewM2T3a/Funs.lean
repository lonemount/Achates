-- Reviewer module for M2-T3a: the `Funs` of a generated-shaped package whose loops with a bottom
-- other than `div` live in `Consts` (a module `Funs` imports). Not an `achates fixtures` fixture (no
-- marker); run.sh compiles it to an olean and runs CheckFunsOnly.lean and CheckAll.lean on it.
import AchatesExec
import ReviewM2T3a.Consts
set_option linter.unusedVariables false

/-- A method that calls the trapped loop of `Consts`: a plain `def`, as `passes` in
`AchatesProof/Fixpoint.lean`. The scan of `Funs` alone has nothing to say about it. -/
def p.A.m (i : JInt) : JResult JInt := p.A.helper.loop0 i

/-- A member of the packed block of `Consts`: `shapeOf` says `member p.A.badFun.mutual`, the scan of
`Funs` counts it as a `partial_fixpoint` function, and never runs `problem` on it (the scan runs
`problem` on the definitions whose value mentions `Lean.Order.fix`; a member's does not). Its bottom
is `ok 0` (`spin_ok`). `noncomputable` as `hand` in `AchatesProof/Fixpoint.lean`. -/
noncomputable def p.A.spin (i j : JInt) : JResult JInt := p.A.badFun.mutual j i

-- `spin` returns `ok 0` for every input: the loop that never ends is `ok 0`, not `div`.
-- (`badFun` is sealed by `partial_fixpoint`; unsealed, `badFun i j` is `badFun.mutual j i`, which is
-- `spin i j`.)
unseal p.A.badFun in
theorem p.A.spin_ok : ∀ i j, p.A.spin i j = .ok 0#32 := by
  intro i j
  exact p.A.badFun_ok j i
