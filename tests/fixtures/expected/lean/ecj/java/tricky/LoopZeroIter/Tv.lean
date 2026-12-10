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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIter#forZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIter#step(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIter#forZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIter#step(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I" "tricky.LoopZeroIter#step(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I" "tricky.LoopZeroIter#assignInTest(I)I" "tricky.LoopZeroIter#step(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIter#assignInTest(I)I:0" ["tricky.LoopZeroIter#assignInTest(I)I", "tricky.LoopZeroIter#step(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") "tricky.LoopZeroIter#step(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIter#step(I)I") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIter#step(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") "tricky.LoopZeroIter#step(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#assignInTest(I)I:0") "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_active_leaf "active:tricky.LoopZeroIter#emptyRange(II)I:0" ["tricky.LoopZeroIter#emptyRange(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0") "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I" (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I" (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0") "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#emptyRange(II)I:0") "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIter#forZero(I)I:0" ["tricky.LoopZeroIter#forZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0") "tricky.LoopZeroIter#forZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0") "tricky.LoopZeroIter#forZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#forZero(I)I:0") "tricky.LoopZeroIter#forZero(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIter#neverTrue(I)I:0" ["tricky.LoopZeroIter#neverTrue(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0") "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0") "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#neverTrue(I)I:0") "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIter#step(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIter#step(I)I:0" ["tricky.LoopZeroIter#step(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0") "tricky.LoopZeroIter#step(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIter#step(I)I") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIter#step(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIter#step(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIter#step(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIter#step(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0") "tricky.LoopZeroIter#step(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#step(I)I:0") "tricky.LoopZeroIter#step(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIter#step(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIter#whileZero(I)I:0" ["tricky.LoopZeroIter#whileZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0") "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0") "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#whileZero(I)I:0") "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIter#zeroOrOne(I)I:0" ["tricky.LoopZeroIter#zeroOrOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0") "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I" (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0") "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIter#zeroOrOne(I)I:0") "tricky.LoopZeroIter#zeroOrOne(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.assignInTest.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIter.assignInTest.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.assignInTest.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.emptyRange.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIter.emptyRange.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.emptyRange.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.forZero.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIter.forZero.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.forZero.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.neverTrue.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIter.neverTrue.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.neverTrue.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.whileZero.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIter.whileZero.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.whileZero.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.zeroOrOne.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIter.zeroOrOne.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIter.zeroOrOne.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I" _root_.tricky.LoopZeroIter.assignInTest

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I" _root_.tricky.LoopZeroIter.emptyRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I" _root_.tricky.LoopZeroIter.forZero

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I" _root_.tricky.LoopZeroIter.neverTrue

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIter#step(I)I" _root_.tricky.LoopZeroIter.step

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I" _root_.tricky.LoopZeroIter.whileZero

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I" _root_.tricky.LoopZeroIter.zeroOrOne

-- tv-method: "tricky.LoopZeroIter#step(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIter.step.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIter#step(I)I" _root_.tricky.LoopZeroIter.step [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIter#assignInTest(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIter.assignInTest.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIter#assignInTest(I)I" _root_.tricky.LoopZeroIter.assignInTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIter#emptyRange(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIter.emptyRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIter#emptyRange(II)I" _root_.tricky.LoopZeroIter.emptyRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIter#forZero(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIter.forZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIter#forZero(I)I" _root_.tricky.LoopZeroIter.forZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIter#neverTrue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIter.neverTrue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIter#neverTrue(I)I" _root_.tricky.LoopZeroIter.neverTrue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIter#whileZero(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIter.whileZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIter#whileZero(I)I" _root_.tricky.LoopZeroIter.whileZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIter#zeroOrOne(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIter.zeroOrOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIter#zeroOrOne(I)I" _root_.tricky.LoopZeroIter.zeroOrOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
