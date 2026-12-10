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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#dupAcrossNop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#flushAfterNop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#g(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#h(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#dupAcrossNop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#flushAfterNop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#g(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#h(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_active_leaf "active:review.NopCuts#boolParamNopHeader(ZI)I:0" ["review.NopCuts#boolParamNopHeader(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0") "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I" (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I" (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0") "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#boolParamNopHeader(ZI)I:0") "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I" "review.NopCuts#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I" "review.NopCuts#callThenNopThenPop(I)I" "review.NopCuts#g(I)I"

achates_tv_active_leaf "active:review.NopCuts#callThenNopThenPop(I)I:0" ["review.NopCuts#callThenNopThenPop(I)I", "review.NopCuts#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") "review.NopCuts#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#g(I)I") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I" (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I" (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") "review.NopCuts#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#callThenNopThenPop(I)I:0") "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I"

achates_tv_active_leaf "active:review.NopCuts#dupAcrossNop(I)I:0" ["review.NopCuts#dupAcrossNop(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0") "review.NopCuts#dupAcrossNop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I" (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I" (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0") "review.NopCuts#dupAcrossNop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#dupAcrossNop(I)I:0") "review.NopCuts#dupAcrossNop(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I"

achates_tv_active_leaf "active:review.NopCuts#flushAfterNop(II)I:0" ["review.NopCuts#flushAfterNop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0") "review.NopCuts#flushAfterNop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I" (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I" (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0") "review.NopCuts#flushAfterNop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#flushAfterNop(II)I:0") "review.NopCuts#flushAfterNop(II)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#g(I)I"

achates_tv_active_leaf "active:review.NopCuts#g(I)I:0" ["review.NopCuts#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#g(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#g(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#g(I)I:0") "review.NopCuts#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#g(I)I") (achates_tv_active% "active:review.NopCuts#g(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#g(I)I:0") (achates_tv_active% "active:review.NopCuts#g(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#g(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#g(I)I" (achates_tv_active% "active:review.NopCuts#g(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#g(I)I" (achates_tv_active% "active:review.NopCuts#g(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#g(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#g(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#g(I)I:0") "review.NopCuts#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#g(I)I:0") (achates_tv_active% "active:review.NopCuts#g(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#g(I)I:0") "review.NopCuts#g(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#g(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#h(J)J"

achates_tv_active_leaf "active:review.NopCuts#h(J)J:0" ["review.NopCuts#h(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#h(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#h(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#h(J)J:0") "review.NopCuts#h(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#h(J)J") (achates_tv_active% "active:review.NopCuts#h(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#h(J)J:0") (achates_tv_active% "active:review.NopCuts#h(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#h(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#h(J)J" (achates_tv_active% "active:review.NopCuts#h(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#h(J)J" (achates_tv_active% "active:review.NopCuts#h(J)J:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#h(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#h(J)J"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#h(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#h(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#h(J)J:0") "review.NopCuts#h(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#h(J)J:0") (achates_tv_active% "active:review.NopCuts#h(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#h(J)J:0") "review.NopCuts#h(J)J"

achates_tv_words _root_.Ir.doc "review.NopCuts#h(J)J"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_active_leaf "active:review.NopCuts#headerIsBlock0Nop(I)I:0" ["review.NopCuts#headerIsBlock0Nop(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0") "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I" (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I" (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0") "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#headerIsBlock0Nop(I)I:0") "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_active_leaf "active:review.NopCuts#lcmpAcrossNops(JJ)I:0" ["review.NopCuts#lcmpAcrossNops(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0") "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I" (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I" (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0") "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#lcmpAcrossNops(JJ)I:0") "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_activation_edge _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J" "review.NopCuts#h(J)J"

achates_tv_activation_reach _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J" "review.NopCuts#longCallThenNopThenPop2(J)J" "review.NopCuts#h(J)J"

achates_tv_active_leaf "active:review.NopCuts#longCallThenNopThenPop2(J)J:0" ["review.NopCuts#h(J)J", "review.NopCuts#longCallThenNopThenPop2(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") "review.NopCuts#h(J)J"

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#h(J)J") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J" (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J" (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") "review.NopCuts#h(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#longCallThenNopThenPop2(J)J:0") "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_words _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_active_leaf "active:review.NopCuts#nopAfterReturnTargeted(I)I:0" ["review.NopCuts#nopAfterReturnTargeted(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0") "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I" (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I" (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0") "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopAfterReturnTargeted(I)I:0") "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_active_leaf "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0" ["review.NopCuts#nopBlock0BeforeHeader(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0") "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I" (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I" (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0") "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopBlock0BeforeHeader(I)I:0") "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_active_leaf "active:review.NopCuts#nopGotoSelfLoop(I)I:0" ["review.NopCuts#nopGotoSelfLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0") "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I" (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I" (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0") "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopGotoSelfLoop(I)I:0") "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_active_leaf "active:review.NopCuts#nopHeadsCountedLoop(I)I:0" ["review.NopCuts#nopHeadsCountedLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0") "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I" (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I" (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0") "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopHeadsCountedLoop(I)I:0") "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_active_leaf "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0" ["review.NopCuts#nopOnlyBlockFallsThrough(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0") "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I" (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I" (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0") "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopOnlyBlockFallsThrough(I)I:0") "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_active_leaf "active:review.NopCuts#nopsThenSwitchPadding(I)I:0" ["review.NopCuts#nopsThenSwitchPadding(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0") "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I" (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I" (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0") "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#nopsThenSwitchPadding(I)I:0") "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_active_leaf "active:review.NopCuts#operandsAcrossNops(II)I:0" ["review.NopCuts#operandsAcrossNops(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0") "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I" (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I" (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0") "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#operandsAcrossNops(II)I:0") "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_active_leaf "active:review.NopCuts#switchArmsStartWithNops(I)I:0" ["review.NopCuts#switchArmsStartWithNops(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0") "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I" (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I" (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0") "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCuts#switchArmsStartWithNops(I)I:0") "review.NopCuts#switchArmsStartWithNops(I)I"

achates_tv_words _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.boolParamNopHeader.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopCuts.boolParamNopHeader.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.boolParamNopHeader.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.headerIsBlock0Nop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopCuts.headerIsBlock0Nop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.headerIsBlock0Nop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.nopBlock0BeforeHeader.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopCuts.nopBlock0BeforeHeader.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.nopBlock0BeforeHeader.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.nopGotoSelfLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopCuts.nopGotoSelfLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.nopGotoSelfLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.nopHeadsCountedLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NopCuts.nopHeadsCountedLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NopCuts.nopHeadsCountedLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I" _root_.review.NopCuts.boolParamNopHeader

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I" _root_.review.NopCuts.callThenNopThenPop

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I" _root_.review.NopCuts.dupAcrossNop

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I" _root_.review.NopCuts.flushAfterNop

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#g(I)I" _root_.review.NopCuts.g

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#h(J)J" _root_.review.NopCuts.h

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I" _root_.review.NopCuts.headerIsBlock0Nop

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I" _root_.review.NopCuts.lcmpAcrossNops

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J" _root_.review.NopCuts.longCallThenNopThenPop2

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I" _root_.review.NopCuts.nopAfterReturnTargeted

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I" _root_.review.NopCuts.nopBlock0BeforeHeader

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I" _root_.review.NopCuts.nopGotoSelfLoop

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I" _root_.review.NopCuts.nopHeadsCountedLoop

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I" _root_.review.NopCuts.nopOnlyBlockFallsThrough

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I" _root_.review.NopCuts.nopsThenSwitchPadding

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I" _root_.review.NopCuts.operandsAcrossNops

achates_tv_scalar_entry _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I" _root_.review.NopCuts.switchArmsStartWithNops

-- tv-method: "review.NopCuts#boolParamNopHeader(ZI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmple,op.ofBool,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.NopCuts.boolParamNopHeader.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#boolParamNopHeader(ZI)I" _root_.review.NopCuts.boolParamNopHeader [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#g(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.g.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#g(I)I" _root_.review.NopCuts.g [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#callThenNopThenPop(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.callThenNopThenPop.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#callThenNopThenPop(I)I" _root_.review.NopCuts.callThenNopThenPop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#dupAcrossNop(I)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.dupAcrossNop.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#dupAcrossNop(I)I" _root_.review.NopCuts.dupAcrossNop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#flushAfterNop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.flushAfterNop.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#flushAfterNop(II)I" _root_.review.NopCuts.flushAfterNop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#h(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem review.NopCuts.h.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#h(J)J" _root_.review.NopCuts.h [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#headerIsBlock0Nop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.headerIsBlock0Nop.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#headerIsBlock0Nop(I)I" _root_.review.NopCuts.headerIsBlock0Nop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#lcmpAcrossNops(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.NopCuts.lcmpAcrossNops.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#lcmpAcrossNops(JJ)I" _root_.review.NopCuts.lcmpAcrossNops [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#longCallThenNopThenPop2(J)J"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.call,stmt.return,type.J
-- tv-covered: yes
theorem review.NopCuts.longCallThenNopThenPop2.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#longCallThenNopThenPop2(J)J" _root_.review.NopCuts.longCallThenNopThenPop2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#nopAfterReturnTargeted(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.nopAfterReturnTargeted.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#nopAfterReturnTargeted(I)I" _root_.review.NopCuts.nopAfterReturnTargeted [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#nopBlock0BeforeHeader(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.nopBlock0BeforeHeader.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#nopBlock0BeforeHeader(I)I" _root_.review.NopCuts.nopBlock0BeforeHeader [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#nopGotoSelfLoop(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.nopGotoSelfLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#nopGotoSelfLoop(I)I" _root_.review.NopCuts.nopGotoSelfLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#nopHeadsCountedLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.nopHeadsCountedLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#nopHeadsCountedLoop(I)I" _root_.review.NopCuts.nopHeadsCountedLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#nopOnlyBlockFallsThrough(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.nopOnlyBlockFallsThrough.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#nopOnlyBlockFallsThrough(I)I" _root_.review.NopCuts.nopOnlyBlockFallsThrough [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#nopsThenSwitchPadding(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.NopCuts.nopsThenSwitchPadding.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#nopsThenSwitchPadding(I)I" _root_.review.NopCuts.nopsThenSwitchPadding [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#operandsAcrossNops(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.load,op.iadd,op.icmpge,op.isub,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCuts.operandsAcrossNops.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#operandsAcrossNops(II)I" _root_.review.NopCuts.operandsAcrossNops [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCuts#switchArmsStartWithNops(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.NopCuts.switchArmsStartWithNops.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCuts#switchArmsStartWithNops(I)I" _root_.review.NopCuts.switchArmsStartWithNops [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
