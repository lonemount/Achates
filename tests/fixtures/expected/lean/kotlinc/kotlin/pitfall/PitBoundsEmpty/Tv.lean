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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0" ["pitfall.PitBoundsEmptyKt#atAny([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0") "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0") "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#atAny([II)I:0") "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#clear([I)V:0" ["pitfall.PitBoundsEmptyKt#clear([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0") "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0") "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#clear([I)V:0") "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0" ["pitfall.PitBoundsEmptyKt#emptyBytes(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0") "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0") "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyBytes(I)I:0") "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0" ["pitfall.PitBoundsEmptyKt#emptyLength()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0") "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0") "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLength()I:0") "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0" ["pitfall.PitBoundsEmptyKt#emptyLocal(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0") "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0") "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#emptyLocal(I)I:0") "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0" ["pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0") "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0") "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#fillAndEnds(I)I:0") "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#first([I)I:0" ["pitfall.PitBoundsEmptyKt#first([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0") "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0") "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#first([I)I:0") "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0" ["pitfall.PitBoundsEmptyKt#minOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0") "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0") "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#minOf([I)I:0") "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0" ["pitfall.PitBoundsEmptyKt#storeAny([II)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0") "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0") "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#storeAny([II)V:0") "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmptyKt#sum([I)I:0" ["pitfall.PitBoundsEmptyKt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0") "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0") "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmptyKt#sum([I)I:0") "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.minOf.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.clear.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsEmptyKt.clear.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.clear.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.fillAndEnds.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsEmptyKt.fillAndEnds.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.fillAndEnds.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsEmptyKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmptyKt.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I" _root_.pitfall.PitBoundsEmptyKt.atAny

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V" _root_.pitfall.PitBoundsEmptyKt.clear

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I" _root_.pitfall.PitBoundsEmptyKt.emptyBytes

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I" _root_.pitfall.PitBoundsEmptyKt.emptyLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I" _root_.pitfall.PitBoundsEmptyKt.emptyLocal

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I" _root_.pitfall.PitBoundsEmptyKt.fillAndEnds

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I" _root_.pitfall.PitBoundsEmptyKt.first

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I" _root_.pitfall.PitBoundsEmptyKt.minOf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V" _root_.pitfall.PitBoundsEmptyKt.storeAny

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I" _root_.pitfall.PitBoundsEmptyKt.sum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#atAny([II)I" _root_.pitfall.PitBoundsEmptyKt.atAny _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#atAny([II)I" _root_.pitfall.PitBoundsEmptyKt.atAny _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#atAny([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.atAny.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#atAny([II)I" _root_.pitfall.PitBoundsEmptyKt.atAny [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#clear([I)V" _root_.pitfall.PitBoundsEmptyKt.clear _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#clear([I)V" _root_.pitfall.PitBoundsEmptyKt.clear _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#clear([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.clear.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#clear([I)V" _root_.pitfall.PitBoundsEmptyKt.clear [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyBytes(I)I" _root_.pitfall.PitBoundsEmptyKt.emptyBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyBytes(I)I" _root_.pitfall.PitBoundsEmptyKt.emptyBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#emptyBytes(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.emptyBytes.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyBytes(I)I" _root_.pitfall.PitBoundsEmptyKt.emptyBytes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyLength()I" _root_.pitfall.PitBoundsEmptyKt.emptyLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyLength()I" _root_.pitfall.PitBoundsEmptyKt.emptyLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#emptyLength()I"
-- tv-kinds: expr.alen,expr.const,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.emptyLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLength()I" _root_.pitfall.PitBoundsEmptyKt.emptyLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyLocal(I)I" _root_.pitfall.PitBoundsEmptyKt.emptyLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#emptyLocal(I)I" _root_.pitfall.PitBoundsEmptyKt.emptyLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#emptyLocal(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.emptyLocal.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#emptyLocal(I)I" _root_.pitfall.PitBoundsEmptyKt.emptyLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I" _root_.pitfall.PitBoundsEmptyKt.fillAndEnds _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I" _root_.pitfall.PitBoundsEmptyKt.fillAndEnds _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.icmpne,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.fillAndEnds.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#fillAndEnds(I)I" _root_.pitfall.PitBoundsEmptyKt.fillAndEnds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#first([I)I" _root_.pitfall.PitBoundsEmptyKt.first _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#first([I)I" _root_.pitfall.PitBoundsEmptyKt.first _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#first([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.first.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#first([I)I" _root_.pitfall.PitBoundsEmptyKt.first [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#minOf([I)I" _root_.pitfall.PitBoundsEmptyKt.minOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#minOf([I)I" _root_.pitfall.PitBoundsEmptyKt.minOf _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#minOf([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.minOf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#minOf([I)I" _root_.pitfall.PitBoundsEmptyKt.minOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#storeAny([II)V" _root_.pitfall.PitBoundsEmptyKt.storeAny _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#storeAny([II)V" _root_.pitfall.PitBoundsEmptyKt.storeAny _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#storeAny([II)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.storeAny.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#storeAny([II)V" _root_.pitfall.PitBoundsEmptyKt.storeAny [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#sum([I)I" _root_.pitfall.PitBoundsEmptyKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmptyKt#sum([I)I" _root_.pitfall.PitBoundsEmptyKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmptyKt#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmptyKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmptyKt#sum([I)I" _root_.pitfall.PitBoundsEmptyKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
