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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBox#reset()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBox#twice()J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.LongBox"

achates_tv_class_position _root_.Ir.doc "spec.LongBox"

achates_tv_word_vertex _root_.Ir.doc "spec.LongBox"

achates_tv_word_class_closed _root_.Ir.doc "spec.LongBox"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBox#reset()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBox#twice()J"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_active_leaf "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0" ["spec.FieldLongKt#addTo(Lspec/LongBox;J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0") "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V" (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V" (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0") "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#addTo(Lspec/LongBox;J)V:0") "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_active_leaf "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0" ["spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0") "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V" (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V" (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0") "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V:0") "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_active_leaf "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0" ["spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0") "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V" (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V" (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0") "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#fromInt(Lspec/LongBox;I)V:0") "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_active_leaf "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0" ["spec.FieldLongKt#get(Lspec/LongBox;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0") "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J" (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J" (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0") "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#get(Lspec/LongBox;)J:0") "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_active_leaf "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0" ["spec.FieldLongKt#high(Lspec/LongBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0") "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I" (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I" (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0") "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#high(Lspec/LongBox;)I:0") "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_active_leaf "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0" ["spec.FieldLongKt#inc(Lspec/LongBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0") "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V" (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V" (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0") "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#inc(Lspec/LongBox;)V:0") "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_active_leaf "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0" ["spec.FieldLongKt#scale(Lspec/LongBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0") "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V" (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V" (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0") "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#scale(Lspec/LongBox;I)V:0") "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_active_leaf "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0" ["spec.FieldLongKt#set(Lspec/LongBox;J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0") "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V" (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V" (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0") "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#set(Lspec/LongBox;J)V:0") "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_active_leaf "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0" ["spec.FieldLongKt#setGet(Lspec/LongBox;J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0") "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J" (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J" (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0") "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#setGet(Lspec/LongBox;J)J:0") "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"

achates_tv_activation_root _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_active_leaf "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0" ["spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0") "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V" (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V" (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0") "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V:0") "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_words _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.LongBox#reset()V"

achates_tv_active_leaf "active:spec.LongBox#reset()V:0" ["spec.LongBox#reset()V"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBox#reset()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBox#reset()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBox#reset()V:0") "spec.LongBox#reset()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBox#reset()V") (achates_tv_active% "active:spec.LongBox#reset()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#reset()V:0") (achates_tv_active% "active:spec.LongBox#reset()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#reset()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBox#reset()V" (achates_tv_active% "active:spec.LongBox#reset()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBox#reset()V" (achates_tv_active% "active:spec.LongBox#reset()V:0")

achates_tv_reads _root_.Ir.doc "spec.LongBox#reset()V"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBox#reset()V"

achates_tv_route_record _root_.Ir.doc "spec.LongBox#reset()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#reset()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#reset()V:0") "spec.LongBox#reset()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#reset()V:0") (achates_tv_active% "active:spec.LongBox#reset()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#reset()V:0") "spec.LongBox#reset()V"

achates_tv_words _root_.Ir.doc "spec.LongBox#reset()V"

achates_tv_activation_root _root_.Ir.doc "spec.LongBox#twice()J"

achates_tv_active_leaf "active:spec.LongBox#twice()J:0" ["spec.LongBox#twice()J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBox#twice()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBox#twice()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBox#twice()J:0") "spec.LongBox#twice()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBox#twice()J") (achates_tv_active% "active:spec.LongBox#twice()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#twice()J:0") (achates_tv_active% "active:spec.LongBox#twice()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#twice()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBox#twice()J" (achates_tv_active% "active:spec.LongBox#twice()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBox#twice()J" (achates_tv_active% "active:spec.LongBox#twice()J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBox#twice()J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBox#twice()J"

achates_tv_route_record _root_.Ir.doc "spec.LongBox#twice()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#twice()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#twice()J:0") "spec.LongBox#twice()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#twice()J:0") (achates_tv_active% "active:spec.LongBox#twice()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBox#twice()J:0") "spec.LongBox#twice()J"

achates_tv_words _root_.Ir.doc "spec.LongBox#twice()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.LongBox"

achates_tv_subclass_index _root_.Ir.doc "spec.LongBox"

achates_tv_class_node_index _root_.Ir.doc "spec.LongBox"

achates_tv_class_last _root_.Ir.doc "spec.LongBox"

achates_tv_tree_root _root_.Ir.doc "spec.LongBox"

achates_tv_class_fields _root_.Ir.doc "spec.LongBox"

achates_tv_class_names _root_.Ir.doc "spec.LongBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.LongBox"

achates_tv_variant_selected _root_.Ir.doc "spec.LongBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.LongBox"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.LongBox"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.LongBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V" _root_.spec.FieldLongKt.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V" _root_.spec.FieldLongKt.copy

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V" _root_.spec.FieldLongKt.fromInt

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J" _root_.spec.FieldLongKt.get

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I" _root_.spec.FieldLongKt.high

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V" _root_.spec.FieldLongKt.inc

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V" _root_.spec.FieldLongKt.scale

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V" _root_.spec.FieldLongKt.set

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J" _root_.spec.FieldLongKt.setGet

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V" _root_.spec.FieldLongKt.shiftIn

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBox#reset()V" _root_.spec.LongBox.reset

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBox#twice()J" _root_.spec.LongBox.twice

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#addTo(Lspec/LongBox;J)V" _root_.spec.FieldLongKt.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#addTo(Lspec/LongBox;J)V" _root_.spec.FieldLongKt.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#addTo(Lspec/LongBox;J)V"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldLongKt.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#addTo(Lspec/LongBox;J)V" _root_.spec.FieldLongKt.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V" _root_.spec.FieldLongKt.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V" _root_.spec.FieldLongKt.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldLongKt.copy.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#copy(Lspec/LongBox;Lspec/LongBox;)V" _root_.spec.FieldLongKt.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V" _root_.spec.FieldLongKt.fromInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V" _root_.spec.FieldLongKt.fromInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldLongKt.fromInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#fromInt(Lspec/LongBox;I)V" _root_.spec.FieldLongKt.fromInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#get(Lspec/LongBox;)J" _root_.spec.FieldLongKt.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#get(Lspec/LongBox;)J" _root_.spec.FieldLongKt.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#get(Lspec/LongBox;)J"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.J,type.cls
-- tv-covered: yes
theorem spec.FieldLongKt.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#get(Lspec/LongBox;)J" _root_.spec.FieldLongKt.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#high(Lspec/LongBox;)I" _root_.spec.FieldLongKt.high _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#high(Lspec/LongBox;)I" _root_.spec.FieldLongKt.high _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#high(Lspec/LongBox;)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lushr,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.FieldLongKt.high.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#high(Lspec/LongBox;)I" _root_.spec.FieldLongKt.high [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#inc(Lspec/LongBox;)V" _root_.spec.FieldLongKt.inc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#inc(Lspec/LongBox;)V" _root_.spec.FieldLongKt.inc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#inc(Lspec/LongBox;)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldLongKt.inc.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#inc(Lspec/LongBox;)V" _root_.spec.FieldLongKt.inc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#scale(Lspec/LongBox;I)V" _root_.spec.FieldLongKt.scale _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#scale(Lspec/LongBox;I)V" _root_.spec.FieldLongKt.scale _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#scale(Lspec/LongBox;I)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldLongKt.scale.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#scale(Lspec/LongBox;I)V" _root_.spec.FieldLongKt.scale [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#set(Lspec/LongBox;J)V" _root_.spec.FieldLongKt.set _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#set(Lspec/LongBox;J)V" _root_.spec.FieldLongKt.set _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#set(Lspec/LongBox;J)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldLongKt.set.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#set(Lspec/LongBox;J)V" _root_.spec.FieldLongKt.set [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#setGet(Lspec/LongBox;J)J" _root_.spec.FieldLongKt.setGet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#setGet(Lspec/LongBox;J)J" _root_.spec.FieldLongKt.setGet _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#setGet(Lspec/LongBox;J)J"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldLongKt.setGet.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#setGet(Lspec/LongBox;J)J" _root_.spec.FieldLongKt.setGet [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V" _root_.spec.FieldLongKt.shiftIn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V" _root_.spec.FieldLongKt.shiftIn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lor,op.lshl,op.lshr,op.lxor,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldLongKt.shiftIn.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldLongKt#shiftIn(Lspec/LongBox;IJ)V" _root_.spec.FieldLongKt.shiftIn [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBox#reset()V" _root_.spec.LongBox.reset _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBox#reset()V" _root_.spec.LongBox.reset _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.LongBox#reset()V"
-- tv-kinds: expr.const,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.LongBox.reset.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBox#reset()V" _root_.spec.LongBox.reset [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBox#twice()J" _root_.spec.LongBox.twice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBox#twice()J" _root_.spec.LongBox.twice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.LongBox#twice()J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lmul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.LongBox.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBox#twice()J" _root_.spec.LongBox.twice [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
