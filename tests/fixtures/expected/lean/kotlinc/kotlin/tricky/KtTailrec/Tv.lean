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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtTailrecKt#gcd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtTailrecKt#power(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtTailrecKt#gcd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtTailrecKt#power(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_active_leaf "active:tricky.KtTailrecKt#collatzSteps(II)I:0" ["tricky.KtTailrecKt#collatzSteps(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0") "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I" (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I" (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0") "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#collatzSteps(II)I:0") "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I"

achates_tv_active_leaf "active:tricky.KtTailrecKt#gcd(II)I:0" ["tricky.KtTailrecKt#gcd(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0") "tricky.KtTailrecKt#gcd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I" (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I" (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0") "tricky.KtTailrecKt#gcd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#gcd(II)I:0") "tricky.KtTailrecKt#gcd(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_active_leaf "active:tricky.KtTailrecKt#lastDigit(J)I:0" ["tricky.KtTailrecKt#lastDigit(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0") "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I" (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I" (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0") "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#lastDigit(J)I:0") "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_words _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtTailrecKt#power(III)I"

achates_tv_active_leaf "active:tricky.KtTailrecKt#power(III)I:0" ["tricky.KtTailrecKt#power(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0") "tricky.KtTailrecKt#power(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtTailrecKt#power(III)I") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtTailrecKt#power(III)I" (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtTailrecKt#power(III)I" (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtTailrecKt#power(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtTailrecKt#power(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtTailrecKt#power(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0") "tricky.KtTailrecKt#power(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#power(III)I:0") "tricky.KtTailrecKt#power(III)I"

achates_tv_words _root_.Ir.doc "tricky.KtTailrecKt#power(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_active_leaf "active:tricky.KtTailrecKt#sumTo(II)I:0" ["tricky.KtTailrecKt#sumTo(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0") "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I" (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I" (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0") "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtTailrecKt#sumTo(II)I:0") "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.lastDigit.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.collatzSteps.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtTailrecKt.collatzSteps.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.collatzSteps.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.gcd.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtTailrecKt.gcd.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.gcd.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.power.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtTailrecKt.power.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.power.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.sumTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtTailrecKt.sumTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtTailrecKt.sumTo.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I" _root_.tricky.KtTailrecKt.collatzSteps

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I" _root_.tricky.KtTailrecKt.gcd

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I" _root_.tricky.KtTailrecKt.lastDigit

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtTailrecKt#power(III)I" _root_.tricky.KtTailrecKt.power

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I" _root_.tricky.KtTailrecKt.sumTo

-- tv-method: "tricky.KtTailrecKt#collatzSteps(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,op.idiv,op.imul,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtTailrecKt.collatzSteps.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtTailrecKt#collatzSteps(II)I" _root_.tricky.KtTailrecKt.collatzSteps [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtTailrecKt#gcd(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtTailrecKt.gcd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtTailrecKt#gcd(II)I" _root_.tricky.KtTailrecKt.gcd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtTailrecKt#lastDigit(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.unop,op.icmpge,op.icmpgt,op.icmplt,op.l2i,op.lcmp,op.ldiv,op.lneg,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtTailrecKt.lastDigit.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtTailrecKt#lastDigit(J)I" _root_.tricky.KtTailrecKt.lastDigit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtTailrecKt#power(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtTailrecKt.power.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtTailrecKt#power(III)I" _root_.tricky.KtTailrecKt.power [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtTailrecKt#sumTo(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtTailrecKt.sumTo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtTailrecKt#sumTo(II)I" _root_.tricky.KtTailrecKt.sumTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
