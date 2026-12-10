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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtDownToKt#downLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtDownToKt#downToOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtDownToKt#downVar(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtDownToKt#sumDown(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtDownToKt#downLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtDownToKt#downToOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtDownToKt#downVar(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtDownToKt#sumDown(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J"

achates_tv_active_leaf "active:tricky.KtDownToKt#downLong(J)J:0" ["tricky.KtDownToKt#downLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0") "tricky.KtDownToKt#downLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J" (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J" (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0") "tricky.KtDownToKt#downLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downLong(J)J:0") "tricky.KtDownToKt#downLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I"

achates_tv_active_leaf "active:tricky.KtDownToKt#downToOne(I)I:0" ["tricky.KtDownToKt#downToOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0") "tricky.KtDownToKt#downToOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I" (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I" (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0") "tricky.KtDownToKt#downToOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downToOne(I)I:0") "tricky.KtDownToKt#downToOne(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I"

achates_tv_active_leaf "active:tricky.KtDownToKt#downVar(II)I:0" ["tricky.KtDownToKt#downVar(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0") "tricky.KtDownToKt#downVar(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I" (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I" (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0") "tricky.KtDownToKt#downVar(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#downVar(II)I:0") "tricky.KtDownToKt#downVar(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_active_leaf "active:tricky.KtDownToKt#firstDivisible(I)I:0" ["tricky.KtDownToKt#firstDivisible(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0") "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I" (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I" (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0") "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#firstDivisible(I)I:0") "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I"

achates_tv_active_leaf "active:tricky.KtDownToKt#sumDown(I)I:0" ["tricky.KtDownToKt#sumDown(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0") "tricky.KtDownToKt#sumDown(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I" (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I" (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0") "tricky.KtDownToKt#sumDown(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtDownToKt#sumDown(I)I:0") "tricky.KtDownToKt#sumDown(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.downLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtDownToKt.downLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.downLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.downToOne.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtDownToKt.downToOne.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.downToOne.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.downVar.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtDownToKt.downVar.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.downVar.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.firstDivisible.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtDownToKt.firstDivisible.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.firstDivisible.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.sumDown.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtDownToKt.sumDown.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtDownToKt.sumDown.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J" _root_.tricky.KtDownToKt.downLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I" _root_.tricky.KtDownToKt.downToOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I" _root_.tricky.KtDownToKt.downVar

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I" _root_.tricky.KtDownToKt.firstDivisible

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I" _root_.tricky.KtDownToKt.sumDown

-- tv-method: "tricky.KtDownToKt#downLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtDownToKt.downLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtDownToKt#downLong(J)J" _root_.tricky.KtDownToKt.downLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtDownToKt#downToOne(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtDownToKt.downToOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtDownToKt#downToOne(I)I" _root_.tricky.KtDownToKt.downToOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtDownToKt#downVar(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtDownToKt.downVar.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtDownToKt#downVar(II)I" _root_.tricky.KtDownToKt.downVar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtDownToKt#firstDivisible(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtDownToKt.firstDivisible.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtDownToKt#firstDivisible(I)I" _root_.tricky.KtDownToKt.firstDivisible [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtDownToKt#sumDown(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtDownToKt.sumDown.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtDownToKt#sumDown(I)I" _root_.tricky.KtDownToKt.sumDown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
