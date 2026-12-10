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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0" ["pitfall.PitIntToLongSignKt#addWidened(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0") "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0") "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#addWidened(IJ)J:0") "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0" ["pitfall.PitIntToLongSignKt#mulWidened(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0") "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0") "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#mulWidened(IJ)J:0") "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0" ["pitfall.PitIntToLongSignKt#notUnsigned(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0") "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0") "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#notUnsigned(I)J:0") "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0" ["pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0") "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0") "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J:0") "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0" ["pitfall.PitIntToLongSignKt#sumOfInts(II)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0") "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0") "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfInts(II)J:0") "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0" ["pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0") "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0") "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J:0") "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0" ["pitfall.PitIntToLongSignKt#unsigned(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0") "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0") "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#unsigned(I)J:0") "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#widen(I)J:0" ["pitfall.PitIntToLongSignKt#widen(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0") "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0") "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widen(I)J:0") "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0" ["pitfall.PitIntToLongSignKt#widenCast(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0") "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0") "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenCast(I)J:0") "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0" ["pitfall.PitIntToLongSignKt#widenShifted(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0") "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0") "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSignKt#widenShifted(I)J:0") "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J" _root_.pitfall.PitIntToLongSignKt.addWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J" _root_.pitfall.PitIntToLongSignKt.mulWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J" _root_.pitfall.PitIntToLongSignKt.notUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J" _root_.pitfall.PitIntToLongSignKt.shiftedThenWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J" _root_.pitfall.PitIntToLongSignKt.sumOfInts

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J" _root_.pitfall.PitIntToLongSignKt.sumOfIntsWrapped

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J" _root_.pitfall.PitIntToLongSignKt.unsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J" _root_.pitfall.PitIntToLongSignKt.widen

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J" _root_.pitfall.PitIntToLongSignKt.widenCast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J" _root_.pitfall.PitIntToLongSignKt.widenShifted

-- tv-method: "pitfall.PitIntToLongSignKt#addWidened(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.addWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#addWidened(IJ)J" _root_.pitfall.PitIntToLongSignKt.addWidened [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#mulWidened(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.mulWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#mulWidened(IJ)J" _root_.pitfall.PitIntToLongSignKt.mulWidened [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#notUnsigned(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.notUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#notUnsigned(I)J" _root_.pitfall.PitIntToLongSignKt.notUnsigned [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ishl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.shiftedThenWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#shiftedThenWidened(I)J" _root_.pitfall.PitIntToLongSignKt.shiftedThenWidened [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#sumOfInts(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.sumOfInts.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfInts(II)J" _root_.pitfall.PitIntToLongSignKt.sumOfInts [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.iadd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.sumOfIntsWrapped.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#sumOfIntsWrapped(II)J" _root_.pitfall.PitIntToLongSignKt.sumOfIntsWrapped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#unsigned(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.unsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#unsigned(I)J" _root_.pitfall.PitIntToLongSignKt.unsigned [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#widen(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.widen.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#widen(I)J" _root_.pitfall.PitIntToLongSignKt.widen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#widenCast(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.widenCast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenCast(I)J" _root_.pitfall.PitIntToLongSignKt.widenCast [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSignKt#widenShifted(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSignKt.widenShifted.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSignKt#widenShifted(I)J" _root_.pitfall.PitIntToLongSignKt.widenShifted [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
