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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundInt#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundInt#half(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundInt#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundInt#half(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundInt#div(II)I:0" ["pitfall.PitDivRoundInt#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0") "pitfall.PitDivRoundInt#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0") "pitfall.PitDivRoundInt#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#div(II)I:0") "pitfall.PitDivRoundInt#div(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0" ["pitfall.PitDivRoundInt#divByNegTwo(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0") "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0") "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divByNegTwo(I)I:0") "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0" ["pitfall.PitDivRoundInt#divNegSevenBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0") "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0") "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divNegSevenBy(I)I:0") "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0" ["pitfall.PitDivRoundInt#divSevenBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0") "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0") "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#divSevenBy(I)I:0") "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundInt#floorHalf(I)I:0" ["pitfall.PitDivRoundInt#floorHalf(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0") "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0") "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#floorHalf(I)I:0") "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundInt#half(I)I:0" ["pitfall.PitDivRoundInt#half(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0") "pitfall.PitDivRoundInt#half(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0") "pitfall.PitDivRoundInt#half(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#half(I)I:0") "pitfall.PitDivRoundInt#half(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0" ["pitfall.PitDivRoundInt#halfMinusFloor(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0") "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I" (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0") "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundInt#halfMinusFloor(I)I:0") "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I" _root_.pitfall.PitDivRoundInt.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I" _root_.pitfall.PitDivRoundInt.divByNegTwo

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I" _root_.pitfall.PitDivRoundInt.divNegSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I" _root_.pitfall.PitDivRoundInt.divSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I" _root_.pitfall.PitDivRoundInt.floorHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I" _root_.pitfall.PitDivRoundInt.half

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I" _root_.pitfall.PitDivRoundInt.halfMinusFloor

-- tv-method: "pitfall.PitDivRoundInt#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundInt.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundInt#div(II)I" _root_.pitfall.PitDivRoundInt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundInt#divByNegTwo(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundInt.divByNegTwo.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundInt#divByNegTwo(I)I" _root_.pitfall.PitDivRoundInt.divByNegTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundInt#divNegSevenBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundInt.divNegSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundInt#divNegSevenBy(I)I" _root_.pitfall.PitDivRoundInt.divNegSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundInt#divSevenBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundInt.divSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundInt#divSevenBy(I)I" _root_.pitfall.PitDivRoundInt.divSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundInt#floorHalf(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundInt.floorHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundInt#floorHalf(I)I" _root_.pitfall.PitDivRoundInt.floorHalf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundInt#half(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundInt.half.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundInt#half(I)I" _root_.pitfall.PitDivRoundInt.half [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundInt#halfMinusFloor(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,op.ishr,op.isub,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundInt.halfMinusFloor.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundInt#halfMinusFloor(I)I" _root_.pitfall.PitDivRoundInt.halfMinusFloor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
