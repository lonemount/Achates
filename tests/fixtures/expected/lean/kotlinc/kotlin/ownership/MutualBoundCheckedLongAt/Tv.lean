import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 0 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

-- tv-method: "ownership.MutualBoundCheckedLongAtKt#a(III[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.idiv,op.imul,op.ior,op.isub,op.ixor,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundCheckedLongAtKt#b(III[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundCheckedLongAtKt#entry(III[I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: no
