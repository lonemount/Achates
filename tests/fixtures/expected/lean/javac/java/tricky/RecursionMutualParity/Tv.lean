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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I" "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I" "tricky.RecursionMutualParity#cycle0(I)I" "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I" "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I" "tricky.RecursionMutualParity#cycle1(I)I" "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_active_leaf "active:tricky.RecursionMutualParity#cycle0(I)I:0" ["tricky.RecursionMutualParity#cycle0(I)I", "tricky.RecursionMutualParity#cycle1(I)I", "tricky.RecursionMutualParity#cycle2(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I" (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I" (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I" "tricky.RecursionMutualParity#cycle1(I)I" "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I" "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I" "tricky.RecursionMutualParity#cycle2(I)I" "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I" (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I" (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I" "tricky.RecursionMutualParity#cycle2(I)I" "tricky.RecursionMutualParity#cycle0(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I" "tricky.RecursionMutualParity#cycle0(I)I" "tricky.RecursionMutualParity#cycle1(I)I"

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I" (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I" (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#cycle0(I)I:0") "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z" "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z" "tricky.RecursionMutualParity#isEven(I)Z" "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_active_leaf "active:tricky.RecursionMutualParity#isEven(I)Z:0" ["tricky.RecursionMutualParity#isEven(I)Z", "tricky.RecursionMutualParity#isOdd(I)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z" (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z" (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_words _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z" "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z" "tricky.RecursionMutualParity#isOdd(I)Z" "tricky.RecursionMutualParity#isEven(I)Z"

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z" (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z" (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionMutualParity#isEven(I)Z:0") "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_words _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle1 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle2 "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle0 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle1 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle1 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle1 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle1 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle2 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle2 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle2 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.cycle2 "method" 2

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isOdd
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isOdd
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isOdd
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isOdd "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isEven "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isOdd "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isOdd "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isOdd "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionMutualParity.isOdd "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.tricky.RecursionMutualParity.cycle0 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.tricky.RecursionMutualParity.cycle1 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.tricky.RecursionMutualParity.cycle2 "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.tricky.RecursionMutualParity.isEven "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.tricky.RecursionMutualParity.isOdd "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I" _root_.tricky.RecursionMutualParity.cycle0

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I" _root_.tricky.RecursionMutualParity.cycle1

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I" _root_.tricky.RecursionMutualParity.cycle2

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z" _root_.tricky.RecursionMutualParity.isEven

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z" _root_.tricky.RecursionMutualParity.isOdd

-- tv-method: "tricky.RecursionMutualParity#cycle0(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionMutualParity.cycle0.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionMutualParity#cycle0(I)I" _root_.tricky.RecursionMutualParity.cycle0 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionMutualParity#cycle1(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionMutualParity.cycle1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionMutualParity#cycle1(I)I" _root_.tricky.RecursionMutualParity.cycle1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionMutualParity#cycle2(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionMutualParity.cycle2.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionMutualParity#cycle2(I)I" _root_.tricky.RecursionMutualParity.cycle2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionMutualParity#isEven(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.RecursionMutualParity.isEven.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionMutualParity#isEven(I)Z" _root_.tricky.RecursionMutualParity.isEven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionMutualParity#isOdd(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.RecursionMutualParity.isOdd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionMutualParity#isOdd(I)Z" _root_.tricky.RecursionMutualParity.isOdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
