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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#bitCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I" "spec.JdkIntBitCountKt#bitCountSingleBits()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#bitCountSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitCountSingleBits()I:0") "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I" "spec.JdkIntBitCountKt#bits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#bits(I)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#bits(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bits(I)I:0") "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I" "spec.JdkIntBitCountKt#bitsMax()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#bitsMax()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#bitsMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMax()I:0") "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I" "spec.JdkIntBitCountKt#bitsMin()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#bitsMin()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#bitsMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMin()I:0") "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I" "spec.JdkIntBitCountKt#bitsMinusOne()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#bitsMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsMinusOne()I:0") "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I" "spec.JdkIntBitCountKt#bitsZero()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#bitsZero()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#bitsZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I" (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#bitsZero()I:0") "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I" "spec.JdkIntBitCountKt#hamming(II)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#hamming(II)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#hamming(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I" (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I" (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#hamming(II)I:0") "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I" "spec.JdkIntBitCountKt#parity(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#parity(I)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#parity(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I" (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I" (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#parity(I)I:0") "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I" "spec.JdkIntBitCountKt#popSum([I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCountKt#popSum([I)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCountKt#popSum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I" (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I" (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCountKt#popSum([I)I:0") "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntBitCountKt.bitCountSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntBitCountKt.bitCountSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntBitCountKt.bitCountSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntBitCountKt.popSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntBitCountKt.popSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntBitCountKt.popSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I" _root_.spec.JdkIntBitCountKt.bitCountSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I" _root_.spec.JdkIntBitCountKt.bits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I" _root_.spec.JdkIntBitCountKt.bitsMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I" _root_.spec.JdkIntBitCountKt.bitsMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I" _root_.spec.JdkIntBitCountKt.bitsMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I" _root_.spec.JdkIntBitCountKt.bitsZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I" _root_.spec.JdkIntBitCountKt.hamming

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I" _root_.spec.JdkIntBitCountKt.parity

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I" _root_.spec.JdkIntBitCountKt.popSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitCountSingleBits()I" _root_.spec.JdkIntBitCountKt.bitCountSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitCountSingleBits()I" _root_.spec.JdkIntBitCountKt.bitCountSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#bitCountSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ishl,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.bitCountSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#bitCountSingleBits()I" _root_.spec.JdkIntBitCountKt.bitCountSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bits(I)I" _root_.spec.JdkIntBitCountKt.bits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bits(I)I" _root_.spec.JdkIntBitCountKt.bits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#bits(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.bits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#bits(I)I" _root_.spec.JdkIntBitCountKt.bits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMax()I" _root_.spec.JdkIntBitCountKt.bitsMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMax()I" _root_.spec.JdkIntBitCountKt.bitsMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#bitsMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.bitsMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMax()I" _root_.spec.JdkIntBitCountKt.bitsMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMin()I" _root_.spec.JdkIntBitCountKt.bitsMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMin()I" _root_.spec.JdkIntBitCountKt.bitsMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#bitsMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.bitsMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMin()I" _root_.spec.JdkIntBitCountKt.bitsMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMinusOne()I" _root_.spec.JdkIntBitCountKt.bitsMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsMinusOne()I" _root_.spec.JdkIntBitCountKt.bitsMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#bitsMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.bitsMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#bitsMinusOne()I" _root_.spec.JdkIntBitCountKt.bitsMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsZero()I" _root_.spec.JdkIntBitCountKt.bitsZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#bitsZero()I" _root_.spec.JdkIntBitCountKt.bitsZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#bitsZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.bitsZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#bitsZero()I" _root_.spec.JdkIntBitCountKt.bitsZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#hamming(II)I" _root_.spec.JdkIntBitCountKt.hamming _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#hamming(II)I" _root_.spec.JdkIntBitCountKt.hamming _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#hamming(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.hamming.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#hamming(II)I" _root_.spec.JdkIntBitCountKt.hamming [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#parity(I)I" _root_.spec.JdkIntBitCountKt.parity _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#parity(I)I" _root_.spec.JdkIntBitCountKt.parity _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#parity(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iand,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.parity.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#parity(I)I" _root_.spec.JdkIntBitCountKt.parity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#popSum([I)I" _root_.spec.JdkIntBitCountKt.popSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCountKt#popSum([I)I" _root_.spec.JdkIntBitCountKt.popSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCountKt#popSum([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkIntBitCountKt.popSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCountKt#popSum([I)I" _root_.spec.JdkIntBitCountKt.popSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
