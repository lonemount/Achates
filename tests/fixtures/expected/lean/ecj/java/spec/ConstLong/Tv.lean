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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#addBig(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#addOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cFive()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cHex()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cMax()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cMin()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cMinus1()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cOne()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cPow32()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cShifted()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cTwo()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cWidenedInt()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#cZero()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#mulMinusOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstLong#xorMin(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#addBig(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#addOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cFive()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cHex()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cMax()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cMin()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cMinus1()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cOne()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cPow32()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cShifted()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cTwo()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cWidenedInt()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#cZero()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#mulMinusOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstLong#xorMin(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#addBig(J)J"

achates_tv_active_leaf "active:spec.ConstLong#addBig(J)J:0" ["spec.ConstLong#addBig(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0") "spec.ConstLong#addBig(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#addBig(J)J") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#addBig(J)J" (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#addBig(J)J" (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#addBig(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#addBig(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#addBig(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0") "spec.ConstLong#addBig(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addBig(J)J:0") "spec.ConstLong#addBig(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#addBig(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#addOne(J)J"

achates_tv_active_leaf "active:spec.ConstLong#addOne(J)J:0" ["spec.ConstLong#addOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0") "spec.ConstLong#addOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#addOne(J)J") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#addOne(J)J" (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#addOne(J)J" (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#addOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#addOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#addOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0") "spec.ConstLong#addOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#addOne(J)J:0") "spec.ConstLong#addOne(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#addOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cFive()J"

achates_tv_active_leaf "active:spec.ConstLong#cFive()J:0" ["spec.ConstLong#cFive()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cFive()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cFive()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cFive()J:0") "spec.ConstLong#cFive()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cFive()J") (achates_tv_active% "active:spec.ConstLong#cFive()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cFive()J:0") (achates_tv_active% "active:spec.ConstLong#cFive()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cFive()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cFive()J" (achates_tv_active% "active:spec.ConstLong#cFive()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cFive()J" (achates_tv_active% "active:spec.ConstLong#cFive()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cFive()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cFive()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cFive()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cFive()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cFive()J:0") "spec.ConstLong#cFive()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cFive()J:0") (achates_tv_active% "active:spec.ConstLong#cFive()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cFive()J:0") "spec.ConstLong#cFive()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cFive()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cHex()J"

achates_tv_active_leaf "active:spec.ConstLong#cHex()J:0" ["spec.ConstLong#cHex()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cHex()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cHex()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cHex()J:0") "spec.ConstLong#cHex()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cHex()J") (achates_tv_active% "active:spec.ConstLong#cHex()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cHex()J:0") (achates_tv_active% "active:spec.ConstLong#cHex()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cHex()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cHex()J" (achates_tv_active% "active:spec.ConstLong#cHex()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cHex()J" (achates_tv_active% "active:spec.ConstLong#cHex()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cHex()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cHex()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cHex()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cHex()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cHex()J:0") "spec.ConstLong#cHex()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cHex()J:0") (achates_tv_active% "active:spec.ConstLong#cHex()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cHex()J:0") "spec.ConstLong#cHex()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cHex()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_active_leaf "active:spec.ConstLong#cIntMaxPlus1()J:0" ["spec.ConstLong#cIntMaxPlus1()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0") "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J" (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J" (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0") "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cIntMaxPlus1()J:0") "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cMax()J"

achates_tv_active_leaf "active:spec.ConstLong#cMax()J:0" ["spec.ConstLong#cMax()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cMax()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cMax()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cMax()J:0") "spec.ConstLong#cMax()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cMax()J") (achates_tv_active% "active:spec.ConstLong#cMax()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMax()J:0") (achates_tv_active% "active:spec.ConstLong#cMax()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMax()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cMax()J" (achates_tv_active% "active:spec.ConstLong#cMax()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cMax()J" (achates_tv_active% "active:spec.ConstLong#cMax()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cMax()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cMax()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cMax()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMax()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMax()J:0") "spec.ConstLong#cMax()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMax()J:0") (achates_tv_active% "active:spec.ConstLong#cMax()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMax()J:0") "spec.ConstLong#cMax()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cMax()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cMin()J"

achates_tv_active_leaf "active:spec.ConstLong#cMin()J:0" ["spec.ConstLong#cMin()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cMin()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cMin()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cMin()J:0") "spec.ConstLong#cMin()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cMin()J") (achates_tv_active% "active:spec.ConstLong#cMin()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMin()J:0") (achates_tv_active% "active:spec.ConstLong#cMin()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMin()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cMin()J" (achates_tv_active% "active:spec.ConstLong#cMin()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cMin()J" (achates_tv_active% "active:spec.ConstLong#cMin()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cMin()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cMin()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cMin()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMin()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMin()J:0") "spec.ConstLong#cMin()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMin()J:0") (achates_tv_active% "active:spec.ConstLong#cMin()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMin()J:0") "spec.ConstLong#cMin()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cMin()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cMinus1()J"

achates_tv_active_leaf "active:spec.ConstLong#cMinus1()J:0" ["spec.ConstLong#cMinus1()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0") "spec.ConstLong#cMinus1()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cMinus1()J") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cMinus1()J" (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cMinus1()J" (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cMinus1()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cMinus1()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cMinus1()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0") "spec.ConstLong#cMinus1()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cMinus1()J:0") "spec.ConstLong#cMinus1()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cMinus1()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cOne()J"

achates_tv_active_leaf "active:spec.ConstLong#cOne()J:0" ["spec.ConstLong#cOne()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cOne()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cOne()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cOne()J:0") "spec.ConstLong#cOne()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cOne()J") (achates_tv_active% "active:spec.ConstLong#cOne()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cOne()J:0") (achates_tv_active% "active:spec.ConstLong#cOne()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cOne()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cOne()J" (achates_tv_active% "active:spec.ConstLong#cOne()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cOne()J" (achates_tv_active% "active:spec.ConstLong#cOne()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cOne()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cOne()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cOne()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cOne()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cOne()J:0") "spec.ConstLong#cOne()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cOne()J:0") (achates_tv_active% "active:spec.ConstLong#cOne()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cOne()J:0") "spec.ConstLong#cOne()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cOne()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cPow32()J"

achates_tv_active_leaf "active:spec.ConstLong#cPow32()J:0" ["spec.ConstLong#cPow32()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cPow32()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cPow32()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cPow32()J:0") "spec.ConstLong#cPow32()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cPow32()J") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cPow32()J" (achates_tv_active% "active:spec.ConstLong#cPow32()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cPow32()J" (achates_tv_active% "active:spec.ConstLong#cPow32()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cPow32()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cPow32()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cPow32()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0") "spec.ConstLong#cPow32()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cPow32()J:0") "spec.ConstLong#cPow32()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cPow32()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cShifted()J"

achates_tv_active_leaf "active:spec.ConstLong#cShifted()J:0" ["spec.ConstLong#cShifted()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cShifted()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cShifted()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cShifted()J:0") "spec.ConstLong#cShifted()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cShifted()J") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cShifted()J" (achates_tv_active% "active:spec.ConstLong#cShifted()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cShifted()J" (achates_tv_active% "active:spec.ConstLong#cShifted()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cShifted()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cShifted()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cShifted()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0") "spec.ConstLong#cShifted()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cShifted()J:0") "spec.ConstLong#cShifted()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cShifted()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cTwo()J"

achates_tv_active_leaf "active:spec.ConstLong#cTwo()J:0" ["spec.ConstLong#cTwo()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cTwo()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cTwo()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cTwo()J:0") "spec.ConstLong#cTwo()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cTwo()J") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cTwo()J" (achates_tv_active% "active:spec.ConstLong#cTwo()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cTwo()J" (achates_tv_active% "active:spec.ConstLong#cTwo()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cTwo()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cTwo()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cTwo()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0") "spec.ConstLong#cTwo()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cTwo()J:0") "spec.ConstLong#cTwo()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cTwo()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cWidenedInt()J"

achates_tv_active_leaf "active:spec.ConstLong#cWidenedInt()J:0" ["spec.ConstLong#cWidenedInt()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0") "spec.ConstLong#cWidenedInt()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cWidenedInt()J") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cWidenedInt()J" (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cWidenedInt()J" (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cWidenedInt()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cWidenedInt()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cWidenedInt()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0") "spec.ConstLong#cWidenedInt()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cWidenedInt()J:0") "spec.ConstLong#cWidenedInt()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cWidenedInt()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#cZero()J"

achates_tv_active_leaf "active:spec.ConstLong#cZero()J:0" ["spec.ConstLong#cZero()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#cZero()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#cZero()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#cZero()J:0") "spec.ConstLong#cZero()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#cZero()J") (achates_tv_active% "active:spec.ConstLong#cZero()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cZero()J:0") (achates_tv_active% "active:spec.ConstLong#cZero()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cZero()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#cZero()J" (achates_tv_active% "active:spec.ConstLong#cZero()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#cZero()J" (achates_tv_active% "active:spec.ConstLong#cZero()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#cZero()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#cZero()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#cZero()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cZero()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cZero()J:0") "spec.ConstLong#cZero()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cZero()J:0") (achates_tv_active% "active:spec.ConstLong#cZero()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#cZero()J:0") "spec.ConstLong#cZero()J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#cZero()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J"

achates_tv_active_leaf "active:spec.ConstLong#mulMinusOne(J)J:0" ["spec.ConstLong#mulMinusOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0") "spec.ConstLong#mulMinusOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J" (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J" (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0") "spec.ConstLong#mulMinusOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#mulMinusOne(J)J:0") "spec.ConstLong#mulMinusOne(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstLong#xorMin(J)J"

achates_tv_active_leaf "active:spec.ConstLong#xorMin(J)J:0" ["spec.ConstLong#xorMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0") "spec.ConstLong#xorMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstLong#xorMin(J)J") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstLong#xorMin(J)J" (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstLong#xorMin(J)J" (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstLong#xorMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstLong#xorMin(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstLong#xorMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0") "spec.ConstLong#xorMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstLong#xorMin(J)J:0") "spec.ConstLong#xorMin(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstLong#xorMin(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#addBig(J)J" _root_.spec.ConstLong.addBig

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#addOne(J)J" _root_.spec.ConstLong.addOne

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cFive()J" _root_.spec.ConstLong.cFive

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cHex()J" _root_.spec.ConstLong.cHex

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J" _root_.spec.ConstLong.cIntMaxPlus1

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cMax()J" _root_.spec.ConstLong.cMax

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cMin()J" _root_.spec.ConstLong.cMin

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cMinus1()J" _root_.spec.ConstLong.cMinus1

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cOne()J" _root_.spec.ConstLong.cOne

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cPow32()J" _root_.spec.ConstLong.cPow32

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cShifted()J" _root_.spec.ConstLong.cShifted

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cTwo()J" _root_.spec.ConstLong.cTwo

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cWidenedInt()J" _root_.spec.ConstLong.cWidenedInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#cZero()J" _root_.spec.ConstLong.cZero

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J" _root_.spec.ConstLong.mulMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstLong#xorMin(J)J" _root_.spec.ConstLong.xorMin

-- tv-method: "spec.ConstLong#addBig(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.addBig.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#addBig(J)J" _root_.spec.ConstLong.addBig [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#addOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.addOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#addOne(J)J" _root_.spec.ConstLong.addOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cFive()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cFive.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cFive()J" _root_.spec.ConstLong.cFive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cHex()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cHex.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cHex()J" _root_.spec.ConstLong.cHex [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cIntMaxPlus1()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cIntMaxPlus1.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cIntMaxPlus1()J" _root_.spec.ConstLong.cIntMaxPlus1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cMax()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cMax()J" _root_.spec.ConstLong.cMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cMin()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cMin()J" _root_.spec.ConstLong.cMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cMinus1()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cMinus1.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cMinus1()J" _root_.spec.ConstLong.cMinus1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cOne()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cOne()J" _root_.spec.ConstLong.cOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cPow32()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cPow32.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cPow32()J" _root_.spec.ConstLong.cPow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cShifted()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cShifted.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cShifted()J" _root_.spec.ConstLong.cShifted [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cTwo()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cTwo()J" _root_.spec.ConstLong.cTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cWidenedInt()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cWidenedInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cWidenedInt()J" _root_.spec.ConstLong.cWidenedInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#cZero()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.cZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#cZero()J" _root_.spec.ConstLong.cZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#mulMinusOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.mulMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#mulMinusOne(J)J" _root_.spec.ConstLong.mulMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstLong#xorMin(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstLong.xorMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstLong#xorMin(J)J" _root_.spec.ConstLong.xorMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
