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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "pitfall.Pt"

achates_tv_class_position _root_.Ir.doc "pitfall.Pt"

achates_tv_word_vertex _root_.Ir.doc "pitfall.Pt"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "pitfall.Seg"

achates_tv_class_position _root_.Ir.doc "pitfall.Seg"

achates_tv_word_vertex _root_.Ir.doc "pitfall.Seg"

achates_tv_word_class_closed _root_.Ir.doc "pitfall.Pt"

achates_tv_word_class_closed _root_.Ir.doc "pitfall.Seg"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_active_leaf "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0" ["pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z", "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z:0") "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_active_leaf "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0" ["pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z" (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z" (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z:0") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_active_leaf "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0" ["pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0") "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z" (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z" (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0") "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z:0") "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "pitfall.Pt"

achates_tv_subclass_index _root_.Ir.doc "pitfall.Pt"

achates_tv_class_node_index _root_.Ir.doc "pitfall.Pt"

achates_tv_class_last _root_.Ir.doc "pitfall.Pt"

achates_tv_tree_root _root_.Ir.doc "pitfall.Pt"

achates_tv_class_fields _root_.Ir.doc "pitfall.Pt"

achates_tv_class_names _root_.Ir.doc "pitfall.Pt"

achates_tv_class_chain _root_.Ir.doc "pitfall.Seg"

achates_tv_subclass_index _root_.Ir.doc "pitfall.Seg"

achates_tv_class_node_index _root_.Ir.doc "pitfall.Seg"

achates_tv_class_last _root_.Ir.doc "pitfall.Seg"

achates_tv_tree_root _root_.Ir.doc "pitfall.Seg"

achates_tv_class_fields _root_.Ir.doc "pitfall.Seg"

achates_tv_class_names _root_.Ir.doc "pitfall.Seg"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "pitfall.Pt"

achates_tv_variant_parent_index _root_.Ir.doc "pitfall.Seg"

achates_tv_variant_selected _root_.Ir.doc "pitfall.Pt"

achates_tv_variant_selected _root_.Ir.doc "pitfall.Seg"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "pitfall.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "pitfall.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "pitfall.Seg"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "pitfall.Seg"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.Pt"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "pitfall.Pt"

achates_tv_value_fields _root_.Ir.doc "pitfall.Seg"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.Pt"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.Seg"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameSeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameValue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameValueOrNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameValue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameValue _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.toBool,place.field,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem pitfall.PitObjEqualsLikeKt.sameValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValue(Lpitfall/Pt;Lpitfall/Pt;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameValue [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameSeg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameSeg _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.field,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem pitfall.PitObjEqualsLikeKt.sameSeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameSeg(Lpitfall/Seg;Lpitfall/Seg;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameSeg [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameValueOrNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameValueOrNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.conv,expr.load,flag.nullable,op.icmpeq,op.isnull,op.toBool,place.field,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem pitfall.PitObjEqualsLikeKt.sameValueOrNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitObjEqualsLikeKt#sameValueOrNull(Lpitfall/Pt;Lpitfall/Pt;)Z" _root_.pitfall.PitObjEqualsLikeKt.sameValueOrNull [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
