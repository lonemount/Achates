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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0" ["pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0") "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0") "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I:0") "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0" ["pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0") "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0") "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V:0") "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0" ["pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0" ["pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0" ["pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0") "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0") "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V:0") "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0" ["pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0") "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0") "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V:0") "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0" ["pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I:0") "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.copyInto.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrowKt.copyInto.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.copyInto.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.fillUpTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrowKt.fillUpTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.fillUpTo.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.incrementAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrowKt.incrementAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.incrementAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.sumToBadIndex.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrowKt.sumToBadIndex.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.sumToBadIndex.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.writeForever.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrowKt.writeForever.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.writeForever.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.writeThenRead.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrowKt.writeThenRead.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrowKt.writeThenRead.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I" _root_.pitfall.PitBoundsWriteThenThrowKt.copyInto

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V" _root_.pitfall.PitBoundsWriteThenThrowKt.fillUpTo

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.incrementAll

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.sumToBadIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V" _root_.pitfall.PitBoundsWriteThenThrowKt.swapThenRead

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V" _root_.pitfall.PitBoundsWriteThenThrowKt.writeForever

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.writeThenRead

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I" _root_.pitfall.PitBoundsWriteThenThrowKt.copyInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I" _root_.pitfall.PitBoundsWriteThenThrowKt.copyInto _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrowKt.copyInto.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#copyInto([I[I)I" _root_.pitfall.PitBoundsWriteThenThrowKt.copyInto [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V" _root_.pitfall.PitBoundsWriteThenThrowKt.fillUpTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V" _root_.pitfall.PitBoundsWriteThenThrowKt.fillUpTo _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrowKt.fillUpTo.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#fillUpTo([II)V" _root_.pitfall.PitBoundsWriteThenThrowKt.fillUpTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.incrementAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.incrementAll _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrowKt.incrementAll.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#incrementAll([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.incrementAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.sumToBadIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.sumToBadIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrowKt.sumToBadIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#sumToBadIndex([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.sumToBadIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V" _root_.pitfall.PitBoundsWriteThenThrowKt.swapThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V" _root_.pitfall.PitBoundsWriteThenThrowKt.swapThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrowKt.swapThenRead.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#swapThenRead([III)V" _root_.pitfall.PitBoundsWriteThenThrowKt.swapThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V" _root_.pitfall.PitBoundsWriteThenThrowKt.writeForever _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V" _root_.pitfall.PitBoundsWriteThenThrowKt.writeForever _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.loop,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrowKt.writeForever.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeForever([BI)V" _root_.pitfall.PitBoundsWriteThenThrowKt.writeForever [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.writeThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.writeThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrowKt.writeThenRead.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrowKt#writeThenRead([II)I" _root_.pitfall.PitBoundsWriteThenThrowKt.writeThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
