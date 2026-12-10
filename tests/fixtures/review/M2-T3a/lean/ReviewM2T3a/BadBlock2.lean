-- Reviewer module for M2-T3a (round 2): a `mutual` pair of different arities whose result type is
-- D2's trap (a `def` synonym for `JResult JInt`), so `partial_fixpoint` takes the fallback bottom
-- `Classical.ofNonempty` for both. Lean packs the pair into `q.A.bEven.mutual` and writes each
-- function as a projection of it applied to the fixed prefix: `fun k => (q.A.bEven.mutual k).1`.
-- BadStrays.lean holds hand-written members of this block in another module. Not an
-- `achates fixtures` fixture (no marker); run.sh compiles it to an olean.
import AchatesExec
set_option linter.unusedVariables false

/-- D2's trap, as `Res` in Consts.lean. -/
def Res2 := JResult JInt

mutual
def q.A.bEven (k : JInt) (n : JInt) : Res2 :=
  if Java.icmpeq n 0#32 then (JResult.ok 1#32 : JResult JInt) else q.A.bOdd k (Java.isub n 1#32) 0#32
partial_fixpoint
def q.A.bOdd (k : JInt) (n j : JInt) : Res2 :=
  if Java.icmpeq n 0#32 then (JResult.ok 0#32 : JResult JInt) else q.A.bEven k (Java.isub n 1#32)
partial_fixpoint
end
