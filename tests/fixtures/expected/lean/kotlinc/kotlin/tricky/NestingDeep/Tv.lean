import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_active_leaf "active:tricky.NestingDeepKt#deepIfs(I)I:0" ["tricky.NestingDeepKt#deepIfs(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0") "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I" (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I" (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0") "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepIfs(I)I:0") "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_words _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_active_leaf "active:tricky.NestingDeepKt#deepLong(IJ)J:0" ["tricky.NestingDeepKt#deepLong(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0") "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J" (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J" (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0") "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestingDeepKt#deepLong(IJ)J:0") "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_words _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 5
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 6
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 7
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 5
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 6
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 7
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 8
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 5
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 6
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 7
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 7
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join3
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join4
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join4
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join5
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join5
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join6
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join6
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join7
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join7
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join4
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join5
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join6
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join7
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 5
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 6
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 7
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 5
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 6
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 7
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 8
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 5
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 6
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 7
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 7
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join8
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join8
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join9
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join9
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join10
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join10
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join11
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join11
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join12
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join12
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join13
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join13
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join14
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join14
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join8
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join9
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join10
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join11
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join12
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join13
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join14
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 5
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 6
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 7
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 5
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 6
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 7
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 8
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 5
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 6
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 7
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 7
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join15
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join15
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join16
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join16
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join17
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join17
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join18
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join18
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join19
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join19
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join20
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join20
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join21
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join21
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join15
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join16
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join17
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join18
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join19
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join20
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join21
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop2 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join22
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join22
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.join22
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepIfs.loop3 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 5
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 6
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 7
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 8
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 9
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 10
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 11
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 5
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 6
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 7
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 8
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 9
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 10
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 11
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 12
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 5
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 6
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 7
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 7
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 8
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 8
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 9
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 9
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 10
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 10
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 11
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 11
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join3
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join4
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join4
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join5
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join5
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join6
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join6
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join7
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join7
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join8
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join8
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join9
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join9
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join10
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join10
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join11
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join11
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join4
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join5
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join6
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join7
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join8
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join9
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join10
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join11
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 5
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 6
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 7
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 8
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 9
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 10
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 11
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 5
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 6
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 7
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 8
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 9
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 10
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 11
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 12
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 5
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 6
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 7
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 7
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 8
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 8
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 9
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 9
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 10
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 10
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 11
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 11
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join12
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join12
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join13
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join13
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join14
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join14
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join15
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join15
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join16
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join16
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join17
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join17
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join18
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join18
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join19
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join19
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join20
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join20
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join21
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join21
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join22
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join22
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join12
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join13
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join14
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join15
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join16
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join17
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join18
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join19
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join20
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join21
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join22
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join23
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join23
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join24
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join24
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join23
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.join24
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestingDeepKt.deepLong.loop2 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I" _root_.tricky.NestingDeepKt.deepIfs

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J" _root_.tricky.NestingDeepKt.deepLong

-- tv-method: "tricky.NestingDeepKt#deepIfs(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmpge,op.imul,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestingDeepKt.deepIfs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestingDeepKt#deepIfs(I)I" _root_.tricky.NestingDeepKt.deepIfs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestingDeepKt#deepLong(IJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.icmpgt,op.ladd,op.lcmp,op.lmul,op.lshr,op.lsub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.outlined,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.NestingDeepKt.deepLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestingDeepKt#deepLong(IJ)J" _root_.tricky.NestingDeepKt.deepLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
