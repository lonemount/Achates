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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#bitCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#parity(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#parity(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#parity(I)I:0" ["tricky.AlgoPopNegative#parity(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0") "tricky.AlgoPopNegative#parity(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0") "tricky.AlgoPopNegative#parity(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#parity(I)I:0") "tricky.AlgoPopNegative#parity(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" "tricky.AlgoPopNegative#popLib(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popAgree(I)I:0" ["java.lang.Integer#bitCount(I)I", "tricky.AlgoPopNegative#popAgree(I)I", "tricky.AlgoPopNegative#popLib(I)I", "tricky.AlgoPopNegative#popLoop(I)I", "tricky.AlgoPopNegative#popSwar(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 3

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 4

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") 0 8

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popAgree(I)I:0") "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I" "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I" "tricky.AlgoPopNegative#popArray([I)I" "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popArray([I)I:0" ["tricky.AlgoPopNegative#popArray([I)I", "tricky.AlgoPopNegative#popKernighan(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popArray([I)I:0") "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popKernighan(I)I:0" ["tricky.AlgoPopNegative#popKernighan(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0") "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0") "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighan(I)I:0") "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0" ["tricky.AlgoPopNegative#popKernighanLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0") "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0") "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popKernighanLong(J)I:0") "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I" "tricky.AlgoPopNegative#popLib(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popLib(I)I:0" ["java.lang.Integer#bitCount(I)I", "tricky.AlgoPopNegative#popLib(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLib(I)I:0") "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popLoop(I)I:0" ["tricky.AlgoPopNegative#popLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0") "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0") "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoop(I)I:0") "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popLoopLong(J)I:0" ["tricky.AlgoPopNegative#popLoopLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0") "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0") "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popLoopLong(J)I:0") "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popSwar(I)I:0" ["tricky.AlgoPopNegative#popSwar(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0") "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0") "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwar(I)I:0") "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegative#popSwarLong(J)I:0" ["tricky.AlgoPopNegative#popSwarLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0") "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0") "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegative#popSwarLong(J)I:0") "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popArray.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegative.popArray.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popArray.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popKernighan.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegative.popKernighan.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popKernighan.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popKernighanLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegative.popKernighanLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popKernighanLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegative.popLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popLoopLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegative.popLoopLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegative.popLoopLong.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I" _root_.tricky.AlgoPopNegative.parity

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" _root_.tricky.AlgoPopNegative.popAgree

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I" _root_.tricky.AlgoPopNegative.popArray

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I" _root_.tricky.AlgoPopNegative.popKernighan

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I" _root_.tricky.AlgoPopNegative.popKernighanLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I" _root_.tricky.AlgoPopNegative.popLib

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I" _root_.tricky.AlgoPopNegative.popLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I" _root_.tricky.AlgoPopNegative.popLoopLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I" _root_.tricky.AlgoPopNegative.popSwar

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I" _root_.tricky.AlgoPopNegative.popSwarLong

-- tv-method: "tricky.AlgoPopNegative#parity(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.iushr,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegative.parity.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#parity(I)I" _root_.tricky.AlgoPopNegative.parity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegative#popSwar(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.iand,op.imul,op.isub,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popSwar.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popSwar(I)I" _root_.tricky.AlgoPopNegative.popSwar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegative#popLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.iushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popLoop(I)I" _root_.tricky.AlgoPopNegative.popLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popLib(I)I" _root_.tricky.AlgoPopNegative.popLib _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popLib(I)I" _root_.tricky.AlgoPopNegative.popLib _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPopNegative#popLib(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popLib.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popLib(I)I" _root_.tricky.AlgoPopNegative.popLib [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popAgree(I)I" _root_.tricky.AlgoPopNegative.popAgree _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popAgree(I)I" _root_.tricky.AlgoPopNegative.popAgree _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPopNegative#popAgree(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popAgree.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popAgree(I)I" _root_.tricky.AlgoPopNegative.popAgree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegative#popKernighan(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popKernighan.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popKernighan(I)I" _root_.tricky.AlgoPopNegative.popKernighan [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popArray([I)I" _root_.tricky.AlgoPopNegative.popArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegative#popArray([I)I" _root_.tricky.AlgoPopNegative.popArray _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPopNegative#popArray([I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popArray.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popArray([I)I" _root_.tricky.AlgoPopNegative.popArray [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegative#popKernighanLong(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.land,op.lcmp,op.lsub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popKernighanLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popKernighanLong(J)I" _root_.tricky.AlgoPopNegative.popKernighanLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegative#popLoopLong(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.l2i,op.land,op.lcmp,op.lushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popLoopLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popLoopLong(J)I" _root_.tricky.AlgoPopNegative.popLoopLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegative#popSwarLong(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.ladd,op.land,op.lmul,op.lsub,op.lushr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopNegative.popSwarLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegative#popSwarLong(J)I" _root_.tricky.AlgoPopNegative.popSwarLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
