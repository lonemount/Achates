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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ShortBox#plus(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ShortBox#store(I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.ShortBox"

achates_tv_class_position _root_.Ir.doc "spec.ShortBox"

achates_tv_word_vertex _root_.Ir.doc "spec.ShortBox"

achates_tv_word_class_closed _root_.Ir.doc "spec.ShortBox"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ShortBox#plus(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ShortBox#store(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_active_leaf "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0" ["spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0") "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V" (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V" (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0") "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#addTo(Lspec/ShortBox;I)V:0") "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_active_leaf "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0" ["spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0") "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V" (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V" (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0") "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V:0") "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_active_leaf "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0" ["spec.FieldShortKt#get(Lspec/ShortBox;)S"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0") "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S" (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S" (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0") "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#get(Lspec/ShortBox;)S:0") "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_active_leaf "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0" ["spec.FieldShortKt#getInt(Lspec/ShortBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0") "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I" (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I" (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0") "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#getInt(Lspec/ShortBox;)I:0") "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_active_leaf "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0" ["spec.FieldShortKt#inc(Lspec/ShortBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0") "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V" (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V" (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0") "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#inc(Lspec/ShortBox;)V:0") "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_active_leaf "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0" ["spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0") "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z" (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z" (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0") "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z:0") "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_active_leaf "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0" ["spec.FieldShortKt#negate(Lspec/ShortBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0") "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V" (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V" (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0") "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#negate(Lspec/ShortBox;)V:0") "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_active_leaf "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0" ["spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0") "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V" (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V" (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0") "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setInt(Lspec/ShortBox;I)V:0") "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_active_leaf "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0" ["spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0") "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V" (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V" (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0") "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#setShort(Lspec/ShortBox;S)V:0") "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_active_leaf "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0" ["spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0") "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I" (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I" (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0") "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I:0") "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_active_leaf "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0" ["spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0") "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I" (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I" (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0") "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldShortKt#unsigned(Lspec/ShortBox;)I:0") "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ShortBox#plus(I)I"

achates_tv_active_leaf "active:spec.ShortBox#plus(I)I:0" ["spec.ShortBox#plus(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ShortBox#plus(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ShortBox#plus(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ShortBox#plus(I)I:0") "spec.ShortBox#plus(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ShortBox#plus(I)I") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ShortBox#plus(I)I" (achates_tv_active% "active:spec.ShortBox#plus(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ShortBox#plus(I)I" (achates_tv_active% "active:spec.ShortBox#plus(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ShortBox#plus(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ShortBox#plus(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ShortBox#plus(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0") "spec.ShortBox#plus(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#plus(I)I:0") "spec.ShortBox#plus(I)I"

achates_tv_words _root_.Ir.doc "spec.ShortBox#plus(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ShortBox#store(I)V"

achates_tv_active_leaf "active:spec.ShortBox#store(I)V:0" ["spec.ShortBox#store(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ShortBox#store(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ShortBox#store(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ShortBox#store(I)V:0") "spec.ShortBox#store(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ShortBox#store(I)V") (achates_tv_active% "active:spec.ShortBox#store(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#store(I)V:0") (achates_tv_active% "active:spec.ShortBox#store(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#store(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ShortBox#store(I)V" (achates_tv_active% "active:spec.ShortBox#store(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ShortBox#store(I)V" (achates_tv_active% "active:spec.ShortBox#store(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ShortBox#store(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ShortBox#store(I)V"

achates_tv_route_record _root_.Ir.doc "spec.ShortBox#store(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#store(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#store(I)V:0") "spec.ShortBox#store(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#store(I)V:0") (achates_tv_active% "active:spec.ShortBox#store(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ShortBox#store(I)V:0") "spec.ShortBox#store(I)V"

achates_tv_words _root_.Ir.doc "spec.ShortBox#store(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.ShortBox"

achates_tv_subclass_index _root_.Ir.doc "spec.ShortBox"

achates_tv_class_node_index _root_.Ir.doc "spec.ShortBox"

achates_tv_class_last _root_.Ir.doc "spec.ShortBox"

achates_tv_tree_root _root_.Ir.doc "spec.ShortBox"

achates_tv_class_fields _root_.Ir.doc "spec.ShortBox"

achates_tv_class_names _root_.Ir.doc "spec.ShortBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.ShortBox"

achates_tv_variant_selected _root_.Ir.doc "spec.ShortBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.ShortBox"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.ShortBox"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.ShortBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.ShortBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V" _root_.spec.FieldShortKt.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V" _root_.spec.FieldShortKt.copy

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S" _root_.spec.FieldShortKt.get

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I" _root_.spec.FieldShortKt.getInt

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V" _root_.spec.FieldShortKt.inc

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z" _root_.spec.FieldShortKt.isNegative

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V" _root_.spec.FieldShortKt.negate

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V" _root_.spec.FieldShortKt.setInt

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V" _root_.spec.FieldShortKt.setShort

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I" _root_.spec.FieldShortKt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I" _root_.spec.FieldShortKt.unsigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ShortBox#plus(I)I" _root_.spec.ShortBox.plus

achates_tv_scalar_entry _root_.Ir.doc "spec.ShortBox#store(I)V" _root_.spec.ShortBox.store

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V" _root_.spec.FieldShortKt.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V" _root_.spec.FieldShortKt.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldShortKt.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#addTo(Lspec/ShortBox;I)V" _root_.spec.FieldShortKt.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V" _root_.spec.FieldShortKt.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V" _root_.spec.FieldShortKt.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldShortKt.copy.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#copy(Lspec/ShortBox;Lspec/ShortBox;)V" _root_.spec.FieldShortKt.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#get(Lspec/ShortBox;)S" _root_.spec.FieldShortKt.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#get(Lspec/ShortBox;)S" _root_.spec.FieldShortKt.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#get(Lspec/ShortBox;)S"
-- tv-kinds: expr.conv,expr.load,op.toShort,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.FieldShortKt.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#get(Lspec/ShortBox;)S" _root_.spec.FieldShortKt.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#getInt(Lspec/ShortBox;)I" _root_.spec.FieldShortKt.getInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#getInt(Lspec/ShortBox;)I" _root_.spec.FieldShortKt.getInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#getInt(Lspec/ShortBox;)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.FieldShortKt.getInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#getInt(Lspec/ShortBox;)I" _root_.spec.FieldShortKt.getInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#inc(Lspec/ShortBox;)V" _root_.spec.FieldShortKt.inc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#inc(Lspec/ShortBox;)V" _root_.spec.FieldShortKt.inc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#inc(Lspec/ShortBox;)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldShortKt.inc.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#inc(Lspec/ShortBox;)V" _root_.spec.FieldShortKt.inc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z" _root_.spec.FieldShortKt.isNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z" _root_.spec.FieldShortKt.isNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldShortKt.isNegative.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#isNegative(Lspec/ShortBox;)Z" _root_.spec.FieldShortKt.isNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#negate(Lspec/ShortBox;)V" _root_.spec.FieldShortKt.negate _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#negate(Lspec/ShortBox;)V" _root_.spec.FieldShortKt.negate _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#negate(Lspec/ShortBox;)V"
-- tv-kinds: expr.conv,expr.load,expr.unop,op.i2s,op.ineg,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldShortKt.negate.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#negate(Lspec/ShortBox;)V" _root_.spec.FieldShortKt.negate [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V" _root_.spec.FieldShortKt.setInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V" _root_.spec.FieldShortKt.setInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldShortKt.setInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#setInt(Lspec/ShortBox;I)V" _root_.spec.FieldShortKt.setInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V" _root_.spec.FieldShortKt.setShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V" _root_.spec.FieldShortKt.setShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V"
-- tv-kinds: expr.conv,expr.load,op.ofShort,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldShortKt.setShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#setShort(Lspec/ShortBox;S)V" _root_.spec.FieldShortKt.setShort [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I" _root_.spec.FieldShortKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I" _root_.spec.FieldShortKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.FieldShortKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#sum(Lspec/ShortBox;Lspec/ShortBox;)I" _root_.spec.FieldShortKt.sum [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I" _root_.spec.FieldShortKt.unsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I" _root_.spec.FieldShortKt.unsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.FieldShortKt.unsigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldShortKt#unsigned(Lspec/ShortBox;)I" _root_.spec.FieldShortKt.unsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ShortBox#plus(I)I" _root_.spec.ShortBox.plus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ShortBox#plus(I)I" _root_.spec.ShortBox.plus _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ShortBox#plus(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.S,type.cls
-- tv-covered: yes
theorem spec.ShortBox.plus.tv : _root_.Sem.tv _root_.Ir.doc "spec.ShortBox#plus(I)I" _root_.spec.ShortBox.plus [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ShortBox#store(I)V" _root_.spec.ShortBox.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ShortBox#store(I)V" _root_.spec.ShortBox.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ShortBox#store(I)V"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.S,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.ShortBox.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ShortBox#store(I)V" _root_.spec.ShortBox.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
