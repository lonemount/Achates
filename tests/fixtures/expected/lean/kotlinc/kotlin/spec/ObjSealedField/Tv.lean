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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Holder#radius()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Circle"

achates_tv_class_position _root_.Ir.doc "spec.Circle"

achates_tv_word_vertex _root_.Ir.doc "spec.Circle"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Holder"

achates_tv_class_position _root_.Ir.doc "spec.Holder"

achates_tv_word_vertex _root_.Ir.doc "spec.Holder"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Rect"

achates_tv_class_position _root_.Ir.doc "spec.Rect"

achates_tv_word_vertex _root_.Ir.doc "spec.Rect"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape"

achates_tv_class_position _root_.Ir.doc "spec.Shape"

achates_tv_word_vertex _root_.Ir.doc "spec.Shape"

achates_tv_word_reaches _root_.Ir.doc "node" "spec.Holder" "spec.Shape"

achates_tv_word_class_closed _root_.Ir.doc "spec.Circle"

achates_tv_word_class_closed _root_.Ir.doc "spec.Holder"

achates_tv_word_class_closed _root_.Ir.doc "spec.Rect"

achates_tv_word_class_closed _root_.Ir.doc "spec.Shape"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Holder#radius()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_activation_root _root_.Ir.doc "spec.Holder#radius()I"

achates_tv_active_leaf "active:spec.Holder#radius()I:0" ["spec.Holder#radius()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Holder#radius()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Holder#radius()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Holder#radius()I:0") "spec.Holder#radius()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Holder#radius()I") (achates_tv_active% "active:spec.Holder#radius()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Holder#radius()I:0") (achates_tv_active% "active:spec.Holder#radius()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Holder#radius()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Holder#radius()I" (achates_tv_active% "active:spec.Holder#radius()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Holder#radius()I" (achates_tv_active% "active:spec.Holder#radius()I:0")

achates_tv_reads _root_.Ir.doc "spec.Holder#radius()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Holder#radius()I"

achates_tv_route_record _root_.Ir.doc "spec.Holder#radius()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Holder#radius()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Holder#radius()I:0") "spec.Holder#radius()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Holder#radius()I:0") (achates_tv_active% "active:spec.Holder#radius()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Holder#radius()I:0") "spec.Holder#radius()I"

achates_tv_words _root_.Ir.doc "spec.Holder#radius()I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_active_leaf "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0" ["spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I", "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_active_leaf "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0" ["spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I" (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I" (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_active_leaf "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0" ["spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I" (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I" (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_active_leaf "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0" ["spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I" (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I" (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I:0") "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Shape"

achates_tv_subclass_index _root_.Ir.doc "spec.Shape"

achates_tv_class_node_index _root_.Ir.doc "spec.Shape"

achates_tv_class_last _root_.Ir.doc "spec.Shape"

achates_tv_tree_root _root_.Ir.doc "spec.Shape"

achates_tv_class_fields _root_.Ir.doc "spec.Shape"

achates_tv_class_names _root_.Ir.doc "spec.Shape"

achates_tv_class_chain _root_.Ir.doc "spec.Circle"

achates_tv_subclass_index _root_.Ir.doc "spec.Circle"

achates_tv_class_node_index _root_.Ir.doc "spec.Circle"

achates_tv_class_last _root_.Ir.doc "spec.Circle"

achates_tv_tree_root _root_.Ir.doc "spec.Circle"

achates_tv_class_fields _root_.Ir.doc "spec.Circle"

achates_tv_class_names _root_.Ir.doc "spec.Circle"

achates_tv_class_chain _root_.Ir.doc "spec.Holder"

achates_tv_subclass_index _root_.Ir.doc "spec.Holder"

achates_tv_class_node_index _root_.Ir.doc "spec.Holder"

achates_tv_class_last _root_.Ir.doc "spec.Holder"

achates_tv_tree_root _root_.Ir.doc "spec.Holder"

achates_tv_class_fields _root_.Ir.doc "spec.Holder"

achates_tv_class_names _root_.Ir.doc "spec.Holder"

achates_tv_class_chain _root_.Ir.doc "spec.Rect"

achates_tv_subclass_index _root_.Ir.doc "spec.Rect"

achates_tv_class_node_index _root_.Ir.doc "spec.Rect"

achates_tv_class_last _root_.Ir.doc "spec.Rect"

achates_tv_tree_root _root_.Ir.doc "spec.Rect"

achates_tv_class_fields _root_.Ir.doc "spec.Rect"

achates_tv_class_names _root_.Ir.doc "spec.Rect"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "spec.Rect"

achates_tv_variants _root_.Ir.doc "spec.Circle"

achates_tv_permits_begin _root_.Ir.doc "spec.Shape"

achates_tv_permits_visit _root_.Ir.doc "spec.Shape" 0 "spec.Circle"

achates_tv_permits_visit _root_.Ir.doc "spec.Shape" 1 "spec.Rect"

achates_tv_permits_end _root_.Ir.doc "spec.Shape" 2

achates_tv_permits_finish _root_.Ir.doc "spec.Shape" 1 "spec.Rect"

achates_tv_permits_finish _root_.Ir.doc "spec.Shape" 0 "spec.Circle"

achates_tv_variants _root_.Ir.doc "spec.Shape"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Shape"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Circle"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Holder"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Rect"

achates_tv_variant_selected _root_.Ir.doc "spec.Circle"

achates_tv_variant_selected _root_.Ir.doc "spec.Holder"

achates_tv_variant_selected _root_.Ir.doc "spec.Rect"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Circle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Circle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Rect"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Rect"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Rect")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Circle")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Shape"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Rect")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Circle")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Shape"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Holder"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Holder"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "spec.Shape"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Shape"

achates_tv_value_fields _root_.Ir.doc "spec.Circle"

achates_tv_value_fields _root_.Ir.doc "spec.Holder"

achates_tv_value_fields _root_.Ir.doc "spec.Rect"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Holder"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Holder#radius()I" _root_.spec.Holder.radius

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.bothKinds

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.kindOf

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.radiusOf

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.withScalar

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Holder#radius()I" _root_.spec.Holder.radius _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Holder#radius()I" _root_.spec.Holder.radius _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Holder#radius()I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Holder.radius.tv : _root_.Sem.tv _root_.Ir.doc "spec.Holder#radius()I" _root_.spec.Holder.radius [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.kindOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.kindOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,op.icmpeq,op.icmpne,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedFieldKt.kindOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.kindOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.bothKinds _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.bothKinds _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedFieldKt.bothKinds.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.bothKinds [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.radiusOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.radiusOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedFieldKt.radiusOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.radiusOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.withScalar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.withScalar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.test,narrow,op.iadd,op.icmpeq,op.imul,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedFieldKt.withScalar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I" _root_.spec.ObjSealedFieldKt.withScalar [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
