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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0" ["pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0") "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0") "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqNarrow(IJ)Z:0") "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0" ["pitfall.PitCompareWideningKt#eqWiden(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0") "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0") "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#eqWiden(IJ)Z:0") "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0" ["pitfall.PitCompareWideningKt#fitsInt(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0") "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0") "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#fitsInt(J)Z:0") "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0" ["pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0") "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0") "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltNarrow(IJ)Z:0") "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0" ["pitfall.PitCompareWideningKt#ltWiden(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0") "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0") "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#ltWiden(IJ)Z:0") "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0" ["pitfall.PitCompareWideningKt#negIsHigh(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0") "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0") "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#negIsHigh(I)Z:0") "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#order(IJ)I:0" ["pitfall.PitCompareWideningKt#order(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0") "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I" (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I" (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0") "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#order(IJ)I:0") "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0" ["pitfall.PitCompareWideningKt#sumNarrow(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0") "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0") "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrow(II)Z:0") "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0" ["pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0") "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0") "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumNarrowLong(II)Z:0") "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0" ["pitfall.PitCompareWideningKt#sumWide(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0") "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0") "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#sumWide(II)Z:0") "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0" ["pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0") "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0") "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWideningKt#unsignedEq(IJ)Z:0") "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z" _root_.pitfall.PitCompareWideningKt.eqNarrow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z" _root_.pitfall.PitCompareWideningKt.eqWiden

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z" _root_.pitfall.PitCompareWideningKt.fitsInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z" _root_.pitfall.PitCompareWideningKt.ltNarrow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z" _root_.pitfall.PitCompareWideningKt.ltWiden

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z" _root_.pitfall.PitCompareWideningKt.negIsHigh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I" _root_.pitfall.PitCompareWideningKt.order

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z" _root_.pitfall.PitCompareWideningKt.sumNarrow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z" _root_.pitfall.PitCompareWideningKt.sumNarrowLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z" _root_.pitfall.PitCompareWideningKt.sumWide

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z" _root_.pitfall.PitCompareWideningKt.unsignedEq

-- tv-method: "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.l2i,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.eqNarrow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#eqNarrow(IJ)Z" _root_.pitfall.PitCompareWideningKt.eqNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#eqWiden(IJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpne,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.eqWiden.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#eqWiden(IJ)Z" _root_.pitfall.PitCompareWideningKt.eqWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#fitsInt(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpne,op.l2i,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.fitsInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#fitsInt(J)Z" _root_.pitfall.PitCompareWideningKt.fitsInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.l2i,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.ltNarrow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#ltNarrow(IJ)Z" _root_.pitfall.PitCompareWideningKt.ltNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#ltWiden(IJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.ltWiden.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#ltWiden(IJ)Z" _root_.pitfall.PitCompareWideningKt.ltWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#negIsHigh(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpgt,op.icmplt,op.land,op.lcmp,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.negIsHigh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#negIsHigh(I)Z" _root_.pitfall.PitCompareWideningKt.negIsHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#order(IJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpgt,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.order.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#order(IJ)I" _root_.pitfall.PitCompareWideningKt.order [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#sumNarrow(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.sumNarrow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrow(II)Z" _root_.pitfall.PitCompareWideningKt.sumNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmple,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.sumNarrowLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#sumNarrowLong(II)Z" _root_.pitfall.PitCompareWideningKt.sumNarrowLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#sumWide(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmple,op.ladd,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.sumWide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#sumWide(II)Z" _root_.pitfall.PitCompareWideningKt.sumWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpne,op.land,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWideningKt.unsignedEq.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWideningKt#unsignedEq(IJ)Z" _root_.pitfall.PitCompareWideningKt.unsignedEq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
