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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0" ["pitfall.PitLongToIntTruncKt#narrow(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0") "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0") "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrow(J)I:0") "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0" ["pitfall.PitLongToIntTruncKt#narrowConst()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0") "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0") "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowConst()I:0") "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0" ["pitfall.PitLongToIntTruncKt#narrowHigh(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0") "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0") "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowHigh(J)I:0") "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0" ["pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0") "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0") "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I:0") "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0" ["pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0") "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0") "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I:0") "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0" ["pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0") "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0") "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I:0") "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0" ["pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0") "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0") "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#narrowSum(JJ)I:0") "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0" ["pitfall.PitLongToIntTruncKt#roundTrip(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0") "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0") "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTrip(J)J:0") "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_active_leaf "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0" ["pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0") "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J" (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0") "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTruncKt#roundTripMasked(J)J:0") "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I" _root_.pitfall.PitLongToIntTruncKt.narrow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I" _root_.pitfall.PitLongToIntTruncKt.narrowConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I" _root_.pitfall.PitLongToIntTruncKt.narrowHigh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I" _root_.pitfall.PitLongToIntTruncKt.narrowLow32Mask

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I" _root_.pitfall.PitLongToIntTruncKt.narrowMaxPlusOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I" _root_.pitfall.PitLongToIntTruncKt.narrowPlusInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I" _root_.pitfall.PitLongToIntTruncKt.narrowSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J" _root_.pitfall.PitLongToIntTruncKt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J" _root_.pitfall.PitLongToIntTruncKt.roundTripMasked

-- tv-method: "pitfall.PitLongToIntTruncKt#narrow(J)I"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.narrow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrow(J)I" _root_.pitfall.PitLongToIntTruncKt.narrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTruncKt#narrowConst()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.narrowConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowConst()I" _root_.pitfall.PitLongToIntTruncKt.narrowConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTruncKt#narrowHigh(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.narrowHigh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowHigh(J)I" _root_.pitfall.PitLongToIntTruncKt.narrowHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.narrowLow32Mask.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I" _root_.pitfall.PitLongToIntTruncKt.narrowLow32Mask [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.narrowMaxPlusOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I" _root_.pitfall.PitLongToIntTruncKt.narrowMaxPlusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.narrowPlusInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I" _root_.pitfall.PitLongToIntTruncKt.narrowPlusInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.narrowSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I" _root_.pitfall.PitLongToIntTruncKt.narrowSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTruncKt#roundTrip(J)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.l2i,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTrip(J)J" _root_.pitfall.PitLongToIntTruncKt.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.l2i,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTruncKt.roundTripMasked.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J" _root_.pitfall.PitLongToIntTruncKt.roundTripMasked [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
