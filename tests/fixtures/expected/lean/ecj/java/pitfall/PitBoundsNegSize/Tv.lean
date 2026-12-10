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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#fill(I)I:0" ["pitfall.PitBoundsNegSize#fill(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0") "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0") "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#fill(I)I:0") "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#minusOneConst()I:0" ["pitfall.PitBoundsNegSize#minusOneConst()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0") "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0") "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#minusOneConst()I:0") "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0" ["pitfall.PitBoundsNegSize#negThenCatchless(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0") "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0") "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#negThenCatchless(I)I:0") "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#shrink([I)I:0" ["pitfall.PitBoundsNegSize#shrink([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0") "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0") "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#shrink([I)I:0") "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0" ["pitfall.PitBoundsNegSize#sizeFromByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0") "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0") "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromByte(B)I:0") "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0" ["pitfall.PitBoundsNegSize#sizeFromChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0") "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0") "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromChar(C)I:0") "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0" ["pitfall.PitBoundsNegSize#sizeFromDiff(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0") "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0") "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromDiff(II)I:0") "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0" ["pitfall.PitBoundsNegSize#sizeFromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0") "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0") "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromLong(J)I:0") "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0" ["pitfall.PitBoundsNegSize#sizeFromShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0") "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0") "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeFromShort(S)I:0") "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0" ["pitfall.PitBoundsNegSize#sizeOverflow(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0") "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0") "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflow(I)I:0") "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0" ["pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0") "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I" (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0") "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsNegSize#sizeOverflowByte(I)I:0") "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsNegSize.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsNegSize.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsNegSize.fill.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I" _root_.pitfall.PitBoundsNegSize.fill

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I" _root_.pitfall.PitBoundsNegSize.minusOneConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I" _root_.pitfall.PitBoundsNegSize.negThenCatchless

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I" _root_.pitfall.PitBoundsNegSize.shrink

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I" _root_.pitfall.PitBoundsNegSize.sizeFromByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I" _root_.pitfall.PitBoundsNegSize.sizeFromChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I" _root_.pitfall.PitBoundsNegSize.sizeFromDiff

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I" _root_.pitfall.PitBoundsNegSize.sizeFromLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I" _root_.pitfall.PitBoundsNegSize.sizeFromShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I" _root_.pitfall.PitBoundsNegSize.sizeOverflow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I" _root_.pitfall.PitBoundsNegSize.sizeOverflowByte

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#fill(I)I" _root_.pitfall.PitBoundsNegSize.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#fill(I)I" _root_.pitfall.PitBoundsNegSize.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#fill(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.fill.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#fill(I)I" _root_.pitfall.PitBoundsNegSize.fill [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#minusOneConst()I" _root_.pitfall.PitBoundsNegSize.minusOneConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#minusOneConst()I" _root_.pitfall.PitBoundsNegSize.minusOneConst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#minusOneConst()I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.minusOneConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#minusOneConst()I" _root_.pitfall.PitBoundsNegSize.minusOneConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#negThenCatchless(I)I" _root_.pitfall.PitBoundsNegSize.negThenCatchless _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#negThenCatchless(I)I" _root_.pitfall.PitBoundsNegSize.negThenCatchless _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#negThenCatchless(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.negThenCatchless.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#negThenCatchless(I)I" _root_.pitfall.PitBoundsNegSize.negThenCatchless [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#shrink([I)I" _root_.pitfall.PitBoundsNegSize.shrink _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#shrink([I)I" _root_.pitfall.PitBoundsNegSize.shrink _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#shrink([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.isub,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.shrink.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#shrink([I)I" _root_.pitfall.PitBoundsNegSize.shrink [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromByte(B)I" _root_.pitfall.PitBoundsNegSize.sizeFromByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromByte(B)I" _root_.pitfall.PitBoundsNegSize.sizeFromByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#sizeFromByte(B)I"
-- tv-kinds: expr.alen,expr.conv,expr.load,expr.newarray,op.ofByte,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.sizeFromByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromByte(B)I" _root_.pitfall.PitBoundsNegSize.sizeFromByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromChar(C)I" _root_.pitfall.PitBoundsNegSize.sizeFromChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromChar(C)I" _root_.pitfall.PitBoundsNegSize.sizeFromChar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#sizeFromChar(C)I"
-- tv-kinds: expr.alen,expr.conv,expr.load,expr.newarray,op.ofChar,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.sizeFromChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromChar(C)I" _root_.pitfall.PitBoundsNegSize.sizeFromChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromDiff(II)I" _root_.pitfall.PitBoundsNegSize.sizeFromDiff _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromDiff(II)I" _root_.pitfall.PitBoundsNegSize.sizeFromDiff _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#sizeFromDiff(II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,expr.newarray,op.isub,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.sizeFromDiff.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromDiff(II)I" _root_.pitfall.PitBoundsNegSize.sizeFromDiff [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromLong(J)I" _root_.pitfall.PitBoundsNegSize.sizeFromLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromLong(J)I" _root_.pitfall.PitBoundsNegSize.sizeFromLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#sizeFromLong(J)I"
-- tv-kinds: expr.alen,expr.conv,expr.load,expr.newarray,op.l2i,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.sizeFromLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromLong(J)I" _root_.pitfall.PitBoundsNegSize.sizeFromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromShort(S)I" _root_.pitfall.PitBoundsNegSize.sizeFromShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeFromShort(S)I" _root_.pitfall.PitBoundsNegSize.sizeFromShort _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#sizeFromShort(S)I"
-- tv-kinds: expr.alen,expr.conv,expr.load,expr.newarray,op.ofShort,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.J,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.sizeFromShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeFromShort(S)I" _root_.pitfall.PitBoundsNegSize.sizeFromShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeOverflow(I)I" _root_.pitfall.PitBoundsNegSize.sizeOverflow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeOverflow(I)I" _root_.pitfall.PitBoundsNegSize.sizeOverflow _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#sizeOverflow(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.imul,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.sizeOverflow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflow(I)I" _root_.pitfall.PitBoundsNegSize.sizeOverflow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I" _root_.pitfall.PitBoundsNegSize.sizeOverflowByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I" _root_.pitfall.PitBoundsNegSize.sizeOverflowByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.imul,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsNegSize.sizeOverflowByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsNegSize#sizeOverflowByte(I)I" _root_.pitfall.PitBoundsNegSize.sizeOverflowByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
