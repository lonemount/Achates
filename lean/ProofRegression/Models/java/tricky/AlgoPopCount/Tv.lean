import AchatesProof
import ProofRegression.Models.java.tricky.AlgoPopCount.Ir
import ProofRegression.Models.java.tricky.AlgoPopCount.Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 2

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 3

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 4

achates_tv_order_key (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 5

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") "tricky.AlgoPopCount#popLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods") "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "entries")
achates_tv_metadata_visit _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "entries" (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "entries")
achates_tv_metadata _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "entries" (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") "tricky.AlgoPopCount#popLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopCount#popKernighan(I)I:0" ["tricky.AlgoPopCount#popKernighan(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0") "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I" (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I" (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0") "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popKernighan(I)I:0") "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopCount#popLong(J)I:0" ["tricky.AlgoPopCount#popLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0") "tricky.AlgoPopCount#popLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I" (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I" (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0") "tricky.AlgoPopCount#popLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLong(J)I:0") "tricky.AlgoPopCount#popLong(J)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopCount#popLongTricks(J)I:0" ["tricky.AlgoPopCount#popLongTricks(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0") "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I" (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I" (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0") "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLongTricks(J)I:0") "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopCount#popLoop(I)I:0" ["tricky.AlgoPopCount#popLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0") "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I" (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I" (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0") "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popLoop(I)I:0") "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopCount#popTricks(I)I:0" ["tricky.AlgoPopCount#popTricks(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0") "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I" (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I" (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0") "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#popTricks(I)I:0") "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_activation_root _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_activation_edge _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z" "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_activation_reach _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z" "tricky.AlgoPopCount#sameCount(II)Z" "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_activation_edge _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z" "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_activation_reach _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z" "tricky.AlgoPopCount#sameCount(II)Z" "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopCount#sameCount(II)Z:0" ["tricky.AlgoPopCount#popKernighan(I)I", "tricky.AlgoPopCount#popTricks(I)I", "tricky.AlgoPopCount#sameCount(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_activation_included _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z" (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_activation_complete _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z" (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_empty_reads _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_route_record _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") "tricky.AlgoPopCount#popKernighan(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") "tricky.AlgoPopCount#popTricks(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopCount#sameCount(II)Z:0") "tricky.AlgoPopCount#sameCount(II)Z"

achates_tv_words _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z"
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") _root_.tricky.AlgoPopCount.popKernighan.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") ? _root_.tricky.AlgoPopCount.popKernighan.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") _root_.tricky.AlgoPopCount.popKernighan.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") _root_.tricky.AlgoPopCount.popLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") ? _root_.tricky.AlgoPopCount.popLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") _root_.tricky.AlgoPopCount.popLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") _root_.tricky.AlgoPopCount.popLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") ? _root_.tricky.AlgoPopCount.popLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "doc") _root_.tricky.AlgoPopCount.popLoop.loop0

achates_tv_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "constants")

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I" _root_.tricky.AlgoPopCount.popKernighan

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I" _root_.tricky.AlgoPopCount.popLong

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I" _root_.tricky.AlgoPopCount.popLongTricks

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I" _root_.tricky.AlgoPopCount.popLoop

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I" _root_.tricky.AlgoPopCount.popTricks

achates_tv_scalar_entry _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z" _root_.tricky.AlgoPopCount.sameCount

-- tv-method: "tricky.AlgoPopCount#popKernighan(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopCount.popKernighan.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popKernighan(I)I" _root_.tricky.AlgoPopCount.popKernighan [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCount#popLong(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.l2i,op.land,op.lcmp,op.lushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopCount.popLong.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLong(J)I" _root_.tricky.AlgoPopCount.popLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCount#popLongTricks(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.ladd,op.land,op.lmul,op.lsub,op.lushr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopCount.popLongTricks.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLongTricks(J)I" _root_.tricky.AlgoPopCount.popLongTricks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCount#popLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.iushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopCount.popLoop.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popLoop(I)I" _root_.tricky.AlgoPopCount.popLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCount#popTricks(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.iand,op.imul,op.isub,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopCount.popTricks.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#popTricks(I)I" _root_.tricky.AlgoPopCount.popTricks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopCount#sameCount(II)Z"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.AlgoPopCount.sameCount.tv : _root_.Sem.tv _root_.ProofRegression.Models.java.tricky.AlgoPopCount.Ir.doc "tricky.AlgoPopCount#sameCount(II)Z" _root_.tricky.AlgoPopCount.sameCount [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
