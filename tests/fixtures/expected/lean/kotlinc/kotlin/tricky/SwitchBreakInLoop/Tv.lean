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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_active_leaf "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0" ["tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_active_leaf "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0" ["tricky.SwitchBreakInLoopKt#fixedLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0") "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0") "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#fixedLoop(I)I:0") "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_active_leaf "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0" ["tricky.SwitchBreakInLoopKt#loopSwitch(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#loopSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_active_leaf "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0" ["tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0") "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0") "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I:0") "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_active_leaf "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0" ["tricky.SwitchBreakInLoopKt#whileSwitch(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I" (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchBreakInLoopKt#whileSwitch(I)I:0") "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.fixedLoop.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.loopSwitch.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchBreakInLoopKt.whileSwitch.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I" _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I" _root_.tricky.SwitchBreakInLoopKt.fixedLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I" _root_.tricky.SwitchBreakInLoopKt.loopSwitch

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I" _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I" _root_.tricky.SwitchBreakInLoopKt.whileSwitch

-- tv-method: "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchBreakInLoopKt.breakLoopFromSwitch.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I" _root_.tricky.SwitchBreakInLoopKt.breakLoopFromSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchBreakInLoopKt#fixedLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchBreakInLoopKt.fixedLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchBreakInLoopKt#fixedLoop(I)I" _root_.tricky.SwitchBreakInLoopKt.fixedLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchBreakInLoopKt#loopSwitch(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchBreakInLoopKt.loopSwitch.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchBreakInLoopKt#loopSwitch(I)I" _root_.tricky.SwitchBreakInLoopKt.loopSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I" _root_.tricky.SwitchBreakInLoopKt.plainBreakLeavesLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchBreakInLoopKt#whileSwitch(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.SwitchBreakInLoopKt.whileSwitch.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchBreakInLoopKt#whileSwitch(I)I" _root_.tricky.SwitchBreakInLoopKt.whileSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
