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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0" ["pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0") "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0") "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V:0") "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0" ["pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0") "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0") "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#firstPlusLast([I)I:0") "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0" ["pitfall.PitBoundsLastValidKt#guardedLast([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0") "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0") "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#guardedLast([II)I:0") "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0" ["pitfall.PitBoundsLastValidKt#incLast([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0") "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0") "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#incLast([I)V:0") "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#last([I)I:0" ["pitfall.PitBoundsLastValidKt#last([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0") "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0") "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#last([I)I:0") "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0" ["pitfall.PitBoundsLastValidKt#lastLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0") "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0") "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastLong([J)J:0") "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0" ["pitfall.PitBoundsLastValidKt#lastOr([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0") "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0") "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#lastOr([II)I:0") "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0" ["pitfall.PitBoundsLastValidKt#setLast([II)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0") "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0") "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLast([II)V:0") "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0" ["pitfall.PitBoundsLastValidKt#setLastByte([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0") "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0") "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#setLastByte([BI)V:0") "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0" ["pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0") "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I" (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0") "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLastValidKt#sumFromEnd([I)I:0") "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLastValidKt.sumFromEnd.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsLastValidKt.sumFromEnd.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLastValidKt.sumFromEnd.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V" _root_.pitfall.PitBoundsLastValidKt.copyFirstToLast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I" _root_.pitfall.PitBoundsLastValidKt.firstPlusLast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I" _root_.pitfall.PitBoundsLastValidKt.guardedLast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V" _root_.pitfall.PitBoundsLastValidKt.incLast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I" _root_.pitfall.PitBoundsLastValidKt.last

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J" _root_.pitfall.PitBoundsLastValidKt.lastLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I" _root_.pitfall.PitBoundsLastValidKt.lastOr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V" _root_.pitfall.PitBoundsLastValidKt.setLast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V" _root_.pitfall.PitBoundsLastValidKt.setLastByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I" _root_.pitfall.PitBoundsLastValidKt.sumFromEnd

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V" _root_.pitfall.PitBoundsLastValidKt.copyFirstToLast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V" _root_.pitfall.PitBoundsLastValidKt.copyFirstToLast _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.copyFirstToLast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#copyFirstToLast([I)V" _root_.pitfall.PitBoundsLastValidKt.copyFirstToLast [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I" _root_.pitfall.PitBoundsLastValidKt.firstPlusLast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I" _root_.pitfall.PitBoundsLastValidKt.firstPlusLast _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.firstPlusLast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#firstPlusLast([I)I" _root_.pitfall.PitBoundsLastValidKt.firstPlusLast [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#guardedLast([II)I" _root_.pitfall.PitBoundsLastValidKt.guardedLast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#guardedLast([II)I" _root_.pitfall.PitBoundsLastValidKt.guardedLast _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#guardedLast([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.icmpne,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.guardedLast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#guardedLast([II)I" _root_.pitfall.PitBoundsLastValidKt.guardedLast [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#incLast([I)V" _root_.pitfall.PitBoundsLastValidKt.incLast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#incLast([I)V" _root_.pitfall.PitBoundsLastValidKt.incLast _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#incLast([I)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.incLast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#incLast([I)V" _root_.pitfall.PitBoundsLastValidKt.incLast [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#last([I)I" _root_.pitfall.PitBoundsLastValidKt.last _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#last([I)I" _root_.pitfall.PitBoundsLastValidKt.last _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#last([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.last.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#last([I)I" _root_.pitfall.PitBoundsLastValidKt.last [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#lastLong([J)J" _root_.pitfall.PitBoundsLastValidKt.lastLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#lastLong([J)J" _root_.pitfall.PitBoundsLastValidKt.lastLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#lastLong([J)J"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.lastLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastLong([J)J" _root_.pitfall.PitBoundsLastValidKt.lastLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#lastOr([II)I" _root_.pitfall.PitBoundsLastValidKt.lastOr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#lastOr([II)I" _root_.pitfall.PitBoundsLastValidKt.lastOr _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#lastOr([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.icmpne,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.lastOr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#lastOr([II)I" _root_.pitfall.PitBoundsLastValidKt.lastOr [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#setLast([II)V" _root_.pitfall.PitBoundsLastValidKt.setLast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#setLast([II)V" _root_.pitfall.PitBoundsLastValidKt.setLast _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#setLast([II)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.setLast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLast([II)V" _root_.pitfall.PitBoundsLastValidKt.setLast [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#setLastByte([BI)V" _root_.pitfall.PitBoundsLastValidKt.setLastByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#setLastByte([BI)V" _root_.pitfall.PitBoundsLastValidKt.setLastByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#setLastByte([BI)V"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.isub,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.setLastByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#setLastByte([BI)V" _root_.pitfall.PitBoundsLastValidKt.setLastByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I" _root_.pitfall.PitBoundsLastValidKt.sumFromEnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I" _root_.pitfall.PitBoundsLastValidKt.sumFromEnd _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLastValidKt.sumFromEnd.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLastValidKt#sumFromEnd([I)I" _root_.pitfall.PitBoundsLastValidKt.sumFromEnd [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
