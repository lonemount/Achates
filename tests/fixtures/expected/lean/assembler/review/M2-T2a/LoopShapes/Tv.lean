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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#guardThenLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#headerBlock0(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#headerIsJoin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#nestedSameExit(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.LoopShapes#twoBackEdges(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#guardThenLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#headerBlock0(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#headerIsJoin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#nestedSameExit(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.LoopShapes#twoBackEdges(II)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_active_leaf "active:review.LoopShapes#exitsAreReturns(II)I:0" ["review.LoopShapes#exitsAreReturns(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0") "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I" (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I" (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0") "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#exitsAreReturns(II)I:0") "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I"

achates_tv_active_leaf "active:review.LoopShapes#guardThenLoop(II)I:0" ["review.LoopShapes#guardThenLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0") "review.LoopShapes#guardThenLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I" (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I" (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0") "review.LoopShapes#guardThenLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#guardThenLoop(II)I:0") "review.LoopShapes#guardThenLoop(II)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I"

achates_tv_active_leaf "active:review.LoopShapes#headerBlock0(I)I:0" ["review.LoopShapes#headerBlock0(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0") "review.LoopShapes#headerBlock0(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I" (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I" (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0") "review.LoopShapes#headerBlock0(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerBlock0(I)I:0") "review.LoopShapes#headerBlock0(I)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I"

achates_tv_active_leaf "active:review.LoopShapes#headerIsJoin(I)I:0" ["review.LoopShapes#headerIsJoin(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0") "review.LoopShapes#headerIsJoin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I" (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I" (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0") "review.LoopShapes#headerIsJoin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#headerIsJoin(I)I:0") "review.LoopShapes#headerIsJoin(I)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_active_leaf "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0" ["review.LoopShapes#loopThenSameExitAsBranch(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0") "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I" (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I" (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0") "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#loopThenSameExitAsBranch(II)I:0") "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I"

achates_tv_active_leaf "active:review.LoopShapes#nestedSameExit(II)I:0" ["review.LoopShapes#nestedSameExit(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0") "review.LoopShapes#nestedSameExit(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I" (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I" (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0") "review.LoopShapes#nestedSameExit(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#nestedSameExit(II)I:0") "review.LoopShapes#nestedSameExit(II)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_active_leaf "active:review.LoopShapes#siblingsShareExit(II)I:0" ["review.LoopShapes#siblingsShareExit(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0") "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I" (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I" (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0") "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#siblingsShareExit(II)I:0") "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_active_leaf "active:review.LoopShapes#trivialBlock0Loop(I)I:0" ["review.LoopShapes#trivialBlock0Loop(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0") "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I" (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I" (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0") "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#trivialBlock0Loop(I)I:0") "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I"

achates_tv_activation_root _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I"

achates_tv_active_leaf "active:review.LoopShapes#twoBackEdges(II)I:0" ["review.LoopShapes#twoBackEdges(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0") "review.LoopShapes#twoBackEdges(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I" (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I" (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0")

achates_tv_reads _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I"

achates_tv_route_record _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0") "review.LoopShapes#twoBackEdges(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.LoopShapes#twoBackEdges(II)I:0") "review.LoopShapes#twoBackEdges(II)I"

achates_tv_words _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.exitsAreReturns.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.exitsAreReturns.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.exitsAreReturns.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.exitsAreReturns.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.exitsAreReturns.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.exitsAreReturns.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.guardThenLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.guardThenLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.guardThenLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.headerBlock0.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.headerBlock0.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.headerBlock0.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.headerIsJoin.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.headerIsJoin.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.headerIsJoin.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.loopThenSameExitAsBranch.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.loopThenSameExitAsBranch.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.loopThenSameExitAsBranch.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.nestedSameExit.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.nestedSameExit.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.nestedSameExit.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.nestedSameExit.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.nestedSameExit.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.nestedSameExit.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.siblingsShareExit.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.siblingsShareExit.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.siblingsShareExit.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.siblingsShareExit.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.siblingsShareExit.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.siblingsShareExit.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.trivialBlock0Loop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.trivialBlock0Loop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.trivialBlock0Loop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.twoBackEdges.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.LoopShapes.twoBackEdges.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.LoopShapes.twoBackEdges.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I" _root_.review.LoopShapes.exitsAreReturns

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I" _root_.review.LoopShapes.guardThenLoop

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I" _root_.review.LoopShapes.headerBlock0

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I" _root_.review.LoopShapes.headerIsJoin

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I" _root_.review.LoopShapes.loopThenSameExitAsBranch

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I" _root_.review.LoopShapes.nestedSameExit

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I" _root_.review.LoopShapes.siblingsShareExit

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I" _root_.review.LoopShapes.trivialBlock0Loop

achates_tv_scalar_entry _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I" _root_.review.LoopShapes.twoBackEdges

-- tv-method: "review.LoopShapes#exitsAreReturns(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.continue,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.exitsAreReturns.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#exitsAreReturns(II)I" _root_.review.LoopShapes.exitsAreReturns [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.LoopShapes#guardThenLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.guardThenLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#guardThenLoop(II)I" _root_.review.LoopShapes.guardThenLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.LoopShapes#headerBlock0(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.headerBlock0.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#headerBlock0(I)I" _root_.review.LoopShapes.headerBlock0 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.LoopShapes#headerIsJoin(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.headerIsJoin.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#headerIsJoin(I)I" _root_.review.LoopShapes.headerIsJoin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.LoopShapes#loopThenSameExitAsBranch(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.loopThenSameExitAsBranch.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#loopThenSameExitAsBranch(II)I" _root_.review.LoopShapes.loopThenSameExitAsBranch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.LoopShapes#nestedSameExit(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,place.local,stmt.assign,stmt.break,stmt.continue,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.nestedSameExit.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#nestedSameExit(II)I" _root_.review.LoopShapes.nestedSameExit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.LoopShapes#siblingsShareExit(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.siblingsShareExit.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#siblingsShareExit(II)I" _root_.review.LoopShapes.siblingsShareExit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.LoopShapes#trivialBlock0Loop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.trivialBlock0Loop.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#trivialBlock0Loop(I)I" _root_.review.LoopShapes.trivialBlock0Loop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.LoopShapes#twoBackEdges(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.LoopShapes.twoBackEdges.tv : _root_.Sem.tv _root_.Ir.doc "review.LoopShapes#twoBackEdges(II)I" _root_.review.LoopShapes.twoBackEdges [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
