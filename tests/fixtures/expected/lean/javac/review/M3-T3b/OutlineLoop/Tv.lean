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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_activation_root _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_active_leaf "active:review.OutlineLoop#allocInOutline([[III)V:0" ["review.OutlineLoop#allocInOutline([[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0") "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V" (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V" (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0")

achates_tv_reads _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_route_record _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0") "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#allocInOutline([[III)V:0") "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_words _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V"

achates_tv_activation_root _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_active_leaf "active:review.OutlineLoop#continueInOutline([[III)V:0" ["review.OutlineLoop#continueInOutline([[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0") "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V" (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V" (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0")

achates_tv_reads _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_route_record _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0") "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#continueInOutline([[III)V:0") "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_words _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V"

achates_tv_activation_root _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_active_leaf "active:review.OutlineLoop#loopInOutline([[III)V:0" ["review.OutlineLoop#loopInOutline([[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0") "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V" (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V" (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0")

achates_tv_reads _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_route_record _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0") "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#loopInOutline([[III)V:0") "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_words _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V"

achates_tv_activation_root _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_active_leaf "active:review.OutlineLoop#writeInOutline([[III)V:0" ["review.OutlineLoop#writeInOutline([[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0") "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V" (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V" (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0")

achates_tv_reads _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_route_record _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0") "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.OutlineLoop#writeInOutline([[III)V:0") "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_words _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.allocInOutline.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.continueInOutline.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.writeInOutline.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop3 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.OutlineLoop.loopInOutline.loop3
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.OutlineLoop.loopInOutline.loop3

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V" _root_.review.OutlineLoop.allocInOutline

achates_tv_scalar_entry _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V" _root_.review.OutlineLoop.continueInOutline

achates_tv_scalar_entry _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V" _root_.review.OutlineLoop.loopInOutline

achates_tv_scalar_entry _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V" _root_.review.OutlineLoop.writeInOutline

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#allocInOutline([[III)V" _root_.review.OutlineLoop.allocInOutline _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#allocInOutline([[III)V" _root_.review.OutlineLoop.allocInOutline _root_.Sem.Tv.Direction.backward

-- tv-method: "review.OutlineLoop#allocInOutline([[III)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.outlined,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.OutlineLoop.allocInOutline.tv : _root_.Sem.tv _root_.Ir.doc "review.OutlineLoop#allocInOutline([[III)V" _root_.review.OutlineLoop.allocInOutline [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#continueInOutline([[III)V" _root_.review.OutlineLoop.continueInOutline _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#continueInOutline([[III)V" _root_.review.OutlineLoop.continueInOutline _root_.Sem.Tv.Direction.backward

-- tv-method: "review.OutlineLoop#continueInOutline([[III)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.outlined,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.OutlineLoop.continueInOutline.tv : _root_.Sem.tv _root_.Ir.doc "review.OutlineLoop#continueInOutline([[III)V" _root_.review.OutlineLoop.continueInOutline [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#loopInOutline([[III)V" _root_.review.OutlineLoop.loopInOutline _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#loopInOutline([[III)V" _root_.review.OutlineLoop.loopInOutline _root_.Sem.Tv.Direction.backward

-- tv-method: "review.OutlineLoop#loopInOutline([[III)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.outlined,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.OutlineLoop.loopInOutline.tv : _root_.Sem.tv _root_.Ir.doc "review.OutlineLoop#loopInOutline([[III)V" _root_.review.OutlineLoop.loopInOutline [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#writeInOutline([[III)V" _root_.review.OutlineLoop.writeInOutline _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.OutlineLoop#writeInOutline([[III)V" _root_.review.OutlineLoop.writeInOutline _root_.Sem.Tv.Direction.backward

-- tv-method: "review.OutlineLoop#writeInOutline([[III)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.outlined,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.OutlineLoop.writeInOutline.tv : _root_.Sem.tv _root_.Ir.doc "review.OutlineLoop#writeInOutline([[III)V" _root_.review.OutlineLoop.writeInOutline [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
