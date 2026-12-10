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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#bits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#bitsMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#bitsMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#bitsZero()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#hamming(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#parity(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntBitCount#popSum([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsZero()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#hamming(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#parity(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#popSum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I" "spec.JdkIntBitCount#bitCountSingleBits()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#bitCountSingleBits()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#bitCountSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitCountSingleBits()I:0") "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I" "spec.JdkIntBitCount#bits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#bits(I)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#bits(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") "spec.JdkIntBitCount#bits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I" (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I" (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") "spec.JdkIntBitCount#bits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bits(I)I:0") "spec.JdkIntBitCount#bits(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I" "spec.JdkIntBitCount#bitsMax()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#bitsMax()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#bitsMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") "spec.JdkIntBitCount#bitsMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") "spec.JdkIntBitCount#bitsMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMax()I:0") "spec.JdkIntBitCount#bitsMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I" "spec.JdkIntBitCount#bitsMin()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#bitsMin()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#bitsMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") "spec.JdkIntBitCount#bitsMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") "spec.JdkIntBitCount#bitsMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMin()I:0") "spec.JdkIntBitCount#bitsMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I" "spec.JdkIntBitCount#bitsMinusOne()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#bitsMinusOne()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#bitsMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsMinusOne()I:0") "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I" "spec.JdkIntBitCount#bitsZero()I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#bitsZero()I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#bitsZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") "spec.JdkIntBitCount#bitsZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I" (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") "spec.JdkIntBitCount#bitsZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#bitsZero()I:0") "spec.JdkIntBitCount#bitsZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I" "spec.JdkIntBitCount#hamming(II)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#hamming(II)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#hamming(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") "spec.JdkIntBitCount#hamming(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I" (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I" (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") "spec.JdkIntBitCount#hamming(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#hamming(II)I:0") "spec.JdkIntBitCount#hamming(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I" "spec.JdkIntBitCount#parity(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#parity(I)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#parity(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") "spec.JdkIntBitCount#parity(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I" (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I" (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") "spec.JdkIntBitCount#parity(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#parity(I)I:0") "spec.JdkIntBitCount#parity(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I" "spec.JdkIntBitCount#popSum([I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.JdkIntBitCount#popSum([I)I:0" ["java.lang.Integer#bitCount(I)I", "spec.JdkIntBitCount#popSum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") "spec.JdkIntBitCount#popSum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I" (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I" (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") "spec.JdkIntBitCount#popSum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntBitCount#popSum([I)I:0") "spec.JdkIntBitCount#popSum([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntBitCount.bitCountSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntBitCount.bitCountSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntBitCount.bitCountSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntBitCount.popSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntBitCount.popSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntBitCount.popSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I" _root_.spec.JdkIntBitCount.bitCountSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I" _root_.spec.JdkIntBitCount.bits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I" _root_.spec.JdkIntBitCount.bitsMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I" _root_.spec.JdkIntBitCount.bitsMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I" _root_.spec.JdkIntBitCount.bitsMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I" _root_.spec.JdkIntBitCount.bitsZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I" _root_.spec.JdkIntBitCount.hamming

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I" _root_.spec.JdkIntBitCount.parity

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I" _root_.spec.JdkIntBitCount.popSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitCountSingleBits()I" _root_.spec.JdkIntBitCount.bitCountSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitCountSingleBits()I" _root_.spec.JdkIntBitCount.bitCountSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#bitCountSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ishl,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCount.bitCountSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#bitCountSingleBits()I" _root_.spec.JdkIntBitCount.bitCountSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bits(I)I" _root_.spec.JdkIntBitCount.bits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bits(I)I" _root_.spec.JdkIntBitCount.bits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#bits(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCount.bits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#bits(I)I" _root_.spec.JdkIntBitCount.bits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMax()I" _root_.spec.JdkIntBitCount.bitsMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMax()I" _root_.spec.JdkIntBitCount.bitsMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#bitsMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCount.bitsMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#bitsMax()I" _root_.spec.JdkIntBitCount.bitsMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMin()I" _root_.spec.JdkIntBitCount.bitsMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMin()I" _root_.spec.JdkIntBitCount.bitsMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#bitsMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCount.bitsMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#bitsMin()I" _root_.spec.JdkIntBitCount.bitsMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMinusOne()I" _root_.spec.JdkIntBitCount.bitsMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsMinusOne()I" _root_.spec.JdkIntBitCount.bitsMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#bitsMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCount.bitsMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#bitsMinusOne()I" _root_.spec.JdkIntBitCount.bitsMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsZero()I" _root_.spec.JdkIntBitCount.bitsZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#bitsZero()I" _root_.spec.JdkIntBitCount.bitsZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#bitsZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCount.bitsZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#bitsZero()I" _root_.spec.JdkIntBitCount.bitsZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#hamming(II)I" _root_.spec.JdkIntBitCount.hamming _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#hamming(II)I" _root_.spec.JdkIntBitCount.hamming _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#hamming(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCount.hamming.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#hamming(II)I" _root_.spec.JdkIntBitCount.hamming [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#parity(I)I" _root_.spec.JdkIntBitCount.parity _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#parity(I)I" _root_.spec.JdkIntBitCount.parity _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#parity(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iand,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntBitCount.parity.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#parity(I)I" _root_.spec.JdkIntBitCount.parity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#popSum([I)I" _root_.spec.JdkIntBitCount.popSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntBitCount#popSum([I)I" _root_.spec.JdkIntBitCount.popSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntBitCount#popSum([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkIntBitCount.popSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntBitCount#popSum([I)I" _root_.spec.JdkIntBitCount.popSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
