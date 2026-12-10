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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Vec#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Vec#scale(I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Vec"

achates_tv_class_position _root_.Ir.doc "spec.Vec"

achates_tv_word_vertex _root_.Ir.doc "spec.Vec"

achates_tv_word_class_closed _root_.Ir.doc "spec.Vec"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#scale(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_active_leaf "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0" ["spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J", "spec.Vec#dot(Lspec/Vec;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_route_record _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_route_record _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J:0") "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_words _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" "spec.Vec#scale(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" "spec.Vec#scale(I)V"

achates_tv_active_leaf "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0" ["spec.CallLeafKt#scaleBy(Lspec/Vec;I)V", "spec.Vec#scale(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") "spec.Vec#scale(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Vec#scale(I)V") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_route_record _root_.Ir.doc "spec.Vec#scale(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") "spec.Vec#scale(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallLeafKt#scaleBy(Lspec/Vec;I)V:0") "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_words _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Vec#<init>(II)V"

achates_tv_active_leaf "active:spec.Vec#<init>(II)V:0" ["spec.Vec#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Vec#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Vec#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Vec#<init>(II)V:0") "spec.Vec#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Vec#<init>(II)V") (achates_tv_active% "active:spec.Vec#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#<init>(II)V:0") (achates_tv_active% "active:spec.Vec#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Vec#<init>(II)V" (achates_tv_active% "active:spec.Vec#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Vec#<init>(II)V" (achates_tv_active% "active:spec.Vec#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "spec.Vec#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Vec#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "spec.Vec#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#<init>(II)V:0") "spec.Vec#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#<init>(II)V:0") (achates_tv_active% "active:spec.Vec#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#<init>(II)V:0") "spec.Vec#<init>(II)V"

achates_tv_words _root_.Ir.doc "spec.Vec#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_active_leaf "active:spec.Vec#dot(Lspec/Vec;)J:0" ["spec.Vec#dot(Lspec/Vec;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0") "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J" (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J" (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0")

achates_tv_reads _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0") "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#dot(Lspec/Vec;)J:0") "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_words _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J"

achates_tv_activation_root _root_.Ir.doc "spec.Vec#scale(I)V"

achates_tv_active_leaf "active:spec.Vec#scale(I)V:0" ["spec.Vec#scale(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Vec#scale(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Vec#scale(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Vec#scale(I)V:0") "spec.Vec#scale(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Vec#scale(I)V") (achates_tv_active% "active:spec.Vec#scale(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#scale(I)V:0") (achates_tv_active% "active:spec.Vec#scale(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#scale(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Vec#scale(I)V" (achates_tv_active% "active:spec.Vec#scale(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Vec#scale(I)V" (achates_tv_active% "active:spec.Vec#scale(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Vec#scale(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Vec#scale(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#scale(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#scale(I)V:0") "spec.Vec#scale(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#scale(I)V:0") (achates_tv_active% "active:spec.Vec#scale(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Vec#scale(I)V:0") "spec.Vec#scale(I)V"

achates_tv_words _root_.Ir.doc "spec.Vec#scale(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Vec"

achates_tv_subclass_index _root_.Ir.doc "spec.Vec"

achates_tv_class_node_index _root_.Ir.doc "spec.Vec"

achates_tv_class_last _root_.Ir.doc "spec.Vec"

achates_tv_tree_root _root_.Ir.doc "spec.Vec"

achates_tv_class_fields _root_.Ir.doc "spec.Vec"

achates_tv_class_names _root_.Ir.doc "spec.Vec"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Vec"

achates_tv_variant_selected _root_.Ir.doc "spec.Vec"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Vec"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Vec"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Vec"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" _root_.spec.CallLeafKt.dotTwo

achates_tv_scalar_entry _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" _root_.spec.CallLeafKt.scaleBy

achates_tv_scalar_entry _root_.Ir.doc "spec.Vec#<init>(II)V" _root_.spec.Vec.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J" _root_.spec.Vec.dot

achates_tv_scalar_entry _root_.Ir.doc "spec.Vec#scale(I)V" _root_.spec.Vec.scale

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#dot(Lspec/Vec;)J" _root_.spec.Vec.dot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#dot(Lspec/Vec;)J" _root_.spec.Vec.dot _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Vec#dot(Lspec/Vec;)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,op.lmul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.Vec.dot.tv : _root_.Sem.tv _root_.Ir.doc "spec.Vec#dot(Lspec/Vec;)J" _root_.spec.Vec.dot [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" _root_.spec.CallLeafKt.dotTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" _root_.spec.CallLeafKt.dotTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J"
-- tv-kinds: call.cha,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.CallLeafKt.dotTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallLeafKt#dotTwo(Lspec/Vec;Lspec/Vec;)J" _root_.spec.CallLeafKt.dotTwo [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#scale(I)V" _root_.spec.Vec.scale _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#scale(I)V" _root_.spec.Vec.scale _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Vec#scale(I)V"
-- tv-kinds: expr.binop,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Vec.scale.tv : _root_.Sem.tv _root_.Ir.doc "spec.Vec#scale(I)V" _root_.spec.Vec.scale [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" _root_.spec.CallLeafKt.scaleBy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" _root_.spec.CallLeafKt.scaleBy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V"
-- tv-kinds: call.cha,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallLeafKt.scaleBy.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallLeafKt#scaleBy(Lspec/Vec;I)V" _root_.spec.CallLeafKt.scaleBy [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallLeafKt#selfDot(Lspec/Vec;)J"
-- tv-kinds: call.cha,call.overlap,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: no

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#<init>(II)V" _root_.spec.Vec.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Vec#<init>(II)V" _root_.spec.Vec.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Vec#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Vec.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Vec#<init>(II)V" _root_.spec.Vec.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
