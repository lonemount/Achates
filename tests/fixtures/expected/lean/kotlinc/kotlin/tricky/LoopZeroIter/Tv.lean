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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIterKt#step(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIterKt#step(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I" "tricky.LoopZeroIterKt#step(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I" "tricky.LoopZeroIterKt#assignInTest(I)I" "tricky.LoopZeroIterKt#step(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIterKt#assignInTest(I)I:0" ["tricky.LoopZeroIterKt#assignInTest(I)I", "tricky.LoopZeroIterKt#step(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") "tricky.LoopZeroIterKt#step(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") "tricky.LoopZeroIterKt#step(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#assignInTest(I)I:0") "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_active_leaf "active:tricky.LoopZeroIterKt#emptyRange(II)I:0" ["tricky.LoopZeroIterKt#emptyRange(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0") "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0") "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#emptyRange(II)I:0") "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIterKt#forZero(I)I:0" ["tricky.LoopZeroIterKt#forZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0") "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0") "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#forZero(I)I:0") "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIterKt#neverTrue(I)I:0" ["tricky.LoopZeroIterKt#neverTrue(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0") "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0") "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#neverTrue(I)I:0") "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIterKt#step(I)I:0" ["tricky.LoopZeroIterKt#step(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0") "tricky.LoopZeroIterKt#step(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0") "tricky.LoopZeroIterKt#step(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#step(I)I:0") "tricky.LoopZeroIterKt#step(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIterKt#whileZero(I)I:0" ["tricky.LoopZeroIterKt#whileZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0") "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0") "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#whileZero(I)I:0") "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_active_leaf "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0" ["tricky.LoopZeroIterKt#zeroOrOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0") "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I" (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0") "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopZeroIterKt#zeroOrOne(I)I:0") "tricky.LoopZeroIterKt#zeroOrOne(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.assignInTest.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIterKt.assignInTest.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.assignInTest.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.emptyRange.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIterKt.emptyRange.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.emptyRange.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.forZero.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIterKt.forZero.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.forZero.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.neverTrue.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIterKt.neverTrue.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.neverTrue.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.whileZero.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIterKt.whileZero.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.whileZero.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.zeroOrOne.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopZeroIterKt.zeroOrOne.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopZeroIterKt.zeroOrOne.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I" _root_.tricky.LoopZeroIterKt.assignInTest

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I" _root_.tricky.LoopZeroIterKt.emptyRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I" _root_.tricky.LoopZeroIterKt.forZero

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I" _root_.tricky.LoopZeroIterKt.neverTrue

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I" _root_.tricky.LoopZeroIterKt.step

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I" _root_.tricky.LoopZeroIterKt.whileZero

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I" _root_.tricky.LoopZeroIterKt.zeroOrOne

-- tv-method: "tricky.LoopZeroIterKt#step(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIterKt.step.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIterKt#step(I)I" _root_.tricky.LoopZeroIterKt.step [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIterKt#assignInTest(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIterKt.assignInTest.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIterKt#assignInTest(I)I" _root_.tricky.LoopZeroIterKt.assignInTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIterKt#emptyRange(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIterKt.emptyRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIterKt#emptyRange(II)I" _root_.tricky.LoopZeroIterKt.emptyRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIterKt#forZero(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIterKt.forZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIterKt#forZero(I)I" _root_.tricky.LoopZeroIterKt.forZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIterKt#neverTrue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIterKt.neverTrue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIterKt#neverTrue(I)I" _root_.tricky.LoopZeroIterKt.neverTrue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIterKt#whileZero(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIterKt.whileZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIterKt#whileZero(I)I" _root_.tricky.LoopZeroIterKt.whileZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopZeroIterKt#zeroOrOne(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopZeroIterKt.zeroOrOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopZeroIterKt#zeroOrOne(I)I" _root_.tricky.LoopZeroIterKt.zeroOrOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
