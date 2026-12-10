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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0" ["pitfall.PitCharCompareKt#arrayLess([CII)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0") "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0") "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#arrayLess([CII)Z:0") "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#compare(CC)I:0" ["pitfall.PitCharCompareKt#compare(CC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0") "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I" (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I" (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0") "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#compare(CC)I:0") "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0" ["pitfall.PitCharCompareKt#equalsMax(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0") "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0") "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#equalsMax(C)Z:0") "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0" ["pitfall.PitCharCompareKt#inRange(CCC)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0") "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0") "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#inRange(CCC)Z:0") "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#isHigh(C)Z:0" ["pitfall.PitCharCompareKt#isHigh(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0") "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0") "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isHigh(C)Z:0") "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0" ["pitfall.PitCharCompareKt#isUpperAscii(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0") "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0") "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#isUpperAscii(C)Z:0") "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#less(CC)Z:0" ["pitfall.PitCharCompareKt#less(CC)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0") "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0") "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#less(CC)Z:0") "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0" ["pitfall.PitCharCompareKt#lessAsShort(CC)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0") "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0") "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessAsShort(CC)Z:0") "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0" ["pitfall.PitCharCompareKt#lessThanNegative(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0") "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z" (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0") "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#lessThanNegative(C)Z:0") "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_active_leaf "active:pitfall.PitCharCompareKt#maxChar([C)I:0" ["pitfall.PitCharCompareKt#maxChar([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0") "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I" (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I" (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0") "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompareKt#maxChar([C)I:0") "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompareKt.maxChar.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z" _root_.pitfall.PitCharCompareKt.arrayLess

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I" _root_.pitfall.PitCharCompareKt.compare

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z" _root_.pitfall.PitCharCompareKt.equalsMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z" _root_.pitfall.PitCharCompareKt.inRange

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z" _root_.pitfall.PitCharCompareKt.isHigh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z" _root_.pitfall.PitCharCompareKt.isUpperAscii

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z" _root_.pitfall.PitCharCompareKt.less

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z" _root_.pitfall.PitCharCompareKt.lessAsShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z" _root_.pitfall.PitCharCompareKt.lessThanNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I" _root_.pitfall.PitCharCompareKt.maxChar

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#arrayLess([CII)Z" _root_.pitfall.PitCharCompareKt.arrayLess _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#arrayLess([CII)Z" _root_.pitfall.PitCharCompareKt.arrayLess _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharCompareKt#arrayLess([CII)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.C,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.arrayLess.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#arrayLess([CII)Z" _root_.pitfall.PitCharCompareKt.arrayLess [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompareKt#compare(CC)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.ofChar,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.compare.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#compare(CC)I" _root_.pitfall.PitCharCompareKt.compare [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompareKt#equalsMax(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.equalsMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#equalsMax(C)Z" _root_.pitfall.PitCharCompareKt.equalsMax [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompareKt#inRange(CCC)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.inRange.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#inRange(CCC)Z" _root_.pitfall.PitCharCompareKt.inRange [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompareKt#isHigh(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.isHigh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#isHigh(C)Z" _root_.pitfall.PitCharCompareKt.isHigh [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompareKt#isUpperAscii(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.isUpperAscii.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#isUpperAscii(C)Z" _root_.pitfall.PitCharCompareKt.isUpperAscii [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompareKt#less(CC)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.less.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#less(CC)Z" _root_.pitfall.PitCharCompareKt.less [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompareKt#lessAsShort(CC)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2s,op.icmpge,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.lessAsShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#lessAsShort(CC)Z" _root_.pitfall.PitCharCompareKt.lessAsShort [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompareKt#lessThanNegative(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.lessThanNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#lessThanNegative(C)Z" _root_.pitfall.PitCharCompareKt.lessThanNegative [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#maxChar([C)I" _root_.pitfall.PitCharCompareKt.maxChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompareKt#maxChar([C)I" _root_.pitfall.PitCharCompareKt.maxChar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharCompareKt#maxChar([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharCompareKt.maxChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompareKt#maxChar([C)I" _root_.pitfall.PitCharCompareKt.maxChar [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
