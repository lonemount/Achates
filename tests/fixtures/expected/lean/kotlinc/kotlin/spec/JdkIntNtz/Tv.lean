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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z:0") "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I" "spec.JdkIntNtzKt#lowestBitIndex(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#lowestBitIndex(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I" (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I" (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#lowestBitIndex(I)I:0") "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I" "spec.JdkIntNtzKt#ntz(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#ntz(I)I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#ntz(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntz(I)I:0") "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I" "spec.JdkIntNtzKt#ntzMax()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#ntzMax()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#ntzMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMax()I:0") "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I" "spec.JdkIntNtzKt#ntzMin()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#ntzMin()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#ntzMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMin()I:0") "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I" "spec.JdkIntNtzKt#ntzMinusOne()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#ntzMinusOne()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#ntzMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzMinusOne()I:0") "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I" "spec.JdkIntNtzKt#ntzSingleBits()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#ntzSingleBits()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#ntzSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSingleBits()I:0") "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I" "spec.JdkIntNtzKt#ntzSum([I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#ntzSum([I)I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#ntzSum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzSum([I)I:0") "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I" "spec.JdkIntNtzKt#ntzZero()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtzKt#ntzZero()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtzKt#ntzZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I" (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtzKt#ntzZero()I:0") "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNtzKt.ntzSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntNtzKt.ntzSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNtzKt.ntzSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNtzKt.ntzSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntNtzKt.ntzSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNtzKt.ntzSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" _root_.spec.JdkIntNtzKt.isPowerOfTwoAt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I" _root_.spec.JdkIntNtzKt.lowestBitIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I" _root_.spec.JdkIntNtzKt.ntz

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I" _root_.spec.JdkIntNtzKt.ntzMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I" _root_.spec.JdkIntNtzKt.ntzMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I" _root_.spec.JdkIntNtzKt.ntzMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I" _root_.spec.JdkIntNtzKt.ntzSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I" _root_.spec.JdkIntNtzKt.ntzSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I" _root_.spec.JdkIntNtzKt.ntzZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" _root_.spec.JdkIntNtzKt.isPowerOfTwoAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" _root_.spec.JdkIntNtzKt.isPowerOfTwoAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.iushr,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.JdkIntNtzKt.isPowerOfTwoAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#isPowerOfTwoAt(II)Z" _root_.spec.JdkIntNtzKt.isPowerOfTwoAt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#lowestBitIndex(I)I" _root_.spec.JdkIntNtzKt.lowestBitIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#lowestBitIndex(I)I" _root_.spec.JdkIntNtzKt.lowestBitIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#lowestBitIndex(I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtzKt.lowestBitIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#lowestBitIndex(I)I" _root_.spec.JdkIntNtzKt.lowestBitIndex [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntz(I)I" _root_.spec.JdkIntNtzKt.ntz _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntz(I)I" _root_.spec.JdkIntNtzKt.ntz _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#ntz(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtzKt.ntz.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#ntz(I)I" _root_.spec.JdkIntNtzKt.ntz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMax()I" _root_.spec.JdkIntNtzKt.ntzMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMax()I" _root_.spec.JdkIntNtzKt.ntzMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#ntzMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtzKt.ntzMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#ntzMax()I" _root_.spec.JdkIntNtzKt.ntzMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMin()I" _root_.spec.JdkIntNtzKt.ntzMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMin()I" _root_.spec.JdkIntNtzKt.ntzMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#ntzMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtzKt.ntzMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#ntzMin()I" _root_.spec.JdkIntNtzKt.ntzMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMinusOne()I" _root_.spec.JdkIntNtzKt.ntzMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzMinusOne()I" _root_.spec.JdkIntNtzKt.ntzMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#ntzMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtzKt.ntzMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#ntzMinusOne()I" _root_.spec.JdkIntNtzKt.ntzMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzSingleBits()I" _root_.spec.JdkIntNtzKt.ntzSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzSingleBits()I" _root_.spec.JdkIntNtzKt.ntzSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#ntzSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ishl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtzKt.ntzSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#ntzSingleBits()I" _root_.spec.JdkIntNtzKt.ntzSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzSum([I)I" _root_.spec.JdkIntNtzKt.ntzSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzSum([I)I" _root_.spec.JdkIntNtzKt.ntzSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#ntzSum([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkIntNtzKt.ntzSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#ntzSum([I)I" _root_.spec.JdkIntNtzKt.ntzSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzZero()I" _root_.spec.JdkIntNtzKt.ntzZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtzKt#ntzZero()I" _root_.spec.JdkIntNtzKt.ntzZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtzKt#ntzZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtzKt.ntzZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtzKt#ntzZero()I" _root_.spec.JdkIntNtzKt.ntzZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
