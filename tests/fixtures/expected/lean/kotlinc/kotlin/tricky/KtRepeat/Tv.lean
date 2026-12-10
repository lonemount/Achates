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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRepeatKt#countTo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRepeatKt#countTo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I"

achates_tv_active_leaf "active:tricky.KtRepeatKt#countTo(I)I:0" ["tricky.KtRepeatKt#countTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0") "tricky.KtRepeatKt#countTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I" (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I" (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0") "tricky.KtRepeatKt#countTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#countTo(I)I:0") "tricky.KtRepeatKt#countTo(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_active_leaf "active:tricky.KtRepeatKt#indexUsed(I)I:0" ["tricky.KtRepeatKt#indexUsed(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0") "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I" (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I" (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0") "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#indexUsed(I)I:0") "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_active_leaf "active:tricky.KtRepeatKt#longAcc(I)J:0" ["tricky.KtRepeatKt#longAcc(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0") "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J" (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J" (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0") "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#longAcc(I)J:0") "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_words _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_active_leaf "active:tricky.KtRepeatKt#nestedRepeat(II)I:0" ["tricky.KtRepeatKt#nestedRepeat(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0") "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I" (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I" (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0") "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#nestedRepeat(II)I:0") "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_active_leaf "active:tricky.KtRepeatKt#sumRepeat(I)I:0" ["tricky.KtRepeatKt#sumRepeat(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0") "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I" (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I" (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0") "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRepeatKt#sumRepeat(I)I:0") "tricky.KtRepeatKt#sumRepeat(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.countTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRepeatKt.countTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.countTo.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.indexUsed.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRepeatKt.indexUsed.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.indexUsed.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.longAcc.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRepeatKt.longAcc.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.longAcc.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.nestedRepeat.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRepeatKt.nestedRepeat.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.nestedRepeat.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.nestedRepeat.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRepeatKt.nestedRepeat.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.nestedRepeat.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.sumRepeat.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRepeatKt.sumRepeat.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRepeatKt.sumRepeat.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I" _root_.tricky.KtRepeatKt.countTo

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I" _root_.tricky.KtRepeatKt.indexUsed

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J" _root_.tricky.KtRepeatKt.longAcc

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I" _root_.tricky.KtRepeatKt.nestedRepeat

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I" _root_.tricky.KtRepeatKt.sumRepeat

-- tv-method: "tricky.KtRepeatKt#countTo(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRepeatKt.countTo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRepeatKt#countTo(I)I" _root_.tricky.KtRepeatKt.countTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRepeatKt#indexUsed(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRepeatKt.indexUsed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRepeatKt#indexUsed(I)I" _root_.tricky.KtRepeatKt.indexUsed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRepeatKt#longAcc(I)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,op.lmul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtRepeatKt.longAcc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRepeatKt#longAcc(I)J" _root_.tricky.KtRepeatKt.longAcc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRepeatKt#nestedRepeat(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRepeatKt.nestedRepeat.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRepeatKt#nestedRepeat(II)I" _root_.tricky.KtRepeatKt.nestedRepeat [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRepeatKt#sumRepeat(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRepeatKt.sumRepeat.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRepeatKt#sumRepeat(I)I" _root_.tricky.KtRepeatKt.sumRepeat [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
