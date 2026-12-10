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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Narrow"

achates_tv_class_position _root_.Ir.doc "spec.Narrow"

achates_tv_word_vertex _root_.Ir.doc "spec.Narrow"

achates_tv_word_class_closed _root_.Ir.doc "spec.Narrow"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_active_leaf "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0" ["spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I" (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I" (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I:0") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_words _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_activation_edge _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_active_leaf "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0" ["spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I", "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I", "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V", "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_reached_member (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I:0") "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_words _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_active_leaf "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0" ["spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V" (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V" (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V:0") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_words _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_active_leaf "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0" ["spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V" (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V" (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V:0") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Narrow"

achates_tv_subclass_index _root_.Ir.doc "spec.Narrow"

achates_tv_class_node_index _root_.Ir.doc "spec.Narrow"

achates_tv_class_last _root_.Ir.doc "spec.Narrow"

achates_tv_tree_root _root_.Ir.doc "spec.Narrow"

achates_tv_class_fields _root_.Ir.doc "spec.Narrow"

achates_tv_class_names _root_.Ir.doc "spec.Narrow"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Narrow"

achates_tv_variant_selected _root_.Ir.doc "spec.Narrow"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Narrow"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Narrow"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Narrow"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Narrow"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I" _root_.spec.FieldNarrowTogetherKt.load

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" _root_.spec.FieldNarrowTogetherKt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V" _root_.spec.FieldNarrowTogetherKt.store65535

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V" _root_.spec.FieldNarrowTogetherKt.storeAny

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I" _root_.spec.FieldNarrowTogetherKt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I" _root_.spec.FieldNarrowTogetherKt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.C,type.I,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldNarrowTogetherKt.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I" _root_.spec.FieldNarrowTogetherKt.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V" _root_.spec.FieldNarrowTogetherKt.storeAny _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V" _root_.spec.FieldNarrowTogetherKt.storeAny _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.i2c,op.i2s,op.iand,op.icmpeq,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.B,type.C,type.I,type.S,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldNarrowTogetherKt.storeAny.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V" _root_.spec.FieldNarrowTogetherKt.storeAny [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V" _root_.spec.FieldNarrowTogetherKt.store65535 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V" _root_.spec.FieldNarrowTogetherKt.store65535 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V"
-- tv-kinds: expr.const,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.C,type.I,type.S,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldNarrowTogetherKt.store65535.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V" _root_.spec.FieldNarrowTogetherKt.store65535 [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" _root_.spec.FieldNarrowTogetherKt.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" _root_.spec.FieldNarrowTogetherKt.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.S,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldNarrowTogetherKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I" _root_.spec.FieldNarrowTogetherKt.roundTrip [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
