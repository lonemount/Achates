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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Names#f(IIIIIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Names#g(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Names#h(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Names#join1(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Names#ret1(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Names#f(IIIIIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Names#g(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Names#h(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Names#join1(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Names#ret1(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Names#f(IIIIIIIII)I"

achates_tv_active_leaf "active:rv.Names#f(IIIIIIIII)I:0" ["rv.Names#f(IIIIIIIII)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0") "rv.Names#f(IIIIIIIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Names#f(IIIIIIIII)I") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Names#f(IIIIIIIII)I" (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Names#f(IIIIIIIII)I" (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0")

achates_tv_reads _root_.Ir.doc "rv.Names#f(IIIIIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Names#f(IIIIIIIII)I"

achates_tv_route_record _root_.Ir.doc "rv.Names#f(IIIIIIIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0") "rv.Names#f(IIIIIIIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#f(IIIIIIIII)I:0") "rv.Names#f(IIIIIIIII)I"

achates_tv_words _root_.Ir.doc "rv.Names#f(IIIIIIIII)I"

achates_tv_activation_root _root_.Ir.doc "rv.Names#g(I)Z"

achates_tv_active_leaf "active:rv.Names#g(I)Z:0" ["rv.Names#g(I)Z"]

achates_tv_order_key (achates_tv_active% "active:rv.Names#g(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:rv.Names#g(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Names#g(I)Z:0") "rv.Names#g(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Names#g(I)Z") (achates_tv_active% "active:rv.Names#g(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#g(I)Z:0") (achates_tv_active% "active:rv.Names#g(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#g(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "rv.Names#g(I)Z" (achates_tv_active% "active:rv.Names#g(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Names#g(I)Z" (achates_tv_active% "active:rv.Names#g(I)Z:0")

achates_tv_reads _root_.Ir.doc "rv.Names#g(I)Z"

achates_tv_empty_reads _root_.Ir.doc "rv.Names#g(I)Z"

achates_tv_route_record _root_.Ir.doc "rv.Names#g(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#g(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#g(I)Z:0") "rv.Names#g(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#g(I)Z:0") (achates_tv_active% "active:rv.Names#g(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#g(I)Z:0") "rv.Names#g(I)Z"

achates_tv_words _root_.Ir.doc "rv.Names#g(I)Z"

achates_tv_activation_root _root_.Ir.doc "rv.Names#h(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Names#h(I)I" "rv.Names#g(I)Z"

achates_tv_activation_reach _root_.Ir.doc "rv.Names#h(I)I" "rv.Names#h(I)I" "rv.Names#g(I)Z"

achates_tv_active_leaf "active:rv.Names#h(I)I:0" ["rv.Names#g(I)Z", "rv.Names#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Names#h(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Names#h(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Names#h(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Names#h(I)I:0") "rv.Names#g(I)Z"

achates_tv_reached_member (achates_tv_active% "active:rv.Names#h(I)I:0") "rv.Names#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Names#g(I)Z") (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Names#h(I)I") (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#h(I)I:0") (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Names#h(I)I" (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Names#h(I)I" (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Names#h(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Names#h(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Names#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#h(I)I:0") "rv.Names#g(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#h(I)I:0") "rv.Names#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#h(I)I:0") (achates_tv_active% "active:rv.Names#h(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#h(I)I:0") "rv.Names#h(I)I"

achates_tv_words _root_.Ir.doc "rv.Names#h(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Names#join1(III)I"

achates_tv_active_leaf "active:rv.Names#join1(III)I:0" ["rv.Names#join1(III)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Names#join1(III)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Names#join1(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Names#join1(III)I:0") "rv.Names#join1(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Names#join1(III)I") (achates_tv_active% "active:rv.Names#join1(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#join1(III)I:0") (achates_tv_active% "active:rv.Names#join1(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#join1(III)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Names#join1(III)I" (achates_tv_active% "active:rv.Names#join1(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Names#join1(III)I" (achates_tv_active% "active:rv.Names#join1(III)I:0")

achates_tv_reads _root_.Ir.doc "rv.Names#join1(III)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Names#join1(III)I"

achates_tv_route_record _root_.Ir.doc "rv.Names#join1(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#join1(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#join1(III)I:0") "rv.Names#join1(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#join1(III)I:0") (achates_tv_active% "active:rv.Names#join1(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#join1(III)I:0") "rv.Names#join1(III)I"

achates_tv_words _root_.Ir.doc "rv.Names#join1(III)I"

achates_tv_activation_root _root_.Ir.doc "rv.Names#ret1(II)I"

achates_tv_active_leaf "active:rv.Names#ret1(II)I:0" ["rv.Names#ret1(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Names#ret1(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Names#ret1(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Names#ret1(II)I:0") "rv.Names#ret1(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Names#ret1(II)I") (achates_tv_active% "active:rv.Names#ret1(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#ret1(II)I:0") (achates_tv_active% "active:rv.Names#ret1(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#ret1(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Names#ret1(II)I" (achates_tv_active% "active:rv.Names#ret1(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Names#ret1(II)I" (achates_tv_active% "active:rv.Names#ret1(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Names#ret1(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Names#ret1(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Names#ret1(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#ret1(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#ret1(II)I:0") "rv.Names#ret1(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#ret1(II)I:0") (achates_tv_active% "active:rv.Names#ret1(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Names#ret1(II)I:0") "rv.Names#ret1(II)I"

achates_tv_words _root_.Ir.doc "rv.Names#ret1(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.f.loop1 "loop"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.h.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.join3
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1.loop1 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1 "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Names.join1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Names.join1

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.rv.Names.f "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.rv.Names.join1 "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "rv.Names#f(IIIIIIIII)I" _root_.rv.Names.f

achates_tv_scalar_entry _root_.Ir.doc "rv.Names#g(I)Z" _root_.rv.Names.g

achates_tv_scalar_entry _root_.Ir.doc "rv.Names#h(I)I" _root_.rv.Names.h

achates_tv_scalar_entry _root_.Ir.doc "rv.Names#join1(III)I" _root_.rv.Names.join1

achates_tv_scalar_entry _root_.Ir.doc "rv.Names#ret1(II)I" _root_.rv.Names.ret1

-- tv-method: "rv.Names#f(IIIIIIIII)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.idiv,op.irem,op.isub,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Names.f.tv : _root_.Sem.tv _root_.Ir.doc "rv.Names#f(IIIIIIIII)I" _root_.rv.Names.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Names#g(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem rv.Names.g.tv : _root_.Sem.tv _root_.Ir.doc "rv.Names#g(I)Z" _root_.rv.Names.g [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Names#h(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Names.h.tv : _root_.Sem.tv _root_.Ir.doc "rv.Names#h(I)I" _root_.rv.Names.h [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Names#join1(III)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmpne,op.imul,op.irem,op.isub,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Names.join1.tv : _root_.Sem.tv _root_.Ir.doc "rv.Names#join1(III)I" _root_.rv.Names.join1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Names#ret1(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpne,op.idiv,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem rv.Names.ret1.tv : _root_.Sem.tv _root_.Ir.doc "rv.Names#ret1(II)I" _root_.rv.Names.ret1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
