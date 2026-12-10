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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionDepthCounter#start(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionDepthCounter#start(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_active_leaf "active:tricky.RecursionDepthCounter#countdown(III)I:0" ["tricky.RecursionDepthCounter#countdown(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0") "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I" (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I" (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0") "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#countdown(III)I:0") "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_active_leaf "active:tricky.RecursionDepthCounter#halvings(II)I:0" ["tricky.RecursionDepthCounter#halvings(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0") "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I" (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I" (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0") "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#halvings(II)I:0") "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_active_leaf "active:tricky.RecursionDepthCounter#limited(II)I:0" ["tricky.RecursionDepthCounter#limited(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0") "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I" (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I" (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0") "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#limited(II)I:0") "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I" "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I" "tricky.RecursionDepthCounter#start(II)I" "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I" "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I" "tricky.RecursionDepthCounter#start(II)I" "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_active_leaf "active:tricky.RecursionDepthCounter#start(II)I:0" ["tricky.RecursionDepthCounter#halvings(II)I", "tricky.RecursionDepthCounter#limited(II)I", "tricky.RecursionDepthCounter#start(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") "tricky.RecursionDepthCounter#start(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I" (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I" (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") "tricky.RecursionDepthCounter#halvings(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") "tricky.RecursionDepthCounter#limited(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") "tricky.RecursionDepthCounter#start(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionDepthCounter#start(II)I:0") "tricky.RecursionDepthCounter#start(II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionDepthCounter.countdown "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionDepthCounter.countdown
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionDepthCounter.countdown
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionDepthCounter.halvings "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionDepthCounter.halvings
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionDepthCounter.halvings
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionDepthCounter.limited "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionDepthCounter.limited
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionDepthCounter.limited

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.tricky.RecursionDepthCounter.countdown "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.tricky.RecursionDepthCounter.halvings "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.tricky.RecursionDepthCounter.limited "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I" _root_.tricky.RecursionDepthCounter.countdown

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I" _root_.tricky.RecursionDepthCounter.halvings

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I" _root_.tricky.RecursionDepthCounter.limited

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I" _root_.tricky.RecursionDepthCounter.start

-- tv-method: "tricky.RecursionDepthCounter#countdown(III)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmplt,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionDepthCounter.countdown.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionDepthCounter#countdown(III)I" _root_.tricky.RecursionDepthCounter.countdown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionDepthCounter#halvings(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionDepthCounter.halvings.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionDepthCounter#halvings(II)I" _root_.tricky.RecursionDepthCounter.halvings [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionDepthCounter#limited(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,op.idiv,op.imul,op.irem,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionDepthCounter.limited.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionDepthCounter#limited(II)I" _root_.tricky.RecursionDepthCounter.limited [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionDepthCounter#start(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionDepthCounter.start.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionDepthCounter#start(II)I" _root_.tricky.RecursionDepthCounter.start [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
