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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0" ["pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0") "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0") "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I:0") "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0" ["pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0") "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0") "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V:0") "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0" ["pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0") "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0") "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#incrementAll([II)I:0") "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0" ["pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0") "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0") "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I:0") "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0" ["pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0") "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0") "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V:0") "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0" ["pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0") "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0") "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeForever([BI)V:0") "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0" ["pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0") "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I" (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0") "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I:0") "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.copyInto.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrow.copyInto.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.copyInto.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.fillUpTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrow.fillUpTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.fillUpTo.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.incrementAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrow.incrementAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.incrementAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.sumToBadIndex.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrow.sumToBadIndex.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.sumToBadIndex.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.writeForever.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrow.writeForever.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.writeForever.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.writeThenRead.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsWriteThenThrow.writeThenRead.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsWriteThenThrow.writeThenRead.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I" _root_.pitfall.PitBoundsWriteThenThrow.copyInto

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V" _root_.pitfall.PitBoundsWriteThenThrow.fillUpTo

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I" _root_.pitfall.PitBoundsWriteThenThrow.incrementAll

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I" _root_.pitfall.PitBoundsWriteThenThrow.sumToBadIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V" _root_.pitfall.PitBoundsWriteThenThrow.swapThenRead

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V" _root_.pitfall.PitBoundsWriteThenThrow.writeForever

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I" _root_.pitfall.PitBoundsWriteThenThrow.writeThenRead

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I" _root_.pitfall.PitBoundsWriteThenThrow.copyInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I" _root_.pitfall.PitBoundsWriteThenThrow.copyInto _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrow.copyInto.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#copyInto([I[I)I" _root_.pitfall.PitBoundsWriteThenThrow.copyInto [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V" _root_.pitfall.PitBoundsWriteThenThrow.fillUpTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V" _root_.pitfall.PitBoundsWriteThenThrow.fillUpTo _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrow.fillUpTo.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#fillUpTo([II)V" _root_.pitfall.PitBoundsWriteThenThrow.fillUpTo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I" _root_.pitfall.PitBoundsWriteThenThrow.incrementAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I" _root_.pitfall.PitBoundsWriteThenThrow.incrementAll _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrow.incrementAll.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#incrementAll([II)I" _root_.pitfall.PitBoundsWriteThenThrow.incrementAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I" _root_.pitfall.PitBoundsWriteThenThrow.sumToBadIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I" _root_.pitfall.PitBoundsWriteThenThrow.sumToBadIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrow.sumToBadIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#sumToBadIndex([II)I" _root_.pitfall.PitBoundsWriteThenThrow.sumToBadIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V" _root_.pitfall.PitBoundsWriteThenThrow.swapThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V" _root_.pitfall.PitBoundsWriteThenThrow.swapThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrow.swapThenRead.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#swapThenRead([III)V" _root_.pitfall.PitBoundsWriteThenThrow.swapThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V" _root_.pitfall.PitBoundsWriteThenThrow.writeForever _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V" _root_.pitfall.PitBoundsWriteThenThrow.writeForever _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.loop,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrow.writeForever.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeForever([BI)V" _root_.pitfall.PitBoundsWriteThenThrow.writeForever [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I" _root_.pitfall.PitBoundsWriteThenThrow.writeThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I" _root_.pitfall.PitBoundsWriteThenThrow.writeThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsWriteThenThrow.writeThenRead.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsWriteThenThrow#writeThenRead([II)I" _root_.pitfall.PitBoundsWriteThenThrow.writeThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
