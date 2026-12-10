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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 6

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CharBox#plus(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CharBox#store(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.CharBox"

achates_tv_class_position _root_.Ir.doc "spec.CharBox"

achates_tv_word_vertex _root_.Ir.doc "spec.CharBox"

achates_tv_word_class_closed _root_.Ir.doc "spec.CharBox"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CharBox#plus(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CharBox#store(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.CharBox#plus(I)I"

achates_tv_active_leaf "active:spec.CharBox#plus(I)I:0" ["spec.CharBox#plus(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CharBox#plus(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CharBox#plus(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CharBox#plus(I)I:0") "spec.CharBox#plus(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CharBox#plus(I)I") (achates_tv_active% "active:spec.CharBox#plus(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#plus(I)I:0") (achates_tv_active% "active:spec.CharBox#plus(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#plus(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CharBox#plus(I)I" (achates_tv_active% "active:spec.CharBox#plus(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CharBox#plus(I)I" (achates_tv_active% "active:spec.CharBox#plus(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CharBox#plus(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CharBox#plus(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CharBox#plus(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#plus(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#plus(I)I:0") "spec.CharBox#plus(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#plus(I)I:0") (achates_tv_active% "active:spec.CharBox#plus(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#plus(I)I:0") "spec.CharBox#plus(I)I"

achates_tv_words _root_.Ir.doc "spec.CharBox#plus(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CharBox#store(I)V"

achates_tv_active_leaf "active:spec.CharBox#store(I)V:0" ["spec.CharBox#store(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CharBox#store(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CharBox#store(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CharBox#store(I)V:0") "spec.CharBox#store(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CharBox#store(I)V") (achates_tv_active% "active:spec.CharBox#store(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#store(I)V:0") (achates_tv_active% "active:spec.CharBox#store(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#store(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CharBox#store(I)V" (achates_tv_active% "active:spec.CharBox#store(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CharBox#store(I)V" (achates_tv_active% "active:spec.CharBox#store(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CharBox#store(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CharBox#store(I)V"

achates_tv_route_record _root_.Ir.doc "spec.CharBox#store(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#store(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#store(I)V:0") "spec.CharBox#store(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#store(I)V:0") (achates_tv_active% "active:spec.CharBox#store(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CharBox#store(I)V:0") "spec.CharBox#store(I)V"

achates_tv_words _root_.Ir.doc "spec.CharBox#store(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_active_leaf "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0" ["spec.FieldCharKt#addTo(Lspec/CharBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0") "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V" (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V" (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0") "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#addTo(Lspec/CharBox;I)V:0") "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_active_leaf "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0" ["spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0") "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V" (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V" (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0") "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V:0") "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_active_leaf "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0" ["spec.FieldCharKt#dec(Lspec/CharBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0") "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V" (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V" (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0") "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#dec(Lspec/CharBox;)V:0") "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_active_leaf "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0" ["spec.FieldCharKt#get(Lspec/CharBox;)C"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0") "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C" (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C" (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0") "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#get(Lspec/CharBox;)C:0") "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_active_leaf "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0" ["spec.FieldCharKt#getInt(Lspec/CharBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0") "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I" (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I" (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0") "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#getInt(Lspec/CharBox;)I:0") "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_active_leaf "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0" ["spec.FieldCharKt#inc(Lspec/CharBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0") "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V" (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V" (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0") "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#inc(Lspec/CharBox;)V:0") "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_active_leaf "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0" ["spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0") "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z" (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z" (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0") "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#isUpper(Lspec/CharBox;)Z:0") "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_active_leaf "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0" ["spec.FieldCharKt#setChar(Lspec/CharBox;C)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0") "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V" (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V" (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0") "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setChar(Lspec/CharBox;C)V:0") "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_active_leaf "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0" ["spec.FieldCharKt#setInt(Lspec/CharBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0") "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V" (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V" (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0") "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#setInt(Lspec/CharBox;I)V:0") "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_active_leaf "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0" ["spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0") "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I" (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I" (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0") "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I:0") "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.CharBox"

achates_tv_subclass_index _root_.Ir.doc "spec.CharBox"

achates_tv_class_node_index _root_.Ir.doc "spec.CharBox"

achates_tv_class_last _root_.Ir.doc "spec.CharBox"

achates_tv_tree_root _root_.Ir.doc "spec.CharBox"

achates_tv_class_fields _root_.Ir.doc "spec.CharBox"

achates_tv_class_names _root_.Ir.doc "spec.CharBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.CharBox"

achates_tv_variant_selected _root_.Ir.doc "spec.CharBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.CharBox"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.CharBox"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.CharBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.CharBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CharBox#plus(I)I" _root_.spec.CharBox.plus

achates_tv_scalar_entry _root_.Ir.doc "spec.CharBox#store(I)V" _root_.spec.CharBox.store

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V" _root_.spec.FieldCharKt.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V" _root_.spec.FieldCharKt.copy

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V" _root_.spec.FieldCharKt.dec

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C" _root_.spec.FieldCharKt.get

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I" _root_.spec.FieldCharKt.getInt

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V" _root_.spec.FieldCharKt.inc

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z" _root_.spec.FieldCharKt.isUpper

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V" _root_.spec.FieldCharKt.setChar

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V" _root_.spec.FieldCharKt.setInt

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I" _root_.spec.FieldCharKt.sum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CharBox#plus(I)I" _root_.spec.CharBox.plus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CharBox#plus(I)I" _root_.spec.CharBox.plus _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CharBox#plus(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.C,type.I,type.cls
-- tv-covered: yes
theorem spec.CharBox.plus.tv : _root_.Sem.tv _root_.Ir.doc "spec.CharBox#plus(I)I" _root_.spec.CharBox.plus [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CharBox#store(I)V" _root_.spec.CharBox.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CharBox#store(I)V" _root_.spec.CharBox.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CharBox#store(I)V"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CharBox.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.CharBox#store(I)V" _root_.spec.CharBox.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#addTo(Lspec/CharBox;I)V" _root_.spec.FieldCharKt.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#addTo(Lspec/CharBox;I)V" _root_.spec.FieldCharKt.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#addTo(Lspec/CharBox;I)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2c,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldCharKt.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#addTo(Lspec/CharBox;I)V" _root_.spec.FieldCharKt.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V" _root_.spec.FieldCharKt.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V" _root_.spec.FieldCharKt.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldCharKt.copy.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#copy(Lspec/CharBox;Lspec/CharBox;)V" _root_.spec.FieldCharKt.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#dec(Lspec/CharBox;)V" _root_.spec.FieldCharKt.dec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#dec(Lspec/CharBox;)V" _root_.spec.FieldCharKt.dec _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#dec(Lspec/CharBox;)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldCharKt.dec.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#dec(Lspec/CharBox;)V" _root_.spec.FieldCharKt.dec [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#get(Lspec/CharBox;)C" _root_.spec.FieldCharKt.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#get(Lspec/CharBox;)C" _root_.spec.FieldCharKt.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#get(Lspec/CharBox;)C"
-- tv-kinds: expr.conv,expr.load,op.toChar,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.C,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldCharKt.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#get(Lspec/CharBox;)C" _root_.spec.FieldCharKt.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#getInt(Lspec/CharBox;)I" _root_.spec.FieldCharKt.getInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#getInt(Lspec/CharBox;)I" _root_.spec.FieldCharKt.getInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#getInt(Lspec/CharBox;)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.C,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldCharKt.getInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#getInt(Lspec/CharBox;)I" _root_.spec.FieldCharKt.getInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#inc(Lspec/CharBox;)V" _root_.spec.FieldCharKt.inc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#inc(Lspec/CharBox;)V" _root_.spec.FieldCharKt.inc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#inc(Lspec/CharBox;)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldCharKt.inc.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#inc(Lspec/CharBox;)V" _root_.spec.FieldCharKt.inc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z" _root_.spec.FieldCharKt.isUpper _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z" _root_.spec.FieldCharKt.isUpper _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.toBool,place.field,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.nonnull,stmt.if,stmt.return,type.C,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldCharKt.isUpper.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#isUpper(Lspec/CharBox;)Z" _root_.spec.FieldCharKt.isUpper [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#setChar(Lspec/CharBox;C)V" _root_.spec.FieldCharKt.setChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#setChar(Lspec/CharBox;C)V" _root_.spec.FieldCharKt.setChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#setChar(Lspec/CharBox;C)V"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldCharKt.setChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#setChar(Lspec/CharBox;C)V" _root_.spec.FieldCharKt.setChar [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#setInt(Lspec/CharBox;I)V" _root_.spec.FieldCharKt.setInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#setInt(Lspec/CharBox;I)V" _root_.spec.FieldCharKt.setInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#setInt(Lspec/CharBox;I)V"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldCharKt.setInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#setInt(Lspec/CharBox;I)V" _root_.spec.FieldCharKt.setInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I" _root_.spec.FieldCharKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I" _root_.spec.FieldCharKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.C,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldCharKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldCharKt#sum(Lspec/CharBox;Lspec/CharBox;)I" _root_.spec.FieldCharKt.sum [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
