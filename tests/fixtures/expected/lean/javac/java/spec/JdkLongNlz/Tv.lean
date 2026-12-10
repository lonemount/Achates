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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#bitLength(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#nlz(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#nlzMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#nlzMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongNlz#nlzZero()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#bitLength(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlz(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I" "spec.JdkLongNlz#bitLength(J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#bitLength(J)I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#bitLength(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") "spec.JdkLongNlz#bitLength(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I" (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I" (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") "spec.JdkLongNlz#bitLength(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#bitLength(J)I:0") "spec.JdkLongNlz#bitLength(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I" "spec.JdkLongNlz#highWordOnly(I)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#highWordOnly(I)I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#highWordOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I" (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I" (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#highWordOnly(I)I:0") "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I" "spec.JdkLongNlz#nlz(J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#nlz(J)I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#nlz(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") "spec.JdkLongNlz#nlz(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I" (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I" (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") "spec.JdkLongNlz#nlz(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlz(J)I:0") "spec.JdkLongNlz#nlz(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I" "spec.JdkLongNlz#nlzIntMax()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#nlzIntMax()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#nlzIntMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzIntMax()I:0") "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I" "spec.JdkLongNlz#nlzMax()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#nlzMax()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#nlzMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") "spec.JdkLongNlz#nlzMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") "spec.JdkLongNlz#nlzMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMax()I:0") "spec.JdkLongNlz#nlzMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I" "spec.JdkLongNlz#nlzMin()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#nlzMin()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#nlzMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") "spec.JdkLongNlz#nlzMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") "spec.JdkLongNlz#nlzMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMin()I:0") "spec.JdkLongNlz#nlzMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I" "spec.JdkLongNlz#nlzMinusOne()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#nlzMinusOne()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#nlzMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzMinusOne()I:0") "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I" "spec.JdkLongNlz#nlzSingleBits()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#nlzSingleBits()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#nlzSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSingleBits()I:0") "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I" "spec.JdkLongNlz#nlzSum([J)I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#nlzSum([J)I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#nlzSum([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I" (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I" (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzSum([J)I:0") "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I" "spec.JdkLongNlz#nlzZero()I" "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_active_leaf "active:spec.JdkLongNlz#nlzZero()I:0" ["java.lang.Long#numberOfLeadingZeros(J)I", "spec.JdkLongNlz#nlzZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") "spec.JdkLongNlz#nlzZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I" (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") "java.lang.Long#numberOfLeadingZeros(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") "spec.JdkLongNlz#nlzZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongNlz#nlzZero()I:0") "spec.JdkLongNlz#nlzZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNlz.nlzSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongNlz.nlzSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNlz.nlzSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNlz.nlzSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongNlz.nlzSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongNlz.nlzSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I" _root_.spec.JdkLongNlz.bitLength

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I" _root_.spec.JdkLongNlz.highWordOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I" _root_.spec.JdkLongNlz.nlz

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I" _root_.spec.JdkLongNlz.nlzIntMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I" _root_.spec.JdkLongNlz.nlzMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I" _root_.spec.JdkLongNlz.nlzMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I" _root_.spec.JdkLongNlz.nlzMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I" _root_.spec.JdkLongNlz.nlzSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I" _root_.spec.JdkLongNlz.nlzSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I" _root_.spec.JdkLongNlz.nlzZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#bitLength(J)I" _root_.spec.JdkLongNlz.bitLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#bitLength(J)I" _root_.spec.JdkLongNlz.bitLength _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#bitLength(J)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlz.bitLength.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#bitLength(J)I" _root_.spec.JdkLongNlz.bitLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#highWordOnly(I)I" _root_.spec.JdkLongNlz.highWordOnly _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#highWordOnly(I)I" _root_.spec.JdkLongNlz.highWordOnly _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#highWordOnly(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lshl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLongNlz.highWordOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#highWordOnly(I)I" _root_.spec.JdkLongNlz.highWordOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlz(J)I" _root_.spec.JdkLongNlz.nlz _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlz(J)I" _root_.spec.JdkLongNlz.nlz _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#nlz(J)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlz.nlz.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#nlz(J)I" _root_.spec.JdkLongNlz.nlz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzIntMax()I" _root_.spec.JdkLongNlz.nlzIntMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzIntMax()I" _root_.spec.JdkLongNlz.nlzIntMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#nlzIntMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlz.nlzIntMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#nlzIntMax()I" _root_.spec.JdkLongNlz.nlzIntMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMax()I" _root_.spec.JdkLongNlz.nlzMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMax()I" _root_.spec.JdkLongNlz.nlzMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#nlzMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlz.nlzMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#nlzMax()I" _root_.spec.JdkLongNlz.nlzMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMin()I" _root_.spec.JdkLongNlz.nlzMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMin()I" _root_.spec.JdkLongNlz.nlzMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#nlzMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlz.nlzMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#nlzMin()I" _root_.spec.JdkLongNlz.nlzMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMinusOne()I" _root_.spec.JdkLongNlz.nlzMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzMinusOne()I" _root_.spec.JdkLongNlz.nlzMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#nlzMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlz.nlzMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#nlzMinusOne()I" _root_.spec.JdkLongNlz.nlzMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzSingleBits()I" _root_.spec.JdkLongNlz.nlzSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzSingleBits()I" _root_.spec.JdkLongNlz.nlzSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#nlzSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.lshl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlz.nlzSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#nlzSingleBits()I" _root_.spec.JdkLongNlz.nlzSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzSum([J)I" _root_.spec.JdkLongNlz.nlzSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzSum([J)I" _root_.spec.JdkLongNlz.nlzSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#nlzSum([J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkLongNlz.nlzSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#nlzSum([J)I" _root_.spec.JdkLongNlz.nlzSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzZero()I" _root_.spec.JdkLongNlz.nlzZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongNlz#nlzZero()I" _root_.spec.JdkLongNlz.nlzZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongNlz#nlzZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongNlz.nlzZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongNlz#nlzZero()I" _root_.spec.JdkLongNlz.nlzZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
