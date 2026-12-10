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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_active_leaf "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0" ["tricky.ReturnInNestedLoopsKt#findFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0") "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I" (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I" (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0") "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#findFirst(I)I:0") "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_words _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_active_leaf "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0" ["tricky.ReturnInNestedLoopsKt#longResult(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0") "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J" (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J" (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0") "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#longResult(J)J:0") "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_words _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_active_leaf "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0" ["tricky.ReturnInNestedLoopsKt#threeDeep(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0") "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I" (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I" (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0") "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#threeDeep(I)I:0") "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_words _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_active_leaf "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0" ["tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0") "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I" (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I" (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0") "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ReturnInNestedLoopsKt#whileInWhile(I)I:0") "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"

achates_tv_words _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.findFirst.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.findFirst.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.findFirst.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.findFirst.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.findFirst.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.findFirst.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.longResult.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.longResult.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.longResult.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.longResult.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.longResult.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.longResult.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop3 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop3
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.threeDeep.loop3
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.whileInWhile.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.whileInWhile.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.whileInWhile.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.whileInWhile.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ReturnInNestedLoopsKt.whileInWhile.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ReturnInNestedLoopsKt.whileInWhile.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I" _root_.tricky.ReturnInNestedLoopsKt.findFirst

achates_tv_scalar_entry _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J" _root_.tricky.ReturnInNestedLoopsKt.longResult

achates_tv_scalar_entry _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I" _root_.tricky.ReturnInNestedLoopsKt.threeDeep

achates_tv_scalar_entry _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I" _root_.tricky.ReturnInNestedLoopsKt.whileInWhile

-- tv-method: "tricky.ReturnInNestedLoopsKt#findFirst(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ReturnInNestedLoopsKt.findFirst.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#findFirst(I)I" _root_.tricky.ReturnInNestedLoopsKt.findFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ReturnInNestedLoopsKt#longResult(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpeq,op.icmpge,op.lcmp,op.lmul,op.lor,op.lshl,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.ReturnInNestedLoopsKt.longResult.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#longResult(J)J" _root_.tricky.ReturnInNestedLoopsKt.longResult [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ReturnInNestedLoopsKt#threeDeep(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ReturnInNestedLoopsKt.threeDeep.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#threeDeep(I)I" _root_.tricky.ReturnInNestedLoopsKt.threeDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmple,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ReturnInNestedLoopsKt.whileInWhile.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I" _root_.tricky.ReturnInNestedLoopsKt.whileInWhile [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
