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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#bits(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#bitsMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#bitsMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#bitsZero()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#halves(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongBitCount#popSum([J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bits(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsZero()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#halves(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#popSum([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I" "spec.JdkLongBitCount#bitCountSingleBits()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#bitCountSingleBits()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#bitCountSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#bitCount(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitCountSingleBits()I:0") "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I" "spec.JdkLongBitCount#bits(J)I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#bits(J)I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#bits(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") "spec.JdkLongBitCount#bits(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I" (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I" (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") "spec.JdkLongBitCount#bits(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bits(J)I:0") "spec.JdkLongBitCount#bits(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I" "spec.JdkLongBitCount#bitsMax()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#bitsMax()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#bitsMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") "spec.JdkLongBitCount#bitsMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") "spec.JdkLongBitCount#bitsMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMax()I:0") "spec.JdkLongBitCount#bitsMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I" "spec.JdkLongBitCount#bitsMin()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#bitsMin()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#bitsMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") "spec.JdkLongBitCount#bitsMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") "spec.JdkLongBitCount#bitsMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMin()I:0") "spec.JdkLongBitCount#bitsMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I" "spec.JdkLongBitCount#bitsMinusOne()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#bitsMinusOne()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#bitsMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsMinusOne()I:0") "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I" "spec.JdkLongBitCount#bitsZero()I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#bitsZero()I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#bitsZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") "spec.JdkLongBitCount#bitsZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I" (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") "spec.JdkLongBitCount#bitsZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#bitsZero()I:0") "spec.JdkLongBitCount#bitsZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I" "spec.JdkLongBitCount#halves(J)I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#halves(J)I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#halves(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") "spec.JdkLongBitCount#halves(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I" (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I" (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") "spec.JdkLongBitCount#halves(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#halves(J)I:0") "spec.JdkLongBitCount#halves(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I" "spec.JdkLongBitCount#hamming(JJ)I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#hamming(JJ)I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#hamming(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I" (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I" (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#hamming(JJ)I:0") "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I" "java.lang.Long#bitCount(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I" "spec.JdkLongBitCount#popSum([J)I" "java.lang.Long#bitCount(J)I"

achates_tv_active_leaf "active:spec.JdkLongBitCount#popSum([J)I:0" ["java.lang.Long#bitCount(J)I", "spec.JdkLongBitCount#popSum([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") "spec.JdkLongBitCount#popSum([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I" (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I" (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") "java.lang.Long#bitCount(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") "spec.JdkLongBitCount#popSum([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongBitCount#popSum([J)I:0") "spec.JdkLongBitCount#popSum([J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongBitCount.bitCountSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongBitCount.bitCountSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongBitCount.bitCountSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongBitCount.popSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongBitCount.popSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongBitCount.popSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I" _root_.spec.JdkLongBitCount.bitCountSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I" _root_.spec.JdkLongBitCount.bits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I" _root_.spec.JdkLongBitCount.bitsMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I" _root_.spec.JdkLongBitCount.bitsMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I" _root_.spec.JdkLongBitCount.bitsMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I" _root_.spec.JdkLongBitCount.bitsZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I" _root_.spec.JdkLongBitCount.halves

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I" _root_.spec.JdkLongBitCount.hamming

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I" _root_.spec.JdkLongBitCount.popSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitCountSingleBits()I" _root_.spec.JdkLongBitCount.bitCountSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitCountSingleBits()I" _root_.spec.JdkLongBitCount.bitCountSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#bitCountSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.lshl,op.lsub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCount.bitCountSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#bitCountSingleBits()I" _root_.spec.JdkLongBitCount.bitCountSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bits(J)I" _root_.spec.JdkLongBitCount.bits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bits(J)I" _root_.spec.JdkLongBitCount.bits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#bits(J)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCount.bits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#bits(J)I" _root_.spec.JdkLongBitCount.bits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMax()I" _root_.spec.JdkLongBitCount.bitsMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMax()I" _root_.spec.JdkLongBitCount.bitsMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#bitsMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCount.bitsMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#bitsMax()I" _root_.spec.JdkLongBitCount.bitsMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMin()I" _root_.spec.JdkLongBitCount.bitsMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMin()I" _root_.spec.JdkLongBitCount.bitsMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#bitsMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCount.bitsMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#bitsMin()I" _root_.spec.JdkLongBitCount.bitsMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMinusOne()I" _root_.spec.JdkLongBitCount.bitsMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsMinusOne()I" _root_.spec.JdkLongBitCount.bitsMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#bitsMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCount.bitsMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#bitsMinusOne()I" _root_.spec.JdkLongBitCount.bitsMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsZero()I" _root_.spec.JdkLongBitCount.bitsZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#bitsZero()I" _root_.spec.JdkLongBitCount.bitsZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#bitsZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCount.bitsZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#bitsZero()I" _root_.spec.JdkLongBitCount.bitsZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#halves(J)I" _root_.spec.JdkLongBitCount.halves _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#halves(J)I" _root_.spec.JdkLongBitCount.halves _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#halves(J)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.isub,op.land,op.lushr,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCount.halves.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#halves(J)I" _root_.spec.JdkLongBitCount.halves [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#hamming(JJ)I" _root_.spec.JdkLongBitCount.hamming _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#hamming(JJ)I" _root_.spec.JdkLongBitCount.hamming _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#hamming(JJ)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongBitCount.hamming.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#hamming(JJ)I" _root_.spec.JdkLongBitCount.hamming [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#popSum([J)I" _root_.spec.JdkLongBitCount.popSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongBitCount#popSum([J)I" _root_.spec.JdkLongBitCount.popSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongBitCount#popSum([J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkLongBitCount.popSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongBitCount#popSum([J)I" _root_.spec.JdkLongBitCount.popSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
