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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopCountKt#popKernighan(I)I:0" ["tricky.AlgoPopCountKt#popKernighan(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0") "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0") "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popKernighan(I)I:0") "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopCountKt#popLong(J)I:0" ["tricky.AlgoPopCountKt#popLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0") "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0") "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLong(J)I:0") "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0" ["tricky.AlgoPopCountKt#popLongTricks(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0") "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0") "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLongTricks(J)I:0") "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopCountKt#popLoop(I)I:0" ["tricky.AlgoPopCountKt#popLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0") "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0") "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popLoop(I)I:0") "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopCountKt#popTricks(I)I:0" ["tricky.AlgoPopCountKt#popTricks(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0") "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I" (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0") "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#popTricks(I)I:0") "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z" "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z" "tricky.AlgoPopCountKt#sameCount(II)Z" "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z" "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z" "tricky.AlgoPopCountKt#sameCount(II)Z" "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopCountKt#sameCount(II)Z:0" ["tricky.AlgoPopCountKt#popKernighan(I)I", "tricky.AlgoPopCountKt#popTricks(I)I", "tricky.AlgoPopCountKt#sameCount(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z" (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z" (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") "tricky.AlgoPopCountKt#popKernighan(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") "tricky.AlgoPopCountKt#popTricks(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCountKt#sameCount(II)Z:0") "tricky.AlgoPopCountKt#sameCount(II)Z"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopCountKt.popKernighan.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopCountKt.popKernighan.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopCountKt.popKernighan.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopCountKt.popLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopCountKt.popLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopCountKt.popLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopCountKt.popLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopCountKt.popLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopCountKt.popLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I" _root_.tricky.AlgoPopCountKt.popKernighan

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I" _root_.tricky.AlgoPopCountKt.popLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I" _root_.tricky.AlgoPopCountKt.popLongTricks

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I" _root_.tricky.AlgoPopCountKt.popLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I" _root_.tricky.AlgoPopCountKt.popTricks

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z" _root_.tricky.AlgoPopCountKt.sameCount

-- tv-method: "tricky.AlgoPopCountKt#popKernighan(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopCountKt.popKernighan.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopCountKt#popKernighan(I)I" _root_.tricky.AlgoPopCountKt.popKernighan [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCountKt#popLong(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.l2i,op.land,op.lcmp,op.lushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopCountKt.popLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopCountKt#popLong(J)I" _root_.tricky.AlgoPopCountKt.popLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCountKt#popLongTricks(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.ladd,op.land,op.lmul,op.lsub,op.lushr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopCountKt.popLongTricks.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopCountKt#popLongTricks(J)I" _root_.tricky.AlgoPopCountKt.popLongTricks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCountKt#popLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.iushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopCountKt.popLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopCountKt#popLoop(I)I" _root_.tricky.AlgoPopCountKt.popLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCountKt#popTricks(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.iand,op.imul,op.isub,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopCountKt.popTricks.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopCountKt#popTricks(I)I" _root_.tricky.AlgoPopCountKt.popTricks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCountKt#sameCount(II)Z"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.AlgoPopCountKt.sameCount.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopCountKt#sameCount(II)Z" _root_.tricky.AlgoPopCountKt.sameCount [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
