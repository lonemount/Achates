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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileKt#halvings(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileKt#sumTo(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileKt#halvings(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileKt#sumTo(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_active_leaf "active:tricky.DoWhileKt#digitsCount(I)I:0" ["tricky.DoWhileKt#digitsCount(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0") "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I" (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I" (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0") "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#digitsCount(I)I:0") "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_active_leaf "active:tricky.DoWhileKt#fixedCount(I)I:0" ["tricky.DoWhileKt#fixedCount(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0") "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I" (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I" (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0") "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#fixedCount(I)I:0") "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I"

achates_tv_active_leaf "active:tricky.DoWhileKt#halvings(J)I:0" ["tricky.DoWhileKt#halvings(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0") "tricky.DoWhileKt#halvings(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I" (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I" (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0") "tricky.DoWhileKt#halvings(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#halvings(J)I:0") "tricky.DoWhileKt#halvings(J)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_active_leaf "active:tricky.DoWhileKt#lastDigitSum(I)I:0" ["tricky.DoWhileKt#lastDigitSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0") "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I" (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I" (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0") "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#lastDigitSum(I)I:0") "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I"

achates_tv_active_leaf "active:tricky.DoWhileKt#sumTo(I)I:0" ["tricky.DoWhileKt#sumTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0") "tricky.DoWhileKt#sumTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I" (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I" (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0") "tricky.DoWhileKt#sumTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileKt#sumTo(I)I:0") "tricky.DoWhileKt#sumTo(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.digitsCount.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.DoWhileKt.digitsCount.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.digitsCount.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.fixedCount.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.DoWhileKt.fixedCount.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.fixedCount.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.halvings.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.DoWhileKt.halvings.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.halvings.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.lastDigitSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.DoWhileKt.lastDigitSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.lastDigitSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.sumTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.DoWhileKt.sumTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileKt.sumTo.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I" _root_.tricky.DoWhileKt.digitsCount

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I" _root_.tricky.DoWhileKt.fixedCount

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I" _root_.tricky.DoWhileKt.halvings

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I" _root_.tricky.DoWhileKt.lastDigitSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I" _root_.tricky.DoWhileKt.sumTo

-- tv-method: "tricky.DoWhileKt#digitsCount(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.idiv,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileKt.digitsCount.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileKt#digitsCount(I)I" _root_.tricky.DoWhileKt.digitsCount [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileKt#fixedCount(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileKt.fixedCount.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileKt#fixedCount(I)I" _root_.tricky.DoWhileKt.fixedCount [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileKt#halvings(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.lcmp,op.lshr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.DoWhileKt.halvings.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileKt#halvings(J)I" _root_.tricky.DoWhileKt.halvings [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileKt#lastDigitSum(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.idiv,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileKt.lastDigitSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileKt#lastDigitSum(I)I" _root_.tricky.DoWhileKt.lastDigitSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileKt#sumTo(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileKt.sumTo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileKt#sumTo(I)I" _root_.tricky.DoWhileKt.sumTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
