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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#bitCount(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I" "spec.JdkLongBitCountKt#bitCountSingleBits()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#bitCountSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#bitCount(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitCountSingleBits()I:0") "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I" "spec.JdkLongBitCountKt#bits(J)I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#bits(J)I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#bits(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bits(J)I:0") "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I" "spec.JdkLongBitCountKt#bitsMax()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#bitsMax()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#bitsMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMax()I:0") "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I" "spec.JdkLongBitCountKt#bitsMin()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#bitsMin()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#bitsMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMin()I:0") "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I" "spec.JdkLongBitCountKt#bitsMinusOne()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#bitsMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsMinusOne()I:0") "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I" "spec.JdkLongBitCountKt#bitsZero()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#bitsZero()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#bitsZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I" (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#bitsZero()I:0") "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I" "spec.JdkLongBitCountKt#halves(J)I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#halves(J)I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#halves(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I" (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I" (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#halves(J)I:0") "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I" "spec.JdkLongBitCountKt#hamming(JJ)I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#hamming(JJ)I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#hamming(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I" (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I" (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#hamming(JJ)I:0") "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I" "spec.JdkLongBitCountKt#popSum([J)I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCountKt#popSum([J)I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCountKt#popSum([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I" (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I" (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCountKt#popSum([J)I:0") "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongBitCountKt.bitCountSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongBitCountKt.bitCountSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongBitCountKt.bitCountSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongBitCountKt.popSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongBitCountKt.popSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongBitCountKt.popSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I" _root_.spec.JdkLongBitCountKt.bitCountSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I" _root_.spec.JdkLongBitCountKt.bits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I" _root_.spec.JdkLongBitCountKt.bitsMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I" _root_.spec.JdkLongBitCountKt.bitsMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I" _root_.spec.JdkLongBitCountKt.bitsMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I" _root_.spec.JdkLongBitCountKt.bitsZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I" _root_.spec.JdkLongBitCountKt.halves

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I" _root_.spec.JdkLongBitCountKt.hamming

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I" _root_.spec.JdkLongBitCountKt.popSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitCountSingleBits()I" _root_.spec.JdkLongBitCountKt.bitCountSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitCountSingleBits()I" _root_.spec.JdkLongBitCountKt.bitCountSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#bitCountSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.lshl,op.lsub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.bitCountSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#bitCountSingleBits()I" _root_.spec.JdkLongBitCountKt.bitCountSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bits(J)I" _root_.spec.JdkLongBitCountKt.bits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bits(J)I" _root_.spec.JdkLongBitCountKt.bits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#bits(J)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.bits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#bits(J)I" _root_.spec.JdkLongBitCountKt.bits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMax()I" _root_.spec.JdkLongBitCountKt.bitsMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMax()I" _root_.spec.JdkLongBitCountKt.bitsMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#bitsMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.bitsMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMax()I" _root_.spec.JdkLongBitCountKt.bitsMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMin()I" _root_.spec.JdkLongBitCountKt.bitsMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMin()I" _root_.spec.JdkLongBitCountKt.bitsMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#bitsMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.bitsMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMin()I" _root_.spec.JdkLongBitCountKt.bitsMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMinusOne()I" _root_.spec.JdkLongBitCountKt.bitsMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsMinusOne()I" _root_.spec.JdkLongBitCountKt.bitsMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#bitsMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.bitsMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#bitsMinusOne()I" _root_.spec.JdkLongBitCountKt.bitsMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsZero()I" _root_.spec.JdkLongBitCountKt.bitsZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#bitsZero()I" _root_.spec.JdkLongBitCountKt.bitsZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#bitsZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.bitsZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#bitsZero()I" _root_.spec.JdkLongBitCountKt.bitsZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#halves(J)I" _root_.spec.JdkLongBitCountKt.halves _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#halves(J)I" _root_.spec.JdkLongBitCountKt.halves _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#halves(J)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.isub,op.land,op.lushr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.halves.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#halves(J)I" _root_.spec.JdkLongBitCountKt.halves [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#hamming(JJ)I" _root_.spec.JdkLongBitCountKt.hamming _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#hamming(JJ)I" _root_.spec.JdkLongBitCountKt.hamming _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#hamming(JJ)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.hamming.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#hamming(JJ)I" _root_.spec.JdkLongBitCountKt.hamming [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#popSum([J)I" _root_.spec.JdkLongBitCountKt.popSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCountKt#popSum([J)I" _root_.spec.JdkLongBitCountKt.popSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCountKt#popSum([J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkLongBitCountKt.popSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCountKt#popSum([J)I" _root_.spec.JdkLongBitCountKt.popSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
