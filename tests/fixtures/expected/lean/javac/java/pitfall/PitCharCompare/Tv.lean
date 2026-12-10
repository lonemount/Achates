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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#compare(CC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#less(CC)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#compare(CC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#less(CC)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompare#arrayLess([CII)Z:0" ["pitfall.PitCharCompare#arrayLess([CII)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0") "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z" (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z" (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0") "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#arrayLess([CII)Z:0") "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I"

achates_tv_active_leaf "active:pitfall.PitCharCompare#compare(CC)I:0" ["pitfall.PitCharCompare#compare(CC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0") "pitfall.PitCharCompare#compare(CC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I" (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I" (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0") "pitfall.PitCharCompare#compare(CC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#compare(CC)I:0") "pitfall.PitCharCompare#compare(CC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompare#equalsMax(C)Z:0" ["pitfall.PitCharCompare#equalsMax(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0") "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z" (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z" (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0") "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#equalsMax(C)Z:0") "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompare#inRange(CCC)Z:0" ["pitfall.PitCharCompare#inRange(CCC)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0") "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z" (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z" (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0") "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#inRange(CCC)Z:0") "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompare#isHigh(C)Z:0" ["pitfall.PitCharCompare#isHigh(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0") "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z" (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z" (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0") "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isHigh(C)Z:0") "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0" ["pitfall.PitCharCompare#isUpperAscii(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0") "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z" (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z" (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0") "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#isUpperAscii(C)Z:0") "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompare#less(CC)Z:0" ["pitfall.PitCharCompare#less(CC)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0") "pitfall.PitCharCompare#less(CC)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z" (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z" (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0") "pitfall.PitCharCompare#less(CC)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#less(CC)Z:0") "pitfall.PitCharCompare#less(CC)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0" ["pitfall.PitCharCompare#lessAsShort(CC)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0") "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z" (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z" (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0") "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessAsShort(CC)Z:0") "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0" ["pitfall.PitCharCompare#lessThanNegative(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0") "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z" (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z" (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0") "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#lessThanNegative(C)Z:0") "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_active_leaf "active:pitfall.PitCharCompare#maxChar([C)I:0" ["pitfall.PitCharCompare#maxChar([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0") "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I" (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I" (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0") "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharCompare#maxChar([C)I:0") "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharCompare.maxChar.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z" _root_.pitfall.PitCharCompare.arrayLess

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I" _root_.pitfall.PitCharCompare.compare

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z" _root_.pitfall.PitCharCompare.equalsMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z" _root_.pitfall.PitCharCompare.inRange

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z" _root_.pitfall.PitCharCompare.isHigh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z" _root_.pitfall.PitCharCompare.isUpperAscii

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z" _root_.pitfall.PitCharCompare.less

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z" _root_.pitfall.PitCharCompare.lessAsShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z" _root_.pitfall.PitCharCompare.lessThanNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I" _root_.pitfall.PitCharCompare.maxChar

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#arrayLess([CII)Z" _root_.pitfall.PitCharCompare.arrayLess _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#arrayLess([CII)Z" _root_.pitfall.PitCharCompare.arrayLess _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharCompare#arrayLess([CII)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.C,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitCharCompare.arrayLess.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#arrayLess([CII)Z" _root_.pitfall.PitCharCompare.arrayLess [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompare#compare(CC)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.ofChar,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharCompare.compare.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#compare(CC)I" _root_.pitfall.PitCharCompare.compare [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompare#equalsMax(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompare.equalsMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#equalsMax(C)Z" _root_.pitfall.PitCharCompare.equalsMax [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompare#inRange(CCC)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompare.inRange.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#inRange(CCC)Z" _root_.pitfall.PitCharCompare.inRange [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompare#isHigh(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompare.isHigh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#isHigh(C)Z" _root_.pitfall.PitCharCompare.isHigh [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompare#isUpperAscii(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompare.isUpperAscii.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#isUpperAscii(C)Z" _root_.pitfall.PitCharCompare.isUpperAscii [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompare#less(CC)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompare.less.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#less(CC)Z" _root_.pitfall.PitCharCompare.less [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompare#lessAsShort(CC)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2s,op.icmpge,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompare.lessAsShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#lessAsShort(CC)Z" _root_.pitfall.PitCharCompare.lessAsShort [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharCompare#lessThanNegative(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharCompare.lessThanNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#lessThanNegative(C)Z" _root_.pitfall.PitCharCompare.lessThanNegative [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#maxChar([C)I" _root_.pitfall.PitCharCompare.maxChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharCompare#maxChar([C)I" _root_.pitfall.PitCharCompare.maxChar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharCompare#maxChar([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharCompare.maxChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharCompare#maxChar([C)I" _root_.pitfall.PitCharCompare.maxChar [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
