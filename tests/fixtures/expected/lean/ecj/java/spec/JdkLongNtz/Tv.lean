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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#ntz(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#ntzMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#ntzMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNtz#ntzZero()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntz(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I" "spec.JdkLongNtz#lowWordZero(I)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#lowWordZero(I)I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#lowWordZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I" (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I" (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowWordZero(I)I:0") "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I" "spec.JdkLongNtz#lowestBitIndex(J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#lowestBitIndex(J)I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#lowestBitIndex(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I" (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I" (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#lowestBitIndex(J)I:0") "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I" "spec.JdkLongNtz#ntz(J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#ntz(J)I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#ntz(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") "spec.JdkLongNtz#ntz(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I" (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I" (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") "spec.JdkLongNtz#ntz(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntz(J)I:0") "spec.JdkLongNtz#ntz(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I" "spec.JdkLongNtz#ntzMax()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#ntzMax()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#ntzMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") "spec.JdkLongNtz#ntzMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") "spec.JdkLongNtz#ntzMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMax()I:0") "spec.JdkLongNtz#ntzMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I" "spec.JdkLongNtz#ntzMin()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#ntzMin()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#ntzMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") "spec.JdkLongNtz#ntzMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") "spec.JdkLongNtz#ntzMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMin()I:0") "spec.JdkLongNtz#ntzMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I" "spec.JdkLongNtz#ntzMinusOne()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#ntzMinusOne()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#ntzMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzMinusOne()I:0") "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I" "spec.JdkLongNtz#ntzSingleBits()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#ntzSingleBits()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#ntzSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSingleBits()I:0") "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I" "spec.JdkLongNtz#ntzSum([J)I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#ntzSum([J)I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#ntzSum([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I" (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I" (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzSum([J)I:0") "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I" "spec.JdkLongNtz#ntzZero()I" "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNtz#ntzZero()I:0" ["java.lang.Long#numberOfTrailingZeros(J)I", "spec.JdkLongNtz#ntzZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") "spec.JdkLongNtz#ntzZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I" (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") "java.lang.Long#numberOfTrailingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") "spec.JdkLongNtz#ntzZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNtz#ntzZero()I:0") "spec.JdkLongNtz#ntzZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNtz.ntzSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongNtz.ntzSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNtz.ntzSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNtz.ntzSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongNtz.ntzSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNtz.ntzSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I" _root_.spec.JdkLongNtz.lowWordZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I" _root_.spec.JdkLongNtz.lowestBitIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I" _root_.spec.JdkLongNtz.ntz

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I" _root_.spec.JdkLongNtz.ntzMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I" _root_.spec.JdkLongNtz.ntzMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I" _root_.spec.JdkLongNtz.ntzMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I" _root_.spec.JdkLongNtz.ntzSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I" _root_.spec.JdkLongNtz.ntzSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I" _root_.spec.JdkLongNtz.ntzZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#lowWordZero(I)I" _root_.spec.JdkLongNtz.lowWordZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#lowWordZero(I)I" _root_.spec.JdkLongNtz.lowWordZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#lowWordZero(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lshl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLongNtz.lowWordZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#lowWordZero(I)I" _root_.spec.JdkLongNtz.lowWordZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#lowestBitIndex(J)I" _root_.spec.JdkLongNtz.lowestBitIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#lowestBitIndex(J)I" _root_.spec.JdkLongNtz.lowestBitIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#lowestBitIndex(J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtz.lowestBitIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#lowestBitIndex(J)I" _root_.spec.JdkLongNtz.lowestBitIndex [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntz(J)I" _root_.spec.JdkLongNtz.ntz _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntz(J)I" _root_.spec.JdkLongNtz.ntz _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#ntz(J)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtz.ntz.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#ntz(J)I" _root_.spec.JdkLongNtz.ntz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMax()I" _root_.spec.JdkLongNtz.ntzMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMax()I" _root_.spec.JdkLongNtz.ntzMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#ntzMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtz.ntzMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#ntzMax()I" _root_.spec.JdkLongNtz.ntzMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMin()I" _root_.spec.JdkLongNtz.ntzMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMin()I" _root_.spec.JdkLongNtz.ntzMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#ntzMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtz.ntzMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#ntzMin()I" _root_.spec.JdkLongNtz.ntzMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMinusOne()I" _root_.spec.JdkLongNtz.ntzMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzMinusOne()I" _root_.spec.JdkLongNtz.ntzMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#ntzMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtz.ntzMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#ntzMinusOne()I" _root_.spec.JdkLongNtz.ntzMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzSingleBits()I" _root_.spec.JdkLongNtz.ntzSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzSingleBits()I" _root_.spec.JdkLongNtz.ntzSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#ntzSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.lshl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtz.ntzSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#ntzSingleBits()I" _root_.spec.JdkLongNtz.ntzSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzSum([J)I" _root_.spec.JdkLongNtz.ntzSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzSum([J)I" _root_.spec.JdkLongNtz.ntzSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#ntzSum([J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkLongNtz.ntzSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#ntzSum([J)I" _root_.spec.JdkLongNtz.ntzSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzZero()I" _root_.spec.JdkLongNtz.ntzZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNtz#ntzZero()I" _root_.spec.JdkLongNtz.ntzZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNtz#ntzZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNtz.ntzZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNtz#ntzZero()I" _root_.spec.JdkLongNtz.ntzZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
