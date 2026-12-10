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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#anyOdd(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#bareRepeat(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#divOrder(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#dummyLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#nestedRet(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#recUnit(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#review(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#seven()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#switchExits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#useSeven(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EmitShapes#zLoop(ZI)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#anyOdd(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#bareRepeat(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#divOrder(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#dummyLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#nestedRet(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#recUnit(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#review(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#seven()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#switchExits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#useSeven(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EmitShapes#zLoop(ZI)I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z"

achates_tv_active_leaf "active:review.EmitShapes#anyOdd(I)Z:0" ["review.EmitShapes#anyOdd(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0") "review.EmitShapes#anyOdd(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z" (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z" (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0") "review.EmitShapes#anyOdd(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#anyOdd(I)Z:0") "review.EmitShapes#anyOdd(I)Z"

achates_tv_words _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I"

achates_tv_active_leaf "active:review.EmitShapes#bareRepeat(I)I:0" ["review.EmitShapes#bareRepeat(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0") "review.EmitShapes#bareRepeat(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I" (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I" (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0") "review.EmitShapes#bareRepeat(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#bareRepeat(I)I:0") "review.EmitShapes#bareRepeat(I)I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#divOrder(III)I"

achates_tv_active_leaf "active:review.EmitShapes#divOrder(III)I:0" ["review.EmitShapes#divOrder(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0") "review.EmitShapes#divOrder(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#divOrder(III)I") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#divOrder(III)I" (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#divOrder(III)I" (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#divOrder(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#divOrder(III)I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#divOrder(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0") "review.EmitShapes#divOrder(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#divOrder(III)I:0") "review.EmitShapes#divOrder(III)I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#divOrder(III)I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#dummyLong(I)J"

achates_tv_active_leaf "active:review.EmitShapes#dummyLong(I)J:0" ["review.EmitShapes#dummyLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0") "review.EmitShapes#dummyLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#dummyLong(I)J") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#dummyLong(I)J" (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#dummyLong(I)J" (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#dummyLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#dummyLong(I)J"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#dummyLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0") "review.EmitShapes#dummyLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#dummyLong(I)J:0") "review.EmitShapes#dummyLong(I)J"

achates_tv_words _root_.Ir.doc "review.EmitShapes#dummyLong(I)J"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#nestedRet(II)I"

achates_tv_active_leaf "active:review.EmitShapes#nestedRet(II)I:0" ["review.EmitShapes#nestedRet(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0") "review.EmitShapes#nestedRet(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#nestedRet(II)I") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#nestedRet(II)I" (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#nestedRet(II)I" (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#nestedRet(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#nestedRet(II)I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#nestedRet(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0") "review.EmitShapes#nestedRet(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#nestedRet(II)I:0") "review.EmitShapes#nestedRet(II)I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#nestedRet(II)I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#recUnit(I)I"

achates_tv_active_leaf "active:review.EmitShapes#recUnit(I)I:0" ["review.EmitShapes#recUnit(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0") "review.EmitShapes#recUnit(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#recUnit(I)I") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#recUnit(I)I" (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#recUnit(I)I" (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#recUnit(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#recUnit(I)I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#recUnit(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0") "review.EmitShapes#recUnit(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#recUnit(I)I:0") "review.EmitShapes#recUnit(I)I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#recUnit(I)I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#review(II)I"

achates_tv_active_leaf "active:review.EmitShapes#review(II)I:0" ["review.EmitShapes#review(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#review(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#review(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#review(II)I:0") "review.EmitShapes#review(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#review(II)I") (achates_tv_active% "active:review.EmitShapes#review(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#review(II)I:0") (achates_tv_active% "active:review.EmitShapes#review(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#review(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#review(II)I" (achates_tv_active% "active:review.EmitShapes#review(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#review(II)I" (achates_tv_active% "active:review.EmitShapes#review(II)I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#review(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#review(II)I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#review(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#review(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#review(II)I:0") "review.EmitShapes#review(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#review(II)I:0") (achates_tv_active% "active:review.EmitShapes#review(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#review(II)I:0") "review.EmitShapes#review(II)I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#review(II)I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#seven()I"

achates_tv_active_leaf "active:review.EmitShapes#seven()I:0" ["review.EmitShapes#seven()I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#seven()I:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#seven()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#seven()I:0") "review.EmitShapes#seven()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#seven()I") (achates_tv_active% "active:review.EmitShapes#seven()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#seven()I:0") (achates_tv_active% "active:review.EmitShapes#seven()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#seven()I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#seven()I" (achates_tv_active% "active:review.EmitShapes#seven()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#seven()I" (achates_tv_active% "active:review.EmitShapes#seven()I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#seven()I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#seven()I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#seven()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#seven()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#seven()I:0") "review.EmitShapes#seven()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#seven()I:0") (achates_tv_active% "active:review.EmitShapes#seven()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#seven()I:0") "review.EmitShapes#seven()I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#seven()I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#switchExits(I)I"

achates_tv_active_leaf "active:review.EmitShapes#switchExits(I)I:0" ["review.EmitShapes#switchExits(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0") "review.EmitShapes#switchExits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#switchExits(I)I") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#switchExits(I)I" (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#switchExits(I)I" (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#switchExits(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#switchExits(I)I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#switchExits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0") "review.EmitShapes#switchExits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#switchExits(I)I:0") "review.EmitShapes#switchExits(I)I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#switchExits(I)I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#useSeven(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.EmitShapes#useSeven(I)I" "review.EmitShapes#seven()I"

achates_tv_activation_reach _root_.Ir.doc "review.EmitShapes#useSeven(I)I" "review.EmitShapes#useSeven(I)I" "review.EmitShapes#seven()I"

achates_tv_active_leaf "active:review.EmitShapes#useSeven(I)I:0" ["review.EmitShapes#seven()I", "review.EmitShapes#useSeven(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") "review.EmitShapes#seven()I"

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") "review.EmitShapes#useSeven(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#seven()I") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#useSeven(I)I") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#useSeven(I)I" (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#useSeven(I)I" (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#useSeven(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#useSeven(I)I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#useSeven(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") "review.EmitShapes#seven()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") "review.EmitShapes#useSeven(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#useSeven(I)I:0") "review.EmitShapes#useSeven(I)I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#useSeven(I)I"

achates_tv_activation_root _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I"

achates_tv_active_leaf "active:review.EmitShapes#zLoop(ZI)I:0" ["review.EmitShapes#zLoop(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0") "review.EmitShapes#zLoop(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I" (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I" (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0")

achates_tv_reads _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I"

achates_tv_route_record _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0") "review.EmitShapes#zLoop(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EmitShapes#zLoop(ZI)I:0") "review.EmitShapes#zLoop(ZI)I"

achates_tv_words _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.recUnit "method"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.switchExits.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.zLoop.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.anyOdd.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.anyOdd.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.anyOdd.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.bareRepeat.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.bareRepeat.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.bareRepeat.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.divOrder.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.divOrder.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.divOrder.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.dummyLong.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.dummyLong.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.dummyLong.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.nestedRet.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.nestedRet.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.nestedRet.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.nestedRet.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.nestedRet.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.nestedRet.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.review "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.review
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.review
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.seven.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.seven.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.seven.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.useSeven.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EmitShapes.useSeven.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EmitShapes.useSeven.loop0

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method5") _root_.review.EmitShapes.recUnit "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method6") _root_.review.EmitShapes.review "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z" _root_.review.EmitShapes.anyOdd

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I" _root_.review.EmitShapes.bareRepeat

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#divOrder(III)I" _root_.review.EmitShapes.divOrder

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#dummyLong(I)J" _root_.review.EmitShapes.dummyLong

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#nestedRet(II)I" _root_.review.EmitShapes.nestedRet

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#recUnit(I)I" _root_.review.EmitShapes.recUnit

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#review(II)I" _root_.review.EmitShapes.review

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#seven()I" _root_.review.EmitShapes.seven

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#switchExits(I)I" _root_.review.EmitShapes.switchExits

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#useSeven(I)I" _root_.review.EmitShapes.useSeven

achates_tv_scalar_entry _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I" _root_.review.EmitShapes.zLoop

-- tv-method: "review.EmitShapes#anyOdd(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.iand,op.icmpeq,op.icmpge,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.EmitShapes.anyOdd.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#anyOdd(I)Z" _root_.review.EmitShapes.anyOdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#bareRepeat(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EmitShapes.bareRepeat.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#bareRepeat(I)I" _root_.review.EmitShapes.bareRepeat [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#divOrder(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.idiv,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EmitShapes.divOrder.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#divOrder(III)I" _root_.review.EmitShapes.divOrder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#dummyLong(I)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.lmul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.EmitShapes.dummyLong.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#dummyLong(I)J" _root_.review.EmitShapes.dummyLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#nestedRet(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EmitShapes.nestedRet.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#nestedRet(II)I" _root_.review.EmitShapes.nestedRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#recUnit(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.EmitShapes.recUnit.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#recUnit(I)I" _root_.review.EmitShapes.recUnit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#review(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.EmitShapes.review.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#review(II)I" _root_.review.EmitShapes.review [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#seven()I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EmitShapes.seven.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#seven()I" _root_.review.EmitShapes.seven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#switchExits(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.imul,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.EmitShapes.switchExits.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#switchExits(I)I" _root_.review.EmitShapes.switchExits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#useSeven(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.call,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EmitShapes.useSeven.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#useSeven(I)I" _root_.review.EmitShapes.useSeven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EmitShapes#zLoop(ZI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.icmpge,op.ofBool,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.EmitShapes.zLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.EmitShapes#zLoop(ZI)I" _root_.review.EmitShapes.zLoop [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
