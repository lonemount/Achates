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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#callsALoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#convLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#countTo(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#divideBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#mutualA(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#mutualB(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#mutualC(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#mutualD(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.D2Shapes#nonZero(I)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#callsALoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#convLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#countTo(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#divideBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#mutualA(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#mutualB(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#mutualC(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#mutualD(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.D2Shapes#nonZero(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I" "review.D2Shapes#nonZero(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I" "review.D2Shapes#boolDivisorLoop(II)I" "review.D2Shapes#nonZero(I)Z"

achates_tv_active_leaf "active:review.D2Shapes#boolDivisorLoop(II)I:0" ["review.D2Shapes#boolDivisorLoop(II)I", "review.D2Shapes#nonZero(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") "review.D2Shapes#nonZero(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#nonZero(I)Z") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I" (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I" (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#nonZero(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") "review.D2Shapes#nonZero(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#boolDivisorLoop(II)I:0") "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I" "review.D2Shapes#divideBy(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I" "review.D2Shapes#calleeDividesLoop(II)I" "review.D2Shapes#divideBy(I)I"

achates_tv_active_leaf "active:review.D2Shapes#calleeDividesLoop(II)I:0" ["review.D2Shapes#calleeDividesLoop(II)I", "review.D2Shapes#divideBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") "review.D2Shapes#divideBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#divideBy(I)I") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I" (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I" (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#divideBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") "review.D2Shapes#divideBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#calleeDividesLoop(II)I:0") "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#callsALoop(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.D2Shapes#callsALoop(II)I" "review.D2Shapes#countTo(II)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#callsALoop(II)I" "review.D2Shapes#callsALoop(II)I" "review.D2Shapes#countTo(II)I"

achates_tv_active_leaf "active:review.D2Shapes#callsALoop(II)I:0" ["review.D2Shapes#callsALoop(II)I", "review.D2Shapes#countTo(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") "review.D2Shapes#callsALoop(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") "review.D2Shapes#countTo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#callsALoop(II)I") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#countTo(II)I") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#callsALoop(II)I" (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#callsALoop(II)I" (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#callsALoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#callsALoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#callsALoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#countTo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") "review.D2Shapes#callsALoop(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") "review.D2Shapes#countTo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#callsALoop(II)I:0") "review.D2Shapes#callsALoop(II)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#callsALoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#convLoop(II)I"

achates_tv_active_leaf "active:review.D2Shapes#convLoop(II)I:0" ["review.D2Shapes#convLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0") "review.D2Shapes#convLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#convLoop(II)I") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#convLoop(II)I" (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#convLoop(II)I" (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#convLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#convLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#convLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0") "review.D2Shapes#convLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#convLoop(II)I:0") "review.D2Shapes#convLoop(II)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#convLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#countTo(II)I"

achates_tv_active_leaf "active:review.D2Shapes#countTo(II)I:0" ["review.D2Shapes#countTo(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0") "review.D2Shapes#countTo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#countTo(II)I") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#countTo(II)I" (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#countTo(II)I" (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#countTo(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#countTo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0") "review.D2Shapes#countTo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#countTo(II)I:0") "review.D2Shapes#countTo(II)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#countTo(II)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#divideBy(I)I"

achates_tv_active_leaf "active:review.D2Shapes#divideBy(I)I:0" ["review.D2Shapes#divideBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0") "review.D2Shapes#divideBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#divideBy(I)I") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#divideBy(I)I" (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#divideBy(I)I" (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#divideBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#divideBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0") "review.D2Shapes#divideBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#divideBy(I)I:0") "review.D2Shapes#divideBy(I)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#divideBy(I)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_active_leaf "active:review.D2Shapes#hashSwitchLoop(II)I:0" ["review.D2Shapes#hashSwitchLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0") "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I" (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I" (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0") "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#hashSwitchLoop(II)I:0") "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_active_leaf "active:review.D2Shapes#mulConstDivisorLoop(II)I:0" ["review.D2Shapes#mulConstDivisorLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0") "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I" (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I" (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0") "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mulConstDivisorLoop(II)I:0") "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I"

achates_tv_activation_edge _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I" "review.D2Shapes#mutualB(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I" "review.D2Shapes#mutualA(IJ)I" "review.D2Shapes#mutualB(IJ)I"

achates_tv_activation_edge _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I" "review.D2Shapes#mutualC(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I" "review.D2Shapes#mutualB(IJ)I" "review.D2Shapes#mutualC(IJ)I"

achates_tv_activation_edge _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I" "review.D2Shapes#mutualD(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I" "review.D2Shapes#mutualC(IJ)I" "review.D2Shapes#mutualD(IJ)I"

achates_tv_active_leaf "active:review.D2Shapes#mutualA(IJ)I:0" ["review.D2Shapes#mutualA(IJ)I", "review.D2Shapes#mutualB(IJ)I", "review.D2Shapes#mutualC(IJ)I", "review.D2Shapes#mutualD(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") 2

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualA(IJ)I"

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualB(IJ)I"

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualC(IJ)I"

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualD(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I" (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I" (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualA(IJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualB(IJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualC(IJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualD(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualA(IJ)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I" "review.D2Shapes#mutualB(IJ)I" "review.D2Shapes#mutualC(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I" "review.D2Shapes#mutualC(IJ)I" "review.D2Shapes#mutualD(IJ)I"

achates_tv_activation_edge _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I" "review.D2Shapes#mutualA(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I" "review.D2Shapes#mutualD(IJ)I" "review.D2Shapes#mutualA(IJ)I"

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I" (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I" (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualB(IJ)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I" "review.D2Shapes#mutualC(IJ)I" "review.D2Shapes#mutualD(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I" "review.D2Shapes#mutualD(IJ)I" "review.D2Shapes#mutualA(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I" "review.D2Shapes#mutualA(IJ)I" "review.D2Shapes#mutualB(IJ)I"

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I" (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I" (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualC(IJ)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I" "review.D2Shapes#mutualD(IJ)I" "review.D2Shapes#mutualA(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I" "review.D2Shapes#mutualA(IJ)I" "review.D2Shapes#mutualB(IJ)I"

achates_tv_activation_reach _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I" "review.D2Shapes#mutualB(IJ)I" "review.D2Shapes#mutualC(IJ)I"

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I" (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I" (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#mutualA(IJ)I:0") "review.D2Shapes#mutualD(IJ)I"

achates_tv_words _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_active_leaf "active:review.D2Shapes#negLongShiftLoop(JI)J:0" ["review.D2Shapes#negLongShiftLoop(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0") "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J" (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J" (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_route_record _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0") "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#negLongShiftLoop(JI)J:0") "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_words _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.D2Shapes#nonZero(I)Z"

achates_tv_active_leaf "active:review.D2Shapes#nonZero(I)Z:0" ["review.D2Shapes#nonZero(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0") "review.D2Shapes#nonZero(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.D2Shapes#nonZero(I)Z") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.D2Shapes#nonZero(I)Z" (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.D2Shapes#nonZero(I)Z" (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.D2Shapes#nonZero(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.D2Shapes#nonZero(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0") "review.D2Shapes#nonZero(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.D2Shapes#nonZero(I)Z:0") "review.D2Shapes#nonZero(I)Z"

achates_tv_words _root_.Ir.doc "review.D2Shapes#nonZero(I)Z"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.boolDivisorLoop.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.hashSwitchLoop.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualB
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualB
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualC
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualC
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualD
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualD
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualB
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualC
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualD
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualB "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualC "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualD "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualA "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualB "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualB "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualB "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualB "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualC "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualC "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualC "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualC "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualD "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualD "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualD "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mutualD "method" 2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.calleeDividesLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.D2Shapes.calleeDividesLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.calleeDividesLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.callsALoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.D2Shapes.callsALoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.callsALoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.convLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.D2Shapes.convLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.convLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.countTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.D2Shapes.countTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.countTo.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mulConstDivisorLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.D2Shapes.mulConstDivisorLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.mulConstDivisorLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.negLongShiftLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.D2Shapes.negLongShiftLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.D2Shapes.negLongShiftLoop.loop0

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.review.D2Shapes.mutualA "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method9") _root_.review.D2Shapes.mutualB "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method10") _root_.review.D2Shapes.mutualC "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method11") _root_.review.D2Shapes.mutualD "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I" _root_.review.D2Shapes.boolDivisorLoop

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I" _root_.review.D2Shapes.calleeDividesLoop

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#callsALoop(II)I" _root_.review.D2Shapes.callsALoop

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#convLoop(II)I" _root_.review.D2Shapes.convLoop

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#countTo(II)I" _root_.review.D2Shapes.countTo

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#divideBy(I)I" _root_.review.D2Shapes.divideBy

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I" _root_.review.D2Shapes.hashSwitchLoop

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I" _root_.review.D2Shapes.mulConstDivisorLoop

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I" _root_.review.D2Shapes.mutualA

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I" _root_.review.D2Shapes.mutualB

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I" _root_.review.D2Shapes.mutualC

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I" _root_.review.D2Shapes.mutualD

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J" _root_.review.D2Shapes.negLongShiftLoop

achates_tv_scalar_entry _root_.Ir.doc "review.D2Shapes#nonZero(I)Z" _root_.review.D2Shapes.nonZero

-- tv-method: "review.D2Shapes#nonZero(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.D2Shapes.nonZero.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#nonZero(I)Z" _root_.review.D2Shapes.nonZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#boolDivisorLoop(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,op.irem,op.isub,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.D2Shapes.boolDivisorLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#boolDivisorLoop(II)I" _root_.review.D2Shapes.boolDivisorLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#divideBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.D2Shapes.divideBy.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#divideBy(I)I" _root_.review.D2Shapes.divideBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#calleeDividesLoop(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.D2Shapes.calleeDividesLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#calleeDividesLoop(II)I" _root_.review.D2Shapes.calleeDividesLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#countTo(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.D2Shapes.countTo.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#countTo(II)I" _root_.review.D2Shapes.countTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#callsALoop(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.D2Shapes.callsALoop.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#callsALoop(II)I" _root_.review.D2Shapes.callsALoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#convLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpeq,op.icmple,op.idiv,op.isub,op.l2i,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.D2Shapes.convLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#convLoop(II)I" _root_.review.D2Shapes.convLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#hashSwitchLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.idiv,op.imul,op.irem,op.isub,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.D2Shapes.hashSwitchLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#hashSwitchLoop(II)I" _root_.review.D2Shapes.hashSwitchLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#mulConstDivisorLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.idiv,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.D2Shapes.mulConstDivisorLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#mulConstDivisorLoop(II)I" _root_.review.D2Shapes.mulConstDivisorLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#mutualA(IJ)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.D2Shapes.mutualA.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#mutualA(IJ)I" _root_.review.D2Shapes.mutualA [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#mutualB(IJ)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.D2Shapes.mutualB.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#mutualB(IJ)I" _root_.review.D2Shapes.mutualB [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#mutualC(IJ)I"
-- tv-kinds: call.recursive,call.static,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.imul,op.ladd,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.D2Shapes.mutualC.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#mutualC(IJ)I" _root_.review.D2Shapes.mutualC [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#mutualD(IJ)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmplt,op.ior,op.irem,op.isub,op.l2i,op.ladd,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.D2Shapes.mutualD.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#mutualD(IJ)I" _root_.review.D2Shapes.mutualD [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.D2Shapes#negLongShiftLoop(JI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.ladd,op.lcmp,op.ldiv,op.lshl,op.lshr,op.lsub,op.lushr,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.D2Shapes.negLongShiftLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.D2Shapes#negLongShiftLoop(JI)J" _root_.review.D2Shapes.negLongShiftLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
