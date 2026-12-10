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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_active_leaf "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0" ["ownership.OwnSummaryMutualReadKt#evenDot([I[II)I", "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I" "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I" "ownership.OwnSummaryMutualReadKt#evenSum([II)I" "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_active_leaf "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0" ["ownership.OwnSummaryMutualReadKt#evenSum([II)I", "ownership.OwnSummaryMutualReadKt#oddSum([II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenDot([I[II)I:0") "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I" "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I" "ownership.OwnSummaryMutualReadKt#oddSum([II)I" "ownership.OwnSummaryMutualReadKt#evenSum([II)I"

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I" (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualReadKt#evenSum([II)I:0") "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddDot
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddDot
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddDot
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddDot "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenDot "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddDot "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddDot "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddDot "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddDot "method" 2

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddSum
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddSum
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddSum
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddSum "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.evenSum "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddSum "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddSum "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddSum "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualReadKt.oddSum "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.ownership.OwnSummaryMutualReadKt.evenDot "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.ownership.OwnSummaryMutualReadKt.evenSum "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.ownership.OwnSummaryMutualReadKt.oddDot "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.ownership.OwnSummaryMutualReadKt.oddSum "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" _root_.ownership.OwnSummaryMutualReadKt.evenDot

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I" _root_.ownership.OwnSummaryMutualReadKt.evenSum

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" _root_.ownership.OwnSummaryMutualReadKt.oddDot

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I" _root_.ownership.OwnSummaryMutualReadKt.oddSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" _root_.ownership.OwnSummaryMutualReadKt.evenDot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" _root_.ownership.OwnSummaryMutualReadKt.evenDot _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnSummaryMutualReadKt.evenDot.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenDot([I[II)I" _root_.ownership.OwnSummaryMutualReadKt.evenDot [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" _root_.ownership.OwnSummaryMutualReadKt.oddDot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" _root_.ownership.OwnSummaryMutualReadKt.oddDot _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnSummaryMutualReadKt.oddDot.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddDot([I[II)I" _root_.ownership.OwnSummaryMutualReadKt.oddDot [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#evenSum([II)I" _root_.ownership.OwnSummaryMutualReadKt.evenSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#evenSum([II)I" _root_.ownership.OwnSummaryMutualReadKt.evenSum _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualReadKt#evenSum([II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnSummaryMutualReadKt.evenSum.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#evenSum([II)I" _root_.ownership.OwnSummaryMutualReadKt.evenSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#oddSum([II)I" _root_.ownership.OwnSummaryMutualReadKt.oddSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualReadKt#oddSum([II)I" _root_.ownership.OwnSummaryMutualReadKt.oddSum _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualReadKt#oddSum([II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnSummaryMutualReadKt.oddSum.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualReadKt#oddSum([II)I" _root_.ownership.OwnSummaryMutualReadKt.oddSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnSummaryMutualReadKt#selfDot([II)I"
-- tv-kinds: call.overlap,call.static,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: no
