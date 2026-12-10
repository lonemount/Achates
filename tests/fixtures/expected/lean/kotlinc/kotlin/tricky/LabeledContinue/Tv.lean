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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_active_leaf "active:tricky.LabeledContinueKt#longSum(J)J:0" ["tricky.LabeledContinueKt#longSum(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0") "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J" (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J" (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0") "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#longSum(J)J:0") "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_words _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_active_leaf "active:tricky.LabeledContinueKt#sumSkip(I)I:0" ["tricky.LabeledContinueKt#sumSkip(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0") "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I" (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I" (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0") "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#sumSkip(I)I:0") "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_active_leaf "active:tricky.LabeledContinueKt#whileContinue(I)I:0" ["tricky.LabeledContinueKt#whileContinue(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0") "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I" (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I" (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0") "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledContinueKt#whileContinue(I)I:0") "tricky.LabeledContinueKt#whileContinue(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.longSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledContinueKt.longSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.longSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.longSum.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledContinueKt.longSum.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.longSum.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.sumSkip.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledContinueKt.sumSkip.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.sumSkip.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.sumSkip.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledContinueKt.sumSkip.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.sumSkip.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.whileContinue.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledContinueKt.whileContinue.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.whileContinue.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.whileContinue.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledContinueKt.whileContinue.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledContinueKt.whileContinue.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J" _root_.tricky.LabeledContinueKt.longSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I" _root_.tricky.LabeledContinueKt.sumSkip

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I" _root_.tricky.LabeledContinueKt.whileContinue

-- tv-method: "tricky.LabeledContinueKt#longSum(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.icmpgt,op.imul,op.ladd,op.lcmp,op.lshl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LabeledContinueKt.longSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledContinueKt#longSum(J)J" _root_.tricky.LabeledContinueKt.longSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledContinueKt#sumSkip(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledContinueKt.sumSkip.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledContinueKt#sumSkip(I)I" _root_.tricky.LabeledContinueKt.sumSkip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledContinueKt#whileContinue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.continue,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledContinueKt.whileContinue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledContinueKt#whileContinue(I)I" _root_.tricky.LabeledContinueKt.whileContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
