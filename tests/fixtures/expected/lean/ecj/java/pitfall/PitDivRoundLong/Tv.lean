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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLong#half(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLong#half(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLong#div(JJ)J:0" ["pitfall.PitDivRoundLong#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0") "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0") "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#div(JJ)J:0") "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0" ["pitfall.PitDivRoundLong#divByNegTwo(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0") "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0") "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divByNegTwo(J)J:0") "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0" ["pitfall.PitDivRoundLong#divNegSevenBy(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0") "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0") "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divNegSevenBy(J)J:0") "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0" ["pitfall.PitDivRoundLong#divSevenBy(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0") "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0") "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#divSevenBy(J)J:0") "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLong#floorHalf(J)J:0" ["pitfall.PitDivRoundLong#floorHalf(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0") "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0") "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#floorHalf(J)J:0") "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLong#half(J)J:0" ["pitfall.PitDivRoundLong#half(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0") "pitfall.PitDivRoundLong#half(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0") "pitfall.PitDivRoundLong#half(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#half(J)J:0") "pitfall.PitDivRoundLong#half(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_active_leaf "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0" ["pitfall.PitDivRoundLong#halfMinusFloor(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0") "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J" (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0") "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundLong#halfMinusFloor(J)J:0") "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J" _root_.pitfall.PitDivRoundLong.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J" _root_.pitfall.PitDivRoundLong.divByNegTwo

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J" _root_.pitfall.PitDivRoundLong.divNegSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J" _root_.pitfall.PitDivRoundLong.divSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J" _root_.pitfall.PitDivRoundLong.floorHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J" _root_.pitfall.PitDivRoundLong.half

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J" _root_.pitfall.PitDivRoundLong.halfMinusFloor

-- tv-method: "pitfall.PitDivRoundLong#div(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLong.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLong#div(JJ)J" _root_.pitfall.PitDivRoundLong.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLong#divByNegTwo(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLong.divByNegTwo.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLong#divByNegTwo(J)J" _root_.pitfall.PitDivRoundLong.divByNegTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLong#divNegSevenBy(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLong.divNegSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLong#divNegSevenBy(J)J" _root_.pitfall.PitDivRoundLong.divNegSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLong#divSevenBy(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLong.divSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLong#divSevenBy(J)J" _root_.pitfall.PitDivRoundLong.divSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLong#floorHalf(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLong.floorHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLong#floorHalf(J)J" _root_.pitfall.PitDivRoundLong.floorHalf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLong#half(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLong.half.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLong#half(J)J" _root_.pitfall.PitDivRoundLong.half [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundLong#halfMinusFloor(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,op.lshr,op.lsub,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitDivRoundLong.halfMinusFloor.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundLong#halfMinusFloor(J)J" _root_.pitfall.PitDivRoundLong.halfMinusFloor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
