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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 22

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 23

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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 22 2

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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#boolArith(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#callInCall(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#deepArg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#divThenSpin(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#dup2Long(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#dupX1Result(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#flushResult(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#g(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#iincBetween(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#isPos(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#lg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#mix(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#mixed(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#pop2TwoResults(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#resultDivisor(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#shallowArg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#spin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#storeAcross(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#swapResult(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#switchArms(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#two(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#twoDeepArgs(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#wideSlots(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CallOrder#zChain(I)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#boolArith(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#callInCall(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#deepArg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#divThenSpin(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#dup2Long(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#dupX1Result(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#flushResult(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#g(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#iincBetween(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#isPos(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#lg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#mix(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#mixed(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#pop2TwoResults(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#resultDivisor(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#shallowArg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#spin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#storeAcross(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#swapResult(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#switchArms(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#two(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#twoDeepArgs(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#wideSlots(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CallOrder#zChain(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#boolArith(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#boolArith(I)I" "review.CallOrder#isPos(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#boolArith(I)I" "review.CallOrder#boolArith(I)I" "review.CallOrder#isPos(I)Z"

achates_tv_active_leaf "active:review.CallOrder#boolArith(I)I:0" ["review.CallOrder#boolArith(I)I", "review.CallOrder#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") "review.CallOrder#boolArith(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") "review.CallOrder#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#boolArith(I)I") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#isPos(I)Z") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#boolArith(I)I" (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#boolArith(I)I" (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#boolArith(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#boolArith(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#boolArith(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") "review.CallOrder#boolArith(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") "review.CallOrder#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#boolArith(I)I:0") "review.CallOrder#boolArith(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#boolArith(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#callInCall(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#callInCall(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#callInCall(I)I" "review.CallOrder#callInCall(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#callInCall(I)I:0" ["review.CallOrder#callInCall(I)I", "review.CallOrder#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") "review.CallOrder#callInCall(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") "review.CallOrder#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#callInCall(I)I") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#callInCall(I)I" (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#callInCall(I)I" (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#callInCall(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#callInCall(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#callInCall(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") "review.CallOrder#callInCall(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#callInCall(I)I:0") "review.CallOrder#callInCall(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#callInCall(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#deepArg(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#deepArg(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#deepArg(I)I" "review.CallOrder#deepArg(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#deepArg(I)I:0" ["review.CallOrder#deepArg(I)I", "review.CallOrder#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") "review.CallOrder#deepArg(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") "review.CallOrder#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#deepArg(I)I") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#deepArg(I)I" (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#deepArg(I)I" (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#deepArg(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#deepArg(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#deepArg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") "review.CallOrder#deepArg(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#deepArg(I)I:0") "review.CallOrder#deepArg(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#deepArg(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#divThenSpin(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#divThenSpin(II)I" "review.CallOrder#spin(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#divThenSpin(II)I" "review.CallOrder#divThenSpin(II)I" "review.CallOrder#spin(I)I"

achates_tv_active_leaf "active:review.CallOrder#divThenSpin(II)I:0" ["review.CallOrder#divThenSpin(II)I", "review.CallOrder#spin(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") "review.CallOrder#divThenSpin(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") "review.CallOrder#spin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#divThenSpin(II)I") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#spin(I)I") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#divThenSpin(II)I" (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#divThenSpin(II)I" (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#divThenSpin(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#divThenSpin(II)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#divThenSpin(II)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#spin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") "review.CallOrder#divThenSpin(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") "review.CallOrder#spin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#divThenSpin(II)I:0") "review.CallOrder#divThenSpin(II)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#divThenSpin(II)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#dup2Long(J)J"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#dup2Long(J)J" "review.CallOrder#lg(J)J"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#dup2Long(J)J" "review.CallOrder#dup2Long(J)J" "review.CallOrder#lg(J)J"

achates_tv_active_leaf "active:review.CallOrder#dup2Long(J)J:0" ["review.CallOrder#dup2Long(J)J", "review.CallOrder#lg(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") "review.CallOrder#dup2Long(J)J"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") "review.CallOrder#lg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#dup2Long(J)J") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#lg(J)J") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#dup2Long(J)J" (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#dup2Long(J)J" (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#dup2Long(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#dup2Long(J)J"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#dup2Long(J)J"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#lg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") "review.CallOrder#dup2Long(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") "review.CallOrder#lg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dup2Long(J)J:0") "review.CallOrder#dup2Long(J)J"

achates_tv_words _root_.Ir.doc "review.CallOrder#dup2Long(J)J"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#dupX1Result(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#dupX1Result(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#dupX1Result(I)I" "review.CallOrder#dupX1Result(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#dupX1Result(I)I:0" ["review.CallOrder#dupX1Result(I)I", "review.CallOrder#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") "review.CallOrder#dupX1Result(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") "review.CallOrder#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#dupX1Result(I)I") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#dupX1Result(I)I" (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#dupX1Result(I)I" (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#dupX1Result(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#dupX1Result(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#dupX1Result(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") "review.CallOrder#dupX1Result(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#dupX1Result(I)I:0") "review.CallOrder#dupX1Result(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#dupX1Result(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#flushResult(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#flushResult(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#flushResult(I)I" "review.CallOrder#flushResult(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#flushResult(I)I:0" ["review.CallOrder#flushResult(I)I", "review.CallOrder#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") "review.CallOrder#flushResult(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") "review.CallOrder#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#flushResult(I)I") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#flushResult(I)I" (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#flushResult(I)I" (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#flushResult(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#flushResult(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#flushResult(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") "review.CallOrder#flushResult(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#flushResult(I)I:0") "review.CallOrder#flushResult(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#flushResult(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#g(I)I:0" ["review.CallOrder#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#g(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.CallOrder#g(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#g(I)I:0") "review.CallOrder#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#g(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#g(I)I:0") (achates_tv_active% "active:review.CallOrder#g(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#g(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#g(I)I" (achates_tv_active% "active:review.CallOrder#g(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#g(I)I" (achates_tv_active% "active:review.CallOrder#g(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#g(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#g(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#g(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#g(I)I:0") (achates_tv_active% "active:review.CallOrder#g(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#g(I)I:0") "review.CallOrder#g(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#g(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#iincBetween(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#iincBetween(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#iincBetween(I)I" "review.CallOrder#iincBetween(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#iincBetween(I)I:0" ["review.CallOrder#g(I)I", "review.CallOrder#iincBetween(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") "review.CallOrder#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") "review.CallOrder#iincBetween(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#iincBetween(I)I") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#iincBetween(I)I" (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#iincBetween(I)I" (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#iincBetween(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#iincBetween(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#iincBetween(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") "review.CallOrder#iincBetween(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#iincBetween(I)I:0") "review.CallOrder#iincBetween(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#iincBetween(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#isPos(I)Z"

achates_tv_active_leaf "active:review.CallOrder#isPos(I)Z:0" ["review.CallOrder#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0") "review.CallOrder#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#isPos(I)Z") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#isPos(I)Z" (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#isPos(I)Z" (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#isPos(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0") "review.CallOrder#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#isPos(I)Z:0") "review.CallOrder#isPos(I)Z"

achates_tv_words _root_.Ir.doc "review.CallOrder#isPos(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#lg(J)J"

achates_tv_active_leaf "active:review.CallOrder#lg(J)J:0" ["review.CallOrder#lg(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#lg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.CallOrder#lg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#lg(J)J:0") "review.CallOrder#lg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#lg(J)J") (achates_tv_active% "active:review.CallOrder#lg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#lg(J)J:0") (achates_tv_active% "active:review.CallOrder#lg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#lg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#lg(J)J" (achates_tv_active% "active:review.CallOrder#lg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#lg(J)J" (achates_tv_active% "active:review.CallOrder#lg(J)J:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#lg(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#lg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#lg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#lg(J)J:0") "review.CallOrder#lg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#lg(J)J:0") (achates_tv_active% "active:review.CallOrder#lg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#lg(J)J:0") "review.CallOrder#lg(J)J"

achates_tv_words _root_.Ir.doc "review.CallOrder#lg(J)J"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#mix(JI)J"

achates_tv_active_leaf "active:review.CallOrder#mix(JI)J:0" ["review.CallOrder#mix(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#mix(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.CallOrder#mix(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#mix(JI)J:0") "review.CallOrder#mix(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#mix(JI)J") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#mix(JI)J" (achates_tv_active% "active:review.CallOrder#mix(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#mix(JI)J" (achates_tv_active% "active:review.CallOrder#mix(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#mix(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#mix(JI)J"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#mix(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0") "review.CallOrder#mix(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mix(JI)J:0") "review.CallOrder#mix(JI)J"

achates_tv_words _root_.Ir.doc "review.CallOrder#mix(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#mixed(JI)J"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#mixed(JI)J" "review.CallOrder#mix(JI)J"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#mixed(JI)J" "review.CallOrder#mixed(JI)J" "review.CallOrder#mix(JI)J"

achates_tv_active_leaf "active:review.CallOrder#mixed(JI)J:0" ["review.CallOrder#mix(JI)J", "review.CallOrder#mixed(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") "review.CallOrder#mix(JI)J"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") "review.CallOrder#mixed(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#mix(JI)J") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#mixed(JI)J") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#mixed(JI)J" (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#mixed(JI)J" (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#mixed(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#mixed(JI)J"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#mixed(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") "review.CallOrder#mix(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") "review.CallOrder#mixed(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#mixed(JI)J:0") "review.CallOrder#mixed(JI)J"

achates_tv_words _root_.Ir.doc "review.CallOrder#mixed(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I" "review.CallOrder#pop2TwoResults(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#pop2TwoResults(I)I:0" ["review.CallOrder#g(I)I", "review.CallOrder#pop2TwoResults(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") "review.CallOrder#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") "review.CallOrder#pop2TwoResults(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I" (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I" (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") "review.CallOrder#pop2TwoResults(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#pop2TwoResults(I)I:0") "review.CallOrder#pop2TwoResults(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#resultDivisor(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#resultDivisor(II)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#resultDivisor(II)I" "review.CallOrder#resultDivisor(II)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#resultDivisor(II)I:0" ["review.CallOrder#g(I)I", "review.CallOrder#resultDivisor(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") "review.CallOrder#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") "review.CallOrder#resultDivisor(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#resultDivisor(II)I") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#resultDivisor(II)I" (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#resultDivisor(II)I" (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#resultDivisor(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#resultDivisor(II)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#resultDivisor(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") "review.CallOrder#resultDivisor(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#resultDivisor(II)I:0") "review.CallOrder#resultDivisor(II)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#resultDivisor(II)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#shallowArg(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#shallowArg(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#shallowArg(I)I" "review.CallOrder#shallowArg(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#shallowArg(I)I:0" ["review.CallOrder#g(I)I", "review.CallOrder#shallowArg(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") "review.CallOrder#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") "review.CallOrder#shallowArg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#shallowArg(I)I") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#shallowArg(I)I" (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#shallowArg(I)I" (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#shallowArg(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#shallowArg(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#shallowArg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") "review.CallOrder#shallowArg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#shallowArg(I)I:0") "review.CallOrder#shallowArg(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#shallowArg(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#spin(I)I"

achates_tv_active_leaf "active:review.CallOrder#spin(I)I:0" ["review.CallOrder#spin(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#spin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.CallOrder#spin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#spin(I)I:0") "review.CallOrder#spin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#spin(I)I") (achates_tv_active% "active:review.CallOrder#spin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#spin(I)I:0") (achates_tv_active% "active:review.CallOrder#spin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#spin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#spin(I)I" (achates_tv_active% "active:review.CallOrder#spin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#spin(I)I" (achates_tv_active% "active:review.CallOrder#spin(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#spin(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#spin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#spin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#spin(I)I:0") "review.CallOrder#spin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#spin(I)I:0") (achates_tv_active% "active:review.CallOrder#spin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#spin(I)I:0") "review.CallOrder#spin(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#spin(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#storeAcross(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#storeAcross(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#storeAcross(I)I" "review.CallOrder#storeAcross(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#storeAcross(I)I:0" ["review.CallOrder#g(I)I", "review.CallOrder#storeAcross(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") "review.CallOrder#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") "review.CallOrder#storeAcross(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#storeAcross(I)I") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#storeAcross(I)I" (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#storeAcross(I)I" (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#storeAcross(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#storeAcross(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#storeAcross(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") "review.CallOrder#storeAcross(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#storeAcross(I)I:0") "review.CallOrder#storeAcross(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#storeAcross(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#swapResult(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#swapResult(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#swapResult(I)I" "review.CallOrder#swapResult(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#swapResult(I)I:0" ["review.CallOrder#g(I)I", "review.CallOrder#swapResult(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") "review.CallOrder#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") "review.CallOrder#swapResult(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#swapResult(I)I") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#swapResult(I)I" (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#swapResult(I)I" (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#swapResult(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#swapResult(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#swapResult(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") "review.CallOrder#swapResult(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#swapResult(I)I:0") "review.CallOrder#swapResult(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#swapResult(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#switchArms(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#switchArms(II)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#switchArms(II)I" "review.CallOrder#switchArms(II)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#switchArms(II)I:0" ["review.CallOrder#g(I)I", "review.CallOrder#switchArms(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") "review.CallOrder#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") "review.CallOrder#switchArms(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#switchArms(II)I") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#switchArms(II)I" (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#switchArms(II)I" (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#switchArms(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#switchArms(II)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#switchArms(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") "review.CallOrder#switchArms(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#switchArms(II)I:0") "review.CallOrder#switchArms(II)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#switchArms(II)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#two(II)I"

achates_tv_active_leaf "active:review.CallOrder#two(II)I:0" ["review.CallOrder#two(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#two(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.CallOrder#two(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#two(II)I:0") "review.CallOrder#two(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#two(II)I") (achates_tv_active% "active:review.CallOrder#two(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#two(II)I:0") (achates_tv_active% "active:review.CallOrder#two(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#two(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#two(II)I" (achates_tv_active% "active:review.CallOrder#two(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#two(II)I" (achates_tv_active% "active:review.CallOrder#two(II)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#two(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#two(II)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#two(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#two(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#two(II)I:0") "review.CallOrder#two(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#two(II)I:0") (achates_tv_active% "active:review.CallOrder#two(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#two(II)I:0") "review.CallOrder#two(II)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#two(II)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I" "review.CallOrder#two(II)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I" "review.CallOrder#twoDeepArgs(II)I" "review.CallOrder#two(II)I"

achates_tv_active_leaf "active:review.CallOrder#twoDeepArgs(II)I:0" ["review.CallOrder#two(II)I", "review.CallOrder#twoDeepArgs(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") "review.CallOrder#two(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") "review.CallOrder#twoDeepArgs(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#two(II)I") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I" (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I" (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") "review.CallOrder#two(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") "review.CallOrder#twoDeepArgs(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#twoDeepArgs(II)I:0") "review.CallOrder#twoDeepArgs(II)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#wideSlots(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#wideSlots(I)I" "review.CallOrder#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#wideSlots(I)I" "review.CallOrder#wideSlots(I)I" "review.CallOrder#g(I)I"

achates_tv_active_leaf "active:review.CallOrder#wideSlots(I)I:0" ["review.CallOrder#g(I)I", "review.CallOrder#wideSlots(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") "review.CallOrder#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") "review.CallOrder#wideSlots(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#g(I)I") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#wideSlots(I)I") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#wideSlots(I)I" (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#wideSlots(I)I" (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#wideSlots(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#wideSlots(I)I"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#wideSlots(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") "review.CallOrder#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") "review.CallOrder#wideSlots(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#wideSlots(I)I:0") "review.CallOrder#wideSlots(I)I"

achates_tv_words _root_.Ir.doc "review.CallOrder#wideSlots(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CallOrder#zChain(I)Z"

achates_tv_activation_edge _root_.Ir.doc "review.CallOrder#zChain(I)Z" "review.CallOrder#isPos(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.CallOrder#zChain(I)Z" "review.CallOrder#zChain(I)Z" "review.CallOrder#isPos(I)Z"

achates_tv_active_leaf "active:review.CallOrder#zChain(I)Z:0" ["review.CallOrder#isPos(I)Z", "review.CallOrder#zChain(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") "review.CallOrder#isPos(I)Z"

achates_tv_reached_member (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") "review.CallOrder#zChain(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#isPos(I)Z") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CallOrder#zChain(I)Z") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.CallOrder#zChain(I)Z" (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.CallOrder#zChain(I)Z" (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.CallOrder#zChain(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.CallOrder#zChain(I)Z"

achates_tv_route_record _root_.Ir.doc "review.CallOrder#zChain(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") "review.CallOrder#isPos(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") "review.CallOrder#zChain(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CallOrder#zChain(I)Z:0") "review.CallOrder#zChain(I)Z"

achates_tv_words _root_.Ir.doc "review.CallOrder#zChain(I)Z"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CallOrder.spin.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.CallOrder.spin.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CallOrder.spin.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#boolArith(I)I" _root_.review.CallOrder.boolArith

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#callInCall(I)I" _root_.review.CallOrder.callInCall

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#deepArg(I)I" _root_.review.CallOrder.deepArg

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#divThenSpin(II)I" _root_.review.CallOrder.divThenSpin

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#dup2Long(J)J" _root_.review.CallOrder.dup2Long

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#dupX1Result(I)I" _root_.review.CallOrder.dupX1Result

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#flushResult(I)I" _root_.review.CallOrder.flushResult

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#g(I)I" _root_.review.CallOrder.g

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#iincBetween(I)I" _root_.review.CallOrder.iincBetween

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#isPos(I)Z" _root_.review.CallOrder.isPos

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#lg(J)J" _root_.review.CallOrder.lg

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#mix(JI)J" _root_.review.CallOrder.mix

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#mixed(JI)J" _root_.review.CallOrder.mixed

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I" _root_.review.CallOrder.pop2TwoResults

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#resultDivisor(II)I" _root_.review.CallOrder.resultDivisor

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#shallowArg(I)I" _root_.review.CallOrder.shallowArg

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#spin(I)I" _root_.review.CallOrder.spin

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#storeAcross(I)I" _root_.review.CallOrder.storeAcross

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#swapResult(I)I" _root_.review.CallOrder.swapResult

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#switchArms(II)I" _root_.review.CallOrder.switchArms

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#two(II)I" _root_.review.CallOrder.two

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I" _root_.review.CallOrder.twoDeepArgs

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#wideSlots(I)I" _root_.review.CallOrder.wideSlots

achates_tv_scalar_entry _root_.Ir.doc "review.CallOrder#zChain(I)Z" _root_.review.CallOrder.zChain

-- tv-method: "review.CallOrder#isPos(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.CallOrder.isPos.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#isPos(I)Z" _root_.review.CallOrder.isPos [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#boolArith(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.boolArith.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#boolArith(I)I" _root_.review.CallOrder.boolArith [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#g(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.g.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#g(I)I" _root_.review.CallOrder.g [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#callInCall(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.callInCall.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#callInCall(I)I" _root_.review.CallOrder.callInCall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#deepArg(I)I"
-- tv-kinds: call.static,expr.load,expr.unop,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.deepArg.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#deepArg(I)I" _root_.review.CallOrder.deepArg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#spin(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.spin.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#spin(I)I" _root_.review.CallOrder.spin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#divThenSpin(II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.divThenSpin.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#divThenSpin(II)I" _root_.review.CallOrder.divThenSpin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#lg(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem review.CallOrder.lg.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#lg(J)J" _root_.review.CallOrder.lg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#dup2Long(J)J"
-- tv-kinds: call.static,expr.binop,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem review.CallOrder.dup2Long.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#dup2Long(J)J" _root_.review.CallOrder.dup2Long [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#dupX1Result(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.dupX1Result.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#dupX1Result(I)I" _root_.review.CallOrder.dupX1Result [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#flushResult(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.flushResult.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#flushResult(I)I" _root_.review.CallOrder.flushResult [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#iincBetween(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.iincBetween.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#iincBetween(I)I" _root_.review.CallOrder.iincBetween [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#mix(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lsub,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.CallOrder.mix.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#mix(JI)J" _root_.review.CallOrder.mix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#mixed(JI)J"
-- tv-kinds: call.static,expr.binop,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.CallOrder.mixed.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#mixed(JI)J" _root_.review.CallOrder.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#pop2TwoResults(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.pop2TwoResults.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#pop2TwoResults(I)I" _root_.review.CallOrder.pop2TwoResults [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#resultDivisor(II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.resultDivisor.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#resultDivisor(II)I" _root_.review.CallOrder.resultDivisor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#shallowArg(I)I"
-- tv-kinds: call.static,expr.load,expr.unop,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.shallowArg.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#shallowArg(I)I" _root_.review.CallOrder.shallowArg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#storeAcross(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.storeAcross.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#storeAcross(I)I" _root_.review.CallOrder.storeAcross [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#swapResult(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.swapResult.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#swapResult(I)I" _root_.review.CallOrder.swapResult [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#switchArms(II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.CallOrder.switchArms.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#switchArms(II)I" _root_.review.CallOrder.switchArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#two(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.two.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#two(II)I" _root_.review.CallOrder.two [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#twoDeepArgs(II)I"
-- tv-kinds: call.static,expr.load,expr.unop,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.twoDeepArgs.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#twoDeepArgs(II)I" _root_.review.CallOrder.twoDeepArgs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#wideSlots(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CallOrder.wideSlots.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#wideSlots(I)I" _root_.review.CallOrder.wideSlots [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CallOrder#zChain(I)Z"
-- tv-kinds: call.static,expr.conv,expr.load,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.CallOrder.zChain.tv : _root_.Sem.tv _root_.Ir.doc "review.CallOrder#zChain(I)Z" _root_.review.CallOrder.zChain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
