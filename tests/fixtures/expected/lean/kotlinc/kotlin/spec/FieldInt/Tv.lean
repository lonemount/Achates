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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBox#addGet(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBox#reset()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBox#twice()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.IntBox"

achates_tv_class_position _root_.Ir.doc "spec.IntBox"

achates_tv_word_vertex _root_.Ir.doc "spec.IntBox"

achates_tv_word_class_closed _root_.Ir.doc "spec.IntBox"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#addGet(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#reset()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#twice()I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_active_leaf "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0" ["spec.FieldIntKt#addTo(Lspec/IntBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0") "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V" (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V" (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0") "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#addTo(Lspec/IntBox;I)V:0") "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_active_leaf "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0" ["spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0") "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V" (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V" (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0") "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V:0") "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_active_leaf "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0" ["spec.FieldIntKt#get(Lspec/IntBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0") "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I" (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I" (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0") "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#get(Lspec/IntBox;)I:0") "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_active_leaf "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0" ["spec.FieldIntKt#inc(Lspec/IntBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0") "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V" (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V" (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0") "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#inc(Lspec/IntBox;)V:0") "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_active_leaf "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0" ["spec.FieldIntKt#set(Lspec/IntBox;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0") "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V" (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V" (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0") "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#set(Lspec/IntBox;I)V:0") "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_active_leaf "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0" ["spec.FieldIntKt#setGet(Lspec/IntBox;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0") "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I" (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I" (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0") "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#setGet(Lspec/IntBox;I)I:0") "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_active_leaf "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0" ["spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0") "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I" (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I" (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0") "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I:0") "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_active_leaf "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0" ["spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0") "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V" (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V" (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0") "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V:0") "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_active_leaf "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0" ["spec.FieldIntKt#wrap(Lspec/IntBox;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0") "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I" (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I" (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0") "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldIntKt#wrap(Lspec/IntBox;I)I:0") "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_words _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBox#addGet(I)I"

achates_tv_active_leaf "active:spec.IntBox#addGet(I)I:0" ["spec.IntBox#addGet(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBox#addGet(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBox#addGet(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBox#addGet(I)I:0") "spec.IntBox#addGet(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBox#addGet(I)I") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBox#addGet(I)I" (achates_tv_active% "active:spec.IntBox#addGet(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBox#addGet(I)I" (achates_tv_active% "active:spec.IntBox#addGet(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBox#addGet(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBox#addGet(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBox#addGet(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0") "spec.IntBox#addGet(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#addGet(I)I:0") "spec.IntBox#addGet(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBox#addGet(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBox#reset()V"

achates_tv_active_leaf "active:spec.IntBox#reset()V:0" ["spec.IntBox#reset()V"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBox#reset()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBox#reset()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBox#reset()V:0") "spec.IntBox#reset()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBox#reset()V") (achates_tv_active% "active:spec.IntBox#reset()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#reset()V:0") (achates_tv_active% "active:spec.IntBox#reset()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#reset()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBox#reset()V" (achates_tv_active% "active:spec.IntBox#reset()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBox#reset()V" (achates_tv_active% "active:spec.IntBox#reset()V:0")

achates_tv_reads _root_.Ir.doc "spec.IntBox#reset()V"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBox#reset()V"

achates_tv_route_record _root_.Ir.doc "spec.IntBox#reset()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#reset()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#reset()V:0") "spec.IntBox#reset()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#reset()V:0") (achates_tv_active% "active:spec.IntBox#reset()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#reset()V:0") "spec.IntBox#reset()V"

achates_tv_words _root_.Ir.doc "spec.IntBox#reset()V"

achates_tv_activation_root _root_.Ir.doc "spec.IntBox#twice()I"

achates_tv_active_leaf "active:spec.IntBox#twice()I:0" ["spec.IntBox#twice()I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBox#twice()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBox#twice()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBox#twice()I:0") "spec.IntBox#twice()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBox#twice()I") (achates_tv_active% "active:spec.IntBox#twice()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#twice()I:0") (achates_tv_active% "active:spec.IntBox#twice()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#twice()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBox#twice()I" (achates_tv_active% "active:spec.IntBox#twice()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBox#twice()I" (achates_tv_active% "active:spec.IntBox#twice()I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBox#twice()I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBox#twice()I"

achates_tv_route_record _root_.Ir.doc "spec.IntBox#twice()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#twice()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#twice()I:0") "spec.IntBox#twice()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#twice()I:0") (achates_tv_active% "active:spec.IntBox#twice()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBox#twice()I:0") "spec.IntBox#twice()I"

achates_tv_words _root_.Ir.doc "spec.IntBox#twice()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.IntBox"

achates_tv_subclass_index _root_.Ir.doc "spec.IntBox"

achates_tv_class_node_index _root_.Ir.doc "spec.IntBox"

achates_tv_class_last _root_.Ir.doc "spec.IntBox"

achates_tv_tree_root _root_.Ir.doc "spec.IntBox"

achates_tv_class_fields _root_.Ir.doc "spec.IntBox"

achates_tv_class_names _root_.Ir.doc "spec.IntBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.IntBox"

achates_tv_variant_selected _root_.Ir.doc "spec.IntBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.IntBox"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.IntBox"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.IntBox"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V" _root_.spec.FieldIntKt.addTo

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V" _root_.spec.FieldIntKt.copy

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I" _root_.spec.FieldIntKt.get

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V" _root_.spec.FieldIntKt.inc

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V" _root_.spec.FieldIntKt.set

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I" _root_.spec.FieldIntKt.setGet

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I" _root_.spec.FieldIntKt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V" _root_.spec.FieldIntKt.swap

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I" _root_.spec.FieldIntKt.wrap

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBox#addGet(I)I" _root_.spec.IntBox.addGet

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBox#reset()V" _root_.spec.IntBox.reset

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBox#twice()I" _root_.spec.IntBox.twice

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#addTo(Lspec/IntBox;I)V" _root_.spec.FieldIntKt.addTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#addTo(Lspec/IntBox;I)V" _root_.spec.FieldIntKt.addTo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#addTo(Lspec/IntBox;I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldIntKt.addTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#addTo(Lspec/IntBox;I)V" _root_.spec.FieldIntKt.addTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V" _root_.spec.FieldIntKt.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V" _root_.spec.FieldIntKt.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldIntKt.copy.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V" _root_.spec.FieldIntKt.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#get(Lspec/IntBox;)I" _root_.spec.FieldIntKt.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#get(Lspec/IntBox;)I" _root_.spec.FieldIntKt.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#get(Lspec/IntBox;)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldIntKt.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#get(Lspec/IntBox;)I" _root_.spec.FieldIntKt.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#inc(Lspec/IntBox;)V" _root_.spec.FieldIntKt.inc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#inc(Lspec/IntBox;)V" _root_.spec.FieldIntKt.inc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#inc(Lspec/IntBox;)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldIntKt.inc.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#inc(Lspec/IntBox;)V" _root_.spec.FieldIntKt.inc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#set(Lspec/IntBox;I)V" _root_.spec.FieldIntKt.set _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#set(Lspec/IntBox;I)V" _root_.spec.FieldIntKt.set _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#set(Lspec/IntBox;I)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldIntKt.set.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#set(Lspec/IntBox;I)V" _root_.spec.FieldIntKt.set [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#setGet(Lspec/IntBox;I)I" _root_.spec.FieldIntKt.setGet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#setGet(Lspec/IntBox;I)I" _root_.spec.FieldIntKt.setGet _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#setGet(Lspec/IntBox;I)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldIntKt.setGet.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#setGet(Lspec/IntBox;I)I" _root_.spec.FieldIntKt.setGet [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I" _root_.spec.FieldIntKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I" _root_.spec.FieldIntKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.FieldIntKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I" _root_.spec.FieldIntKt.sum [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V" _root_.spec.FieldIntKt.swap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V" _root_.spec.FieldIntKt.swap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldIntKt.swap.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V" _root_.spec.FieldIntKt.swap [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#wrap(Lspec/IntBox;I)I" _root_.spec.FieldIntKt.wrap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldIntKt#wrap(Lspec/IntBox;I)I" _root_.spec.FieldIntKt.wrap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldIntKt#wrap(Lspec/IntBox;I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldIntKt.wrap.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldIntKt#wrap(Lspec/IntBox;I)I" _root_.spec.FieldIntKt.wrap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#addGet(I)I" _root_.spec.IntBox.addGet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#addGet(I)I" _root_.spec.IntBox.addGet _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IntBox#addGet(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.IntBox.addGet.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBox#addGet(I)I" _root_.spec.IntBox.addGet [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#reset()V" _root_.spec.IntBox.reset _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#reset()V" _root_.spec.IntBox.reset _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IntBox#reset()V"
-- tv-kinds: expr.const,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.IntBox.reset.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBox#reset()V" _root_.spec.IntBox.reset [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#twice()I" _root_.spec.IntBox.twice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBox#twice()I" _root_.spec.IntBox.twice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IntBox#twice()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.IntBox.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBox#twice()I" _root_.spec.IntBox.twice [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
