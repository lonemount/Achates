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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Cell"

achates_tv_class_position _root_.Ir.doc "spec.Cell"

achates_tv_word_vertex _root_.Ir.doc "spec.Cell"

achates_tv_word_class_closed _root_.Ir.doc "spec.Cell"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_active_leaf "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0" ["spec.StackDupFieldKt#compound(Lspec/Cell;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0") "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V" (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V" (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_route_record _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0") "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compound(Lspec/Cell;I)V:0") "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_words _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_active_leaf "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0" ["spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0") "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V" (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V" (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_route_record _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0") "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V:0") "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_words _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0" ["spec.StackDupFieldKt#postDec(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0") "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0") "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postDec(Lspec/Cell;)I:0") "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0" ["spec.StackDupFieldKt#postInc(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0") "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0") "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postInc(Lspec/Cell;)I:0") "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_active_leaf "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0" ["spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0") "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B" (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B" (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_route_record _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0") "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B:0") "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_words _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_active_leaf "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0" ["spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0") "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J" (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J" (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0") "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J:0") "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_words _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_active_leaf "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0" ["spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0") "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J" (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J" (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0") "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J:0") "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_words _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0" ["spec.StackDupFieldKt#preInc(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0") "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0") "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupFieldKt#preInc(Lspec/Cell;)I:0") "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Cell"

achates_tv_subclass_index _root_.Ir.doc "spec.Cell"

achates_tv_class_node_index _root_.Ir.doc "spec.Cell"

achates_tv_class_last _root_.Ir.doc "spec.Cell"

achates_tv_tree_root _root_.Ir.doc "spec.Cell"

achates_tv_class_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_names _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Cell"

achates_tv_variant_selected _root_.Ir.doc "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Cell"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V" _root_.spec.StackDupFieldKt.compound

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V" _root_.spec.StackDupFieldKt.compoundLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.postDec

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.postInc

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B" _root_.spec.StackDupFieldKt.postIncByte

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J" _root_.spec.StackDupFieldKt.postIncLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J" _root_.spec.StackDupFieldKt.preDecLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.preInc

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#compound(Lspec/Cell;I)V" _root_.spec.StackDupFieldKt.compound _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#compound(Lspec/Cell;I)V" _root_.spec.StackDupFieldKt.compound _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupFieldKt#compound(Lspec/Cell;I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.isub,op.ixor,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupFieldKt.compound.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupFieldKt#compound(Lspec/Cell;I)V" _root_.spec.StackDupFieldKt.compound [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V" _root_.spec.StackDupFieldKt.compoundLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V" _root_.spec.StackDupFieldKt.compoundLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lor,op.lshl,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupFieldKt.compoundLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V" _root_.spec.StackDupFieldKt.compoundLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postDec(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.postDec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postDec(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.postDec _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupFieldKt#postDec(Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupFieldKt.postDec.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupFieldKt#postDec(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.postDec [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postInc(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.postInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postInc(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.postInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupFieldKt#postInc(Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupFieldKt.postInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupFieldKt#postInc(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.postInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B" _root_.spec.StackDupFieldKt.postIncByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B" _root_.spec.StackDupFieldKt.postIncByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.toByte,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupFieldKt.postIncByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B" _root_.spec.StackDupFieldKt.postIncByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J" _root_.spec.StackDupFieldKt.postIncLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J" _root_.spec.StackDupFieldKt.postIncLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupFieldKt.postIncLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J" _root_.spec.StackDupFieldKt.postIncLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J" _root_.spec.StackDupFieldKt.preDecLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J" _root_.spec.StackDupFieldKt.preDecLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupFieldKt.preDecLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J" _root_.spec.StackDupFieldKt.preDecLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#preInc(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.preInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupFieldKt#preInc(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.preInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupFieldKt#preInc(Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupFieldKt.preInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupFieldKt#preInc(Lspec/Cell;)I" _root_.spec.StackDupFieldKt.preInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
