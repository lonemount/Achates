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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_active_leaf "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0" ["pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0") "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0") "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#countInclusive(III)I:0") "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_active_leaf "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0" ["pitfall.PitLoopCounterOverflowKt#downFrom(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0") "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0") "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#downFrom(II)I:0") "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_active_leaf "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0" ["pitfall.PitLoopCounterOverflowKt#lastValue(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0") "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0") "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lastValue(II)I:0") "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_active_leaf "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0" ["pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0") "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0") "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I:0") "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_active_leaf "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0" ["pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0") "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I" (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0") "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLoopCounterOverflowKt#sumFrom(II)I:0") "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.downFrom.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.countInclusive.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitLoopCounterOverflowKt.countInclusive.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.countInclusive.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.lastValue.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitLoopCounterOverflowKt.lastValue.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.lastValue.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.lessThanSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitLoopCounterOverflowKt.lessThanSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.lessThanSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.sumFrom.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitLoopCounterOverflowKt.sumFrom.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitLoopCounterOverflowKt.sumFrom.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I" _root_.pitfall.PitLoopCounterOverflowKt.countInclusive

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I" _root_.pitfall.PitLoopCounterOverflowKt.downFrom

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I" _root_.pitfall.PitLoopCounterOverflowKt.lastValue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I" _root_.pitfall.PitLoopCounterOverflowKt.lessThanSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I" _root_.pitfall.PitLoopCounterOverflowKt.sumFrom

-- tv-method: "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLoopCounterOverflowKt.countInclusive.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#countInclusive(III)I" _root_.pitfall.PitLoopCounterOverflowKt.countInclusive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLoopCounterOverflowKt#downFrom(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLoopCounterOverflowKt.downFrom.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#downFrom(II)I" _root_.pitfall.PitLoopCounterOverflowKt.downFrom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLoopCounterOverflowKt#lastValue(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLoopCounterOverflowKt.lastValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lastValue(II)I" _root_.pitfall.PitLoopCounterOverflowKt.lastValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLoopCounterOverflowKt.lessThanSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#lessThanSum(II)I" _root_.pitfall.PitLoopCounterOverflowKt.lessThanSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLoopCounterOverflowKt.sumFrom.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLoopCounterOverflowKt#sumFrom(II)I" _root_.pitfall.PitLoopCounterOverflowKt.sumFrom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
