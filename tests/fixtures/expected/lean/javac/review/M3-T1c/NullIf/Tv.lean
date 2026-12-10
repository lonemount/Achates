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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#bothGoOn([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#bothReturn([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#emptyFall([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#emptyTaken([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#fallReturns([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#guardChain([I[I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#loopExitNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#nestedNull([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#nullOrEmpty([I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#takenReturns([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#voidBothArms([IZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#voidEarlyReturn([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#voidLoop([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullIf#whileNotNull([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#bothGoOn([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#bothReturn([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#emptyFall([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#emptyTaken([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#fallReturns([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#guardChain([I[I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#loopExitNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#nestedNull([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#nullOrEmpty([I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#takenReturns([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidBothArms([IZ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidEarlyReturn([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidLoop([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#whileNotNull([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#bothGoOn([II)I"

achates_tv_active_leaf "active:review.NullIf#bothGoOn([II)I:0" ["review.NullIf#bothGoOn([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0") "review.NullIf#bothGoOn([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#bothGoOn([II)I") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#bothGoOn([II)I" (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#bothGoOn([II)I" (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#bothGoOn([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#bothGoOn([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#bothGoOn([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0") "review.NullIf#bothGoOn([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothGoOn([II)I:0") "review.NullIf#bothGoOn([II)I"

achates_tv_words _root_.Ir.doc "review.NullIf#bothGoOn([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#bothReturn([II)I"

achates_tv_active_leaf "active:review.NullIf#bothReturn([II)I:0" ["review.NullIf#bothReturn([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0") "review.NullIf#bothReturn([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#bothReturn([II)I") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#bothReturn([II)I" (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#bothReturn([II)I" (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#bothReturn([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#bothReturn([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#bothReturn([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0") "review.NullIf#bothReturn([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#bothReturn([II)I:0") "review.NullIf#bothReturn([II)I"

achates_tv_words _root_.Ir.doc "review.NullIf#bothReturn([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#emptyFall([I)I"

achates_tv_active_leaf "active:review.NullIf#emptyFall([I)I:0" ["review.NullIf#emptyFall([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0") "review.NullIf#emptyFall([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#emptyFall([I)I") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#emptyFall([I)I" (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#emptyFall([I)I" (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#emptyFall([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#emptyFall([I)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#emptyFall([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0") "review.NullIf#emptyFall([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyFall([I)I:0") "review.NullIf#emptyFall([I)I"

achates_tv_words _root_.Ir.doc "review.NullIf#emptyFall([I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#emptyTaken([I)I"

achates_tv_active_leaf "active:review.NullIf#emptyTaken([I)I:0" ["review.NullIf#emptyTaken([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0") "review.NullIf#emptyTaken([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#emptyTaken([I)I") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#emptyTaken([I)I" (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#emptyTaken([I)I" (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#emptyTaken([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#emptyTaken([I)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#emptyTaken([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0") "review.NullIf#emptyTaken([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#emptyTaken([I)I:0") "review.NullIf#emptyTaken([I)I"

achates_tv_words _root_.Ir.doc "review.NullIf#emptyTaken([I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#fallReturns([II)I"

achates_tv_active_leaf "active:review.NullIf#fallReturns([II)I:0" ["review.NullIf#fallReturns([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0") "review.NullIf#fallReturns([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#fallReturns([II)I") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#fallReturns([II)I" (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#fallReturns([II)I" (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#fallReturns([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#fallReturns([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#fallReturns([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0") "review.NullIf#fallReturns([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#fallReturns([II)I:0") "review.NullIf#fallReturns([II)I"

achates_tv_words _root_.Ir.doc "review.NullIf#fallReturns([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I"

achates_tv_active_leaf "active:review.NullIf#guardChain([I[I[I)I:0" ["review.NullIf#guardChain([I[I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0") "review.NullIf#guardChain([I[I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I" (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I" (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0") "review.NullIf#guardChain([I[I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#guardChain([I[I[I)I:0") "review.NullIf#guardChain([I[I[I)I"

achates_tv_words _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#loopExitNull([I)I"

achates_tv_active_leaf "active:review.NullIf#loopExitNull([I)I:0" ["review.NullIf#loopExitNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0") "review.NullIf#loopExitNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#loopExitNull([I)I") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#loopExitNull([I)I" (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#loopExitNull([I)I" (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#loopExitNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#loopExitNull([I)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#loopExitNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0") "review.NullIf#loopExitNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#loopExitNull([I)I:0") "review.NullIf#loopExitNull([I)I"

achates_tv_words _root_.Ir.doc "review.NullIf#loopExitNull([I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#nestedNull([[II)I"

achates_tv_active_leaf "active:review.NullIf#nestedNull([[II)I:0" ["review.NullIf#nestedNull([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0") "review.NullIf#nestedNull([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#nestedNull([[II)I") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#nestedNull([[II)I" (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#nestedNull([[II)I" (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#nestedNull([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#nestedNull([[II)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#nestedNull([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0") "review.NullIf#nestedNull([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nestedNull([[II)I:0") "review.NullIf#nestedNull([[II)I"

achates_tv_words _root_.Ir.doc "review.NullIf#nestedNull([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z"

achates_tv_active_leaf "active:review.NullIf#nullOrEmpty([I)Z:0" ["review.NullIf#nullOrEmpty([I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0") "review.NullIf#nullOrEmpty([I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z" (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z" (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z"

achates_tv_route_record _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0") "review.NullIf#nullOrEmpty([I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#nullOrEmpty([I)Z:0") "review.NullIf#nullOrEmpty([I)Z"

achates_tv_words _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#takenReturns([II)I"

achates_tv_active_leaf "active:review.NullIf#takenReturns([II)I:0" ["review.NullIf#takenReturns([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0") "review.NullIf#takenReturns([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#takenReturns([II)I") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#takenReturns([II)I" (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#takenReturns([II)I" (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#takenReturns([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#takenReturns([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#takenReturns([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0") "review.NullIf#takenReturns([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#takenReturns([II)I:0") "review.NullIf#takenReturns([II)I"

achates_tv_words _root_.Ir.doc "review.NullIf#takenReturns([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V"

achates_tv_active_leaf "active:review.NullIf#voidBothArms([IZ)V:0" ["review.NullIf#voidBothArms([IZ)V"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0") "review.NullIf#voidBothArms([IZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V" (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V" (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V"

achates_tv_route_record _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0") "review.NullIf#voidBothArms([IZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidBothArms([IZ)V:0") "review.NullIf#voidBothArms([IZ)V"

achates_tv_words _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V"

achates_tv_active_leaf "active:review.NullIf#voidEarlyReturn([II)V:0" ["review.NullIf#voidEarlyReturn([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0") "review.NullIf#voidEarlyReturn([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V" (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V" (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V"

achates_tv_route_record _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0") "review.NullIf#voidEarlyReturn([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidEarlyReturn([II)V:0") "review.NullIf#voidEarlyReturn([II)V"

achates_tv_words _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#voidLoop([I)V"

achates_tv_active_leaf "active:review.NullIf#voidLoop([I)V:0" ["review.NullIf#voidLoop([I)V"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0") "review.NullIf#voidLoop([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#voidLoop([I)V") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#voidLoop([I)V" (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#voidLoop([I)V" (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#voidLoop([I)V"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#voidLoop([I)V"

achates_tv_route_record _root_.Ir.doc "review.NullIf#voidLoop([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0") "review.NullIf#voidLoop([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#voidLoop([I)V:0") "review.NullIf#voidLoop([I)V"

achates_tv_words _root_.Ir.doc "review.NullIf#voidLoop([I)V"

achates_tv_activation_root _root_.Ir.doc "review.NullIf#whileNotNull([II)I"

achates_tv_active_leaf "active:review.NullIf#whileNotNull([II)I:0" ["review.NullIf#whileNotNull([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0") "review.NullIf#whileNotNull([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullIf#whileNotNull([II)I") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullIf#whileNotNull([II)I" (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullIf#whileNotNull([II)I" (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullIf#whileNotNull([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullIf#whileNotNull([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullIf#whileNotNull([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0") "review.NullIf#whileNotNull([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullIf#whileNotNull([II)I:0") "review.NullIf#whileNotNull([II)I"

achates_tv_words _root_.Ir.doc "review.NullIf#whileNotNull([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.loopExitNull.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.voidLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NullIf.voidLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.voidLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.whileNotNull.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NullIf.whileNotNull.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullIf.whileNotNull.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#bothGoOn([II)I" _root_.review.NullIf.bothGoOn

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#bothReturn([II)I" _root_.review.NullIf.bothReturn

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#emptyFall([I)I" _root_.review.NullIf.emptyFall

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#emptyTaken([I)I" _root_.review.NullIf.emptyTaken

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#fallReturns([II)I" _root_.review.NullIf.fallReturns

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I" _root_.review.NullIf.guardChain

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#loopExitNull([I)I" _root_.review.NullIf.loopExitNull

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#nestedNull([[II)I" _root_.review.NullIf.nestedNull

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z" _root_.review.NullIf.nullOrEmpty

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#takenReturns([II)I" _root_.review.NullIf.takenReturns

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V" _root_.review.NullIf.voidBothArms

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V" _root_.review.NullIf.voidEarlyReturn

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#voidLoop([I)V" _root_.review.NullIf.voidLoop

achates_tv_scalar_entry _root_.Ir.doc "review.NullIf#whileNotNull([II)I" _root_.review.NullIf.whileNotNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#bothGoOn([II)I" _root_.review.NullIf.bothGoOn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#bothGoOn([II)I" _root_.review.NullIf.bothGoOn _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#bothGoOn([II)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.bothGoOn.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#bothGoOn([II)I" _root_.review.NullIf.bothGoOn [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#bothReturn([II)I" _root_.review.NullIf.bothReturn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#bothReturn([II)I" _root_.review.NullIf.bothReturn _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#bothReturn([II)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.load,op.iadd,op.isnull,place.local,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.bothReturn.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#bothReturn([II)I" _root_.review.NullIf.bothReturn [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#emptyFall([I)I" _root_.review.NullIf.emptyFall _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#emptyFall([I)I" _root_.review.NullIf.emptyFall _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#emptyFall([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.isnull,place.local,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.emptyFall.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#emptyFall([I)I" _root_.review.NullIf.emptyFall [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#emptyTaken([I)I" _root_.review.NullIf.emptyTaken _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#emptyTaken([I)I" _root_.review.NullIf.emptyTaken _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#emptyTaken([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.emptyTaken.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#emptyTaken([I)I" _root_.review.NullIf.emptyTaken [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#fallReturns([II)I" _root_.review.NullIf.fallReturns _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#fallReturns([II)I" _root_.review.NullIf.fallReturns _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#fallReturns([II)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.fallReturns.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#fallReturns([II)I" _root_.review.NullIf.fallReturns [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#guardChain([I[I[I)I" _root_.review.NullIf.guardChain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#guardChain([I[I[I)I" _root_.review.NullIf.guardChain _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#guardChain([I[I[I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isnull,place.local,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.guardChain.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#guardChain([I[I[I)I" _root_.review.NullIf.guardChain [] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#loopExitNull([I)I" _root_.review.NullIf.loopExitNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#loopExitNull([I)I" _root_.review.NullIf.loopExitNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#loopExitNull([I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isnull,place.local,stmt.assign,stmt.break,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.loopExitNull.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#loopExitNull([I)I" _root_.review.NullIf.loopExitNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#nestedNull([[II)I" _root_.review.NullIf.nestedNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#nestedNull([[II)I" _root_.review.NullIf.nestedNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#nestedNull([[II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.load,expr.unop,op.icmpgt,op.ineg,op.isnull,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.nestedNull.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#nestedNull([[II)I" _root_.review.NullIf.nestedNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#nullOrEmpty([I)Z" _root_.review.NullIf.nullOrEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#nullOrEmpty([I)Z" _root_.review.NullIf.nullOrEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#nullOrEmpty([I)Z"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpne,op.notnull,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.NullIf.nullOrEmpty.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#nullOrEmpty([I)Z" _root_.review.NullIf.nullOrEmpty [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#takenReturns([II)I" _root_.review.NullIf.takenReturns _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#takenReturns([II)I" _root_.review.NullIf.takenReturns _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#takenReturns([II)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.takenReturns.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#takenReturns([II)I" _root_.review.NullIf.takenReturns [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidBothArms([IZ)V" _root_.review.NullIf.voidBothArms _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidBothArms([IZ)V" _root_.review.NullIf.voidBothArms _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#voidBothArms([IZ)V"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.conv,expr.load,op.icmpeq,op.isnull,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.NullIf.voidBothArms.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#voidBothArms([IZ)V" _root_.review.NullIf.voidBothArms [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidEarlyReturn([II)V" _root_.review.NullIf.voidEarlyReturn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidEarlyReturn([II)V" _root_.review.NullIf.voidEarlyReturn _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#voidEarlyReturn([II)V"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.load,op.icmpgt,op.isnull,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.NullIf.voidEarlyReturn.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#voidEarlyReturn([II)V" _root_.review.NullIf.voidEarlyReturn [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidLoop([I)V" _root_.review.NullIf.voidLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#voidLoop([I)V" _root_.review.NullIf.voidLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#voidLoop([I)V"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isnull,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.NullIf.voidLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#voidLoop([I)V" _root_.review.NullIf.voidLoop [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#whileNotNull([II)I" _root_.review.NullIf.whileNotNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullIf#whileNotNull([II)I" _root_.review.NullIf.whileNotNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullIf#whileNotNull([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isnull,place.local,stmt.assign,stmt.break,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullIf.whileNotNull.tv : _root_.Sem.tv _root_.Ir.doc "review.NullIf#whileNotNull([II)I" _root_.review.NullIf.whileNotNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
