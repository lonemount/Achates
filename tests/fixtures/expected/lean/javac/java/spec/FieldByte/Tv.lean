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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ByteBox#plus(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ByteBox#store(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.ByteBox"

achates_tv_class_position _root_.Ir.doc "spec.ByteBox"

achates_tv_word_vertex _root_.Ir.doc "spec.ByteBox"

achates_tv_word_class_closed _root_.Ir.doc "spec.ByteBox"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ByteBox#plus(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ByteBox#store(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ByteBox#plus(I)I"

achates_tv_active_leaf "active:spec.ByteBox#plus(I)I:0" ["spec.ByteBox#plus(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ByteBox#plus(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ByteBox#plus(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ByteBox#plus(I)I:0") "spec.ByteBox#plus(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ByteBox#plus(I)I") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ByteBox#plus(I)I" (achates_tv_active% "active:spec.ByteBox#plus(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ByteBox#plus(I)I" (achates_tv_active% "active:spec.ByteBox#plus(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ByteBox#plus(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ByteBox#plus(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ByteBox#plus(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0") "spec.ByteBox#plus(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#plus(I)I:0") "spec.ByteBox#plus(I)I"

achates_tv_words _root_.Ir.doc "spec.ByteBox#plus(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ByteBox#store(I)V"

achates_tv_active_leaf "active:spec.ByteBox#store(I)V:0" ["spec.ByteBox#store(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ByteBox#store(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ByteBox#store(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ByteBox#store(I)V:0") "spec.ByteBox#store(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ByteBox#store(I)V") (achates_tv_active% "active:spec.ByteBox#store(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#store(I)V:0") (achates_tv_active% "active:spec.ByteBox#store(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#store(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ByteBox#store(I)V" (achates_tv_active% "active:spec.ByteBox#store(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ByteBox#store(I)V" (achates_tv_active% "active:spec.ByteBox#store(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ByteBox#store(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ByteBox#store(I)V"

achates_tv_route_record _root_.Ir.doc "spec.ByteBox#store(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#store(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#store(I)V:0") "spec.ByteBox#store(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#store(I)V:0") (achates_tv_active% "active:spec.ByteBox#store(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ByteBox#store(I)V:0") "spec.ByteBox#store(I)V"

achates_tv_words _root_.Ir.doc "spec.ByteBox#store(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_active_leaf "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0" ["spec.FieldByte#addTo(Lspec/ByteBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0") "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V" (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V" (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0") "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#addTo(Lspec/ByteBox;I)V:0") "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_active_leaf "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0" ["spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0") "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V" (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V" (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0") "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V:0") "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_active_leaf "active:spec.FieldByte#get(Lspec/ByteBox;)B:0" ["spec.FieldByte#get(Lspec/ByteBox;)B"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0") "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B" (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B" (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0") "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#get(Lspec/ByteBox;)B:0") "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_words _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_active_leaf "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0" ["spec.FieldByte#getInt(Lspec/ByteBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0") "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I" (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I" (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0") "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#getInt(Lspec/ByteBox;)I:0") "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_active_leaf "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0" ["spec.FieldByte#inc(Lspec/ByteBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0") "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V" (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V" (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0") "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#inc(Lspec/ByteBox;)V:0") "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_active_leaf "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0" ["spec.FieldByte#isNegative(Lspec/ByteBox;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0") "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z" (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z" (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0") "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#isNegative(Lspec/ByteBox;)Z:0") "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_words _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_active_leaf "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0" ["spec.FieldByte#negate(Lspec/ByteBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0") "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V" (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V" (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0") "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#negate(Lspec/ByteBox;)V:0") "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_active_leaf "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0" ["spec.FieldByte#setByte(Lspec/ByteBox;B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0") "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V" (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V" (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0") "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setByte(Lspec/ByteBox;B)V:0") "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_words _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_active_leaf "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0" ["spec.FieldByte#setInt(Lspec/ByteBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0") "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V" (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V" (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0") "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#setInt(Lspec/ByteBox;I)V:0") "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_active_leaf "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0" ["spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0") "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I" (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I" (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0") "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I:0") "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_active_leaf "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0" ["spec.FieldByte#unsigned(Lspec/ByteBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0") "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I" (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I" (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0") "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldByte#unsigned(Lspec/ByteBox;)I:0") "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.ByteBox"

achates_tv_subclass_index _root_.Ir.doc "spec.ByteBox"

achates_tv_class_node_index _root_.Ir.doc "spec.ByteBox"

achates_tv_class_last _root_.Ir.doc "spec.ByteBox"

achates_tv_tree_root _root_.Ir.doc "spec.ByteBox"

achates_tv_class_fields _root_.Ir.doc "spec.ByteBox"

achates_tv_class_names _root_.Ir.doc "spec.ByteBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.ByteBox"

achates_tv_variant_selected _root_.Ir.doc "spec.ByteBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.ByteBox"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.ByteBox"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.ByteBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.ByteBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ByteBox#plus(I)I" _root_.spec.ByteBox.plus

achates_tv_scalar_entry _root_.Ir.doc "spec.ByteBox#store(I)V" _root_.spec.ByteBox.store

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V" _root_.spec.FieldByte.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V" _root_.spec.FieldByte.copy

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B" _root_.spec.FieldByte.get

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I" _root_.spec.FieldByte.getInt

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V" _root_.spec.FieldByte.inc

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z" _root_.spec.FieldByte.isNegative

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V" _root_.spec.FieldByte.negate

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V" _root_.spec.FieldByte.setByte

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V" _root_.spec.FieldByte.setInt

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I" _root_.spec.FieldByte.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I" _root_.spec.FieldByte.unsigned

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ByteBox#plus(I)I" _root_.spec.ByteBox.plus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ByteBox#plus(I)I" _root_.spec.ByteBox.plus _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ByteBox#plus(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.I,type.cls
-- tv-covered: yes
theorem spec.ByteBox.plus.tv : _root_.Sem.tv _root_.Ir.doc "spec.ByteBox#plus(I)I" _root_.spec.ByteBox.plus [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ByteBox#store(I)V" _root_.spec.ByteBox.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ByteBox#store(I)V" _root_.spec.ByteBox.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ByteBox#store(I)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.ByteBox.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ByteBox#store(I)V" _root_.spec.ByteBox.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#addTo(Lspec/ByteBox;I)V" _root_.spec.FieldByte.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#addTo(Lspec/ByteBox;I)V" _root_.spec.FieldByte.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#addTo(Lspec/ByteBox;I)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldByte.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#addTo(Lspec/ByteBox;I)V" _root_.spec.FieldByte.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V" _root_.spec.FieldByte.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V" _root_.spec.FieldByte.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldByte.copy.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V" _root_.spec.FieldByte.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#get(Lspec/ByteBox;)B" _root_.spec.FieldByte.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#get(Lspec/ByteBox;)B" _root_.spec.FieldByte.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#get(Lspec/ByteBox;)B"
-- tv-kinds: expr.conv,expr.load,op.toByte,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldByte.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#get(Lspec/ByteBox;)B" _root_.spec.FieldByte.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#getInt(Lspec/ByteBox;)I" _root_.spec.FieldByte.getInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#getInt(Lspec/ByteBox;)I" _root_.spec.FieldByte.getInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#getInt(Lspec/ByteBox;)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldByte.getInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#getInt(Lspec/ByteBox;)I" _root_.spec.FieldByte.getInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#inc(Lspec/ByteBox;)V" _root_.spec.FieldByte.inc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#inc(Lspec/ByteBox;)V" _root_.spec.FieldByte.inc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#inc(Lspec/ByteBox;)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldByte.inc.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#inc(Lspec/ByteBox;)V" _root_.spec.FieldByte.inc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#isNegative(Lspec/ByteBox;)Z" _root_.spec.FieldByte.isNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#isNegative(Lspec/ByteBox;)Z" _root_.spec.FieldByte.isNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#isNegative(Lspec/ByteBox;)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldByte.isNegative.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#isNegative(Lspec/ByteBox;)Z" _root_.spec.FieldByte.isNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#negate(Lspec/ByteBox;)V" _root_.spec.FieldByte.negate _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#negate(Lspec/ByteBox;)V" _root_.spec.FieldByte.negate _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#negate(Lspec/ByteBox;)V"
-- tv-kinds: expr.conv,expr.load,expr.unop,op.i2b,op.ineg,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldByte.negate.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#negate(Lspec/ByteBox;)V" _root_.spec.FieldByte.negate [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#setByte(Lspec/ByteBox;B)V" _root_.spec.FieldByte.setByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#setByte(Lspec/ByteBox;B)V" _root_.spec.FieldByte.setByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#setByte(Lspec/ByteBox;B)V"
-- tv-kinds: expr.conv,expr.load,op.ofByte,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldByte.setByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#setByte(Lspec/ByteBox;B)V" _root_.spec.FieldByte.setByte [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#setInt(Lspec/ByteBox;I)V" _root_.spec.FieldByte.setInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#setInt(Lspec/ByteBox;I)V" _root_.spec.FieldByte.setInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#setInt(Lspec/ByteBox;I)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldByte.setInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#setInt(Lspec/ByteBox;I)V" _root_.spec.FieldByte.setInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I" _root_.spec.FieldByte.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I" _root_.spec.FieldByte.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldByte.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I" _root_.spec.FieldByte.sum [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#unsigned(Lspec/ByteBox;)I" _root_.spec.FieldByte.unsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldByte#unsigned(Lspec/ByteBox;)I" _root_.spec.FieldByte.unsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldByte#unsigned(Lspec/ByteBox;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldByte.unsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldByte#unsigned(Lspec/ByteBox;)I" _root_.spec.FieldByte.unsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
