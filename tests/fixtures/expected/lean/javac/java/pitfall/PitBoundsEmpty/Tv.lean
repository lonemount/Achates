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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#atAny([II)I:0" ["pitfall.PitBoundsEmpty#atAny([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0") "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0") "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#atAny([II)I:0") "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#clear([I)V:0" ["pitfall.PitBoundsEmpty#clear([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0") "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V" (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V" (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0") "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#clear([I)V:0") "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0" ["pitfall.PitBoundsEmpty#emptyBytes(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0") "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0") "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyBytes(I)I:0") "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#emptyLength()I:0" ["pitfall.PitBoundsEmpty#emptyLength()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0") "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0") "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLength()I:0") "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0" ["pitfall.PitBoundsEmpty#emptyLocal(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0") "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0") "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#emptyLocal(I)I:0") "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0" ["pitfall.PitBoundsEmpty#fillAndEnds(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0") "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0") "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#fillAndEnds(I)I:0") "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#first([I)I:0" ["pitfall.PitBoundsEmpty#first([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0") "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0") "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#first([I)I:0") "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#minOf([I)I:0" ["pitfall.PitBoundsEmpty#minOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0") "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0") "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#minOf([I)I:0") "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#storeAny([II)V:0" ["pitfall.PitBoundsEmpty#storeAny([II)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0") "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V" (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V" (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0") "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#storeAny([II)V:0") "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsEmpty#sum([I)I:0" ["pitfall.PitBoundsEmpty#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0") "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I" (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0") "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsEmpty#sum([I)I:0") "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.minOf.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.clear.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsEmpty.clear.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.clear.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.fillAndEnds.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsEmpty.fillAndEnds.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.fillAndEnds.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsEmpty.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsEmpty.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I" _root_.pitfall.PitBoundsEmpty.atAny

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V" _root_.pitfall.PitBoundsEmpty.clear

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I" _root_.pitfall.PitBoundsEmpty.emptyBytes

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I" _root_.pitfall.PitBoundsEmpty.emptyLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I" _root_.pitfall.PitBoundsEmpty.emptyLocal

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I" _root_.pitfall.PitBoundsEmpty.fillAndEnds

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I" _root_.pitfall.PitBoundsEmpty.first

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I" _root_.pitfall.PitBoundsEmpty.minOf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V" _root_.pitfall.PitBoundsEmpty.storeAny

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I" _root_.pitfall.PitBoundsEmpty.sum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#atAny([II)I" _root_.pitfall.PitBoundsEmpty.atAny _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#atAny([II)I" _root_.pitfall.PitBoundsEmpty.atAny _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#atAny([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.atAny.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#atAny([II)I" _root_.pitfall.PitBoundsEmpty.atAny [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#clear([I)V" _root_.pitfall.PitBoundsEmpty.clear _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#clear([I)V" _root_.pitfall.PitBoundsEmpty.clear _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#clear([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.clear.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#clear([I)V" _root_.pitfall.PitBoundsEmpty.clear [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyBytes(I)I" _root_.pitfall.PitBoundsEmpty.emptyBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyBytes(I)I" _root_.pitfall.PitBoundsEmpty.emptyBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#emptyBytes(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.emptyBytes.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyBytes(I)I" _root_.pitfall.PitBoundsEmpty.emptyBytes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyLength()I" _root_.pitfall.PitBoundsEmpty.emptyLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyLength()I" _root_.pitfall.PitBoundsEmpty.emptyLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#emptyLength()I"
-- tv-kinds: expr.alen,expr.const,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.emptyLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLength()I" _root_.pitfall.PitBoundsEmpty.emptyLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyLocal(I)I" _root_.pitfall.PitBoundsEmpty.emptyLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#emptyLocal(I)I" _root_.pitfall.PitBoundsEmpty.emptyLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#emptyLocal(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.emptyLocal.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#emptyLocal(I)I" _root_.pitfall.PitBoundsEmpty.emptyLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#fillAndEnds(I)I" _root_.pitfall.PitBoundsEmpty.fillAndEnds _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#fillAndEnds(I)I" _root_.pitfall.PitBoundsEmpty.fillAndEnds _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#fillAndEnds(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.icmpne,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.fillAndEnds.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#fillAndEnds(I)I" _root_.pitfall.PitBoundsEmpty.fillAndEnds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#first([I)I" _root_.pitfall.PitBoundsEmpty.first _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#first([I)I" _root_.pitfall.PitBoundsEmpty.first _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#first([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.first.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#first([I)I" _root_.pitfall.PitBoundsEmpty.first [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#minOf([I)I" _root_.pitfall.PitBoundsEmpty.minOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#minOf([I)I" _root_.pitfall.PitBoundsEmpty.minOf _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#minOf([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.minOf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#minOf([I)I" _root_.pitfall.PitBoundsEmpty.minOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#storeAny([II)V" _root_.pitfall.PitBoundsEmpty.storeAny _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#storeAny([II)V" _root_.pitfall.PitBoundsEmpty.storeAny _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#storeAny([II)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.storeAny.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#storeAny([II)V" _root_.pitfall.PitBoundsEmpty.storeAny [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#sum([I)I" _root_.pitfall.PitBoundsEmpty.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsEmpty#sum([I)I" _root_.pitfall.PitBoundsEmpty.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsEmpty#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsEmpty.sum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsEmpty#sum([I)I" _root_.pitfall.PitBoundsEmpty.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
