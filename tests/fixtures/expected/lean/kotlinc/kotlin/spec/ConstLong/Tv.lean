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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#addBig(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#addOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cFive()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cHex()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cMax()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cMin()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cMinus1()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cOne()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cPow32()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cShifted()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cTwo()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cWidenedInt()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#cZero()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLongKt#xorMin(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#addBig(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#addOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cFive()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cHex()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cMax()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cMin()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cMinus1()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cOne()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cPow32()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cShifted()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cTwo()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cWidenedInt()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#cZero()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLongKt#xorMin(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#addBig(J)J"

achates_tv_active_leaf "active:spec.ConstLongKt#addBig(J)J:0" ["spec.ConstLongKt#addBig(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0") "spec.ConstLongKt#addBig(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#addBig(J)J") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#addBig(J)J" (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#addBig(J)J" (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#addBig(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#addBig(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#addBig(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0") "spec.ConstLongKt#addBig(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addBig(J)J:0") "spec.ConstLongKt#addBig(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#addBig(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#addOne(J)J"

achates_tv_active_leaf "active:spec.ConstLongKt#addOne(J)J:0" ["spec.ConstLongKt#addOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0") "spec.ConstLongKt#addOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#addOne(J)J") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#addOne(J)J" (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#addOne(J)J" (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#addOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#addOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#addOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0") "spec.ConstLongKt#addOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#addOne(J)J:0") "spec.ConstLongKt#addOne(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#addOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cFive()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cFive()J:0" ["spec.ConstLongKt#cFive()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0") "spec.ConstLongKt#cFive()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cFive()J") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cFive()J" (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cFive()J" (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cFive()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cFive()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cFive()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0") "spec.ConstLongKt#cFive()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cFive()J:0") "spec.ConstLongKt#cFive()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cFive()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cHex()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cHex()J:0" ["spec.ConstLongKt#cHex()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0") "spec.ConstLongKt#cHex()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cHex()J") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cHex()J" (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cHex()J" (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cHex()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cHex()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cHex()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0") "spec.ConstLongKt#cHex()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cHex()J:0") "spec.ConstLongKt#cHex()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cHex()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cIntMaxPlus1()J:0" ["spec.ConstLongKt#cIntMaxPlus1()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0") "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J" (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J" (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0") "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cIntMaxPlus1()J:0") "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cMax()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cMax()J:0" ["spec.ConstLongKt#cMax()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0") "spec.ConstLongKt#cMax()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cMax()J") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cMax()J" (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cMax()J" (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cMax()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cMax()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cMax()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0") "spec.ConstLongKt#cMax()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMax()J:0") "spec.ConstLongKt#cMax()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cMax()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cMin()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cMin()J:0" ["spec.ConstLongKt#cMin()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0") "spec.ConstLongKt#cMin()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cMin()J") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cMin()J" (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cMin()J" (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cMin()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cMin()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cMin()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0") "spec.ConstLongKt#cMin()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMin()J:0") "spec.ConstLongKt#cMin()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cMin()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cMinus1()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cMinus1()J:0" ["spec.ConstLongKt#cMinus1()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0") "spec.ConstLongKt#cMinus1()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cMinus1()J") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cMinus1()J" (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cMinus1()J" (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cMinus1()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cMinus1()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cMinus1()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0") "spec.ConstLongKt#cMinus1()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cMinus1()J:0") "spec.ConstLongKt#cMinus1()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cMinus1()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cOne()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cOne()J:0" ["spec.ConstLongKt#cOne()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0") "spec.ConstLongKt#cOne()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cOne()J") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cOne()J" (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cOne()J" (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cOne()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cOne()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cOne()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0") "spec.ConstLongKt#cOne()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cOne()J:0") "spec.ConstLongKt#cOne()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cOne()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cPow32()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cPow32()J:0" ["spec.ConstLongKt#cPow32()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0") "spec.ConstLongKt#cPow32()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cPow32()J") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cPow32()J" (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cPow32()J" (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cPow32()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cPow32()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cPow32()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0") "spec.ConstLongKt#cPow32()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cPow32()J:0") "spec.ConstLongKt#cPow32()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cPow32()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cShifted()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cShifted()J:0" ["spec.ConstLongKt#cShifted()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0") "spec.ConstLongKt#cShifted()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cShifted()J") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cShifted()J" (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cShifted()J" (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cShifted()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cShifted()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cShifted()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0") "spec.ConstLongKt#cShifted()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cShifted()J:0") "spec.ConstLongKt#cShifted()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cShifted()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cTwo()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cTwo()J:0" ["spec.ConstLongKt#cTwo()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0") "spec.ConstLongKt#cTwo()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cTwo()J") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cTwo()J" (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cTwo()J" (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cTwo()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cTwo()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cTwo()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0") "spec.ConstLongKt#cTwo()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cTwo()J:0") "spec.ConstLongKt#cTwo()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cTwo()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cWidenedInt()J:0" ["spec.ConstLongKt#cWidenedInt()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0") "spec.ConstLongKt#cWidenedInt()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J" (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J" (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0") "spec.ConstLongKt#cWidenedInt()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cWidenedInt()J:0") "spec.ConstLongKt#cWidenedInt()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#cZero()J"

achates_tv_active_leaf "active:spec.ConstLongKt#cZero()J:0" ["spec.ConstLongKt#cZero()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0") "spec.ConstLongKt#cZero()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#cZero()J") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#cZero()J" (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#cZero()J" (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#cZero()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#cZero()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#cZero()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0") "spec.ConstLongKt#cZero()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#cZero()J:0") "spec.ConstLongKt#cZero()J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#cZero()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_active_leaf "active:spec.ConstLongKt#mulMinusOne(J)J:0" ["spec.ConstLongKt#mulMinusOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0") "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J" (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J" (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0") "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#mulMinusOne(J)J:0") "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J"

achates_tv_active_leaf "active:spec.ConstLongKt#xorMin(J)J:0" ["spec.ConstLongKt#xorMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0") "spec.ConstLongKt#xorMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J" (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J" (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0") "spec.ConstLongKt#xorMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLongKt#xorMin(J)J:0") "spec.ConstLongKt#xorMin(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#addBig(J)J" _root_.spec.ConstLongKt.addBig

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#addOne(J)J" _root_.spec.ConstLongKt.addOne

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cFive()J" _root_.spec.ConstLongKt.cFive

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cHex()J" _root_.spec.ConstLongKt.cHex

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J" _root_.spec.ConstLongKt.cIntMaxPlus1

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cMax()J" _root_.spec.ConstLongKt.cMax

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cMin()J" _root_.spec.ConstLongKt.cMin

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cMinus1()J" _root_.spec.ConstLongKt.cMinus1

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cOne()J" _root_.spec.ConstLongKt.cOne

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cPow32()J" _root_.spec.ConstLongKt.cPow32

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cShifted()J" _root_.spec.ConstLongKt.cShifted

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cTwo()J" _root_.spec.ConstLongKt.cTwo

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J" _root_.spec.ConstLongKt.cWidenedInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#cZero()J" _root_.spec.ConstLongKt.cZero

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J" _root_.spec.ConstLongKt.mulMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J" _root_.spec.ConstLongKt.xorMin

-- tv-method: "spec.ConstLongKt#addBig(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.addBig.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#addBig(J)J" _root_.spec.ConstLongKt.addBig [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#addOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.addOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#addOne(J)J" _root_.spec.ConstLongKt.addOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cFive()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cFive.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cFive()J" _root_.spec.ConstLongKt.cFive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cHex()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cHex.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cHex()J" _root_.spec.ConstLongKt.cHex [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cIntMaxPlus1()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cIntMaxPlus1.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cIntMaxPlus1()J" _root_.spec.ConstLongKt.cIntMaxPlus1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cMax()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cMax()J" _root_.spec.ConstLongKt.cMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cMin()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cMin()J" _root_.spec.ConstLongKt.cMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cMinus1()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cMinus1.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cMinus1()J" _root_.spec.ConstLongKt.cMinus1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cOne()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cOne()J" _root_.spec.ConstLongKt.cOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cPow32()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cPow32.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cPow32()J" _root_.spec.ConstLongKt.cPow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cShifted()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cShifted.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cShifted()J" _root_.spec.ConstLongKt.cShifted [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cTwo()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cTwo()J" _root_.spec.ConstLongKt.cTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cWidenedInt()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cWidenedInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cWidenedInt()J" _root_.spec.ConstLongKt.cWidenedInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#cZero()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.cZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#cZero()J" _root_.spec.ConstLongKt.cZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#mulMinusOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.mulMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#mulMinusOne(J)J" _root_.spec.ConstLongKt.mulMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLongKt#xorMin(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLongKt.xorMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLongKt#xorMin(J)J" _root_.spec.ConstLongKt.xorMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
