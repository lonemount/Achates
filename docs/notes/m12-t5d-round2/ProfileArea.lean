import AchatesProof
import TvTimer
import Ir
import Funs

set_option maxRecDepth 16384
set_option Elab.async false

set_option Elab.async false

-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

-- tv-method: "rv.Ctl#absI(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
tv_cost 0 in
theorem rv.Ctl.absI.tv : _root_.Sem.tv _root_.Ir.doc "rv.Ctl#absI(I)I" _root_.rv.Ctl.absI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

set_option profiler true
set_option profiler.threshold 100
set_option trace.profiler true
set_option trace.profiler.threshold 1000
-- tv-method: "rv.Ctl#areaNew(I)I"
-- tv-kinds: call.cha,call.exact,expr.binop,expr.const,expr.load,expr.new,op.iadd,op.imul,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
tv_cost 1 in
theorem rv.Ctl.areaNew.tv : _root_.Sem.tv _root_.Ir.doc "rv.Ctl#areaNew(I)I" _root_.rv.Ctl.areaNew [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

