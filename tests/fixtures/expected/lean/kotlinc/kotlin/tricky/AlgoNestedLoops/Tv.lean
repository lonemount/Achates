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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_active_leaf "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0" ["tricky.AlgoNestedLoopsKt#countPairs([JJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0") "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0") "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#countPairs([JJ)I:0") "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_active_leaf "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0" ["tricky.AlgoNestedLoopsKt#gridMax([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0") "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0") "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#gridMax([II)I:0") "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_active_leaf "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0" ["tricky.AlgoNestedLoopsKt#pairXor([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0") "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0") "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#pairXor([I)I:0") "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_active_leaf "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0" ["tricky.AlgoNestedLoopsKt#triSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0") "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0") "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSum(I)I:0") "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_active_leaf "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0" ["tricky.AlgoNestedLoopsKt#triSumLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0") "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J" (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0") "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoNestedLoopsKt#triSumLong(J)J:0") "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoNestedLoopsKt.countPairs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.countPairs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoNestedLoopsKt.gridMax.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.gridMax.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.pairXor.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoNestedLoopsKt.pairXor.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.pairXor.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.pairXor.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoNestedLoopsKt.pairXor.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.pairXor.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.triSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoNestedLoopsKt.triSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.triSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.triSum.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoNestedLoopsKt.triSum.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.triSum.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.triSumLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoNestedLoopsKt.triSumLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.triSumLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.triSumLong.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoNestedLoopsKt.triSumLong.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoNestedLoopsKt.triSumLong.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I" _root_.tricky.AlgoNestedLoopsKt.countPairs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I" _root_.tricky.AlgoNestedLoopsKt.gridMax

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I" _root_.tricky.AlgoNestedLoopsKt.pairXor

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I" _root_.tricky.AlgoNestedLoopsKt.triSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J" _root_.tricky.AlgoNestedLoopsKt.triSumLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#countPairs([JJ)I" _root_.tricky.AlgoNestedLoopsKt.countPairs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#countPairs([JJ)I" _root_.tricky.AlgoNestedLoopsKt.countPairs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoNestedLoopsKt#countPairs([JJ)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.ladd,op.lcmp,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoNestedLoopsKt.countPairs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoNestedLoopsKt#countPairs([JJ)I" _root_.tricky.AlgoNestedLoopsKt.countPairs [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#gridMax([II)I" _root_.tricky.AlgoNestedLoopsKt.gridMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#gridMax([II)I" _root_.tricky.AlgoNestedLoopsKt.gridMax _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoNestedLoopsKt#gridMax([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.icmpne,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoNestedLoopsKt.gridMax.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoNestedLoopsKt#gridMax([II)I" _root_.tricky.AlgoNestedLoopsKt.gridMax [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#pairXor([I)I" _root_.tricky.AlgoNestedLoopsKt.pairXor _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoNestedLoopsKt#pairXor([I)I" _root_.tricky.AlgoNestedLoopsKt.pairXor _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoNestedLoopsKt#pairXor([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ixor,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoNestedLoopsKt.pairXor.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoNestedLoopsKt#pairXor([I)I" _root_.tricky.AlgoNestedLoopsKt.pairXor [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoNestedLoopsKt#triSum(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoNestedLoopsKt.triSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSum(I)I" _root_.tricky.AlgoNestedLoopsKt.triSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoNestedLoopsKt#triSumLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.ladd,op.lcmp,op.lmul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoNestedLoopsKt.triSumLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoNestedLoopsKt#triSumLong(J)J" _root_.tricky.AlgoNestedLoopsKt.triSumLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
