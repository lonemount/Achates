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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#step(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#step(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I" "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I" "tricky.AlgoLoopCalls#argMax([I)I" "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#argMax([I)I:0" ["tricky.AlgoLoopCalls#argMax([I)I", "tricky.AlgoLoopCalls#better(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#argMax([I)I:0") "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#better(II)Z:0" ["tricky.AlgoLoopCalls#better(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0") "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z" (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z" (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0") "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#better(II)Z:0") "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#gcd(II)I:0" ["tricky.AlgoLoopCalls#gcd(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0") "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0") "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcd(II)I:0") "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I" "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I" "tricky.AlgoLoopCalls#gcdAll([I)I" "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#gcdAll([I)I:0" ["tricky.AlgoLoopCalls#gcd(II)I", "tricky.AlgoLoopCalls#gcdAll([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") "tricky.AlgoLoopCalls#gcd(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#gcdAll([I)I:0") "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I" "tricky.AlgoLoopCalls#step(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I" "tricky.AlgoLoopCalls#iterate(II)I" "tricky.AlgoLoopCalls#step(I)I"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#iterate(II)I:0" ["tricky.AlgoLoopCalls#iterate(II)I", "tricky.AlgoLoopCalls#step(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") "tricky.AlgoLoopCalls#step(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") "tricky.AlgoLoopCalls#step(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#iterate(II)I:0") "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#pop(J)I:0" ["tricky.AlgoLoopCalls#pop(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0") "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0") "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#pop(J)I:0") "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I" "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I" "tricky.AlgoLoopCalls#popTotal([J)I" "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#popTotal([J)I:0" ["tricky.AlgoLoopCalls#pop(J)I", "tricky.AlgoLoopCalls#popTotal([J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") "tricky.AlgoLoopCalls#pop(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#popTotal([J)I:0") "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#sq(I)I:0" ["tricky.AlgoLoopCalls#sq(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0") "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0") "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sq(I)I:0") "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#step(I)I:0" ["tricky.AlgoLoopCalls#step(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0") "tricky.AlgoLoopCalls#step(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0") "tricky.AlgoLoopCalls#step(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#step(I)I:0") "tricky.AlgoLoopCalls#step(I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I" "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I" "tricky.AlgoLoopCalls#sumSquares([I)I" "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_active_leaf "active:tricky.AlgoLoopCalls#sumSquares([I)I:0" ["tricky.AlgoLoopCalls#sq(I)I", "tricky.AlgoLoopCalls#sumSquares([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I" (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") "tricky.AlgoLoopCalls#sq(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLoopCalls#sumSquares([I)I:0") "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.argMax.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.gcd.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLoopCalls.gcd.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.gcd.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.gcdAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLoopCalls.gcdAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.gcdAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.iterate.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLoopCalls.iterate.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.iterate.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.pop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLoopCalls.pop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.pop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.popTotal.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLoopCalls.popTotal.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.popTotal.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.sumSquares.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLoopCalls.sumSquares.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLoopCalls.sumSquares.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I" _root_.tricky.AlgoLoopCalls.argMax

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z" _root_.tricky.AlgoLoopCalls.better

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I" _root_.tricky.AlgoLoopCalls.gcd

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I" _root_.tricky.AlgoLoopCalls.gcdAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I" _root_.tricky.AlgoLoopCalls.iterate

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I" _root_.tricky.AlgoLoopCalls.pop

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I" _root_.tricky.AlgoLoopCalls.popTotal

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I" _root_.tricky.AlgoLoopCalls.sq

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I" _root_.tricky.AlgoLoopCalls.step

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I" _root_.tricky.AlgoLoopCalls.sumSquares

-- tv-method: "tricky.AlgoLoopCalls#better(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.better.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#better(II)Z" _root_.tricky.AlgoLoopCalls.better [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#argMax([I)I" _root_.tricky.AlgoLoopCalls.argMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#argMax([I)I" _root_.tricky.AlgoLoopCalls.argMax _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLoopCalls#argMax([I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.argMax.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#argMax([I)I" _root_.tricky.AlgoLoopCalls.argMax [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoLoopCalls#gcd(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.gcd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#gcd(II)I" _root_.tricky.AlgoLoopCalls.gcd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#gcdAll([I)I" _root_.tricky.AlgoLoopCalls.gcdAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#gcdAll([I)I" _root_.tricky.AlgoLoopCalls.gcdAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLoopCalls#gcdAll([I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.gcdAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#gcdAll([I)I" _root_.tricky.AlgoLoopCalls.gcdAll [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoLoopCalls#step(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.step.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#step(I)I" _root_.tricky.AlgoLoopCalls.step [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoLoopCalls#iterate(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.iterate.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#iterate(II)I" _root_.tricky.AlgoLoopCalls.iterate [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoLoopCalls#pop(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.land,op.lcmp,op.lsub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.pop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#pop(J)I" _root_.tricky.AlgoLoopCalls.pop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#popTotal([J)I" _root_.tricky.AlgoLoopCalls.popTotal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#popTotal([J)I" _root_.tricky.AlgoLoopCalls.popTotal _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLoopCalls#popTotal([J)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.popTotal.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#popTotal([J)I" _root_.tricky.AlgoLoopCalls.popTotal [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoLoopCalls#sq(I)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.sq.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#sq(I)I" _root_.tricky.AlgoLoopCalls.sq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#sumSquares([I)I" _root_.tricky.AlgoLoopCalls.sumSquares _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLoopCalls#sumSquares([I)I" _root_.tricky.AlgoLoopCalls.sumSquares _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLoopCalls#sumSquares([I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoLoopCalls.sumSquares.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLoopCalls#sumSquares([I)I" _root_.tricky.AlgoLoopCalls.sumSquares [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
