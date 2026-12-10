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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I" "spec.JdkLongNtzKt#lowWordZero(I)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#lowWordZero(I)I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#lowWordZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I" (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I" (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowWordZero(I)I:0") "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I" "spec.JdkLongNtzKt#lowestBitIndex(J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#lowestBitIndex(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I" (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I" (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#lowestBitIndex(J)I:0") "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I" "spec.JdkLongNtzKt#ntz(J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#ntz(J)I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#ntz(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntz(J)I:0") "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I" "spec.JdkLongNtzKt#ntzMax()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#ntzMax()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#ntzMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMax()I:0") "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I" "spec.JdkLongNtzKt#ntzMin()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#ntzMin()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#ntzMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMin()I:0") "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I" "spec.JdkLongNtzKt#ntzMinusOne()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#ntzMinusOne()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#ntzMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzMinusOne()I:0") "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I" "spec.JdkLongNtzKt#ntzSingleBits()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#ntzSingleBits()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#ntzSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSingleBits()I:0") "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I" "spec.JdkLongNtzKt#ntzSum([J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#ntzSum([J)I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#ntzSum([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzSum([J)I:0") "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I" "spec.JdkLongNtzKt#ntzZero()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtzKt#ntzZero()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtzKt#ntzZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I" (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtzKt#ntzZero()I:0") "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNtzKt.ntzSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongNtzKt.ntzSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNtzKt.ntzSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNtzKt.ntzSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongNtzKt.ntzSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNtzKt.ntzSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I" _root_.spec.JdkLongNtzKt.lowWordZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I" _root_.spec.JdkLongNtzKt.lowestBitIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I" _root_.spec.JdkLongNtzKt.ntz

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I" _root_.spec.JdkLongNtzKt.ntzMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I" _root_.spec.JdkLongNtzKt.ntzMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I" _root_.spec.JdkLongNtzKt.ntzMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I" _root_.spec.JdkLongNtzKt.ntzSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I" _root_.spec.JdkLongNtzKt.ntzSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I" _root_.spec.JdkLongNtzKt.ntzZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#lowWordZero(I)I" _root_.spec.JdkLongNtzKt.lowWordZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#lowWordZero(I)I" _root_.spec.JdkLongNtzKt.lowWordZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#lowWordZero(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lshl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLongNtzKt.lowWordZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#lowWordZero(I)I" _root_.spec.JdkLongNtzKt.lowWordZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#lowestBitIndex(J)I" _root_.spec.JdkLongNtzKt.lowestBitIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#lowestBitIndex(J)I" _root_.spec.JdkLongNtzKt.lowestBitIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#lowestBitIndex(J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtzKt.lowestBitIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#lowestBitIndex(J)I" _root_.spec.JdkLongNtzKt.lowestBitIndex [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntz(J)I" _root_.spec.JdkLongNtzKt.ntz _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntz(J)I" _root_.spec.JdkLongNtzKt.ntz _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#ntz(J)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtzKt.ntz.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#ntz(J)I" _root_.spec.JdkLongNtzKt.ntz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMax()I" _root_.spec.JdkLongNtzKt.ntzMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMax()I" _root_.spec.JdkLongNtzKt.ntzMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#ntzMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtzKt.ntzMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#ntzMax()I" _root_.spec.JdkLongNtzKt.ntzMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMin()I" _root_.spec.JdkLongNtzKt.ntzMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMin()I" _root_.spec.JdkLongNtzKt.ntzMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#ntzMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtzKt.ntzMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#ntzMin()I" _root_.spec.JdkLongNtzKt.ntzMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMinusOne()I" _root_.spec.JdkLongNtzKt.ntzMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzMinusOne()I" _root_.spec.JdkLongNtzKt.ntzMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#ntzMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtzKt.ntzMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#ntzMinusOne()I" _root_.spec.JdkLongNtzKt.ntzMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzSingleBits()I" _root_.spec.JdkLongNtzKt.ntzSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzSingleBits()I" _root_.spec.JdkLongNtzKt.ntzSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#ntzSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.lshl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtzKt.ntzSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#ntzSingleBits()I" _root_.spec.JdkLongNtzKt.ntzSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzSum([J)I" _root_.spec.JdkLongNtzKt.ntzSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzSum([J)I" _root_.spec.JdkLongNtzKt.ntzSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#ntzSum([J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkLongNtzKt.ntzSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#ntzSum([J)I" _root_.spec.JdkLongNtzKt.ntzSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzZero()I" _root_.spec.JdkLongNtzKt.ntzZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtzKt#ntzZero()I" _root_.spec.JdkLongNtzKt.ntzZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtzKt#ntzZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtzKt.ntzZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtzKt#ntzZero()I" _root_.spec.JdkLongNtzKt.ntzZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
