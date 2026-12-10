-- Reviewer module for M2-T3a (round 2): hand-written members of *good* blocks of Shapes.lean (bottom
-- `div`), in a module of their own, so that each is a *stray* of a scan that reads this module and
-- not Shapes (`FixpointCheck.Scan.strays`). The shapes `partial_fixpoint` itself writes for the
-- members of those blocks: a bare projection chain (`p.A.t1 := p.A.t1.mutual.1`, no lambda), a
-- projection chain applied to parameters, and `fun i n => notPrefix.mutual n i`; plus two a human
-- can write and the elaborator does not: the block applied to the same variable twice, and to its
-- parameters in declaration order. All must be accepted (a correct module is not rejected), all are
-- counted as `partial_fixpoint` functions, and this file has no `partial_fixpoint` line: the count
-- `F` is above the number of lines. Not an `achates fixtures` fixture (no marker).
import AchatesExec
import ReviewM2T3a.Shapes
set_option linter.unusedVariables false

namespace q.B

/-- a bare projection chain, as `p.A.t1` itself is written -/
noncomputable def g1 : JInt → JInt → JResult JInt := p.A.t1.mutual.1

/-- the chain applied to parameters -/
noncomputable def g2 (k i j : JInt) : JResult JInt := p.A.t1.mutual.2.1 k i j

/-- the third function of the block, through its chain -/
noncomputable def g3 (i : JInt) : JResult JInt := p.A.t1.mutual.2.2 i

/-- the reordered block, as `p.A.notPrefix` is written -/
noncomputable def g4 (i n : JInt) : JResult JInt := p.A.notPrefix.mutual n i

/-- the reordered block applied in declaration order (a human's alias) -/
noncomputable def g5 (n i : JInt) : JResult JInt := p.A.notPrefix.mutual n i

/-- the same variable twice (a human's alias) -/
noncomputable def g6 (i : JInt) : JResult JInt := p.A.notPrefix.mutual i i

end q.B
