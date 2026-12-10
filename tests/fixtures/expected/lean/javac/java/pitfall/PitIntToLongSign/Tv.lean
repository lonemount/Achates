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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0" ["pitfall.PitIntToLongSign#addWidened(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0") "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0") "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#addWidened(IJ)J:0") "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0" ["pitfall.PitIntToLongSign#mulWidened(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0") "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0") "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#mulWidened(IJ)J:0") "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0" ["pitfall.PitIntToLongSign#notUnsigned(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0") "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0") "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#notUnsigned(I)J:0") "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0" ["pitfall.PitIntToLongSign#shiftedThenWidened(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0") "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0") "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#shiftedThenWidened(I)J:0") "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0" ["pitfall.PitIntToLongSign#sumOfInts(II)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0") "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0") "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfInts(II)J:0") "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0" ["pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0") "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0") "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J:0") "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#unsigned(I)J:0" ["pitfall.PitIntToLongSign#unsigned(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0") "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0") "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#unsigned(I)J:0") "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#widen(I)J:0" ["pitfall.PitIntToLongSign#widen(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0") "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0") "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widen(I)J:0") "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#widenCast(I)J:0" ["pitfall.PitIntToLongSign#widenCast(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0") "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0") "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenCast(I)J:0") "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_active_leaf "active:pitfall.PitIntToLongSign#widenShifted(I)J:0" ["pitfall.PitIntToLongSign#widenShifted(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0") "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J" (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0") "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIntToLongSign#widenShifted(I)J:0") "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J" _root_.pitfall.PitIntToLongSign.addWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J" _root_.pitfall.PitIntToLongSign.mulWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J" _root_.pitfall.PitIntToLongSign.notUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J" _root_.pitfall.PitIntToLongSign.shiftedThenWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J" _root_.pitfall.PitIntToLongSign.sumOfInts

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J" _root_.pitfall.PitIntToLongSign.sumOfIntsWrapped

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J" _root_.pitfall.PitIntToLongSign.unsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J" _root_.pitfall.PitIntToLongSign.widen

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J" _root_.pitfall.PitIntToLongSign.widenCast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J" _root_.pitfall.PitIntToLongSign.widenShifted

-- tv-method: "pitfall.PitIntToLongSign#addWidened(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.addWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#addWidened(IJ)J" _root_.pitfall.PitIntToLongSign.addWidened [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#mulWidened(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.mulWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#mulWidened(IJ)J" _root_.pitfall.PitIntToLongSign.mulWidened [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#notUnsigned(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.notUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#notUnsigned(I)J" _root_.pitfall.PitIntToLongSign.notUnsigned [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#shiftedThenWidened(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ishl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.shiftedThenWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#shiftedThenWidened(I)J" _root_.pitfall.PitIntToLongSign.shiftedThenWidened [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#sumOfInts(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.sumOfInts.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfInts(II)J" _root_.pitfall.PitIntToLongSign.sumOfInts [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.iadd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.sumOfIntsWrapped.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#sumOfIntsWrapped(II)J" _root_.pitfall.PitIntToLongSign.sumOfIntsWrapped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#unsigned(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.unsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#unsigned(I)J" _root_.pitfall.PitIntToLongSign.unsigned [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#widen(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.widen.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#widen(I)J" _root_.pitfall.PitIntToLongSign.widen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#widenCast(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.widenCast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#widenCast(I)J" _root_.pitfall.PitIntToLongSign.widenCast [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIntToLongSign#widenShifted(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitIntToLongSign.widenShifted.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIntToLongSign#widenShifted(I)J" _root_.pitfall.PitIntToLongSign.widenShifted [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
