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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0" ["tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#switchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0" ["tricky.NestedLoopsTwoBreaks#threeLevels(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0") "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0") "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#threeLevels(II)I:0") "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0" ["tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0") "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0") "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I:0") "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0" ["tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0") "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0") "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I:0") "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0" ["tricky.NestedLoopsTwoBreaks#twoInts(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0") "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0") "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoInts(I)I:0") "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0" ["tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0") "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0") "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I:0") "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0" ["tricky.NestedLoopsTwoBreaks#twoLongs(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0") "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0") "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongs(I)J:0") "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0" ["tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0") "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0") "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J:0") "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0" ["tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.switchThenRead.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.threeLevels.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoBreaksFor.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.twoBreaksFor.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoBreaksFor.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoBreaksFor.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.twoBreaksFor.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoBreaksFor.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoBreaksWhile.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.twoBreaksWhile.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoBreaksWhile.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoBreaksWhile.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.twoBreaksWhile.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoBreaksWhile.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoInts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.twoInts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoInts.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoIntsParam.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.twoIntsParam.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoIntsParam.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoLongs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.twoLongs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoLongs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoLongsParam.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaks.twoLongsParam.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaks.twoLongsParam.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I" _root_.tricky.NestedLoopsTwoBreaks.switchThenRead

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I" _root_.tricky.NestedLoopsTwoBreaks.threeLevels

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I" _root_.tricky.NestedLoopsTwoBreaks.twoBreaksFor

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I" _root_.tricky.NestedLoopsTwoBreaks.twoBreaksWhile

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I" _root_.tricky.NestedLoopsTwoBreaks.twoInts

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I" _root_.tricky.NestedLoopsTwoBreaks.twoIntsParam

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J" _root_.tricky.NestedLoopsTwoBreaks.twoLongs

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J" _root_.tricky.NestedLoopsTwoBreaks.twoLongsParam

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I" _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead

-- tv-method: "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.switchThenRead.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#switchThenRead(I)I" _root_.tricky.NestedLoopsTwoBreaks.switchThenRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaks#threeLevels(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.threeLevels.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#threeLevels(II)I" _root_.tricky.NestedLoopsTwoBreaks.threeLevels [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.twoBreaksFor.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksFor(II)I" _root_.tricky.NestedLoopsTwoBreaks.twoBreaksFor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.twoBreaksWhile.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoBreaksWhile(II)I" _root_.tricky.NestedLoopsTwoBreaks.twoBreaksWhile [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaks#twoInts(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.twoInts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoInts(I)I" _root_.tricky.NestedLoopsTwoBreaks.twoInts [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.twoIntsParam.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoIntsParam(III)I" _root_.tricky.NestedLoopsTwoBreaks.twoIntsParam [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaks#twoLongs(I)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.twoLongs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongs(I)J" _root_.tricky.NestedLoopsTwoBreaks.twoLongs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.lmul,op.lsub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.twoLongsParam.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#twoLongsParam(JJI)J" _root_.tricky.NestedLoopsTwoBreaks.twoLongsParam [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.imul,op.ineg,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaks.whileSwitchThenRead.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaks#whileSwitchThenRead(I)I" _root_.tricky.NestedLoopsTwoBreaks.whileSwitchThenRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
