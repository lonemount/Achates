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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StackJoin#dupJoin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StackJoin#headerStack(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StackJoin#longUnder(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StackJoin#permute(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StackJoin#swapJoin(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.StackJoin#twoDeep(III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StackJoin#dupJoin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StackJoin#headerStack(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StackJoin#longUnder(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StackJoin#permute(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StackJoin#swapJoin(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.StackJoin#twoDeep(III)I"

achates_tv_activation_root _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_active_leaf "active:review.StackJoin#cmpReadsStackVar(II)I:0" ["review.StackJoin#cmpReadsStackVar(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0") "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I" (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I" (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0")

achates_tv_reads _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_route_record _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0") "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#cmpReadsStackVar(II)I:0") "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_words _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I"

achates_tv_activation_root _root_.Ir.doc "review.StackJoin#dupJoin(I)I"

achates_tv_active_leaf "active:review.StackJoin#dupJoin(I)I:0" ["review.StackJoin#dupJoin(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0") "review.StackJoin#dupJoin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StackJoin#dupJoin(I)I") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.StackJoin#dupJoin(I)I" (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.StackJoin#dupJoin(I)I" (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0")

achates_tv_reads _root_.Ir.doc "review.StackJoin#dupJoin(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.StackJoin#dupJoin(I)I"

achates_tv_route_record _root_.Ir.doc "review.StackJoin#dupJoin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0") "review.StackJoin#dupJoin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#dupJoin(I)I:0") "review.StackJoin#dupJoin(I)I"

achates_tv_words _root_.Ir.doc "review.StackJoin#dupJoin(I)I"

achates_tv_activation_root _root_.Ir.doc "review.StackJoin#headerStack(I)I"

achates_tv_active_leaf "active:review.StackJoin#headerStack(I)I:0" ["review.StackJoin#headerStack(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0") "review.StackJoin#headerStack(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StackJoin#headerStack(I)I") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.StackJoin#headerStack(I)I" (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.StackJoin#headerStack(I)I" (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0")

achates_tv_reads _root_.Ir.doc "review.StackJoin#headerStack(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.StackJoin#headerStack(I)I"

achates_tv_route_record _root_.Ir.doc "review.StackJoin#headerStack(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0") "review.StackJoin#headerStack(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#headerStack(I)I:0") "review.StackJoin#headerStack(I)I"

achates_tv_words _root_.Ir.doc "review.StackJoin#headerStack(I)I"

achates_tv_activation_root _root_.Ir.doc "review.StackJoin#longUnder(JI)J"

achates_tv_active_leaf "active:review.StackJoin#longUnder(JI)J:0" ["review.StackJoin#longUnder(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0") "review.StackJoin#longUnder(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StackJoin#longUnder(JI)J") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.StackJoin#longUnder(JI)J" (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.StackJoin#longUnder(JI)J" (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.StackJoin#longUnder(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.StackJoin#longUnder(JI)J"

achates_tv_route_record _root_.Ir.doc "review.StackJoin#longUnder(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0") "review.StackJoin#longUnder(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#longUnder(JI)J:0") "review.StackJoin#longUnder(JI)J"

achates_tv_words _root_.Ir.doc "review.StackJoin#longUnder(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.StackJoin#permute(II)I"

achates_tv_active_leaf "active:review.StackJoin#permute(II)I:0" ["review.StackJoin#permute(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.StackJoin#permute(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.StackJoin#permute(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.StackJoin#permute(II)I:0") "review.StackJoin#permute(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StackJoin#permute(II)I") (achates_tv_active% "active:review.StackJoin#permute(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#permute(II)I:0") (achates_tv_active% "active:review.StackJoin#permute(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#permute(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.StackJoin#permute(II)I" (achates_tv_active% "active:review.StackJoin#permute(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.StackJoin#permute(II)I" (achates_tv_active% "active:review.StackJoin#permute(II)I:0")

achates_tv_reads _root_.Ir.doc "review.StackJoin#permute(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.StackJoin#permute(II)I"

achates_tv_route_record _root_.Ir.doc "review.StackJoin#permute(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#permute(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#permute(II)I:0") "review.StackJoin#permute(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#permute(II)I:0") (achates_tv_active% "active:review.StackJoin#permute(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#permute(II)I:0") "review.StackJoin#permute(II)I"

achates_tv_words _root_.Ir.doc "review.StackJoin#permute(II)I"

achates_tv_activation_root _root_.Ir.doc "review.StackJoin#swapJoin(II)I"

achates_tv_active_leaf "active:review.StackJoin#swapJoin(II)I:0" ["review.StackJoin#swapJoin(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0") "review.StackJoin#swapJoin(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StackJoin#swapJoin(II)I") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.StackJoin#swapJoin(II)I" (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.StackJoin#swapJoin(II)I" (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0")

achates_tv_reads _root_.Ir.doc "review.StackJoin#swapJoin(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.StackJoin#swapJoin(II)I"

achates_tv_route_record _root_.Ir.doc "review.StackJoin#swapJoin(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0") "review.StackJoin#swapJoin(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#swapJoin(II)I:0") "review.StackJoin#swapJoin(II)I"

achates_tv_words _root_.Ir.doc "review.StackJoin#swapJoin(II)I"

achates_tv_activation_root _root_.Ir.doc "review.StackJoin#twoDeep(III)I"

achates_tv_active_leaf "active:review.StackJoin#twoDeep(III)I:0" ["review.StackJoin#twoDeep(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0") "review.StackJoin#twoDeep(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.StackJoin#twoDeep(III)I") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.StackJoin#twoDeep(III)I" (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.StackJoin#twoDeep(III)I" (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0")

achates_tv_reads _root_.Ir.doc "review.StackJoin#twoDeep(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.StackJoin#twoDeep(III)I"

achates_tv_route_record _root_.Ir.doc "review.StackJoin#twoDeep(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0") "review.StackJoin#twoDeep(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.StackJoin#twoDeep(III)I:0") "review.StackJoin#twoDeep(III)I"

achates_tv_words _root_.Ir.doc "review.StackJoin#twoDeep(III)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.StackJoin.cmpReadsStackVar.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.StackJoin.cmpReadsStackVar.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.StackJoin.cmpReadsStackVar.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.StackJoin.headerStack.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.StackJoin.headerStack.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.StackJoin.headerStack.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I" _root_.review.StackJoin.cmpReadsStackVar

achates_tv_scalar_entry _root_.Ir.doc "review.StackJoin#dupJoin(I)I" _root_.review.StackJoin.dupJoin

achates_tv_scalar_entry _root_.Ir.doc "review.StackJoin#headerStack(I)I" _root_.review.StackJoin.headerStack

achates_tv_scalar_entry _root_.Ir.doc "review.StackJoin#longUnder(JI)J" _root_.review.StackJoin.longUnder

achates_tv_scalar_entry _root_.Ir.doc "review.StackJoin#permute(II)I" _root_.review.StackJoin.permute

achates_tv_scalar_entry _root_.Ir.doc "review.StackJoin#swapJoin(II)I" _root_.review.StackJoin.swapJoin

achates_tv_scalar_entry _root_.Ir.doc "review.StackJoin#twoDeep(III)I" _root_.review.StackJoin.twoDeep

-- tv-method: "review.StackJoin#cmpReadsStackVar(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.StackJoin.cmpReadsStackVar.tv : _root_.Sem.tv _root_.Ir.doc "review.StackJoin#cmpReadsStackVar(II)I" _root_.review.StackJoin.cmpReadsStackVar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.StackJoin#dupJoin(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.StackJoin.dupJoin.tv : _root_.Sem.tv _root_.Ir.doc "review.StackJoin#dupJoin(I)I" _root_.review.StackJoin.dupJoin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.StackJoin#headerStack(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.StackJoin.headerStack.tv : _root_.Sem.tv _root_.Ir.doc "review.StackJoin#headerStack(I)I" _root_.review.StackJoin.headerStack [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.StackJoin#longUnder(JI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.ladd,op.lmul,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.StackJoin.longUnder.tv : _root_.Sem.tv _root_.Ir.doc "review.StackJoin#longUnder(JI)J" _root_.review.StackJoin.longUnder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.StackJoin#permute(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.StackJoin.permute.tv : _root_.Sem.tv _root_.Ir.doc "review.StackJoin#permute(II)I" _root_.review.StackJoin.permute [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.StackJoin#swapJoin(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.StackJoin.swapJoin.tv : _root_.Sem.tv _root_.Ir.doc "review.StackJoin#swapJoin(II)I" _root_.review.StackJoin.swapJoin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.StackJoin#twoDeep(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.StackJoin.twoDeep.tv : _root_.Sem.tv _root_.Ir.doc "review.StackJoin#twoDeep(III)I" _root_.review.StackJoin.twoDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
