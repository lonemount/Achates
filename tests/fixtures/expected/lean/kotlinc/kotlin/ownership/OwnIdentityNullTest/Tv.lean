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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Box"

achates_tv_class_position _root_.Ir.doc "ownership.Box"

achates_tv_word_vertex _root_.Ir.doc "ownership.Box"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Box"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_active_leaf "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0" ["ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0") "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_route_record _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0") "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z:0") "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_words _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_active_leaf "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0" ["ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0") "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_route_record _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0") "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z:0") "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_words _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_active_leaf "active:ownership.OwnIdentityNullTestKt#guard([I)I:0" ["ownership.OwnIdentityNullTestKt#guard([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0") "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0") "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#guard([I)I:0") "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_active_leaf "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0" ["ownership.OwnIdentityNullTestKt#isNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0") "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0") "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isNull([I)I:0") "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_active_leaf "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0" ["ownership.OwnIdentityNullTestKt#isSet([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0") "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I" (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0") "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnIdentityNullTestKt#isSet([I)I:0") "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Box"

achates_tv_subclass_index _root_.Ir.doc "ownership.Box"

achates_tv_class_node_index _root_.Ir.doc "ownership.Box"

achates_tv_class_last _root_.Ir.doc "ownership.Box"

achates_tv_tree_root _root_.Ir.doc "ownership.Box"

achates_tv_class_fields _root_.Ir.doc "ownership.Box"

achates_tv_class_names _root_.Ir.doc "ownership.Box"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Box"

achates_tv_variant_selected _root_.Ir.doc "ownership.Box"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Box"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Box"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z" _root_.ownership.OwnIdentityNullTestKt.boxNull

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z" _root_.ownership.OwnIdentityNullTestKt.boxSet

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I" _root_.ownership.OwnIdentityNullTestKt.guard

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I" _root_.ownership.OwnIdentityNullTestKt.isNull

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I" _root_.ownership.OwnIdentityNullTestKt.isSet

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z" _root_.ownership.OwnIdentityNullTestKt.boxNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z" _root_.ownership.OwnIdentityNullTestKt.boxNull _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z"
-- tv-kinds: cond.nullcmp,expr.const,expr.conv,expr.load,flag.nullable,op.notnull,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnIdentityNullTestKt.boxNull.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxNull(Lownership/Box;)Z" _root_.ownership.OwnIdentityNullTestKt.boxNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z" _root_.ownership.OwnIdentityNullTestKt.boxSet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z" _root_.ownership.OwnIdentityNullTestKt.boxSet _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z"
-- tv-kinds: cond.nullcmp,expr.const,expr.conv,expr.load,flag.nullable,op.isnull,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnIdentityNullTestKt.boxSet.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnIdentityNullTestKt#boxSet(Lownership/Box;)Z" _root_.ownership.OwnIdentityNullTestKt.boxSet [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#guard([I)I" _root_.ownership.OwnIdentityNullTestKt.guard _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#guard([I)I" _root_.ownership.OwnIdentityNullTestKt.guard _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnIdentityNullTestKt#guard([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.isnull,place.local,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnIdentityNullTestKt.guard.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnIdentityNullTestKt#guard([I)I" _root_.ownership.OwnIdentityNullTestKt.guard [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#isNull([I)I" _root_.ownership.OwnIdentityNullTestKt.isNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#isNull([I)I" _root_.ownership.OwnIdentityNullTestKt.isNull _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnIdentityNullTestKt#isNull([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,flag.nullable,op.notnull,place.local,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnIdentityNullTestKt.isNull.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isNull([I)I" _root_.ownership.OwnIdentityNullTestKt.isNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#isSet([I)I" _root_.ownership.OwnIdentityNullTestKt.isSet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnIdentityNullTestKt#isSet([I)I" _root_.ownership.OwnIdentityNullTestKt.isSet _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnIdentityNullTestKt#isSet([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,flag.nullable,op.isnull,place.local,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnIdentityNullTestKt.isSet.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnIdentityNullTestKt#isSet([I)I" _root_.ownership.OwnIdentityNullTestKt.isSet [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
