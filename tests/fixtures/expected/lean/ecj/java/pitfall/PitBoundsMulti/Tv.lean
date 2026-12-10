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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMulti#bytes3(III)I:0" ["pitfall.PitBoundsMulti#bytes3(III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0") "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0") "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#bytes3(III)I:0") "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMulti#dims2(II)I:0" ["pitfall.PitBoundsMulti#dims2(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0") "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0") "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims2(II)I:0") "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMulti#dims3(III)I:0" ["pitfall.PitBoundsMulti#dims3(III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0") "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0") "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#dims3(III)I:0") "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMulti#fillSum(II)I:0" ["pitfall.PitBoundsMulti#fillSum(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0") "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0") "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#fillSum(II)I:0") "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMulti#inner(II)I:0" ["pitfall.PitBoundsMulti#inner(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0") "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0") "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#inner(II)I:0") "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0" ["pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0") "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0") "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negInnerZeroOuter(I)I:0") "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMulti#negMiddle(II)I:0" ["pitfall.PitBoundsMulti#negMiddle(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0") "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0") "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#negMiddle(II)I:0") "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMulti#read(IIII)I:0" ["pitfall.PitBoundsMulti#read(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0") "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I" (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0") "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMulti#read(IIII)I:0") "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsMulti.fillSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsMulti.fillSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsMulti.fillSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsMulti.fillSum.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsMulti.fillSum.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsMulti.fillSum.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I" _root_.pitfall.PitBoundsMulti.bytes3

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I" _root_.pitfall.PitBoundsMulti.dims2

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I" _root_.pitfall.PitBoundsMulti.dims3

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I" _root_.pitfall.PitBoundsMulti.fillSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I" _root_.pitfall.PitBoundsMulti.inner

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I" _root_.pitfall.PitBoundsMulti.negInnerZeroOuter

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I" _root_.pitfall.PitBoundsMulti.negMiddle

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I" _root_.pitfall.PitBoundsMulti.read

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#bytes3(III)I" _root_.pitfall.PitBoundsMulti.bytes3 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#bytes3(III)I" _root_.pitfall.PitBoundsMulti.bytes3 _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMulti#bytes3(III)I"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,expr.multianewarray,op.icmpne,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMulti.bytes3.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMulti#bytes3(III)I" _root_.pitfall.PitBoundsMulti.bytes3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#dims2(II)I" _root_.pitfall.PitBoundsMulti.dims2 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#dims2(II)I" _root_.pitfall.PitBoundsMulti.dims2 _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMulti#dims2(II)I"
-- tv-kinds: expr.alen,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMulti.dims2.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMulti#dims2(II)I" _root_.pitfall.PitBoundsMulti.dims2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#dims3(III)I" _root_.pitfall.PitBoundsMulti.dims3 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#dims3(III)I" _root_.pitfall.PitBoundsMulti.dims3 _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMulti#dims3(III)I"
-- tv-kinds: expr.alen,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMulti.dims3.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMulti#dims3(III)I" _root_.pitfall.PitBoundsMulti.dims3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#fillSum(II)I" _root_.pitfall.PitBoundsMulti.fillSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#fillSum(II)I" _root_.pitfall.PitBoundsMulti.fillSum _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMulti#fillSum(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMulti.fillSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMulti#fillSum(II)I" _root_.pitfall.PitBoundsMulti.fillSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#inner(II)I" _root_.pitfall.PitBoundsMulti.inner _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#inner(II)I" _root_.pitfall.PitBoundsMulti.inner _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMulti#inner(II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,expr.multianewarray,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMulti.inner.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMulti#inner(II)I" _root_.pitfall.PitBoundsMulti.inner [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I" _root_.pitfall.PitBoundsMulti.negInnerZeroOuter _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I" _root_.pitfall.PitBoundsMulti.negInnerZeroOuter _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMulti.negInnerZeroOuter.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMulti#negInnerZeroOuter(I)I" _root_.pitfall.PitBoundsMulti.negInnerZeroOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#negMiddle(II)I" _root_.pitfall.PitBoundsMulti.negMiddle _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#negMiddle(II)I" _root_.pitfall.PitBoundsMulti.negMiddle _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMulti#negMiddle(II)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMulti.negMiddle.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMulti#negMiddle(II)I" _root_.pitfall.PitBoundsMulti.negMiddle [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#read(IIII)I" _root_.pitfall.PitBoundsMulti.read _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMulti#read(IIII)I" _root_.pitfall.PitBoundsMulti.read _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMulti#read(IIII)I"
-- tv-kinds: expr.load,expr.multianewarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMulti.read.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMulti#read(IIII)I" _root_.pitfall.PitBoundsMulti.read [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
