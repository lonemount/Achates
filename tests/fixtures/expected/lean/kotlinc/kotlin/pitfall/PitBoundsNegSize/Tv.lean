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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0" ["pitfall.PitBoundsNegSizeKt#fill(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0") "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0") "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#fill(I)I:0") "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0" ["pitfall.PitBoundsNegSizeKt#minusOneConst()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0") "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0") "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#minusOneConst()I:0") "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0" ["pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0") "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0") "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I:0") "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0" ["pitfall.PitBoundsNegSizeKt#shrink([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0") "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0") "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#shrink([I)I:0") "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0" ["pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0" ["pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0" ["pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0" ["pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0" ["pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I:0") "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0" ["pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0") "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0") "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I:0") "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0" ["pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0") "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0") "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I:0") "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsNegSizeKt.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsNegSizeKt.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsNegSizeKt.fill.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I" _root_.pitfall.PitBoundsNegSizeKt.fill

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I" _root_.pitfall.PitBoundsNegSizeKt.minusOneConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I" _root_.pitfall.PitBoundsNegSizeKt.negThenCatchless

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I" _root_.pitfall.PitBoundsNegSizeKt.shrink

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromDiff

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I" _root_.pitfall.PitBoundsNegSizeKt.sizeOverflow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I" _root_.pitfall.PitBoundsNegSizeKt.sizeOverflowByte

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#fill(I)I" _root_.pitfall.PitBoundsNegSizeKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#fill(I)I" _root_.pitfall.PitBoundsNegSizeKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#fill(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#fill(I)I" _root_.pitfall.PitBoundsNegSizeKt.fill [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#minusOneConst()I" _root_.pitfall.PitBoundsNegSizeKt.minusOneConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#minusOneConst()I" _root_.pitfall.PitBoundsNegSizeKt.minusOneConst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#minusOneConst()I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.minusOneConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#minusOneConst()I" _root_.pitfall.PitBoundsNegSizeKt.minusOneConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I" _root_.pitfall.PitBoundsNegSizeKt.negThenCatchless _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I" _root_.pitfall.PitBoundsNegSizeKt.negThenCatchless _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.negThenCatchless.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#negThenCatchless(I)I" _root_.pitfall.PitBoundsNegSizeKt.negThenCatchless [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#shrink([I)I" _root_.pitfall.PitBoundsNegSizeKt.shrink _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#shrink([I)I" _root_.pitfall.PitBoundsNegSizeKt.shrink _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#shrink([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.isub,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.shrink.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#shrink([I)I" _root_.pitfall.PitBoundsNegSizeKt.shrink [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I"
-- tv-kinds: expr.alen,expr.conv,expr.load,expr.newarray,op.ofByte,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.sizeFromByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromByte(B)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromChar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I"
-- tv-kinds: expr.alen,expr.conv,expr.load,expr.newarray,op.ofChar,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.sizeFromChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromChar(C)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromDiff _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromDiff _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,expr.newarray,op.isub,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.sizeFromDiff.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromDiff(II)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromDiff [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I"
-- tv-kinds: expr.alen,expr.conv,expr.load,expr.newarray,op.l2i,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.sizeFromLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromLong(J)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromShort _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I"
-- tv-kinds: expr.alen,expr.conv,expr.load,expr.newarray,op.ofShort,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.J,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.sizeFromShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeFromShort(S)I" _root_.pitfall.PitBoundsNegSizeKt.sizeFromShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I" _root_.pitfall.PitBoundsNegSizeKt.sizeOverflow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I" _root_.pitfall.PitBoundsNegSizeKt.sizeOverflow _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.imul,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.sizeOverflow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflow(I)I" _root_.pitfall.PitBoundsNegSizeKt.sizeOverflow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I" _root_.pitfall.PitBoundsNegSizeKt.sizeOverflowByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I" _root_.pitfall.PitBoundsNegSizeKt.sizeOverflowByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.imul,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSizeKt.sizeOverflowByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSizeKt#sizeOverflowByte(I)I" _root_.pitfall.PitBoundsNegSizeKt.sizeOverflowByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
