-- Reviewer module for M2-T3a (round 2): hand-written members of the trapped block of BadBlock2.lean,
-- in a module of their own, through the projection-chain shape of a `mutual` pair with a fixed
-- prefix (`(q.A.bEven.mutual k).1 n`, `(q.A.bEven.mutual k).2 n j`), one of them declared with the
-- result type `JResult JInt` instead of the synonym. Each is a *stray* of a scan that does not read
-- BadBlock2 (`FixpointCheck.Scan.strays`): it has no `Lean.Order.fix` of its own, and its block has
-- the fallback bottom. CheckStrays.lean pins that the scan of this module alone rejects all three,
-- under their own names, with the block's message. Not an `achates fixtures` fixture (no marker).
import AchatesExec
import ReviewM2T3a.BadBlock2
set_option linter.unusedVariables false

/-- The first projection, applied to the fixed prefix and the remaining parameter. -/
noncomputable def q.A.s1 (k n : JInt) : Res2 := (q.A.bEven.mutual k).1 n

/-- The second projection: the other arity. -/
noncomputable def q.A.s2 (k n j : JInt) : Res2 := (q.A.bEven.mutual k).2 n j

/-- The first projection, declared as `JResult JInt` (the synonym unfolds): the declared type of a
member does not change what the scan sees, and must not change what it rejects. -/
noncomputable def q.A.s3 (k n : JInt) : JResult JInt := (q.A.bEven.mutual k).1 n
