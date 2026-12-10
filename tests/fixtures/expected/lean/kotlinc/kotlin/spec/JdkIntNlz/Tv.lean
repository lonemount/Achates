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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I" "spec.JdkIntNlzKt#bitLength(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#bitLength(I)I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#bitLength(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I" (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I" (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#bitLength(I)I:0") "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I" "spec.JdkIntNlzKt#log2Floor(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#log2Floor(I)I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#log2Floor(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I" (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I" (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#log2Floor(I)I:0") "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I" "spec.JdkIntNlzKt#nlz(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#nlz(I)I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#nlz(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlz(I)I:0") "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I" "spec.JdkIntNlzKt#nlzMax()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#nlzMax()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#nlzMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMax()I:0") "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I" "spec.JdkIntNlzKt#nlzMin()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#nlzMin()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#nlzMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMin()I:0") "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I" "spec.JdkIntNlzKt#nlzMinusOne()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#nlzMinusOne()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#nlzMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzMinusOne()I:0") "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I" "spec.JdkIntNlzKt#nlzSingleBits()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#nlzSingleBits()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#nlzSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSingleBits()I:0") "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I" "spec.JdkIntNlzKt#nlzSum([I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#nlzSum([I)I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#nlzSum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzSum([I)I:0") "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I" "spec.JdkIntNlzKt#nlzZero()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlzKt#nlzZero()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlzKt#nlzZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I" (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlzKt#nlzZero()I:0") "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNlzKt.nlzSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntNlzKt.nlzSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNlzKt.nlzSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNlzKt.nlzSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntNlzKt.nlzSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNlzKt.nlzSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I" _root_.spec.JdkIntNlzKt.bitLength

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I" _root_.spec.JdkIntNlzKt.log2Floor

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I" _root_.spec.JdkIntNlzKt.nlz

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I" _root_.spec.JdkIntNlzKt.nlzMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I" _root_.spec.JdkIntNlzKt.nlzMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I" _root_.spec.JdkIntNlzKt.nlzMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I" _root_.spec.JdkIntNlzKt.nlzSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I" _root_.spec.JdkIntNlzKt.nlzSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I" _root_.spec.JdkIntNlzKt.nlzZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#bitLength(I)I" _root_.spec.JdkIntNlzKt.bitLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#bitLength(I)I" _root_.spec.JdkIntNlzKt.bitLength _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#bitLength(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlzKt.bitLength.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#bitLength(I)I" _root_.spec.JdkIntNlzKt.bitLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#log2Floor(I)I" _root_.spec.JdkIntNlzKt.log2Floor _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#log2Floor(I)I" _root_.spec.JdkIntNlzKt.log2Floor _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#log2Floor(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlzKt.log2Floor.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#log2Floor(I)I" _root_.spec.JdkIntNlzKt.log2Floor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlz(I)I" _root_.spec.JdkIntNlzKt.nlz _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlz(I)I" _root_.spec.JdkIntNlzKt.nlz _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#nlz(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlzKt.nlz.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#nlz(I)I" _root_.spec.JdkIntNlzKt.nlz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMax()I" _root_.spec.JdkIntNlzKt.nlzMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMax()I" _root_.spec.JdkIntNlzKt.nlzMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#nlzMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlzKt.nlzMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#nlzMax()I" _root_.spec.JdkIntNlzKt.nlzMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMin()I" _root_.spec.JdkIntNlzKt.nlzMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMin()I" _root_.spec.JdkIntNlzKt.nlzMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#nlzMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlzKt.nlzMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#nlzMin()I" _root_.spec.JdkIntNlzKt.nlzMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMinusOne()I" _root_.spec.JdkIntNlzKt.nlzMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzMinusOne()I" _root_.spec.JdkIntNlzKt.nlzMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#nlzMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlzKt.nlzMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#nlzMinusOne()I" _root_.spec.JdkIntNlzKt.nlzMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzSingleBits()I" _root_.spec.JdkIntNlzKt.nlzSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzSingleBits()I" _root_.spec.JdkIntNlzKt.nlzSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#nlzSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ishl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlzKt.nlzSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#nlzSingleBits()I" _root_.spec.JdkIntNlzKt.nlzSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzSum([I)I" _root_.spec.JdkIntNlzKt.nlzSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzSum([I)I" _root_.spec.JdkIntNlzKt.nlzSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#nlzSum([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkIntNlzKt.nlzSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#nlzSum([I)I" _root_.spec.JdkIntNlzKt.nlzSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzZero()I" _root_.spec.JdkIntNlzKt.nlzZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlzKt#nlzZero()I" _root_.spec.JdkIntNlzKt.nlzZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlzKt#nlzZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlzKt.nlzZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlzKt#nlzZero()I" _root_.spec.JdkIntNlzKt.nlzZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
