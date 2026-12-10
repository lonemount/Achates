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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#bitLength(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#nlz(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#nlzMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#nlzMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntNlz#nlzZero()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#bitLength(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlz(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I" "spec.JdkIntNlz#bitLength(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#bitLength(I)I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#bitLength(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") "spec.JdkIntNlz#bitLength(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I" (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I" (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") "spec.JdkIntNlz#bitLength(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#bitLength(I)I:0") "spec.JdkIntNlz#bitLength(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I" "spec.JdkIntNlz#log2Floor(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#log2Floor(I)I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#log2Floor(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I" (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I" (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#log2Floor(I)I:0") "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I" "spec.JdkIntNlz#nlz(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#nlz(I)I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#nlz(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") "spec.JdkIntNlz#nlz(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I" (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I" (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") "spec.JdkIntNlz#nlz(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlz(I)I:0") "spec.JdkIntNlz#nlz(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I" "spec.JdkIntNlz#nlzMax()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#nlzMax()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#nlzMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") "spec.JdkIntNlz#nlzMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") "spec.JdkIntNlz#nlzMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMax()I:0") "spec.JdkIntNlz#nlzMax()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I" "spec.JdkIntNlz#nlzMin()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#nlzMin()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#nlzMin()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") "spec.JdkIntNlz#nlzMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") "spec.JdkIntNlz#nlzMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMin()I:0") "spec.JdkIntNlz#nlzMin()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I" "spec.JdkIntNlz#nlzMinusOne()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#nlzMinusOne()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#nlzMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzMinusOne()I:0") "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I" "spec.JdkIntNlz#nlzSingleBits()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#nlzSingleBits()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#nlzSingleBits()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSingleBits()I:0") "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I" "spec.JdkIntNlz#nlzSum([I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#nlzSum([I)I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#nlzSum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I" (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I" (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzSum([I)I:0") "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I" "spec.JdkIntNlz#nlzZero()I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.JdkIntNlz#nlzZero()I:0" ["java.lang.Integer#numberOfLeadingZeros(I)I", "spec.JdkIntNlz#nlzZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") "spec.JdkIntNlz#nlzZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I" (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") "spec.JdkIntNlz#nlzZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntNlz#nlzZero()I:0") "spec.JdkIntNlz#nlzZero()I"

achates_tv_words _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNlz.nlzSingleBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntNlz.nlzSingleBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNlz.nlzSingleBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNlz.nlzSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntNlz.nlzSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntNlz.nlzSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I" _root_.spec.JdkIntNlz.bitLength

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I" _root_.spec.JdkIntNlz.log2Floor

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I" _root_.spec.JdkIntNlz.nlz

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I" _root_.spec.JdkIntNlz.nlzMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I" _root_.spec.JdkIntNlz.nlzMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I" _root_.spec.JdkIntNlz.nlzMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I" _root_.spec.JdkIntNlz.nlzSingleBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I" _root_.spec.JdkIntNlz.nlzSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I" _root_.spec.JdkIntNlz.nlzZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#bitLength(I)I" _root_.spec.JdkIntNlz.bitLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#bitLength(I)I" _root_.spec.JdkIntNlz.bitLength _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#bitLength(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlz.bitLength.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#bitLength(I)I" _root_.spec.JdkIntNlz.bitLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#log2Floor(I)I" _root_.spec.JdkIntNlz.log2Floor _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#log2Floor(I)I" _root_.spec.JdkIntNlz.log2Floor _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#log2Floor(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlz.log2Floor.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#log2Floor(I)I" _root_.spec.JdkIntNlz.log2Floor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlz(I)I" _root_.spec.JdkIntNlz.nlz _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlz(I)I" _root_.spec.JdkIntNlz.nlz _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#nlz(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlz.nlz.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#nlz(I)I" _root_.spec.JdkIntNlz.nlz [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMax()I" _root_.spec.JdkIntNlz.nlzMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMax()I" _root_.spec.JdkIntNlz.nlzMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#nlzMax()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlz.nlzMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#nlzMax()I" _root_.spec.JdkIntNlz.nlzMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMin()I" _root_.spec.JdkIntNlz.nlzMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMin()I" _root_.spec.JdkIntNlz.nlzMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#nlzMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlz.nlzMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#nlzMin()I" _root_.spec.JdkIntNlz.nlzMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMinusOne()I" _root_.spec.JdkIntNlz.nlzMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzMinusOne()I" _root_.spec.JdkIntNlz.nlzMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#nlzMinusOne()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlz.nlzMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#nlzMinusOne()I" _root_.spec.JdkIntNlz.nlzMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzSingleBits()I" _root_.spec.JdkIntNlz.nlzSingleBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzSingleBits()I" _root_.spec.JdkIntNlz.nlzSingleBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#nlzSingleBits()I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ishl,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlz.nlzSingleBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#nlzSingleBits()I" _root_.spec.JdkIntNlz.nlzSingleBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzSum([I)I" _root_.spec.JdkIntNlz.nlzSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzSum([I)I" _root_.spec.JdkIntNlz.nlzSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#nlzSum([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkIntNlz.nlzSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#nlzSum([I)I" _root_.spec.JdkIntNlz.nlzSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzZero()I" _root_.spec.JdkIntNlz.nlzZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntNlz#nlzZero()I" _root_.spec.JdkIntNlz.nlzZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntNlz#nlzZero()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntNlz.nlzZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntNlz#nlzZero()I" _root_.spec.JdkIntNlz.nlzZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
