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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundIntKt#div(II)I:0" ["pitfall.PitDivRoundIntKt#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0") "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0") "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#div(II)I:0") "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0" ["pitfall.PitDivRoundIntKt#divByNegTwo(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0") "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0") "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divByNegTwo(I)I:0") "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0" ["pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0") "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0") "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divNegSevenBy(I)I:0") "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0" ["pitfall.PitDivRoundIntKt#divSevenBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0") "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0") "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#divSevenBy(I)I:0") "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0" ["pitfall.PitDivRoundIntKt#floorHalf(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0") "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0") "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#floorHalf(I)I:0") "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundIntKt#half(I)I:0" ["pitfall.PitDivRoundIntKt#half(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0") "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0") "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#half(I)I:0") "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_active_leaf "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0" ["pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0") "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I" (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0") "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivRoundIntKt#halfMinusFloor(I)I:0") "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I" _root_.pitfall.PitDivRoundIntKt.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I" _root_.pitfall.PitDivRoundIntKt.divByNegTwo

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I" _root_.pitfall.PitDivRoundIntKt.divNegSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I" _root_.pitfall.PitDivRoundIntKt.divSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I" _root_.pitfall.PitDivRoundIntKt.floorHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I" _root_.pitfall.PitDivRoundIntKt.half

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I" _root_.pitfall.PitDivRoundIntKt.halfMinusFloor

-- tv-method: "pitfall.PitDivRoundIntKt#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundIntKt.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundIntKt#div(II)I" _root_.pitfall.PitDivRoundIntKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundIntKt#divByNegTwo(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundIntKt.divByNegTwo.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundIntKt#divByNegTwo(I)I" _root_.pitfall.PitDivRoundIntKt.divByNegTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundIntKt.divNegSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundIntKt#divNegSevenBy(I)I" _root_.pitfall.PitDivRoundIntKt.divNegSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundIntKt#divSevenBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundIntKt.divSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundIntKt#divSevenBy(I)I" _root_.pitfall.PitDivRoundIntKt.divSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundIntKt#floorHalf(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundIntKt.floorHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundIntKt#floorHalf(I)I" _root_.pitfall.PitDivRoundIntKt.floorHalf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundIntKt#half(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundIntKt.half.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundIntKt#half(I)I" _root_.pitfall.PitDivRoundIntKt.half [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,op.ishr,op.isub,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivRoundIntKt.halfMinusFloor.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivRoundIntKt#halfMinusFloor(I)I" _root_.pitfall.PitDivRoundIntKt.halfMinusFloor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
