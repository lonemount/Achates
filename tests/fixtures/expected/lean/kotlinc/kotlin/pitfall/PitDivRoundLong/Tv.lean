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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLongKt#div(JJ)J:0" ["pitfall.PitDivRoundLongKt#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0") "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0") "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#div(JJ)J:0") "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0" ["pitfall.PitDivRoundLongKt#divByNegTwo(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0") "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0") "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divByNegTwo(J)J:0") "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0" ["pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0") "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0") "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divNegSevenBy(J)J:0") "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0" ["pitfall.PitDivRoundLongKt#divSevenBy(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0") "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0") "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#divSevenBy(J)J:0") "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0" ["pitfall.PitDivRoundLongKt#floorHalf(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0") "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0") "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#floorHalf(J)J:0") "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLongKt#half(J)J:0" ["pitfall.PitDivRoundLongKt#half(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0") "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0") "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#half(J)J:0") "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0" ["pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0") "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0") "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLongKt#halfMinusFloor(J)J:0") "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J" _root_.pitfall.PitDivRoundLongKt.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J" _root_.pitfall.PitDivRoundLongKt.divByNegTwo

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J" _root_.pitfall.PitDivRoundLongKt.divNegSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J" _root_.pitfall.PitDivRoundLongKt.divSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J" _root_.pitfall.PitDivRoundLongKt.floorHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J" _root_.pitfall.PitDivRoundLongKt.half

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J" _root_.pitfall.PitDivRoundLongKt.halfMinusFloor

-- tv-method: "pitfall.PitDivRoundLongKt#div(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLongKt.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLongKt#div(JJ)J" _root_.pitfall.PitDivRoundLongKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLongKt#divByNegTwo(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLongKt.divByNegTwo.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLongKt#divByNegTwo(J)J" _root_.pitfall.PitDivRoundLongKt.divByNegTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLongKt.divNegSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLongKt#divNegSevenBy(J)J" _root_.pitfall.PitDivRoundLongKt.divNegSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLongKt#divSevenBy(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLongKt.divSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLongKt#divSevenBy(J)J" _root_.pitfall.PitDivRoundLongKt.divSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLongKt#floorHalf(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLongKt.floorHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLongKt#floorHalf(J)J" _root_.pitfall.PitDivRoundLongKt.floorHalf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLongKt#half(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLongKt.half.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLongKt#half(J)J" _root_.pitfall.PitDivRoundLongKt.half [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,op.lshr,op.lsub,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLongKt.halfMinusFloor.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLongKt#halfMinusFloor(J)J" _root_.pitfall.PitDivRoundLongKt.halfMinusFloor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
