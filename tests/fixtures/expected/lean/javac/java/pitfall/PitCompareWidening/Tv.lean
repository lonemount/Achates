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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0" ["pitfall.PitCompareWidening#eqNarrow(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0") "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0") "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqNarrow(IJ)Z:0") "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0" ["pitfall.PitCompareWidening#eqWiden(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0") "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0") "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#eqWiden(IJ)Z:0") "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#fitsInt(J)Z:0" ["pitfall.PitCompareWidening#fitsInt(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0") "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0") "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#fitsInt(J)Z:0") "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0" ["pitfall.PitCompareWidening#ltNarrow(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0") "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0") "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltNarrow(IJ)Z:0") "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0" ["pitfall.PitCompareWidening#ltWiden(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0") "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0") "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#ltWiden(IJ)Z:0") "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0" ["pitfall.PitCompareWidening#negIsHigh(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0") "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0") "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#negIsHigh(I)Z:0") "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#order(IJ)I:0" ["pitfall.PitCompareWidening#order(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0") "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I" (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I" (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0") "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#order(IJ)I:0") "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0" ["pitfall.PitCompareWidening#sumNarrow(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0") "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0") "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrow(II)Z:0") "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0" ["pitfall.PitCompareWidening#sumNarrowLong(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0") "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0") "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumNarrowLong(II)Z:0") "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#sumWide(II)Z:0" ["pitfall.PitCompareWidening#sumWide(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0") "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0") "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#sumWide(II)Z:0") "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0" ["pitfall.PitCompareWidening#unsignedEq(IJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0") "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z" (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0") "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareWidening#unsignedEq(IJ)Z:0") "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z" _root_.pitfall.PitCompareWidening.eqNarrow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z" _root_.pitfall.PitCompareWidening.eqWiden

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z" _root_.pitfall.PitCompareWidening.fitsInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z" _root_.pitfall.PitCompareWidening.ltNarrow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z" _root_.pitfall.PitCompareWidening.ltWiden

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z" _root_.pitfall.PitCompareWidening.negIsHigh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I" _root_.pitfall.PitCompareWidening.order

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z" _root_.pitfall.PitCompareWidening.sumNarrow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z" _root_.pitfall.PitCompareWidening.sumNarrowLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z" _root_.pitfall.PitCompareWidening.sumWide

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z" _root_.pitfall.PitCompareWidening.unsignedEq

-- tv-method: "pitfall.PitCompareWidening#eqNarrow(IJ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.l2i,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.eqNarrow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#eqNarrow(IJ)Z" _root_.pitfall.PitCompareWidening.eqNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#eqWiden(IJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpne,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.eqWiden.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#eqWiden(IJ)Z" _root_.pitfall.PitCompareWidening.eqWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#fitsInt(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpne,op.l2i,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.fitsInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#fitsInt(J)Z" _root_.pitfall.PitCompareWidening.fitsInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#ltNarrow(IJ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.l2i,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.ltNarrow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#ltNarrow(IJ)Z" _root_.pitfall.PitCompareWidening.ltNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#ltWiden(IJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.ltWiden.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#ltWiden(IJ)Z" _root_.pitfall.PitCompareWidening.ltWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#negIsHigh(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpgt,op.icmplt,op.land,op.lcmp,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.negIsHigh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#negIsHigh(I)Z" _root_.pitfall.PitCompareWidening.negIsHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#order(IJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpgt,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitCompareWidening.order.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#order(IJ)I" _root_.pitfall.PitCompareWidening.order [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#sumNarrow(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.sumNarrow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrow(II)Z" _root_.pitfall.PitCompareWidening.sumNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#sumNarrowLong(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmple,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.sumNarrowLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#sumNarrowLong(II)Z" _root_.pitfall.PitCompareWidening.sumNarrowLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#sumWide(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmple,op.ladd,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.sumWide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#sumWide(II)Z" _root_.pitfall.PitCompareWidening.sumWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareWidening#unsignedEq(IJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpne,op.land,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareWidening.unsignedEq.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareWidening#unsignedEq(IJ)Z" _root_.pitfall.PitCompareWidening.unsignedEq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
