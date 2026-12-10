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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#bothArms(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#divInLoopCond(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#guardedAnd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#id(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#inArgs(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#inCond(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#inSelector(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#longDiv(JJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#loopDivisorChanges(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Divs#remAfterBreak(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#bothArms(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#divInLoopCond(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#guardedAnd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#id(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#inArgs(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#inCond(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#inSelector(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#longDiv(JJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#loopDivisorChanges(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Divs#remAfterBreak(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#bothArms(II)I"

achates_tv_active_leaf "active:review.Divs#bothArms(II)I:0" ["review.Divs#bothArms(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#bothArms(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#bothArms(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#bothArms(II)I:0") "review.Divs#bothArms(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#bothArms(II)I") (achates_tv_active% "active:review.Divs#bothArms(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#bothArms(II)I:0") (achates_tv_active% "active:review.Divs#bothArms(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#bothArms(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#bothArms(II)I" (achates_tv_active% "active:review.Divs#bothArms(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#bothArms(II)I" (achates_tv_active% "active:review.Divs#bothArms(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#bothArms(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#bothArms(II)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#bothArms(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#bothArms(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#bothArms(II)I:0") "review.Divs#bothArms(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#bothArms(II)I:0") (achates_tv_active% "active:review.Divs#bothArms(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#bothArms(II)I:0") "review.Divs#bothArms(II)I"

achates_tv_words _root_.Ir.doc "review.Divs#bothArms(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#divInLoopCond(II)I"

achates_tv_active_leaf "active:review.Divs#divInLoopCond(II)I:0" ["review.Divs#divInLoopCond(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0") "review.Divs#divInLoopCond(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#divInLoopCond(II)I") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#divInLoopCond(II)I" (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#divInLoopCond(II)I" (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#divInLoopCond(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#divInLoopCond(II)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#divInLoopCond(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0") "review.Divs#divInLoopCond(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#divInLoopCond(II)I:0") "review.Divs#divInLoopCond(II)I"

achates_tv_words _root_.Ir.doc "review.Divs#divInLoopCond(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#guardedAnd(II)I"

achates_tv_active_leaf "active:review.Divs#guardedAnd(II)I:0" ["review.Divs#guardedAnd(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0") "review.Divs#guardedAnd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#guardedAnd(II)I") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#guardedAnd(II)I" (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#guardedAnd(II)I" (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#guardedAnd(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#guardedAnd(II)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#guardedAnd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0") "review.Divs#guardedAnd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#guardedAnd(II)I:0") "review.Divs#guardedAnd(II)I"

achates_tv_words _root_.Ir.doc "review.Divs#guardedAnd(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#id(I)I"

achates_tv_active_leaf "active:review.Divs#id(I)I:0" ["review.Divs#id(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#id(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#id(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#id(I)I:0") "review.Divs#id(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#id(I)I") (achates_tv_active% "active:review.Divs#id(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#id(I)I:0") (achates_tv_active% "active:review.Divs#id(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#id(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#id(I)I" (achates_tv_active% "active:review.Divs#id(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#id(I)I" (achates_tv_active% "active:review.Divs#id(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#id(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#id(I)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#id(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#id(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#id(I)I:0") "review.Divs#id(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#id(I)I:0") (achates_tv_active% "active:review.Divs#id(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#id(I)I:0") "review.Divs#id(I)I"

achates_tv_words _root_.Ir.doc "review.Divs#id(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#inArgs(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.Divs#inArgs(II)I" "review.Divs#id(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Divs#inArgs(II)I" "review.Divs#inArgs(II)I" "review.Divs#id(I)I"

achates_tv_active_leaf "active:review.Divs#inArgs(II)I:0" ["review.Divs#id(I)I", "review.Divs#inArgs(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#inArgs(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Divs#inArgs(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Divs#inArgs(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#inArgs(II)I:0") "review.Divs#id(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Divs#inArgs(II)I:0") "review.Divs#inArgs(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#id(I)I") (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#inArgs(II)I") (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inArgs(II)I:0") (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#inArgs(II)I" (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#inArgs(II)I" (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#inArgs(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#inArgs(II)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#inArgs(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inArgs(II)I:0") "review.Divs#id(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inArgs(II)I:0") "review.Divs#inArgs(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inArgs(II)I:0") (achates_tv_active% "active:review.Divs#inArgs(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inArgs(II)I:0") "review.Divs#inArgs(II)I"

achates_tv_words _root_.Ir.doc "review.Divs#inArgs(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#inCond(II)I"

achates_tv_active_leaf "active:review.Divs#inCond(II)I:0" ["review.Divs#inCond(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#inCond(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#inCond(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#inCond(II)I:0") "review.Divs#inCond(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#inCond(II)I") (achates_tv_active% "active:review.Divs#inCond(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inCond(II)I:0") (achates_tv_active% "active:review.Divs#inCond(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inCond(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#inCond(II)I" (achates_tv_active% "active:review.Divs#inCond(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#inCond(II)I" (achates_tv_active% "active:review.Divs#inCond(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#inCond(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#inCond(II)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#inCond(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inCond(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inCond(II)I:0") "review.Divs#inCond(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inCond(II)I:0") (achates_tv_active% "active:review.Divs#inCond(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inCond(II)I:0") "review.Divs#inCond(II)I"

achates_tv_words _root_.Ir.doc "review.Divs#inCond(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#inSelector(II)I"

achates_tv_active_leaf "active:review.Divs#inSelector(II)I:0" ["review.Divs#inSelector(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#inSelector(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#inSelector(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#inSelector(II)I:0") "review.Divs#inSelector(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#inSelector(II)I") (achates_tv_active% "active:review.Divs#inSelector(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inSelector(II)I:0") (achates_tv_active% "active:review.Divs#inSelector(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inSelector(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#inSelector(II)I" (achates_tv_active% "active:review.Divs#inSelector(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#inSelector(II)I" (achates_tv_active% "active:review.Divs#inSelector(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#inSelector(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#inSelector(II)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#inSelector(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inSelector(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inSelector(II)I:0") "review.Divs#inSelector(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inSelector(II)I:0") (achates_tv_active% "active:review.Divs#inSelector(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#inSelector(II)I:0") "review.Divs#inSelector(II)I"

achates_tv_words _root_.Ir.doc "review.Divs#inSelector(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#longDiv(JJI)J"

achates_tv_active_leaf "active:review.Divs#longDiv(JJI)J:0" ["review.Divs#longDiv(JJI)J"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0") "review.Divs#longDiv(JJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#longDiv(JJI)J") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#longDiv(JJI)J" (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#longDiv(JJI)J" (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0")

achates_tv_reads _root_.Ir.doc "review.Divs#longDiv(JJI)J"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#longDiv(JJI)J"

achates_tv_route_record _root_.Ir.doc "review.Divs#longDiv(JJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0") "review.Divs#longDiv(JJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#longDiv(JJI)J:0") "review.Divs#longDiv(JJI)J"

achates_tv_words _root_.Ir.doc "review.Divs#longDiv(JJI)J"

achates_tv_activation_root _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I"

achates_tv_active_leaf "active:review.Divs#loopDivisorChanges(III)I:0" ["review.Divs#loopDivisorChanges(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0") "review.Divs#loopDivisorChanges(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I" (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I" (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0") "review.Divs#loopDivisorChanges(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#loopDivisorChanges(III)I:0") "review.Divs#loopDivisorChanges(III)I"

achates_tv_words _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I"

achates_tv_activation_root _root_.Ir.doc "review.Divs#remAfterBreak(II)I"

achates_tv_active_leaf "active:review.Divs#remAfterBreak(II)I:0" ["review.Divs#remAfterBreak(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0") "review.Divs#remAfterBreak(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Divs#remAfterBreak(II)I") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Divs#remAfterBreak(II)I" (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Divs#remAfterBreak(II)I" (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Divs#remAfterBreak(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Divs#remAfterBreak(II)I"

achates_tv_route_record _root_.Ir.doc "review.Divs#remAfterBreak(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0") "review.Divs#remAfterBreak(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Divs#remAfterBreak(II)I:0") "review.Divs#remAfterBreak(II)I"

achates_tv_words _root_.Ir.doc "review.Divs#remAfterBreak(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Divs.divInLoopCond.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Divs.divInLoopCond.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Divs.divInLoopCond.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Divs.loopDivisorChanges.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Divs.loopDivisorChanges.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Divs.loopDivisorChanges.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Divs.remAfterBreak.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Divs.remAfterBreak.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Divs.remAfterBreak.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#bothArms(II)I" _root_.review.Divs.bothArms

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#divInLoopCond(II)I" _root_.review.Divs.divInLoopCond

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#guardedAnd(II)I" _root_.review.Divs.guardedAnd

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#id(I)I" _root_.review.Divs.id

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#inArgs(II)I" _root_.review.Divs.inArgs

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#inCond(II)I" _root_.review.Divs.inCond

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#inSelector(II)I" _root_.review.Divs.inSelector

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#longDiv(JJI)J" _root_.review.Divs.longDiv

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I" _root_.review.Divs.loopDivisorChanges

achates_tv_scalar_entry _root_.Ir.doc "review.Divs#remAfterBreak(II)I" _root_.review.Divs.remAfterBreak

-- tv-method: "review.Divs#bothArms(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.icmple,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Divs.bothArms.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#bothArms(II)I" _root_.review.Divs.bothArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#divInLoopCond(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.idiv,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Divs.divInLoopCond.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#divInLoopCond(II)I" _root_.review.Divs.divInLoopCond [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#guardedAnd(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.icmpne,op.idiv,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Divs.guardedAnd.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#guardedAnd(II)I" _root_.review.Divs.guardedAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#id(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Divs.id.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#id(I)I" _root_.review.Divs.id [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#inArgs(II)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem review.Divs.inArgs.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#inArgs(II)I" _root_.review.Divs.inArgs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#inCond(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.idiv,place.local,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Divs.inCond.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#inCond(II)I" _root_.review.Divs.inCond [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#inSelector(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Divs.inSelector.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#inSelector(II)I" _root_.review.Divs.inSelector [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#longDiv(JJI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ldiv,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Divs.longDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#longDiv(JJI)J" _root_.review.Divs.longDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#loopDivisorChanges(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.idiv,op.isub,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Divs.loopDivisorChanges.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#loopDivisorChanges(III)I" _root_.review.Divs.loopDivisorChanges [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Divs#remAfterBreak(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Divs.remAfterBreak.tv : _root_.Sem.tv _root_.Ir.doc "review.Divs#remAfterBreak(II)I" _root_.review.Divs.remAfterBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
