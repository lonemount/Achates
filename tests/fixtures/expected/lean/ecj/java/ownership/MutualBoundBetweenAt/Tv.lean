import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 0 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

-- tv-method: "ownership.MutualBoundBetweenAt#f0(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundBetweenAt#f1(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundBetweenAt#f2(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundBetweenAt#f3(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundBetweenAt#f4(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundBetweenAt#f5(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundBetweenAt#f6(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundBetweenAt#f7(IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII[I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: no

-- tv-method: "ownership.MutualBoundBetweenAt#entry(II[I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: no
