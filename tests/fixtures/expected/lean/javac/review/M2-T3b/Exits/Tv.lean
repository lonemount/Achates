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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#blockInLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#blockThenLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#bothContinue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#breakTwo(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#contOuter(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#doWhile(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#longs(JI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#onePath(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#onlyReturn(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#switchInLoops(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#three(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Exits#through(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#blockInLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#blockThenLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#bothContinue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#breakTwo(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#contOuter(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#doWhile(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#longs(JI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#onePath(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#onlyReturn(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#switchInLoops(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#three(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Exits#through(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#blockInLoop(I)I"

achates_tv_active_leaf "active:rv.Exits#blockInLoop(I)I:0" ["rv.Exits#blockInLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0") "rv.Exits#blockInLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#blockInLoop(I)I") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#blockInLoop(I)I" (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#blockInLoop(I)I" (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#blockInLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#blockInLoop(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#blockInLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0") "rv.Exits#blockInLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockInLoop(I)I:0") "rv.Exits#blockInLoop(I)I"

achates_tv_words _root_.Ir.doc "rv.Exits#blockInLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#blockThenLoop(I)I"

achates_tv_active_leaf "active:rv.Exits#blockThenLoop(I)I:0" ["rv.Exits#blockThenLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0") "rv.Exits#blockThenLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#blockThenLoop(I)I") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#blockThenLoop(I)I" (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#blockThenLoop(I)I" (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#blockThenLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#blockThenLoop(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#blockThenLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0") "rv.Exits#blockThenLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#blockThenLoop(I)I:0") "rv.Exits#blockThenLoop(I)I"

achates_tv_words _root_.Ir.doc "rv.Exits#blockThenLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#bothContinue(I)I"

achates_tv_active_leaf "active:rv.Exits#bothContinue(I)I:0" ["rv.Exits#bothContinue(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0") "rv.Exits#bothContinue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#bothContinue(I)I") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#bothContinue(I)I" (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#bothContinue(I)I" (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#bothContinue(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#bothContinue(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#bothContinue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0") "rv.Exits#bothContinue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#bothContinue(I)I:0") "rv.Exits#bothContinue(I)I"

achates_tv_words _root_.Ir.doc "rv.Exits#bothContinue(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#breakTwo(II)I"

achates_tv_active_leaf "active:rv.Exits#breakTwo(II)I:0" ["rv.Exits#breakTwo(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0") "rv.Exits#breakTwo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#breakTwo(II)I") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#breakTwo(II)I" (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#breakTwo(II)I" (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#breakTwo(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#breakTwo(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#breakTwo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0") "rv.Exits#breakTwo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#breakTwo(II)I:0") "rv.Exits#breakTwo(II)I"

achates_tv_words _root_.Ir.doc "rv.Exits#breakTwo(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#contOuter(II)I"

achates_tv_active_leaf "active:rv.Exits#contOuter(II)I:0" ["rv.Exits#contOuter(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#contOuter(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#contOuter(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#contOuter(II)I:0") "rv.Exits#contOuter(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#contOuter(II)I") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#contOuter(II)I" (achates_tv_active% "active:rv.Exits#contOuter(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#contOuter(II)I" (achates_tv_active% "active:rv.Exits#contOuter(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#contOuter(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#contOuter(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#contOuter(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0") "rv.Exits#contOuter(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#contOuter(II)I:0") "rv.Exits#contOuter(II)I"

achates_tv_words _root_.Ir.doc "rv.Exits#contOuter(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#doWhile(I)I"

achates_tv_active_leaf "active:rv.Exits#doWhile(I)I:0" ["rv.Exits#doWhile(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#doWhile(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#doWhile(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#doWhile(I)I:0") "rv.Exits#doWhile(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#doWhile(I)I") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#doWhile(I)I" (achates_tv_active% "active:rv.Exits#doWhile(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#doWhile(I)I" (achates_tv_active% "active:rv.Exits#doWhile(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#doWhile(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#doWhile(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#doWhile(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0") "rv.Exits#doWhile(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#doWhile(I)I:0") "rv.Exits#doWhile(I)I"

achates_tv_words _root_.Ir.doc "rv.Exits#doWhile(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#longs(JI)Z"

achates_tv_active_leaf "active:rv.Exits#longs(JI)Z:0" ["rv.Exits#longs(JI)Z"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#longs(JI)Z:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#longs(JI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#longs(JI)Z:0") "rv.Exits#longs(JI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#longs(JI)Z") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#longs(JI)Z" (achates_tv_active% "active:rv.Exits#longs(JI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#longs(JI)Z" (achates_tv_active% "active:rv.Exits#longs(JI)Z:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#longs(JI)Z"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#longs(JI)Z"

achates_tv_route_record _root_.Ir.doc "rv.Exits#longs(JI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0") "rv.Exits#longs(JI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#longs(JI)Z:0") "rv.Exits#longs(JI)Z"

achates_tv_words _root_.Ir.doc "rv.Exits#longs(JI)Z"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#onePath(I)I"

achates_tv_active_leaf "active:rv.Exits#onePath(I)I:0" ["rv.Exits#onePath(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#onePath(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#onePath(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#onePath(I)I:0") "rv.Exits#onePath(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#onePath(I)I") (achates_tv_active% "active:rv.Exits#onePath(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onePath(I)I:0") (achates_tv_active% "active:rv.Exits#onePath(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onePath(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#onePath(I)I" (achates_tv_active% "active:rv.Exits#onePath(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#onePath(I)I" (achates_tv_active% "active:rv.Exits#onePath(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#onePath(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#onePath(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#onePath(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onePath(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onePath(I)I:0") "rv.Exits#onePath(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onePath(I)I:0") (achates_tv_active% "active:rv.Exits#onePath(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onePath(I)I:0") "rv.Exits#onePath(I)I"

achates_tv_words _root_.Ir.doc "rv.Exits#onePath(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#onlyReturn(I)I"

achates_tv_active_leaf "active:rv.Exits#onlyReturn(I)I:0" ["rv.Exits#onlyReturn(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0") "rv.Exits#onlyReturn(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#onlyReturn(I)I") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#onlyReturn(I)I" (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#onlyReturn(I)I" (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#onlyReturn(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#onlyReturn(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#onlyReturn(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0") "rv.Exits#onlyReturn(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#onlyReturn(I)I:0") "rv.Exits#onlyReturn(I)I"

achates_tv_words _root_.Ir.doc "rv.Exits#onlyReturn(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#switchInLoops(II)I"

achates_tv_active_leaf "active:rv.Exits#switchInLoops(II)I:0" ["rv.Exits#switchInLoops(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0") "rv.Exits#switchInLoops(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#switchInLoops(II)I") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#switchInLoops(II)I" (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#switchInLoops(II)I" (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#switchInLoops(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#switchInLoops(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#switchInLoops(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0") "rv.Exits#switchInLoops(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#switchInLoops(II)I:0") "rv.Exits#switchInLoops(II)I"

achates_tv_words _root_.Ir.doc "rv.Exits#switchInLoops(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#three(III)I"

achates_tv_active_leaf "active:rv.Exits#three(III)I:0" ["rv.Exits#three(III)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#three(III)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#three(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#three(III)I:0") "rv.Exits#three(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#three(III)I") (achates_tv_active% "active:rv.Exits#three(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#three(III)I:0") (achates_tv_active% "active:rv.Exits#three(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#three(III)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#three(III)I" (achates_tv_active% "active:rv.Exits#three(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#three(III)I" (achates_tv_active% "active:rv.Exits#three(III)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#three(III)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#three(III)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#three(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#three(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#three(III)I:0") "rv.Exits#three(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#three(III)I:0") (achates_tv_active% "active:rv.Exits#three(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#three(III)I:0") "rv.Exits#three(III)I"

achates_tv_words _root_.Ir.doc "rv.Exits#three(III)I"

achates_tv_activation_root _root_.Ir.doc "rv.Exits#through(II)I"

achates_tv_active_leaf "active:rv.Exits#through(II)I:0" ["rv.Exits#through(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Exits#through(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Exits#through(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Exits#through(II)I:0") "rv.Exits#through(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Exits#through(II)I") (achates_tv_active% "active:rv.Exits#through(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#through(II)I:0") (achates_tv_active% "active:rv.Exits#through(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#through(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Exits#through(II)I" (achates_tv_active% "active:rv.Exits#through(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Exits#through(II)I" (achates_tv_active% "active:rv.Exits#through(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Exits#through(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Exits#through(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Exits#through(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#through(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#through(II)I:0") "rv.Exits#through(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#through(II)I:0") (achates_tv_active% "active:rv.Exits#through(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Exits#through(II)I:0") "rv.Exits#through(II)I"

achates_tv_words _root_.Ir.doc "rv.Exits#through(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockInLoop.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.bothContinue.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onePath.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop2 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.switchInLoops.loop5 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop2 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.join3
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.three.loop4 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockThenLoop.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Exits.blockThenLoop.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.blockThenLoop.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.breakTwo.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Exits.breakTwo.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.breakTwo.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.breakTwo.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Exits.breakTwo.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.breakTwo.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Exits.contOuter.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.contOuter.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.doWhile.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Exits.doWhile.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.doWhile.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.longs.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Exits.longs.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.longs.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onlyReturn.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Exits.onlyReturn.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.onlyReturn.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.through.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Exits.through.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Exits.through.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#blockInLoop(I)I" _root_.rv.Exits.blockInLoop

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#blockThenLoop(I)I" _root_.rv.Exits.blockThenLoop

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#bothContinue(I)I" _root_.rv.Exits.bothContinue

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#breakTwo(II)I" _root_.rv.Exits.breakTwo

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#contOuter(II)I" _root_.rv.Exits.contOuter

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#doWhile(I)I" _root_.rv.Exits.doWhile

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#longs(JI)Z" _root_.rv.Exits.longs

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#onePath(I)I" _root_.rv.Exits.onePath

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#onlyReturn(I)I" _root_.rv.Exits.onlyReturn

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#switchInLoops(II)I" _root_.rv.Exits.switchInLoops

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#three(III)I" _root_.rv.Exits.three

achates_tv_scalar_entry _root_.Ir.doc "rv.Exits#through(II)I" _root_.rv.Exits.through

-- tv-method: "rv.Exits#blockInLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.blockInLoop.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#blockInLoop(I)I" _root_.rv.Exits.blockInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#blockThenLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.blockThenLoop.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#blockThenLoop(I)I" _root_.rv.Exits.blockThenLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#bothContinue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.bothContinue.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#bothContinue(I)I" _root_.rv.Exits.bothContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#breakTwo(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmplt,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.breakTwo.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#breakTwo(II)I" _root_.rv.Exits.breakTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#contOuter(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.contOuter.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#contOuter(II)I" _root_.rv.Exits.contOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#doWhile(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.doWhile.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#doWhile(I)I" _root_.rv.Exits.doWhile [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#longs(JI)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.icmpgt,op.icmplt,op.icmpne,op.ladd,op.lcmp,op.lmul,op.lrem,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem rv.Exits.longs.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#longs(JI)Z" _root_.rv.Exits.longs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#onePath(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.onePath.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#onePath(I)I" _root_.rv.Exits.onePath [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#onlyReturn(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.onlyReturn.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#onlyReturn(I)I" _root_.rv.Exits.onlyReturn [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#switchInLoops(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.imul,op.irem,op.isub,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Exits.switchInLoops.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#switchInLoops(II)I" _root_.rv.Exits.switchInLoops [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#three(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.imul,op.irem,op.isub,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.three.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#three(III)I" _root_.rv.Exits.three [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Exits#through(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Exits.through.tv : _root_.Sem.tv _root_.Ir.doc "rv.Exits#through(II)I" _root_.rv.Exits.through [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
