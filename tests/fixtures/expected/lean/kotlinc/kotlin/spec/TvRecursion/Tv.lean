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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#ackLike(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#depth([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#fact(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#fib(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#gcd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#isEven(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#sumArray([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#sumTo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#ackLike(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#depth([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#fact(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#fib(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#gcd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#isEven(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#sumArray([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#sumTo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I"

achates_tv_active_leaf "active:spec.TvRecursionKt#ackLike(II)I:0" ["spec.TvRecursionKt#ackLike(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0") "spec.TvRecursionKt#ackLike(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I" (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I" (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0") "spec.TvRecursionKt#ackLike(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#ackLike(II)I:0") "spec.TvRecursionKt#ackLike(II)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#depth([II)I"

achates_tv_active_leaf "active:spec.TvRecursionKt#depth([II)I:0" ["spec.TvRecursionKt#depth([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0") "spec.TvRecursionKt#depth([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#depth([II)I") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#depth([II)I" (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#depth([II)I" (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#depth([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#depth([II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#depth([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0") "spec.TvRecursionKt#depth([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#depth([II)I:0") "spec.TvRecursionKt#depth([II)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#depth([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#fact(I)I"

achates_tv_active_leaf "active:spec.TvRecursionKt#fact(I)I:0" ["spec.TvRecursionKt#fact(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0") "spec.TvRecursionKt#fact(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#fact(I)I") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#fact(I)I" (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#fact(I)I" (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#fact(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#fact(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#fact(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0") "spec.TvRecursionKt#fact(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fact(I)I:0") "spec.TvRecursionKt#fact(I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#fact(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#fib(I)I"

achates_tv_active_leaf "active:spec.TvRecursionKt#fib(I)I:0" ["spec.TvRecursionKt#fib(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0") "spec.TvRecursionKt#fib(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#fib(I)I") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#fib(I)I" (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#fib(I)I" (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#fib(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#fib(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#fib(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0") "spec.TvRecursionKt#fib(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#fib(I)I:0") "spec.TvRecursionKt#fib(I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#fib(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I"

achates_tv_active_leaf "active:spec.TvRecursionKt#gcd(II)I:0" ["spec.TvRecursionKt#gcd(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0") "spec.TvRecursionKt#gcd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I" (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I" (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0") "spec.TvRecursionKt#gcd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#gcd(II)I:0") "spec.TvRecursionKt#gcd(II)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z" "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z" "spec.TvRecursionKt#isEven(I)Z" "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_active_leaf "active:spec.TvRecursionKt#isEven(I)Z:0" ["spec.TvRecursionKt#isEven(I)Z", "spec.TvRecursionKt#isOdd(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") "spec.TvRecursionKt#isEven(I)Z"

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z" (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z" (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") "spec.TvRecursionKt#isEven(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") "spec.TvRecursionKt#isEven(I)Z"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z" "spec.TvRecursionKt#isEven(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z" "spec.TvRecursionKt#isOdd(I)Z" "spec.TvRecursionKt#isEven(I)Z"

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z" (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z" (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#isEven(I)Z:0") "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I" "spec.TvRecursionKt#depth([II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I" "spec.TvRecursionKt#sumArray([I)I" "spec.TvRecursionKt#depth([II)I"

achates_tv_active_leaf "active:spec.TvRecursionKt#sumArray([I)I:0" ["spec.TvRecursionKt#depth([II)I", "spec.TvRecursionKt#sumArray([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") "spec.TvRecursionKt#depth([II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") "spec.TvRecursionKt#sumArray([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#depth([II)I") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I" (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I" (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") "spec.TvRecursionKt#depth([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") "spec.TvRecursionKt#sumArray([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumArray([I)I:0") "spec.TvRecursionKt#sumArray([I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I"

achates_tv_active_leaf "active:spec.TvRecursionKt#sumTo(I)I:0" ["spec.TvRecursionKt#sumTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0") "spec.TvRecursionKt#sumTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I" (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I" (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0") "spec.TvRecursionKt#sumTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#sumTo(I)I:0") "spec.TvRecursionKt#sumTo(I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_active_leaf "active:spec.TvRecursionKt#throwsAtZero(I)I:0" ["spec.TvRecursionKt#throwsAtZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0") "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I" (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I" (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0") "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursionKt#throwsAtZero(I)I:0") "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalStateException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalStateException"

achates_tv_value_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_exception _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isOdd
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isOdd
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isOdd
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isOdd "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isEven "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isOdd "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isOdd "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isOdd "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.isOdd "method" 2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.ackLike "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursionKt.ackLike
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.ackLike
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.depth "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursionKt.depth
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.depth
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.fact "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursionKt.fact
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.fact
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.fib "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursionKt.fib
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.fib
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.gcd "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursionKt.gcd
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.gcd
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.sumTo "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursionKt.sumTo
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.sumTo
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.throwsAtZero "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursionKt.throwsAtZero
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursionKt.throwsAtZero

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.spec.TvRecursionKt.ackLike "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.spec.TvRecursionKt.depth "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.spec.TvRecursionKt.fact "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.spec.TvRecursionKt.fib "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.spec.TvRecursionKt.gcd "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method5") _root_.spec.TvRecursionKt.isEven "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method6") _root_.spec.TvRecursionKt.isOdd "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.spec.TvRecursionKt.sumTo "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method9") _root_.spec.TvRecursionKt.throwsAtZero "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I" _root_.spec.TvRecursionKt.ackLike

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#depth([II)I" _root_.spec.TvRecursionKt.depth

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#fact(I)I" _root_.spec.TvRecursionKt.fact

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#fib(I)I" _root_.spec.TvRecursionKt.fib

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I" _root_.spec.TvRecursionKt.gcd

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z" _root_.spec.TvRecursionKt.isEven

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z" _root_.spec.TvRecursionKt.isOdd

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I" _root_.spec.TvRecursionKt.sumArray

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I" _root_.spec.TvRecursionKt.sumTo

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I" _root_.spec.TvRecursionKt.throwsAtZero

-- tv-method: "spec.TvRecursionKt#ackLike(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursionKt.ackLike.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#ackLike(II)I" _root_.spec.TvRecursionKt.ackLike [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#depth([II)I" _root_.spec.TvRecursionKt.depth _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#depth([II)I" _root_.spec.TvRecursionKt.depth _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvRecursionKt#depth([II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvRecursionKt.depth.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#depth([II)I" _root_.spec.TvRecursionKt.depth [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursionKt#fact(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.imul,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursionKt.fact.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#fact(I)I" _root_.spec.TvRecursionKt.fact [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursionKt#fib(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursionKt.fib.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#fib(I)I" _root_.spec.TvRecursionKt.fib [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursionKt#gcd(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursionKt.gcd.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#gcd(II)I" _root_.spec.TvRecursionKt.gcd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursionKt#isEven(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.TvRecursionKt.isEven.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#isEven(I)Z" _root_.spec.TvRecursionKt.isEven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursionKt#isOdd(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.TvRecursionKt.isOdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#isOdd(I)Z" _root_.spec.TvRecursionKt.isOdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#sumArray([I)I" _root_.spec.TvRecursionKt.sumArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursionKt#sumArray([I)I" _root_.spec.TvRecursionKt.sumArray _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvRecursionKt#sumArray([I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvRecursionKt.sumArray.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#sumArray([I)I" _root_.spec.TvRecursionKt.sumArray [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursionKt#sumTo(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursionKt.sumTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#sumTo(I)I" _root_.spec.TvRecursionKt.sumTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursionKt#throwsAtZero(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.isub,place.local,stmt.assign,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.TvRecursionKt.throwsAtZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursionKt#throwsAtZero(I)I" _root_.spec.TvRecursionKt.throwsAtZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
