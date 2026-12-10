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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#parity(I)I:0" ["tricky.AlgoPopNegativeKt#parity(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0") "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0") "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#parity(I)I:0") "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" "tricky.AlgoPopNegativeKt#popLib(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0" ["java.lang.Integer#bitCount(I)I", "tricky.AlgoPopNegativeKt#popAgree(I)I", "tricky.AlgoPopNegativeKt#popLib(I)I", "tricky.AlgoPopNegativeKt#popLoop(I)I", "tricky.AlgoPopNegativeKt#popSwar(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 3

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 4

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") 0 8

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popAgree(I)I:0") "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I" "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I" "tricky.AlgoPopNegativeKt#popArray([I)I" "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popArray([I)I:0" ["tricky.AlgoPopNegativeKt#popArray([I)I", "tricky.AlgoPopNegativeKt#popKernighan(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popArray([I)I:0") "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0" ["tricky.AlgoPopNegativeKt#popKernighan(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0") "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0") "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighan(I)I:0") "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0" ["tricky.AlgoPopNegativeKt#popKernighanLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0") "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0") "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popKernighanLong(J)I:0") "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I" "tricky.AlgoPopNegativeKt#popLib(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popLib(I)I:0" ["java.lang.Integer#bitCount(I)I", "tricky.AlgoPopNegativeKt#popLib(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLib(I)I:0") "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0" ["tricky.AlgoPopNegativeKt#popLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0") "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0") "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoop(I)I:0") "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0" ["tricky.AlgoPopNegativeKt#popLoopLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0") "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0") "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popLoopLong(J)I:0") "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0" ["tricky.AlgoPopNegativeKt#popSwar(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0") "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0") "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwar(I)I:0") "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_active_leaf "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0" ["tricky.AlgoPopNegativeKt#popSwarLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0") "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I" (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0") "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPopNegativeKt#popSwarLong(J)I:0") "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popArray.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegativeKt.popArray.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popArray.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popKernighan.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegativeKt.popKernighan.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popKernighan.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popKernighanLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegativeKt.popKernighanLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popKernighanLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegativeKt.popLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popLoopLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPopNegativeKt.popLoopLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPopNegativeKt.popLoopLong.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I" _root_.tricky.AlgoPopNegativeKt.parity

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" _root_.tricky.AlgoPopNegativeKt.popAgree

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I" _root_.tricky.AlgoPopNegativeKt.popArray

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I" _root_.tricky.AlgoPopNegativeKt.popKernighan

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I" _root_.tricky.AlgoPopNegativeKt.popKernighanLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I" _root_.tricky.AlgoPopNegativeKt.popLib

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I" _root_.tricky.AlgoPopNegativeKt.popLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I" _root_.tricky.AlgoPopNegativeKt.popLoopLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I" _root_.tricky.AlgoPopNegativeKt.popSwar

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I" _root_.tricky.AlgoPopNegativeKt.popSwarLong

-- tv-method: "tricky.AlgoPopNegativeKt#parity(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.iushr,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.parity.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#parity(I)I" _root_.tricky.AlgoPopNegativeKt.parity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegativeKt#popLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.iushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoop(I)I" _root_.tricky.AlgoPopNegativeKt.popLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegativeKt#popSwar(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.iand,op.imul,op.isub,op.iushr,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popSwar.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwar(I)I" _root_.tricky.AlgoPopNegativeKt.popSwar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popLib(I)I" _root_.tricky.AlgoPopNegativeKt.popLib _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popLib(I)I" _root_.tricky.AlgoPopNegativeKt.popLib _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPopNegativeKt#popLib(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popLib.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLib(I)I" _root_.tricky.AlgoPopNegativeKt.popLib [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popAgree(I)I" _root_.tricky.AlgoPopNegativeKt.popAgree _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popAgree(I)I" _root_.tricky.AlgoPopNegativeKt.popAgree _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPopNegativeKt#popAgree(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popAgree.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popAgree(I)I" _root_.tricky.AlgoPopNegativeKt.popAgree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegativeKt#popKernighan(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popKernighan.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighan(I)I" _root_.tricky.AlgoPopNegativeKt.popKernighan [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popArray([I)I" _root_.tricky.AlgoPopNegativeKt.popArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPopNegativeKt#popArray([I)I" _root_.tricky.AlgoPopNegativeKt.popArray _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPopNegativeKt#popArray([I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popArray.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popArray([I)I" _root_.tricky.AlgoPopNegativeKt.popArray [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegativeKt#popKernighanLong(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.land,op.lcmp,op.lsub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popKernighanLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popKernighanLong(J)I" _root_.tricky.AlgoPopNegativeKt.popKernighanLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegativeKt#popLoopLong(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.l2i,op.land,op.lcmp,op.lushr,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popLoopLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popLoopLong(J)I" _root_.tricky.AlgoPopNegativeKt.popLoopLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPopNegativeKt#popSwarLong(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.ladd,op.land,op.lmul,op.lsub,op.lushr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoPopNegativeKt.popSwarLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPopNegativeKt#popSwarLong(J)I" _root_.tricky.AlgoPopNegativeKt.popSwarLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
