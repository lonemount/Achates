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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#bodyIsIf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#continueOuterFromDo(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#doWhileInFor(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#labeled(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#longCounter(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#switchContinue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#threeExits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Loops2#whileTrueReturn(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#bodyIsIf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#continueOuterFromDo(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#doWhileInFor(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#labeled(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#longCounter(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#switchContinue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#threeExits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Loops2#whileTrueReturn(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#bodyIsIf(I)I"

achates_tv_active_leaf "active:review.Loops2#bodyIsIf(I)I:0" ["review.Loops2#bodyIsIf(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0") "review.Loops2#bodyIsIf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#bodyIsIf(I)I") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#bodyIsIf(I)I" (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#bodyIsIf(I)I" (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#bodyIsIf(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#bodyIsIf(I)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#bodyIsIf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0") "review.Loops2#bodyIsIf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#bodyIsIf(I)I:0") "review.Loops2#bodyIsIf(I)I"

achates_tv_words _root_.Ir.doc "review.Loops2#bodyIsIf(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_active_leaf "active:review.Loops2#breakOuterAfterInner(I)I:0" ["review.Loops2#breakOuterAfterInner(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0") "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I" (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I" (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0") "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#breakOuterAfterInner(I)I:0") "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_words _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I"

achates_tv_active_leaf "active:review.Loops2#continueOuterFromDo(II)I:0" ["review.Loops2#continueOuterFromDo(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0") "review.Loops2#continueOuterFromDo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I" (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I" (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0") "review.Loops2#continueOuterFromDo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#continueOuterFromDo(II)I:0") "review.Loops2#continueOuterFromDo(II)I"

achates_tv_words _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#doWhileInFor(I)I"

achates_tv_active_leaf "active:review.Loops2#doWhileInFor(I)I:0" ["review.Loops2#doWhileInFor(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0") "review.Loops2#doWhileInFor(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#doWhileInFor(I)I") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#doWhileInFor(I)I" (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#doWhileInFor(I)I" (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#doWhileInFor(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#doWhileInFor(I)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#doWhileInFor(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0") "review.Loops2#doWhileInFor(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#doWhileInFor(I)I:0") "review.Loops2#doWhileInFor(I)I"

achates_tv_words _root_.Ir.doc "review.Loops2#doWhileInFor(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#labeled(II)I"

achates_tv_active_leaf "active:review.Loops2#labeled(II)I:0" ["review.Loops2#labeled(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#labeled(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#labeled(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#labeled(II)I:0") "review.Loops2#labeled(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#labeled(II)I") (achates_tv_active% "active:review.Loops2#labeled(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#labeled(II)I:0") (achates_tv_active% "active:review.Loops2#labeled(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#labeled(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#labeled(II)I" (achates_tv_active% "active:review.Loops2#labeled(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#labeled(II)I" (achates_tv_active% "active:review.Loops2#labeled(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#labeled(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#labeled(II)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#labeled(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#labeled(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#labeled(II)I:0") "review.Loops2#labeled(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#labeled(II)I:0") (achates_tv_active% "active:review.Loops2#labeled(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#labeled(II)I:0") "review.Loops2#labeled(II)I"

achates_tv_words _root_.Ir.doc "review.Loops2#labeled(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#longCounter(J)I"

achates_tv_active_leaf "active:review.Loops2#longCounter(J)I:0" ["review.Loops2#longCounter(J)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#longCounter(J)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#longCounter(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#longCounter(J)I:0") "review.Loops2#longCounter(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#longCounter(J)I") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#longCounter(J)I" (achates_tv_active% "active:review.Loops2#longCounter(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#longCounter(J)I" (achates_tv_active% "active:review.Loops2#longCounter(J)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#longCounter(J)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#longCounter(J)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#longCounter(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0") "review.Loops2#longCounter(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#longCounter(J)I:0") "review.Loops2#longCounter(J)I"

achates_tv_words _root_.Ir.doc "review.Loops2#longCounter(J)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#switchContinue(I)I"

achates_tv_active_leaf "active:review.Loops2#switchContinue(I)I:0" ["review.Loops2#switchContinue(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0") "review.Loops2#switchContinue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#switchContinue(I)I") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#switchContinue(I)I" (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#switchContinue(I)I" (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#switchContinue(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#switchContinue(I)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#switchContinue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0") "review.Loops2#switchContinue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#switchContinue(I)I:0") "review.Loops2#switchContinue(I)I"

achates_tv_words _root_.Ir.doc "review.Loops2#switchContinue(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#threeExits(I)I"

achates_tv_active_leaf "active:review.Loops2#threeExits(I)I:0" ["review.Loops2#threeExits(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#threeExits(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#threeExits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#threeExits(I)I:0") "review.Loops2#threeExits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#threeExits(I)I") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#threeExits(I)I" (achates_tv_active% "active:review.Loops2#threeExits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#threeExits(I)I" (achates_tv_active% "active:review.Loops2#threeExits(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#threeExits(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#threeExits(I)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#threeExits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0") "review.Loops2#threeExits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#threeExits(I)I:0") "review.Loops2#threeExits(I)I"

achates_tv_words _root_.Ir.doc "review.Loops2#threeExits(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I"

achates_tv_active_leaf "active:review.Loops2#whileTrueReturn(I)I:0" ["review.Loops2#whileTrueReturn(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0") "review.Loops2#whileTrueReturn(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I" (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I" (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I"

achates_tv_route_record _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0") "review.Loops2#whileTrueReturn(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Loops2#whileTrueReturn(I)I:0") "review.Loops2#whileTrueReturn(I)I"

achates_tv_words _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.bodyIsIf.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop2 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.join3
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.switchContinue.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.breakOuterAfterInner.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.breakOuterAfterInner.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.breakOuterAfterInner.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.breakOuterAfterInner.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.breakOuterAfterInner.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.breakOuterAfterInner.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.continueOuterFromDo.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.continueOuterFromDo.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.doWhileInFor.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.doWhileInFor.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.doWhileInFor.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.doWhileInFor.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.doWhileInFor.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.doWhileInFor.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop4 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.labeled.loop4
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.labeled.loop4
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.longCounter.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.longCounter.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.longCounter.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.threeExits.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.threeExits.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.threeExits.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.whileTrueReturn.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Loops2.whileTrueReturn.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Loops2.whileTrueReturn.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#bodyIsIf(I)I" _root_.review.Loops2.bodyIsIf

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I" _root_.review.Loops2.breakOuterAfterInner

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I" _root_.review.Loops2.continueOuterFromDo

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#doWhileInFor(I)I" _root_.review.Loops2.doWhileInFor

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#labeled(II)I" _root_.review.Loops2.labeled

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#longCounter(J)I" _root_.review.Loops2.longCounter

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#switchContinue(I)I" _root_.review.Loops2.switchContinue

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#threeExits(I)I" _root_.review.Loops2.threeExits

achates_tv_scalar_entry _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I" _root_.review.Loops2.whileTrueReturn

-- tv-method: "review.Loops2#bodyIsIf(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Loops2.bodyIsIf.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#bodyIsIf(I)I" _root_.review.Loops2.bodyIsIf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Loops2#breakOuterAfterInner(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Loops2.breakOuterAfterInner.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#breakOuterAfterInner(I)I" _root_.review.Loops2.breakOuterAfterInner [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Loops2#continueOuterFromDo(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Loops2.continueOuterFromDo.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#continueOuterFromDo(II)I" _root_.review.Loops2.continueOuterFromDo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Loops2#doWhileInFor(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Loops2.doWhileInFor.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#doWhileInFor(I)I" _root_.review.Loops2.doWhileInFor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Loops2#labeled(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Loops2.labeled.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#labeled(II)I" _root_.review.Loops2.labeled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Loops2#longCounter(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Loops2.longCounter.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#longCounter(J)I" _root_.review.Loops2.longCounter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Loops2#switchContinue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Loops2.switchContinue.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#switchContinue(I)I" _root_.review.Loops2.switchContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Loops2#threeExits(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpgt,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Loops2.threeExits.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#threeExits(I)I" _root_.review.Loops2.threeExits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Loops2#whileTrueReturn(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Loops2.whileTrueReturn.tv : _root_.Sem.tv _root_.Ir.doc "review.Loops2#whileTrueReturn(I)I" _root_.review.Loops2.whileTrueReturn [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
