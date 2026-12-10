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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#ntz(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#ntzMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#ntzMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNtz#ntzZero()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntz(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#isPowerOfTwoAt(II)Z:0") "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I" "spec.JdkIntNtz#lowestBitIndex(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#lowestBitIndex(I)I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#lowestBitIndex(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I" (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I" (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#lowestBitIndex(I)I:0") "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I" "spec.JdkIntNtz#ntz(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#ntz(I)I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#ntz(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") "spec.JdkIntNtz#ntz(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I" (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I" (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") "spec.JdkIntNtz#ntz(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntz(I)I:0") "spec.JdkIntNtz#ntz(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I" "spec.JdkIntNtz#ntzMax()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#ntzMax()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#ntzMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") "spec.JdkIntNtz#ntzMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") "spec.JdkIntNtz#ntzMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMax()I:0") "spec.JdkIntNtz#ntzMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I" "spec.JdkIntNtz#ntzMin()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#ntzMin()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#ntzMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") "spec.JdkIntNtz#ntzMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") "spec.JdkIntNtz#ntzMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMin()I:0") "spec.JdkIntNtz#ntzMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I" "spec.JdkIntNtz#ntzMinusOne()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#ntzMinusOne()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#ntzMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzMinusOne()I:0") "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I" "spec.JdkIntNtz#ntzSingleBits()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#ntzSingleBits()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#ntzSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSingleBits()I:0") "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I" "spec.JdkIntNtz#ntzSum([I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#ntzSum([I)I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#ntzSum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I" (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I" (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzSum([I)I:0") "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I" "spec.JdkIntNtz#ntzZero()I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNtz#ntzZero()I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "spec.JdkIntNtz#ntzZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") "spec.JdkIntNtz#ntzZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I" (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") "spec.JdkIntNtz#ntzZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNtz#ntzZero()I:0") "spec.JdkIntNtz#ntzZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNtz.ntzSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntNtz.ntzSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNtz.ntzSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNtz.ntzSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntNtz.ntzSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNtz.ntzSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" _root_.spec.JdkIntNtz.isPowerOfTwoAt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I" _root_.spec.JdkIntNtz.lowestBitIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I" _root_.spec.JdkIntNtz.ntz

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I" _root_.spec.JdkIntNtz.ntzMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I" _root_.spec.JdkIntNtz.ntzMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I" _root_.spec.JdkIntNtz.ntzMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I" _root_.spec.JdkIntNtz.ntzSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I" _root_.spec.JdkIntNtz.ntzSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I" _root_.spec.JdkIntNtz.ntzZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" _root_.spec.JdkIntNtz.isPowerOfTwoAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" _root_.spec.JdkIntNtz.isPowerOfTwoAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#isPowerOfTwoAt(II)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.iushr,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.JdkIntNtz.isPowerOfTwoAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#isPowerOfTwoAt(II)Z" _root_.spec.JdkIntNtz.isPowerOfTwoAt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#lowestBitIndex(I)I" _root_.spec.JdkIntNtz.lowestBitIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#lowestBitIndex(I)I" _root_.spec.JdkIntNtz.lowestBitIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#lowestBitIndex(I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtz.lowestBitIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#lowestBitIndex(I)I" _root_.spec.JdkIntNtz.lowestBitIndex [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntz(I)I" _root_.spec.JdkIntNtz.ntz _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntz(I)I" _root_.spec.JdkIntNtz.ntz _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#ntz(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtz.ntz.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#ntz(I)I" _root_.spec.JdkIntNtz.ntz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMax()I" _root_.spec.JdkIntNtz.ntzMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMax()I" _root_.spec.JdkIntNtz.ntzMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#ntzMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtz.ntzMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#ntzMax()I" _root_.spec.JdkIntNtz.ntzMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMin()I" _root_.spec.JdkIntNtz.ntzMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMin()I" _root_.spec.JdkIntNtz.ntzMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#ntzMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtz.ntzMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#ntzMin()I" _root_.spec.JdkIntNtz.ntzMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMinusOne()I" _root_.spec.JdkIntNtz.ntzMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzMinusOne()I" _root_.spec.JdkIntNtz.ntzMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#ntzMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtz.ntzMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#ntzMinusOne()I" _root_.spec.JdkIntNtz.ntzMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzSingleBits()I" _root_.spec.JdkIntNtz.ntzSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzSingleBits()I" _root_.spec.JdkIntNtz.ntzSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#ntzSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ishl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtz.ntzSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#ntzSingleBits()I" _root_.spec.JdkIntNtz.ntzSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzSum([I)I" _root_.spec.JdkIntNtz.ntzSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzSum([I)I" _root_.spec.JdkIntNtz.ntzSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#ntzSum([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkIntNtz.ntzSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#ntzSum([I)I" _root_.spec.JdkIntNtz.ntzSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzZero()I" _root_.spec.JdkIntNtz.ntzZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNtz#ntzZero()I" _root_.spec.JdkIntNtz.ntzZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNtz#ntzZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNtz.ntzZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNtz#ntzZero()I" _root_.spec.JdkIntNtz.ntzZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
