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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 5

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Outlines#bothArms(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Outlines#breakThroughOutline(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Outlines#deepLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Outlines#deepSwitch(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Outlines#deepThen(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Outlines#exactly32(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Outlines#bothArms(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Outlines#breakThroughOutline(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Outlines#deepLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Outlines#deepSwitch(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Outlines#deepThen(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Outlines#exactly32(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Outlines#bothArms(II)I"

achates_tv_active_leaf "active:review.Outlines#bothArms(II)I:0" ["review.Outlines#bothArms(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Outlines#bothArms(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Outlines#bothArms(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Outlines#bothArms(II)I:0") "review.Outlines#bothArms(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Outlines#bothArms(II)I") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Outlines#bothArms(II)I" (achates_tv_active% "active:review.Outlines#bothArms(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Outlines#bothArms(II)I" (achates_tv_active% "active:review.Outlines#bothArms(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Outlines#bothArms(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Outlines#bothArms(II)I"

achates_tv_route_record _root_.Ir.doc "review.Outlines#bothArms(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0") "review.Outlines#bothArms(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#bothArms(II)I:0") "review.Outlines#bothArms(II)I"

achates_tv_words _root_.Ir.doc "review.Outlines#bothArms(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I"

achates_tv_active_leaf "active:review.Outlines#breakThroughOutline(I)I:0" ["review.Outlines#breakThroughOutline(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0") "review.Outlines#breakThroughOutline(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I" (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I" (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I"

achates_tv_route_record _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0") "review.Outlines#breakThroughOutline(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#breakThroughOutline(I)I:0") "review.Outlines#breakThroughOutline(I)I"

achates_tv_words _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Outlines#deepLoop(I)I"

achates_tv_active_leaf "active:review.Outlines#deepLoop(I)I:0" ["review.Outlines#deepLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0") "review.Outlines#deepLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Outlines#deepLoop(I)I") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Outlines#deepLoop(I)I" (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Outlines#deepLoop(I)I" (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Outlines#deepLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Outlines#deepLoop(I)I"

achates_tv_route_record _root_.Ir.doc "review.Outlines#deepLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0") "review.Outlines#deepLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepLoop(I)I:0") "review.Outlines#deepLoop(I)I"

achates_tv_words _root_.Ir.doc "review.Outlines#deepLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Outlines#deepSwitch(II)I"

achates_tv_active_leaf "active:review.Outlines#deepSwitch(II)I:0" ["review.Outlines#deepSwitch(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0") "review.Outlines#deepSwitch(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Outlines#deepSwitch(II)I") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Outlines#deepSwitch(II)I" (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Outlines#deepSwitch(II)I" (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Outlines#deepSwitch(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Outlines#deepSwitch(II)I"

achates_tv_route_record _root_.Ir.doc "review.Outlines#deepSwitch(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0") "review.Outlines#deepSwitch(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepSwitch(II)I:0") "review.Outlines#deepSwitch(II)I"

achates_tv_words _root_.Ir.doc "review.Outlines#deepSwitch(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Outlines#deepThen(I)I"

achates_tv_active_leaf "active:review.Outlines#deepThen(I)I:0" ["review.Outlines#deepThen(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Outlines#deepThen(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Outlines#deepThen(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Outlines#deepThen(I)I:0") "review.Outlines#deepThen(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Outlines#deepThen(I)I") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Outlines#deepThen(I)I" (achates_tv_active% "active:review.Outlines#deepThen(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Outlines#deepThen(I)I" (achates_tv_active% "active:review.Outlines#deepThen(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Outlines#deepThen(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Outlines#deepThen(I)I"

achates_tv_route_record _root_.Ir.doc "review.Outlines#deepThen(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0") "review.Outlines#deepThen(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#deepThen(I)I:0") "review.Outlines#deepThen(I)I"

achates_tv_words _root_.Ir.doc "review.Outlines#deepThen(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Outlines#exactly32(I)I"

achates_tv_active_leaf "active:review.Outlines#exactly32(I)I:0" ["review.Outlines#exactly32(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Outlines#exactly32(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Outlines#exactly32(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Outlines#exactly32(I)I:0") "review.Outlines#exactly32(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Outlines#exactly32(I)I") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Outlines#exactly32(I)I" (achates_tv_active% "active:review.Outlines#exactly32(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Outlines#exactly32(I)I" (achates_tv_active% "active:review.Outlines#exactly32(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Outlines#exactly32(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Outlines#exactly32(I)I"

achates_tv_route_record _root_.Ir.doc "review.Outlines#exactly32(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0") "review.Outlines#exactly32(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Outlines#exactly32(I)I:0") "review.Outlines#exactly32(I)I"

achates_tv_words _root_.Ir.doc "review.Outlines#exactly32(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.breakThroughOutline.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Outlines.deepLoop.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Outlines#bothArms(II)I" _root_.review.Outlines.bothArms

achates_tv_scalar_entry _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I" _root_.review.Outlines.breakThroughOutline

achates_tv_scalar_entry _root_.Ir.doc "review.Outlines#deepLoop(I)I" _root_.review.Outlines.deepLoop

achates_tv_scalar_entry _root_.Ir.doc "review.Outlines#deepSwitch(II)I" _root_.review.Outlines.deepSwitch

achates_tv_scalar_entry _root_.Ir.doc "review.Outlines#deepThen(I)I" _root_.review.Outlines.deepThen

achates_tv_scalar_entry _root_.Ir.doc "review.Outlines#exactly32(I)I" _root_.review.Outlines.exactly32

-- tv-method: "review.Outlines#bothArms(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem review.Outlines.bothArms.tv : _root_.Sem.tv _root_.Ir.doc "review.Outlines#bothArms(II)I" _root_.review.Outlines.bothArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Outlines#breakThroughOutline(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem review.Outlines.breakThroughOutline.tv : _root_.Sem.tv _root_.Ir.doc "review.Outlines#breakThroughOutline(I)I" _root_.review.Outlines.breakThroughOutline [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Outlines#deepLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem review.Outlines.deepLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.Outlines#deepLoop(I)I" _root_.review.Outlines.deepLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Outlines#deepSwitch(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Outlines.deepSwitch.tv : _root_.Sem.tv _root_.Ir.doc "review.Outlines#deepSwitch(II)I" _root_.review.Outlines.deepSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Outlines#deepThen(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem review.Outlines.deepThen.tv : _root_.Sem.tv _root_.Ir.doc "review.Outlines#deepThen(I)I" _root_.review.Outlines.deepThen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Outlines#exactly32(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Outlines.exactly32.tv : _root_.Sem.tv _root_.Ir.doc "review.Outlines#exactly32(I)I" _root_.review.Outlines.exactly32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
