import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_active_leaf "active:tricky.LoopLongCounterKt#nearMax(J)I:0" ["tricky.LoopLongCounterKt#nearMax(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0") "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I" (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I" (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0") "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#nearMax(J)I:0") "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_words _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_active_leaf "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0" ["tricky.LoopLongCounterKt#shiftsToZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0") "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J" (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J" (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0") "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#shiftsToZero(J)J:0") "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_words _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_active_leaf "active:tricky.LoopLongCounterKt#sumLong(J)J:0" ["tricky.LoopLongCounterKt#sumLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0") "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J" (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J" (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0") "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumLong(J)J:0") "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_active_leaf "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0" ["tricky.LoopLongCounterKt#sumRange(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0") "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J" (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J" (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0") "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopLongCounterKt#sumRange(JJ)J:0") "tricky.LoopLongCounterKt#sumRange(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopLongCounterKt.nearMax.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopLongCounterKt.nearMax.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopLongCounterKt.nearMax.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopLongCounterKt.shiftsToZero.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopLongCounterKt.shiftsToZero.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopLongCounterKt.shiftsToZero.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopLongCounterKt.sumLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopLongCounterKt.sumLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopLongCounterKt.sumLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopLongCounterKt.sumRange.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopLongCounterKt.sumRange.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopLongCounterKt.sumRange.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I" _root_.tricky.LoopLongCounterKt.nearMax

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J" _root_.tricky.LoopLongCounterKt.shiftsToZero

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J" _root_.tricky.LoopLongCounterKt.sumLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J" _root_.tricky.LoopLongCounterKt.sumRange

-- tv-method: "tricky.LoopLongCounterKt#nearMax(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LoopLongCounterKt.nearMax.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopLongCounterKt#nearMax(J)I" _root_.tricky.LoopLongCounterKt.nearMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopLongCounterKt#shiftsToZero(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.ladd,op.lcmp,op.lushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LoopLongCounterKt.shiftsToZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopLongCounterKt#shiftsToZero(J)J" _root_.tricky.LoopLongCounterKt.shiftsToZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopLongCounterKt#sumLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LoopLongCounterKt.sumLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopLongCounterKt#sumLong(J)J" _root_.tricky.LoopLongCounterKt.sumLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopLongCounterKt#sumRange(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LoopLongCounterKt.sumRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopLongCounterKt#sumRange(JJ)J" _root_.tricky.LoopLongCounterKt.sumRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
