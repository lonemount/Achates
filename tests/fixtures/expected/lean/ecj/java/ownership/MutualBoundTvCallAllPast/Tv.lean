import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 0 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

-- tv-method: "ownership.MutualBoundTvCallAllPast#f0(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#f1(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#f2(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#f3(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#f4(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#f5(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#f6(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#f7(IIIIIIIIIIIIIIII)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#f8(I)I"
-- tv-kinds: call.component,call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: no

-- tv-method: "ownership.MutualBoundTvCallAllPast#entry(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: no
