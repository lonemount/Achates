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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#narrow(J)I:0" ["pitfall.PitLongToIntTrunc#narrow(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0") "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0") "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrow(J)I:0") "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#narrowConst()I:0" ["pitfall.PitLongToIntTrunc#narrowConst()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0") "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0") "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowConst()I:0") "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0" ["pitfall.PitLongToIntTrunc#narrowHigh(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0") "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0") "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowHigh(J)I:0") "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0" ["pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0") "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0") "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I:0") "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0" ["pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0") "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0") "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I:0") "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0" ["pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0") "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0") "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I:0") "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0" ["pitfall.PitLongToIntTrunc#narrowSum(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0") "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0") "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#narrowSum(JJ)I:0") "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0" ["pitfall.PitLongToIntTrunc#roundTrip(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0") "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0") "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTrip(J)J:0") "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_active_leaf "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0" ["pitfall.PitLongToIntTrunc#roundTripMasked(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0") "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J" (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0") "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLongToIntTrunc#roundTripMasked(J)J:0") "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I" _root_.pitfall.PitLongToIntTrunc.narrow

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I" _root_.pitfall.PitLongToIntTrunc.narrowConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I" _root_.pitfall.PitLongToIntTrunc.narrowHigh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I" _root_.pitfall.PitLongToIntTrunc.narrowLow32Mask

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I" _root_.pitfall.PitLongToIntTrunc.narrowMaxPlusOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I" _root_.pitfall.PitLongToIntTrunc.narrowPlusInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I" _root_.pitfall.PitLongToIntTrunc.narrowSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J" _root_.pitfall.PitLongToIntTrunc.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J" _root_.pitfall.PitLongToIntTrunc.roundTripMasked

-- tv-method: "pitfall.PitLongToIntTrunc#narrow(J)I"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.narrow.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrow(J)I" _root_.pitfall.PitLongToIntTrunc.narrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTrunc#narrowConst()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.narrowConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowConst()I" _root_.pitfall.PitLongToIntTrunc.narrowConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTrunc#narrowHigh(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.narrowHigh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowHigh(J)I" _root_.pitfall.PitLongToIntTrunc.narrowHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.narrowLow32Mask.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowLow32Mask(J)I" _root_.pitfall.PitLongToIntTrunc.narrowLow32Mask [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.narrowMaxPlusOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowMaxPlusOne()I" _root_.pitfall.PitLongToIntTrunc.narrowMaxPlusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.narrowPlusInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowPlusInt(JI)I" _root_.pitfall.PitLongToIntTrunc.narrowPlusInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTrunc#narrowSum(JJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.narrowSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#narrowSum(JJ)I" _root_.pitfall.PitLongToIntTrunc.narrowSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTrunc#roundTrip(J)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.l2i,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTrip(J)J" _root_.pitfall.PitLongToIntTrunc.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLongToIntTrunc#roundTripMasked(J)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.l2i,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitLongToIntTrunc.roundTripMasked.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLongToIntTrunc#roundTripMasked(J)J" _root_.pitfall.PitLongToIntTrunc.roundTripMasked [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
