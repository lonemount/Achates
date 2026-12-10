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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I" "spec.JdkLongNlzKt#bitLength(J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#bitLength(J)I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#bitLength(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I" (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I" (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#bitLength(J)I:0") "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I" "spec.JdkLongNlzKt#highWordOnly(I)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#highWordOnly(I)I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#highWordOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I" (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I" (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#highWordOnly(I)I:0") "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I" "spec.JdkLongNlzKt#nlz(J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#nlz(J)I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#nlz(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlz(J)I:0") "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I" "spec.JdkLongNlzKt#nlzIntMax()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#nlzIntMax()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#nlzIntMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzIntMax()I:0") "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I" "spec.JdkLongNlzKt#nlzMax()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#nlzMax()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#nlzMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMax()I:0") "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I" "spec.JdkLongNlzKt#nlzMin()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#nlzMin()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#nlzMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMin()I:0") "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I" "spec.JdkLongNlzKt#nlzMinusOne()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#nlzMinusOne()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#nlzMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzMinusOne()I:0") "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I" "spec.JdkLongNlzKt#nlzSingleBits()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#nlzSingleBits()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#nlzSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSingleBits()I:0") "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I" "spec.JdkLongNlzKt#nlzSum([J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#nlzSum([J)I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#nlzSum([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzSum([J)I:0") "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I" "spec.JdkLongNlzKt#nlzZero()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlzKt#nlzZero()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlzKt#nlzZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I" (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlzKt#nlzZero()I:0") "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNlzKt.nlzSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongNlzKt.nlzSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNlzKt.nlzSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNlzKt.nlzSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongNlzKt.nlzSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNlzKt.nlzSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I" _root_.spec.JdkLongNlzKt.bitLength

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I" _root_.spec.JdkLongNlzKt.highWordOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I" _root_.spec.JdkLongNlzKt.nlz

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I" _root_.spec.JdkLongNlzKt.nlzIntMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I" _root_.spec.JdkLongNlzKt.nlzMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I" _root_.spec.JdkLongNlzKt.nlzMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I" _root_.spec.JdkLongNlzKt.nlzMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I" _root_.spec.JdkLongNlzKt.nlzSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I" _root_.spec.JdkLongNlzKt.nlzSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I" _root_.spec.JdkLongNlzKt.nlzZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#bitLength(J)I" _root_.spec.JdkLongNlzKt.bitLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#bitLength(J)I" _root_.spec.JdkLongNlzKt.bitLength _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#bitLength(J)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlzKt.bitLength.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#bitLength(J)I" _root_.spec.JdkLongNlzKt.bitLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#highWordOnly(I)I" _root_.spec.JdkLongNlzKt.highWordOnly _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#highWordOnly(I)I" _root_.spec.JdkLongNlzKt.highWordOnly _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#highWordOnly(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lshl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLongNlzKt.highWordOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#highWordOnly(I)I" _root_.spec.JdkLongNlzKt.highWordOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlz(J)I" _root_.spec.JdkLongNlzKt.nlz _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlz(J)I" _root_.spec.JdkLongNlzKt.nlz _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#nlz(J)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlzKt.nlz.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#nlz(J)I" _root_.spec.JdkLongNlzKt.nlz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzIntMax()I" _root_.spec.JdkLongNlzKt.nlzIntMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzIntMax()I" _root_.spec.JdkLongNlzKt.nlzIntMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#nlzIntMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlzKt.nlzIntMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#nlzIntMax()I" _root_.spec.JdkLongNlzKt.nlzIntMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMax()I" _root_.spec.JdkLongNlzKt.nlzMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMax()I" _root_.spec.JdkLongNlzKt.nlzMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#nlzMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlzKt.nlzMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#nlzMax()I" _root_.spec.JdkLongNlzKt.nlzMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMin()I" _root_.spec.JdkLongNlzKt.nlzMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMin()I" _root_.spec.JdkLongNlzKt.nlzMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#nlzMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlzKt.nlzMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#nlzMin()I" _root_.spec.JdkLongNlzKt.nlzMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMinusOne()I" _root_.spec.JdkLongNlzKt.nlzMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzMinusOne()I" _root_.spec.JdkLongNlzKt.nlzMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#nlzMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlzKt.nlzMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#nlzMinusOne()I" _root_.spec.JdkLongNlzKt.nlzMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzSingleBits()I" _root_.spec.JdkLongNlzKt.nlzSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzSingleBits()I" _root_.spec.JdkLongNlzKt.nlzSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#nlzSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.lshl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlzKt.nlzSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#nlzSingleBits()I" _root_.spec.JdkLongNlzKt.nlzSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzSum([J)I" _root_.spec.JdkLongNlzKt.nlzSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzSum([J)I" _root_.spec.JdkLongNlzKt.nlzSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#nlzSum([J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkLongNlzKt.nlzSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#nlzSum([J)I" _root_.spec.JdkLongNlzKt.nlzSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzZero()I" _root_.spec.JdkLongNlzKt.nlzZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlzKt#nlzZero()I" _root_.spec.JdkLongNlzKt.nlzZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlzKt#nlzZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlzKt.nlzZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlzKt#nlzZero()I" _root_.spec.JdkLongNlzKt.nlzZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
