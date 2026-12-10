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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#ackLike(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#collatz(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#depth([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#fact(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#factL(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#fib(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#gcd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#isEven(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#isOdd(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#sumArray([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#sumTo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#ackLike(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#collatz(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#depth([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#fact(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#factL(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#fib(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#gcd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#isEven(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#isOdd(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#sumArray([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#sumTo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#ackLike(II)I"

achates_tv_active_leaf "active:spec.TvRecursion#ackLike(II)I:0" ["spec.TvRecursion#ackLike(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0") "spec.TvRecursion#ackLike(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#ackLike(II)I") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#ackLike(II)I" (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#ackLike(II)I" (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#ackLike(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#ackLike(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#ackLike(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0") "spec.TvRecursion#ackLike(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#ackLike(II)I:0") "spec.TvRecursion#ackLike(II)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#ackLike(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#collatz(II)I"

achates_tv_active_leaf "active:spec.TvRecursion#collatz(II)I:0" ["spec.TvRecursion#collatz(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0") "spec.TvRecursion#collatz(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#collatz(II)I") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#collatz(II)I" (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#collatz(II)I" (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#collatz(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#collatz(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#collatz(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0") "spec.TvRecursion#collatz(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#collatz(II)I:0") "spec.TvRecursion#collatz(II)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#collatz(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#depth([II)I"

achates_tv_active_leaf "active:spec.TvRecursion#depth([II)I:0" ["spec.TvRecursion#depth([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0") "spec.TvRecursion#depth([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#depth([II)I") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#depth([II)I" (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#depth([II)I" (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#depth([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#depth([II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#depth([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0") "spec.TvRecursion#depth([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#depth([II)I:0") "spec.TvRecursion#depth([II)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#depth([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#fact(I)I"

achates_tv_active_leaf "active:spec.TvRecursion#fact(I)I:0" ["spec.TvRecursion#fact(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0") "spec.TvRecursion#fact(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#fact(I)I") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#fact(I)I" (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#fact(I)I" (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#fact(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#fact(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#fact(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0") "spec.TvRecursion#fact(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fact(I)I:0") "spec.TvRecursion#fact(I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#fact(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#factL(I)J"

achates_tv_active_leaf "active:spec.TvRecursion#factL(I)J:0" ["spec.TvRecursion#factL(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0") "spec.TvRecursion#factL(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#factL(I)J") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#factL(I)J" (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#factL(I)J" (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#factL(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#factL(I)J"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#factL(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0") "spec.TvRecursion#factL(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#factL(I)J:0") "spec.TvRecursion#factL(I)J"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#factL(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#fib(I)I"

achates_tv_active_leaf "active:spec.TvRecursion#fib(I)I:0" ["spec.TvRecursion#fib(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0") "spec.TvRecursion#fib(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#fib(I)I") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#fib(I)I" (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#fib(I)I" (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#fib(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#fib(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#fib(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0") "spec.TvRecursion#fib(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#fib(I)I:0") "spec.TvRecursion#fib(I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#fib(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#gcd(II)I"

achates_tv_active_leaf "active:spec.TvRecursion#gcd(II)I:0" ["spec.TvRecursion#gcd(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0") "spec.TvRecursion#gcd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#gcd(II)I") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#gcd(II)I" (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#gcd(II)I" (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#gcd(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#gcd(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#gcd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0") "spec.TvRecursion#gcd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#gcd(II)I:0") "spec.TvRecursion#gcd(II)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#gcd(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#isEven(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.TvRecursion#isEven(I)Z" "spec.TvRecursion#isOdd(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.TvRecursion#isEven(I)Z" "spec.TvRecursion#isEven(I)Z" "spec.TvRecursion#isOdd(I)Z"

achates_tv_active_leaf "active:spec.TvRecursion#isEven(I)Z:0" ["spec.TvRecursion#isEven(I)Z", "spec.TvRecursion#isOdd(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") "spec.TvRecursion#isEven(I)Z"

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") "spec.TvRecursion#isOdd(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#isEven(I)Z") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#isEven(I)Z" (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#isEven(I)Z" (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#isEven(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#isEven(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#isEven(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") "spec.TvRecursion#isEven(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") "spec.TvRecursion#isOdd(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") "spec.TvRecursion#isEven(I)Z"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#isEven(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z" "spec.TvRecursion#isEven(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z" "spec.TvRecursion#isOdd(I)Z" "spec.TvRecursion#isEven(I)Z"

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z" (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z" (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#isEven(I)Z:0") "spec.TvRecursion#isOdd(I)Z"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#sumArray([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvRecursion#sumArray([I)I" "spec.TvRecursion#depth([II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvRecursion#sumArray([I)I" "spec.TvRecursion#sumArray([I)I" "spec.TvRecursion#depth([II)I"

achates_tv_active_leaf "active:spec.TvRecursion#sumArray([I)I:0" ["spec.TvRecursion#depth([II)I", "spec.TvRecursion#sumArray([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") "spec.TvRecursion#depth([II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") "spec.TvRecursion#sumArray([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#depth([II)I") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#sumArray([I)I") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#sumArray([I)I" (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#sumArray([I)I" (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#sumArray([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#sumArray([I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#sumArray([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") "spec.TvRecursion#depth([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") "spec.TvRecursion#sumArray([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumArray([I)I:0") "spec.TvRecursion#sumArray([I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#sumArray([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#sumTo(I)I"

achates_tv_active_leaf "active:spec.TvRecursion#sumTo(I)I:0" ["spec.TvRecursion#sumTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0") "spec.TvRecursion#sumTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#sumTo(I)I") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#sumTo(I)I" (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#sumTo(I)I" (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#sumTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#sumTo(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#sumTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0") "spec.TvRecursion#sumTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#sumTo(I)I:0") "spec.TvRecursion#sumTo(I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#sumTo(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_active_leaf "active:spec.TvRecursion#throwsAtZero(I)I:0" ["spec.TvRecursion#throwsAtZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0") "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I" (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I" (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0") "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvRecursion#throwsAtZero(I)I:0") "spec.TvRecursion#throwsAtZero(I)I"

achates_tv_words _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I"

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

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.collatz "method"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isOdd
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isOdd
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isOdd
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isOdd "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isEven "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isOdd "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isOdd "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isOdd "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.isOdd "method" 2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.ackLike "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursion.ackLike
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.ackLike
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.depth "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursion.depth
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.depth
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.fact "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursion.fact
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.fact
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.factL "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursion.factL
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.factL
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.fib "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursion.fib
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.fib
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.gcd "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursion.gcd
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.gcd
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.sumTo "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursion.sumTo
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.sumTo
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.throwsAtZero "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvRecursion.throwsAtZero
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvRecursion.throwsAtZero

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.spec.TvRecursion.ackLike "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.spec.TvRecursion.collatz "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.spec.TvRecursion.depth "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.spec.TvRecursion.fact "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.spec.TvRecursion.factL "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method5") _root_.spec.TvRecursion.fib "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method6") _root_.spec.TvRecursion.gcd "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method7") _root_.spec.TvRecursion.isEven "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.spec.TvRecursion.isOdd "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method10") _root_.spec.TvRecursion.sumTo "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method11") _root_.spec.TvRecursion.throwsAtZero "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#ackLike(II)I" _root_.spec.TvRecursion.ackLike

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#collatz(II)I" _root_.spec.TvRecursion.collatz

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#depth([II)I" _root_.spec.TvRecursion.depth

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#fact(I)I" _root_.spec.TvRecursion.fact

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#factL(I)J" _root_.spec.TvRecursion.factL

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#fib(I)I" _root_.spec.TvRecursion.fib

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#gcd(II)I" _root_.spec.TvRecursion.gcd

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#isEven(I)Z" _root_.spec.TvRecursion.isEven

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z" _root_.spec.TvRecursion.isOdd

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#sumArray([I)I" _root_.spec.TvRecursion.sumArray

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#sumTo(I)I" _root_.spec.TvRecursion.sumTo

achates_tv_scalar_entry _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I" _root_.spec.TvRecursion.throwsAtZero

-- tv-method: "spec.TvRecursion#ackLike(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursion.ackLike.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#ackLike(II)I" _root_.spec.TvRecursion.ackLike [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#collatz(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,op.icmpne,op.idiv,op.imul,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursion.collatz.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#collatz(II)I" _root_.spec.TvRecursion.collatz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#depth([II)I" _root_.spec.TvRecursion.depth _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#depth([II)I" _root_.spec.TvRecursion.depth _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvRecursion#depth([II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvRecursion.depth.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#depth([II)I" _root_.spec.TvRecursion.depth [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#fact(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.imul,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursion.fact.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#fact(I)I" _root_.spec.TvRecursion.fact [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#factL(I)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpgt,op.isub,op.lmul,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.TvRecursion.factL.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#factL(I)J" _root_.spec.TvRecursion.factL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#fib(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursion.fib.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#fib(I)I" _root_.spec.TvRecursion.fib [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#gcd(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursion.gcd.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#gcd(II)I" _root_.spec.TvRecursion.gcd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#isEven(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.TvRecursion.isEven.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#isEven(I)Z" _root_.spec.TvRecursion.isEven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#isOdd(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.TvRecursion.isOdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#isOdd(I)Z" _root_.spec.TvRecursion.isOdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#sumArray([I)I" _root_.spec.TvRecursion.sumArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvRecursion#sumArray([I)I" _root_.spec.TvRecursion.sumArray _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvRecursion#sumArray([I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvRecursion.sumArray.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#sumArray([I)I" _root_.spec.TvRecursion.sumArray [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#sumTo(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvRecursion.sumTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#sumTo(I)I" _root_.spec.TvRecursion.sumTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvRecursion#throwsAtZero(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.isub,place.local,stmt.assign,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.TvRecursion.throwsAtZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvRecursion#throwsAtZero(I)I" _root_.spec.TvRecursion.throwsAtZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
