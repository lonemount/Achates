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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0" ["tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0" ["tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0") "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0") "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I:0") "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0" ["tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0") "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0") "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I:0") "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0" ["tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0") "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0") "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I:0") "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0" ["tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0") "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0") "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoInts(I)I:0") "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0" ["tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0") "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0") "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I:0") "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0" ["tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0") "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0") "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J:0") "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0" ["tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0") "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0") "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J:0") "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"

achates_tv_activation_root _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_active_leaf "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0" ["tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I" (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I:0") "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_words _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksFor.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksFor.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksFor.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksFor.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksFor.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksFor.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoInts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.twoInts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoInts.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoIntsParam.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.twoIntsParam.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoIntsParam.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoLongs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.twoLongs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoLongs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoLongsParam.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.NestedLoopsTwoBreaksKt.twoLongsParam.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.NestedLoopsTwoBreaksKt.twoLongsParam.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I" _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I" _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I" _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksFor

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I" _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I" _root_.tricky.NestedLoopsTwoBreaksKt.twoInts

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I" _root_.tricky.NestedLoopsTwoBreaksKt.twoIntsParam

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J" _root_.tricky.NestedLoopsTwoBreaksKt.twoLongs

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J" _root_.tricky.NestedLoopsTwoBreaksKt.twoLongsParam

achates_tv_scalar_entry _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I" _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.switchThenRead.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#switchThenRead(I)I" _root_.tricky.NestedLoopsTwoBreaksKt.switchThenRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.threeLevels.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#threeLevels(II)I" _root_.tricky.NestedLoopsTwoBreaksKt.threeLevels [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.twoBreaksFor.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksFor(II)I" _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksFor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoBreaksWhile(II)I" _root_.tricky.NestedLoopsTwoBreaksKt.twoBreaksWhile [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.twoInts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoInts(I)I" _root_.tricky.NestedLoopsTwoBreaksKt.twoInts [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.twoIntsParam.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoIntsParam(III)I" _root_.tricky.NestedLoopsTwoBreaksKt.twoIntsParam [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.twoLongs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongs(I)J" _root_.tricky.NestedLoopsTwoBreaksKt.twoLongs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.lmul,op.lsub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.twoLongsParam.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#twoLongsParam(JJI)J" _root_.tricky.NestedLoopsTwoBreaksKt.twoLongsParam [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.imul,op.ineg,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead.tv : _root_.Sem.tv _root_.Ir.doc "tricky.NestedLoopsTwoBreaksKt#whileSwitchThenRead(I)I" _root_.tricky.NestedLoopsTwoBreaksKt.whileSwitchThenRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
