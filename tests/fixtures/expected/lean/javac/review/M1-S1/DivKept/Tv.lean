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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#byOrHigh(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#byTwoPow32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#chainDiv(JJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#deadAfterLive(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#remTwoPow32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#sameTwice(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#twoDead(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#unusedQuotient(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DivKept#unusedRemainder(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#byOrHigh(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#byTwoPow32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#chainDiv(JJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#deadAfterLive(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#remTwoPow32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#sameTwice(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#twoDead(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#unusedQuotient(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DivKept#unusedRemainder(JJ)J"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J"

achates_tv_active_leaf "active:review.DivKept#byOrHigh(JJ)J:0" ["review.DivKept#byOrHigh(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0") "review.DivKept#byOrHigh(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J" (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J" (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J"

achates_tv_route_record _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0") "review.DivKept#byOrHigh(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byOrHigh(JJ)J:0") "review.DivKept#byOrHigh(JJ)J"

achates_tv_words _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_active_leaf "active:review.DivKept#byShiftedHigh(JJ)J:0" ["review.DivKept#byShiftedHigh(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0") "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J" (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J" (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_route_record _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0") "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byShiftedHigh(JJ)J:0") "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_words _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#byTwoPow32(J)J"

achates_tv_active_leaf "active:review.DivKept#byTwoPow32(J)J:0" ["review.DivKept#byTwoPow32(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0") "review.DivKept#byTwoPow32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#byTwoPow32(J)J") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#byTwoPow32(J)J" (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#byTwoPow32(J)J" (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#byTwoPow32(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#byTwoPow32(J)J"

achates_tv_route_record _root_.Ir.doc "review.DivKept#byTwoPow32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0") "review.DivKept#byTwoPow32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byTwoPow32(J)J:0") "review.DivKept#byTwoPow32(J)J"

achates_tv_words _root_.Ir.doc "review.DivKept#byTwoPow32(J)J"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_active_leaf "active:review.DivKept#byWidenedHigh(IJ)I:0" ["review.DivKept#byWidenedHigh(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0") "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I" (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I" (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_route_record _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0") "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#byWidenedHigh(IJ)I:0") "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_words _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#chainDiv(JJI)J"

achates_tv_active_leaf "active:review.DivKept#chainDiv(JJI)J:0" ["review.DivKept#chainDiv(JJI)J"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0") "review.DivKept#chainDiv(JJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#chainDiv(JJI)J") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#chainDiv(JJI)J" (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#chainDiv(JJI)J" (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#chainDiv(JJI)J"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#chainDiv(JJI)J"

achates_tv_route_record _root_.Ir.doc "review.DivKept#chainDiv(JJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0") "review.DivKept#chainDiv(JJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#chainDiv(JJI)J:0") "review.DivKept#chainDiv(JJI)J"

achates_tv_words _root_.Ir.doc "review.DivKept#chainDiv(JJI)J"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#deadAfterLive(III)I"

achates_tv_active_leaf "active:review.DivKept#deadAfterLive(III)I:0" ["review.DivKept#deadAfterLive(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0") "review.DivKept#deadAfterLive(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#deadAfterLive(III)I") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#deadAfterLive(III)I" (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#deadAfterLive(III)I" (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#deadAfterLive(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#deadAfterLive(III)I"

achates_tv_route_record _root_.Ir.doc "review.DivKept#deadAfterLive(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0") "review.DivKept#deadAfterLive(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#deadAfterLive(III)I:0") "review.DivKept#deadAfterLive(III)I"

achates_tv_words _root_.Ir.doc "review.DivKept#deadAfterLive(III)I"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_active_leaf "active:review.DivKept#remShiftedHigh(JJ)J:0" ["review.DivKept#remShiftedHigh(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0") "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J" (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J" (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_route_record _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0") "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remShiftedHigh(JJ)J:0") "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_words _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#remTwoPow32(J)J"

achates_tv_active_leaf "active:review.DivKept#remTwoPow32(J)J:0" ["review.DivKept#remTwoPow32(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0") "review.DivKept#remTwoPow32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#remTwoPow32(J)J") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#remTwoPow32(J)J" (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#remTwoPow32(J)J" (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#remTwoPow32(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#remTwoPow32(J)J"

achates_tv_route_record _root_.Ir.doc "review.DivKept#remTwoPow32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0") "review.DivKept#remTwoPow32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#remTwoPow32(J)J:0") "review.DivKept#remTwoPow32(J)J"

achates_tv_words _root_.Ir.doc "review.DivKept#remTwoPow32(J)J"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#sameTwice(II)I"

achates_tv_active_leaf "active:review.DivKept#sameTwice(II)I:0" ["review.DivKept#sameTwice(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0") "review.DivKept#sameTwice(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#sameTwice(II)I") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#sameTwice(II)I" (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#sameTwice(II)I" (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#sameTwice(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#sameTwice(II)I"

achates_tv_route_record _root_.Ir.doc "review.DivKept#sameTwice(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0") "review.DivKept#sameTwice(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#sameTwice(II)I:0") "review.DivKept#sameTwice(II)I"

achates_tv_words _root_.Ir.doc "review.DivKept#sameTwice(II)I"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#twoDead(III)I"

achates_tv_active_leaf "active:review.DivKept#twoDead(III)I:0" ["review.DivKept#twoDead(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#twoDead(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#twoDead(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#twoDead(III)I:0") "review.DivKept#twoDead(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#twoDead(III)I") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#twoDead(III)I" (achates_tv_active% "active:review.DivKept#twoDead(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#twoDead(III)I" (achates_tv_active% "active:review.DivKept#twoDead(III)I:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#twoDead(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#twoDead(III)I"

achates_tv_route_record _root_.Ir.doc "review.DivKept#twoDead(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0") "review.DivKept#twoDead(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#twoDead(III)I:0") "review.DivKept#twoDead(III)I"

achates_tv_words _root_.Ir.doc "review.DivKept#twoDead(III)I"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#unusedQuotient(II)I"

achates_tv_active_leaf "active:review.DivKept#unusedQuotient(II)I:0" ["review.DivKept#unusedQuotient(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0") "review.DivKept#unusedQuotient(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#unusedQuotient(II)I") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#unusedQuotient(II)I" (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#unusedQuotient(II)I" (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#unusedQuotient(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#unusedQuotient(II)I"

achates_tv_route_record _root_.Ir.doc "review.DivKept#unusedQuotient(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0") "review.DivKept#unusedQuotient(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedQuotient(II)I:0") "review.DivKept#unusedQuotient(II)I"

achates_tv_words _root_.Ir.doc "review.DivKept#unusedQuotient(II)I"

achates_tv_activation_root _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J"

achates_tv_active_leaf "active:review.DivKept#unusedRemainder(JJ)J:0" ["review.DivKept#unusedRemainder(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0") "review.DivKept#unusedRemainder(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J" (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J" (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0")

achates_tv_reads _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J"

achates_tv_route_record _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0") "review.DivKept#unusedRemainder(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DivKept#unusedRemainder(JJ)J:0") "review.DivKept#unusedRemainder(JJ)J"

achates_tv_words _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J" _root_.review.DivKept.byOrHigh

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J" _root_.review.DivKept.byShiftedHigh

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#byTwoPow32(J)J" _root_.review.DivKept.byTwoPow32

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I" _root_.review.DivKept.byWidenedHigh

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#chainDiv(JJI)J" _root_.review.DivKept.chainDiv

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#deadAfterLive(III)I" _root_.review.DivKept.deadAfterLive

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J" _root_.review.DivKept.remShiftedHigh

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#remTwoPow32(J)J" _root_.review.DivKept.remTwoPow32

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#sameTwice(II)I" _root_.review.DivKept.sameTwice

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#twoDead(III)I" _root_.review.DivKept.twoDead

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#unusedQuotient(II)I" _root_.review.DivKept.unusedQuotient

achates_tv_scalar_entry _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J" _root_.review.DivKept.unusedRemainder

-- tv-method: "review.DivKept#byOrHigh(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,op.lor,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem review.DivKept.byOrHigh.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#byOrHigh(JJ)J" _root_.review.DivKept.byOrHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#byShiftedHigh(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,op.lshl,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.DivKept.byShiftedHigh.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#byShiftedHigh(JJ)J" _root_.review.DivKept.byShiftedHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#byTwoPow32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem review.DivKept.byTwoPow32.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#byTwoPow32(J)J" _root_.review.DivKept.byTwoPow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#byWidenedHigh(IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.l2i,op.ldiv,op.lshl,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.DivKept.byWidenedHigh.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#byWidenedHigh(IJ)I" _root_.review.DivKept.byWidenedHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#chainDiv(JJI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.DivKept.chainDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#chainDiv(JJI)J" _root_.review.DivKept.chainDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#deadAfterLive(III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.DivKept.deadAfterLive.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#deadAfterLive(III)I" _root_.review.DivKept.deadAfterLive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#remShiftedHigh(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,op.lshl,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.DivKept.remShiftedHigh.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#remShiftedHigh(JJ)J" _root_.review.DivKept.remShiftedHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#remTwoPow32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem review.DivKept.remTwoPow32.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#remTwoPow32(J)J" _root_.review.DivKept.remTwoPow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#sameTwice(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.DivKept.sameTwice.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#sameTwice(II)I" _root_.review.DivKept.sameTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#twoDead(III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.DivKept.twoDead.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#twoDead(III)I" _root_.review.DivKept.twoDead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#unusedQuotient(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.DivKept.unusedQuotient.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#unusedQuotient(II)I" _root_.review.DivKept.unusedQuotient [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DivKept#unusedRemainder(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem review.DivKept.unusedRemainder.tv : _root_.Sem.tv _root_.Ir.doc "review.DivKept#unusedRemainder(JJ)J" _root_.review.DivKept.unusedRemainder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
