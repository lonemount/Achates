import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 0 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

-- tv-method: "ownership.MutualBoundLoopJoinsAtKt#run(II[I)I"
-- tv-kinds: call.component,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: no
