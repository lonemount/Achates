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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I" "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I" "ownership.OwnSummaryMutualRead#evenDot([I[II)I" "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_active_leaf "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0" ["ownership.OwnSummaryMutualRead#evenDot([I[II)I", "ownership.OwnSummaryMutualRead#oddDot([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I" "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I" "ownership.OwnSummaryMutualRead#evenSum([II)I" "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_active_leaf "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0" ["ownership.OwnSummaryMutualRead#evenSum([II)I", "ownership.OwnSummaryMutualRead#oddSum([II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I" "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I" "ownership.OwnSummaryMutualRead#oddDot([I[II)I" "ownership.OwnSummaryMutualRead#evenDot([I[II)I"

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenDot([I[II)I:0") "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I" "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I" "ownership.OwnSummaryMutualRead#oddSum([II)I" "ownership.OwnSummaryMutualRead#evenSum([II)I"

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualRead#evenSum([II)I:0") "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddDot
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddDot
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddDot
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddDot "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenDot "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddDot "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddDot "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddDot "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddDot "method" 2

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddSum
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddSum
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddSum
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddSum "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.evenSum "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddSum "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddSum "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddSum "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualRead.oddSum "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.ownership.OwnSummaryMutualRead.evenDot "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.ownership.OwnSummaryMutualRead.evenSum "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.ownership.OwnSummaryMutualRead.oddDot "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.ownership.OwnSummaryMutualRead.oddSum "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I" _root_.ownership.OwnSummaryMutualRead.evenDot

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I" _root_.ownership.OwnSummaryMutualRead.evenSum

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I" _root_.ownership.OwnSummaryMutualRead.oddDot

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I" _root_.ownership.OwnSummaryMutualRead.oddSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#evenDot([I[II)I" _root_.ownership.OwnSummaryMutualRead.evenDot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#evenDot([I[II)I" _root_.ownership.OwnSummaryMutualRead.evenDot _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualRead#evenDot([I[II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnSummaryMutualRead.evenDot.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenDot([I[II)I" _root_.ownership.OwnSummaryMutualRead.evenDot [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#oddDot([I[II)I" _root_.ownership.OwnSummaryMutualRead.oddDot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#oddDot([I[II)I" _root_.ownership.OwnSummaryMutualRead.oddDot _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualRead#oddDot([I[II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnSummaryMutualRead.oddDot.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddDot([I[II)I" _root_.ownership.OwnSummaryMutualRead.oddDot [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#evenSum([II)I" _root_.ownership.OwnSummaryMutualRead.evenSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#evenSum([II)I" _root_.ownership.OwnSummaryMutualRead.evenSum _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualRead#evenSum([II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnSummaryMutualRead.evenSum.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualRead#evenSum([II)I" _root_.ownership.OwnSummaryMutualRead.evenSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#oddSum([II)I" _root_.ownership.OwnSummaryMutualRead.oddSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualRead#oddSum([II)I" _root_.ownership.OwnSummaryMutualRead.oddSum _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualRead#oddSum([II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnSummaryMutualRead.oddSum.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualRead#oddSum([II)I" _root_.ownership.OwnSummaryMutualRead.oddSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnSummaryMutualRead#selfDot([II)I"
-- tv-kinds: call.overlap,call.static,expr.load,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: no
