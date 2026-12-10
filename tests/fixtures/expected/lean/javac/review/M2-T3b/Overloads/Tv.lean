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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Overloads#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Overloads#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Overloads#f(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Overloads#zloop(ZIZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Overloads#zret(I)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Overloads#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Overloads#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Overloads#f(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Overloads#zloop(ZIZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Overloads#zret(I)Z"

achates_tv_activation_root _root_.Ir.doc "rv.Overloads#f(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Overloads#f(I)I" "rv.Overloads#f(J)J"

achates_tv_activation_reach _root_.Ir.doc "rv.Overloads#f(I)I" "rv.Overloads#f(I)I" "rv.Overloads#f(J)J"

achates_tv_activation_edge _root_.Ir.doc "rv.Overloads#f(J)J" "rv.Overloads#f(II)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Overloads#f(I)I" "rv.Overloads#f(J)J" "rv.Overloads#f(II)I"

achates_tv_active_leaf "active:rv.Overloads#f(I)I:0" ["rv.Overloads#f(I)I", "rv.Overloads#f(II)I", "rv.Overloads#f(J)J"]

achates_tv_order_key (achates_tv_active% "active:rv.Overloads#f(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Overloads#f(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:rv.Overloads#f(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:rv.Overloads#f(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:rv.Overloads#f(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:rv.Overloads#f(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(I)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(II)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Overloads#f(I)I") (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Overloads#f(II)I") (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Overloads#f(J)J") (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0") (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Overloads#f(I)I" (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Overloads#f(I)I" (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Overloads#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Overloads#f(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Overloads#f(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Overloads#f(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Overloads#f(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0") (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(I)I"

achates_tv_words _root_.Ir.doc "rv.Overloads#f(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Overloads#f(II)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Overloads#f(II)I" "rv.Overloads#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Overloads#f(II)I" "rv.Overloads#f(II)I" "rv.Overloads#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Overloads#f(II)I" "rv.Overloads#f(I)I" "rv.Overloads#f(J)J"

achates_tv_activation_included _root_.Ir.doc "rv.Overloads#f(II)I" (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Overloads#f(II)I" (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Overloads#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Overloads#f(II)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(II)I"

achates_tv_words _root_.Ir.doc "rv.Overloads#f(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Overloads#f(J)J"

achates_tv_activation_reach _root_.Ir.doc "rv.Overloads#f(J)J" "rv.Overloads#f(J)J" "rv.Overloads#f(II)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Overloads#f(J)J" "rv.Overloads#f(II)I" "rv.Overloads#f(I)I"

achates_tv_activation_included _root_.Ir.doc "rv.Overloads#f(J)J" (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Overloads#f(J)J" (achates_tv_active% "active:rv.Overloads#f(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Overloads#f(J)J"

achates_tv_empty_reads _root_.Ir.doc "rv.Overloads#f(J)J"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#f(I)I:0") "rv.Overloads#f(J)J"

achates_tv_words _root_.Ir.doc "rv.Overloads#f(J)J"

achates_tv_activation_root _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I"

achates_tv_active_leaf "active:rv.Overloads#zloop(ZIZ)I:0" ["rv.Overloads#zloop(ZIZ)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0") "rv.Overloads#zloop(ZIZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I" (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I" (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0")

achates_tv_reads _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I"

achates_tv_route_record _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0") "rv.Overloads#zloop(ZIZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zloop(ZIZ)I:0") "rv.Overloads#zloop(ZIZ)I"

achates_tv_words _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I"

achates_tv_activation_root _root_.Ir.doc "rv.Overloads#zret(I)Z"

achates_tv_active_leaf "active:rv.Overloads#zret(I)Z:0" ["rv.Overloads#zret(I)Z"]

achates_tv_order_key (achates_tv_active% "active:rv.Overloads#zret(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:rv.Overloads#zret(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Overloads#zret(I)Z:0") "rv.Overloads#zret(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Overloads#zret(I)Z") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "rv.Overloads#zret(I)Z" (achates_tv_active% "active:rv.Overloads#zret(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Overloads#zret(I)Z" (achates_tv_active% "active:rv.Overloads#zret(I)Z:0")

achates_tv_reads _root_.Ir.doc "rv.Overloads#zret(I)Z"

achates_tv_empty_reads _root_.Ir.doc "rv.Overloads#zret(I)Z"

achates_tv_route_record _root_.Ir.doc "rv.Overloads#zret(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0") "rv.Overloads#zret(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Overloads#zret(I)Z:0") "rv.Overloads#zret(I)Z"

achates_tv_words _root_.Ir.doc "rv.Overloads#zret(I)Z"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 5
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 5
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I 5
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J.loop1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I.loop0 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I.loop0 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_I_I.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_II_I.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.f_J_J.loop1 "loop"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 5
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 5
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 5
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join3
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join4
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join4
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join5
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join5
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join4
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.join5
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zloop.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zret.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Overloads.zret.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Overloads.zret.loop1

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.rv.Overloads.f_I_I "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.rv.Overloads.f_II_I "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.rv.Overloads.f_J_J "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "rv.Overloads#f(I)I" _root_.rv.Overloads.f_I_I

achates_tv_scalar_entry _root_.Ir.doc "rv.Overloads#f(II)I" _root_.rv.Overloads.f_II_I

achates_tv_scalar_entry _root_.Ir.doc "rv.Overloads#f(J)J" _root_.rv.Overloads.f_J_J

achates_tv_scalar_entry _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I" _root_.rv.Overloads.zloop

achates_tv_scalar_entry _root_.Ir.doc "rv.Overloads#zret(I)Z" _root_.rv.Overloads.zret

-- tv-method: "rv.Overloads#f(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.icmpgt,op.l2i,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem rv.Overloads.f_I_I.tv : _root_.Sem.tv _root_.Ir.doc "rv.Overloads#f(I)I" _root_.rv.Overloads.f_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Overloads#f(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Overloads.f_II_I.tv : _root_.Sem.tv _root_.Ir.doc "rv.Overloads#f(II)I" _root_.rv.Overloads.f_II_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Overloads#f(J)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.icmpgt,op.isub,op.l2i,op.ladd,op.lcmp,op.lmul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem rv.Overloads.f_J_J.tv : _root_.Sem.tv _root_.Ir.doc "rv.Overloads#f(J)J" _root_.rv.Overloads.f_J_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Overloads#zloop(ZIZ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.icmpne,op.irem,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I,type.Z
-- tv-covered: yes
theorem rv.Overloads.zloop.tv : _root_.Sem.tv _root_.Ir.doc "rv.Overloads#zloop(ZIZ)I" _root_.rv.Overloads.zloop [] [(.inRange 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Overloads#zret(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpge,op.icmpgt,op.imul,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem rv.Overloads.zret.tv : _root_.Sem.tv _root_.Ir.doc "rv.Overloads#zret(I)Z" _root_.rv.Overloads.zret [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
