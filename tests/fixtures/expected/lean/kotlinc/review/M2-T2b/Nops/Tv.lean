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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 19

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 20

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 21

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#callThenIgnore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#closedRangeEnds(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#continueInDoWhile(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#downToNegative(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#emptyThen(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#half(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#nestedInline(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#repeatReturnAt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#runLabeled(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#sq(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#triple(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#untilEmpty(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#usesInline(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#usesMaxOf(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#whenBreakOuter(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#whenNoSubject(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#whileTrueFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#callThenIgnore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#closedRangeEnds(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#continueInDoWhile(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#downToNegative(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#emptyThen(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#half(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#nestedInline(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#repeatReturnAt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#runLabeled(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#sq(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#triple(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#untilEmpty(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#usesInline(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#usesMaxOf(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#whenBreakOuter(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#whenNoSubject(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#whileTrueFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I" "review.NopsKt#half(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I" "review.NopsKt#callThenIgnore(I)I" "review.NopsKt#half(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I" "review.NopsKt#triple(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I" "review.NopsKt#callThenIgnore(I)I" "review.NopsKt#triple(I)I"

achates_tv_active_leaf "active:review.NopsKt#callThenIgnore(I)I:0" ["review.NopsKt#callThenIgnore(I)I", "review.NopsKt#half(I)I", "review.NopsKt#triple(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") "review.NopsKt#callThenIgnore(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") "review.NopsKt#half(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") "review.NopsKt#triple(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#half(I)I") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#triple(I)I") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I" (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I" (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#half(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#triple(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") "review.NopsKt#callThenIgnore(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") "review.NopsKt#half(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") "review.NopsKt#triple(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#callThenIgnore(I)I:0") "review.NopsKt#callThenIgnore(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I"

achates_tv_active_leaf "active:review.NopsKt#closedRangeEnds(I)I:0" ["review.NopsKt#closedRangeEnds(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0") "review.NopsKt#closedRangeEnds(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I" (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I" (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0") "review.NopsKt#closedRangeEnds(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#closedRangeEnds(I)I:0") "review.NopsKt#closedRangeEnds(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I"

achates_tv_active_leaf "active:review.NopsKt#continueInDoWhile(I)I:0" ["review.NopsKt#continueInDoWhile(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0") "review.NopsKt#continueInDoWhile(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I" (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I" (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0") "review.NopsKt#continueInDoWhile(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#continueInDoWhile(I)I:0") "review.NopsKt#continueInDoWhile(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#downToNegative(I)I"

achates_tv_active_leaf "active:review.NopsKt#downToNegative(I)I:0" ["review.NopsKt#downToNegative(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0") "review.NopsKt#downToNegative(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#downToNegative(I)I") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#downToNegative(I)I" (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#downToNegative(I)I" (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#downToNegative(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#downToNegative(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#downToNegative(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0") "review.NopsKt#downToNegative(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#downToNegative(I)I:0") "review.NopsKt#downToNegative(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#downToNegative(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#emptyThen(I)I"

achates_tv_active_leaf "active:review.NopsKt#emptyThen(I)I:0" ["review.NopsKt#emptyThen(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0") "review.NopsKt#emptyThen(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#emptyThen(I)I") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#emptyThen(I)I" (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#emptyThen(I)I" (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#emptyThen(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#emptyThen(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#emptyThen(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0") "review.NopsKt#emptyThen(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#emptyThen(I)I:0") "review.NopsKt#emptyThen(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#emptyThen(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#half(I)I"

achates_tv_active_leaf "active:review.NopsKt#half(I)I:0" ["review.NopsKt#half(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#half(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#half(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#half(I)I:0") "review.NopsKt#half(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#half(I)I") (achates_tv_active% "active:review.NopsKt#half(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#half(I)I:0") (achates_tv_active% "active:review.NopsKt#half(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#half(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#half(I)I" (achates_tv_active% "active:review.NopsKt#half(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#half(I)I" (achates_tv_active% "active:review.NopsKt#half(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#half(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#half(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#half(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#half(I)I:0") "review.NopsKt#half(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#half(I)I:0") (achates_tv_active% "active:review.NopsKt#half(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#half(I)I:0") "review.NopsKt#half(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#half(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I" "review.NopsKt#half(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I" "review.NopsKt#ifExpressionWithCalls(II)I" "review.NopsKt#half(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I" "review.NopsKt#triple(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I" "review.NopsKt#ifExpressionWithCalls(II)I" "review.NopsKt#triple(I)I"

achates_tv_active_leaf "active:review.NopsKt#ifExpressionWithCalls(II)I:0" ["review.NopsKt#half(I)I", "review.NopsKt#ifExpressionWithCalls(II)I", "review.NopsKt#triple(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") "review.NopsKt#half(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") "review.NopsKt#triple(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#half(I)I") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#triple(I)I") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I" (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I" (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") "review.NopsKt#half(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") "review.NopsKt#triple(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifExpressionWithCalls(II)I:0") "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_active_leaf "active:review.NopsKt#ifThenBlankLines(I)I:0" ["review.NopsKt#ifThenBlankLines(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0") "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I" (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I" (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0") "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#ifThenBlankLines(I)I:0") "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#nestedInline(I)I"

achates_tv_active_leaf "active:review.NopsKt#nestedInline(I)I:0" ["review.NopsKt#nestedInline(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0") "review.NopsKt#nestedInline(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#nestedInline(I)I") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#nestedInline(I)I" (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#nestedInline(I)I" (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#nestedInline(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#nestedInline(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#nestedInline(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0") "review.NopsKt#nestedInline(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#nestedInline(I)I:0") "review.NopsKt#nestedInline(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#nestedInline(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I"

achates_tv_active_leaf "active:review.NopsKt#repeatReturnAt(I)I:0" ["review.NopsKt#repeatReturnAt(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0") "review.NopsKt#repeatReturnAt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I" (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I" (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0") "review.NopsKt#repeatReturnAt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#repeatReturnAt(I)I:0") "review.NopsKt#repeatReturnAt(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#runLabeled(I)I"

achates_tv_active_leaf "active:review.NopsKt#runLabeled(I)I:0" ["review.NopsKt#runLabeled(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0") "review.NopsKt#runLabeled(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#runLabeled(I)I") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#runLabeled(I)I" (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#runLabeled(I)I" (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#runLabeled(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#runLabeled(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#runLabeled(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0") "review.NopsKt#runLabeled(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#runLabeled(I)I:0") "review.NopsKt#runLabeled(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#runLabeled(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#sq(I)I"

achates_tv_active_leaf "active:review.NopsKt#sq(I)I:0" ["review.NopsKt#sq(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#sq(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#sq(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#sq(I)I:0") "review.NopsKt#sq(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#sq(I)I") (achates_tv_active% "active:review.NopsKt#sq(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#sq(I)I:0") (achates_tv_active% "active:review.NopsKt#sq(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#sq(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#sq(I)I" (achates_tv_active% "active:review.NopsKt#sq(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#sq(I)I" (achates_tv_active% "active:review.NopsKt#sq(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#sq(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#sq(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#sq(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#sq(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#sq(I)I:0") "review.NopsKt#sq(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#sq(I)I:0") (achates_tv_active% "active:review.NopsKt#sq(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#sq(I)I:0") "review.NopsKt#sq(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#sq(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_active_leaf "active:review.NopsKt#tailrecWithLoop(IIZ)I:0" ["review.NopsKt#tailrecWithLoop(IIZ)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0") "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I" (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I" (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0") "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#tailrecWithLoop(IIZ)I:0") "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#triple(I)I"

achates_tv_active_leaf "active:review.NopsKt#triple(I)I:0" ["review.NopsKt#triple(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#triple(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#triple(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#triple(I)I:0") "review.NopsKt#triple(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#triple(I)I") (achates_tv_active% "active:review.NopsKt#triple(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#triple(I)I:0") (achates_tv_active% "active:review.NopsKt#triple(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#triple(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#triple(I)I" (achates_tv_active% "active:review.NopsKt#triple(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#triple(I)I" (achates_tv_active% "active:review.NopsKt#triple(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#triple(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#triple(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#triple(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#triple(I)I:0") "review.NopsKt#triple(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#triple(I)I:0") (achates_tv_active% "active:review.NopsKt#triple(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#triple(I)I:0") "review.NopsKt#triple(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#triple(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#untilEmpty(II)I"

achates_tv_active_leaf "active:review.NopsKt#untilEmpty(II)I:0" ["review.NopsKt#untilEmpty(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0") "review.NopsKt#untilEmpty(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#untilEmpty(II)I") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#untilEmpty(II)I" (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#untilEmpty(II)I" (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#untilEmpty(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#untilEmpty(II)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#untilEmpty(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0") "review.NopsKt#untilEmpty(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#untilEmpty(II)I:0") "review.NopsKt#untilEmpty(II)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#untilEmpty(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#usesInline(I)I"

achates_tv_active_leaf "active:review.NopsKt#usesInline(I)I:0" ["review.NopsKt#usesInline(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0") "review.NopsKt#usesInline(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#usesInline(I)I") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#usesInline(I)I" (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#usesInline(I)I" (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#usesInline(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#usesInline(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#usesInline(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0") "review.NopsKt#usesInline(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesInline(I)I:0") "review.NopsKt#usesInline(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#usesInline(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I" "review.NopsKt#usesMaxOf(II)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:review.NopsKt#usesMaxOf(II)I:0" ["java.lang.Math#max(II)I", "review.NopsKt#usesMaxOf(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") "review.NopsKt#usesMaxOf(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I" (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I" (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") "review.NopsKt#usesMaxOf(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#usesMaxOf(II)I:0") "review.NopsKt#usesMaxOf(II)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I"

achates_tv_active_leaf "active:review.NopsKt#whenBreakOuter(II)I:0" ["review.NopsKt#whenBreakOuter(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0") "review.NopsKt#whenBreakOuter(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I" (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I" (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0") "review.NopsKt#whenBreakOuter(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenBreakOuter(II)I:0") "review.NopsKt#whenBreakOuter(II)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_active_leaf "active:review.NopsKt#whenMixedInLoop(II)I:0" ["review.NopsKt#whenMixedInLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0") "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I" (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I" (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0") "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenMixedInLoop(II)I:0") "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I"

achates_tv_active_leaf "active:review.NopsKt#whenNoSubject(II)I:0" ["review.NopsKt#whenNoSubject(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0") "review.NopsKt#whenNoSubject(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I" (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I" (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0") "review.NopsKt#whenNoSubject(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whenNoSubject(II)I:0") "review.NopsKt#whenNoSubject(II)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I"

achates_tv_active_leaf "active:review.NopsKt#whileTrueFirst(I)I:0" ["review.NopsKt#whileTrueFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0") "review.NopsKt#whileTrueFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I" (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I" (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0") "review.NopsKt#whileTrueFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueFirst(I)I:0") "review.NopsKt#whileTrueFirst(I)I"

achates_tv_words _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_active_leaf "active:review.NopsKt#whileTrueInLong(JZ)J:0" ["review.NopsKt#whileTrueInLong(JZ)J"]

achates_tv_order_key (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0") "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J" (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J" (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0")

achates_tv_reads _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_empty_reads _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_route_record _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0") "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopsKt#whileTrueInLong(JZ)J:0") "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_words _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.continueInDoWhile.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.emptyThen.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.repeatReturnAt.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.tailrecWithLoop.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.join3
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenMixedInLoop.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueInLong.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.closedRangeEnds.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopsKt.closedRangeEnds.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.closedRangeEnds.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.downToNegative.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopsKt.downToNegative.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.downToNegative.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.nestedInline.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopsKt.nestedInline.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.nestedInline.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.nestedInline.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopsKt.nestedInline.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.nestedInline.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.untilEmpty.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopsKt.untilEmpty.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.untilEmpty.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.usesInline.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopsKt.usesInline.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.usesInline.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopsKt.whenBreakOuter.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whenBreakOuter.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueFirst.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopsKt.whileTrueFirst.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopsKt.whileTrueFirst.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I" _root_.review.NopsKt.callThenIgnore

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I" _root_.review.NopsKt.closedRangeEnds

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I" _root_.review.NopsKt.continueInDoWhile

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#downToNegative(I)I" _root_.review.NopsKt.downToNegative

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#emptyThen(I)I" _root_.review.NopsKt.emptyThen

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#half(I)I" _root_.review.NopsKt.half

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I" _root_.review.NopsKt.ifExpressionWithCalls

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I" _root_.review.NopsKt.ifThenBlankLines

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#nestedInline(I)I" _root_.review.NopsKt.nestedInline

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I" _root_.review.NopsKt.repeatReturnAt

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#runLabeled(I)I" _root_.review.NopsKt.runLabeled

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#sq(I)I" _root_.review.NopsKt.sq

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I" _root_.review.NopsKt.tailrecWithLoop

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#triple(I)I" _root_.review.NopsKt.triple

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#untilEmpty(II)I" _root_.review.NopsKt.untilEmpty

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#usesInline(I)I" _root_.review.NopsKt.usesInline

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I" _root_.review.NopsKt.usesMaxOf

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I" _root_.review.NopsKt.whenBreakOuter

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I" _root_.review.NopsKt.whenMixedInLoop

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I" _root_.review.NopsKt.whenNoSubject

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I" _root_.review.NopsKt.whileTrueFirst

achates_tv_scalar_entry _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J" _root_.review.NopsKt.whileTrueInLong

-- tv-method: "review.NopsKt#half(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.half.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#half(I)I" _root_.review.NopsKt.half [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#triple(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.triple.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#triple(I)I" _root_.review.NopsKt.triple [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#callThenIgnore(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.callThenIgnore.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#callThenIgnore(I)I" _root_.review.NopsKt.callThenIgnore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#closedRangeEnds(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,op.ixor,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.closedRangeEnds.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#closedRangeEnds(I)I" _root_.review.NopsKt.closedRangeEnds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#continueInDoWhile(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.continueInDoWhile.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#continueInDoWhile(I)I" _root_.review.NopsKt.continueInDoWhile [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#downToNegative(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.downToNegative.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#downToNegative(I)I" _root_.review.NopsKt.downToNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#emptyThen(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.emptyThen.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#emptyThen(I)I" _root_.review.NopsKt.emptyThen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#ifExpressionWithCalls(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.ifExpressionWithCalls.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#ifExpressionWithCalls(II)I" _root_.review.NopsKt.ifExpressionWithCalls [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#ifThenBlankLines(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.ifThenBlankLines.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#ifThenBlankLines(I)I" _root_.review.NopsKt.ifThenBlankLines [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#nestedInline(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.nestedInline.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#nestedInline(I)I" _root_.review.NopsKt.nestedInline [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#repeatReturnAt(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.repeatReturnAt.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#repeatReturnAt(I)I" _root_.review.NopsKt.repeatReturnAt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#runLabeled(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.runLabeled.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#runLabeled(I)I" _root_.review.NopsKt.runLabeled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#sq(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.sq.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#sq(I)I" _root_.review.NopsKt.sq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#tailrecWithLoop(IIZ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmpge,op.icmple,op.icmpne,op.ineg,op.isub,op.ofBool,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.NopsKt.tailrecWithLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#tailrecWithLoop(IIZ)I" _root_.review.NopsKt.tailrecWithLoop [] [(.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#untilEmpty(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.untilEmpty.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#untilEmpty(II)I" _root_.review.NopsKt.untilEmpty [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#usesInline(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.usesInline.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#usesInline(I)I" _root_.review.NopsKt.usesInline [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#usesMaxOf(II)I" _root_.review.NopsKt.usesMaxOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NopsKt#usesMaxOf(II)I" _root_.review.NopsKt.usesMaxOf _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NopsKt#usesMaxOf(II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.usesMaxOf.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#usesMaxOf(II)I" _root_.review.NopsKt.usesMaxOf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#whenBreakOuter(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.NopsKt.whenBreakOuter.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#whenBreakOuter(II)I" _root_.review.NopsKt.whenBreakOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#whenMixedInLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.icmpne,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.whenMixedInLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#whenMixedInLoop(II)I" _root_.review.NopsKt.whenMixedInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#whenNoSubject(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.icmpne,op.imul,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.whenNoSubject.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#whenNoSubject(II)I" _root_.review.NopsKt.whenNoSubject [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#whileTrueFirst(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopsKt.whileTrueFirst.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#whileTrueFirst(I)I" _root_.review.NopsKt.whileTrueFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopsKt#whileTrueInLong(JZ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.unop,op.icmpeq,op.icmpgt,op.icmple,op.ladd,op.lcmp,op.lneg,op.lsub,op.ofBool,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem review.NopsKt.whileTrueInLong.tv : _root_.Sem.tv _root_.Ir.doc "review.NopsKt#whileTrueInLong(JZ)J" _root_.review.NopsKt.whileTrueInLong [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
