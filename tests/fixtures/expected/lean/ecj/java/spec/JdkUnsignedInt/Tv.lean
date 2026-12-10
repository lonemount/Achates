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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#digits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#less(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#minU(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#wide(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#digits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#less(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#minU(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#wide(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z" "spec.JdkUnsignedInt#atLeast(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#atLeast(II)Z:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.JdkUnsignedInt#atLeast(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z" (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z" (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#compareUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#atLeast(II)Z:0") "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I" "spec.JdkUnsignedInt#cmp(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#cmp(II)I:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.JdkUnsignedInt#cmp(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#cmp(II)I:0") "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I" "spec.JdkUnsignedInt#digits(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#digits(I)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.JdkUnsignedInt#digits(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") "spec.JdkUnsignedInt#digits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#divideUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") "spec.JdkUnsignedInt#digits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#digits(I)I:0") "spec.JdkUnsignedInt#digits(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I" "spec.JdkUnsignedInt#div(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#div(II)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.JdkUnsignedInt#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") "spec.JdkUnsignedInt#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") "spec.JdkUnsignedInt#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#div(II)I:0") "spec.JdkUnsignedInt#div(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I" "spec.JdkUnsignedInt#divConst(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#divConst(I)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.JdkUnsignedInt#divConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divConst(I)I:0") "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I" "spec.JdkUnsignedInt#divZero(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#divZero(I)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.JdkUnsignedInt#divZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#divZero(I)I:0") "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z" "spec.JdkUnsignedInt#less(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#less(II)Z:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.JdkUnsignedInt#less(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") "spec.JdkUnsignedInt#less(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z" (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z" (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") "spec.JdkUnsignedInt#less(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#less(II)Z:0") "spec.JdkUnsignedInt#less(II)Z"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I" "spec.JdkUnsignedInt#minU(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#minU(II)I:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.JdkUnsignedInt#minU(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") "spec.JdkUnsignedInt#minU(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") "spec.JdkUnsignedInt#minU(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#minU(II)I:0") "spec.JdkUnsignedInt#minU(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I" "spec.JdkUnsignedInt#quotRem(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I" "spec.JdkUnsignedInt#quotRem(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#quotRem(II)I:0" ["java.lang.Integer#divideUnsigned(II)I", "java.lang.Integer#remainderUnsigned(II)I", "spec.JdkUnsignedInt#quotRem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#quotRem(II)I:0") "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I" "spec.JdkUnsignedInt#rem(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#rem(II)I:0" ["java.lang.Integer#remainderUnsigned(II)I", "spec.JdkUnsignedInt#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") "spec.JdkUnsignedInt#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I" (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") "spec.JdkUnsignedInt#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#rem(II)I:0") "spec.JdkUnsignedInt#rem(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I" "spec.JdkUnsignedInt#remConst(I)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#remConst(I)I:0" ["java.lang.Integer#remainderUnsigned(II)I", "spec.JdkUnsignedInt#remConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remConst(I)I:0") "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I" "spec.JdkUnsignedInt#remZero(I)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#remZero(I)I:0" ["java.lang.Integer#remainderUnsigned(II)I", "spec.JdkUnsignedInt#remZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I" (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#remZero(I)I:0") "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J" "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J" "spec.JdkUnsignedInt#wide(I)J" "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#wide(I)J:0" ["java.lang.Integer#toUnsignedLong(I)J", "spec.JdkUnsignedInt#wide(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") "spec.JdkUnsignedInt#wide(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J" (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J" (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") "spec.JdkUnsignedInt#wide(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#wide(I)J:0") "spec.JdkUnsignedInt#wide(I)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J" "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J" "spec.JdkUnsignedInt#widenSum(II)J" "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_active_leaf "active:spec.JdkUnsignedInt#widenSum(II)J:0" ["java.lang.Integer#toUnsignedLong(I)J", "spec.JdkUnsignedInt#widenSum(II)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J" (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J" (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedInt#widenSum(II)J:0") "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkUnsignedInt.digits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkUnsignedInt.digits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkUnsignedInt.digits.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z" _root_.spec.JdkUnsignedInt.atLeast

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I" _root_.spec.JdkUnsignedInt.cmp

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I" _root_.spec.JdkUnsignedInt.digits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I" _root_.spec.JdkUnsignedInt.div

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I" _root_.spec.JdkUnsignedInt.divConst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I" _root_.spec.JdkUnsignedInt.divZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z" _root_.spec.JdkUnsignedInt.less

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I" _root_.spec.JdkUnsignedInt.minU

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I" _root_.spec.JdkUnsignedInt.quotRem

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I" _root_.spec.JdkUnsignedInt.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I" _root_.spec.JdkUnsignedInt.remConst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I" _root_.spec.JdkUnsignedInt.remZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J" _root_.spec.JdkUnsignedInt.wide

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J" _root_.spec.JdkUnsignedInt.widenSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#atLeast(II)Z" _root_.spec.JdkUnsignedInt.atLeast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#atLeast(II)Z" _root_.spec.JdkUnsignedInt.atLeast _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#atLeast(II)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmplt,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.JdkUnsignedInt.atLeast.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#atLeast(II)Z" _root_.spec.JdkUnsignedInt.atLeast [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#cmp(II)I" _root_.spec.JdkUnsignedInt.cmp _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#cmp(II)I" _root_.spec.JdkUnsignedInt.cmp _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#cmp(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.cmp.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#cmp(II)I" _root_.spec.JdkUnsignedInt.cmp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#digits(I)I" _root_.spec.JdkUnsignedInt.digits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#digits(I)I" _root_.spec.JdkUnsignedInt.digits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#digits(I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.digits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#digits(I)I" _root_.spec.JdkUnsignedInt.digits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#div(II)I" _root_.spec.JdkUnsignedInt.div _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#div(II)I" _root_.spec.JdkUnsignedInt.div _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#div(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#div(II)I" _root_.spec.JdkUnsignedInt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#divConst(I)I" _root_.spec.JdkUnsignedInt.divConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#divConst(I)I" _root_.spec.JdkUnsignedInt.divConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#divConst(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.divConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#divConst(I)I" _root_.spec.JdkUnsignedInt.divConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#divZero(I)I" _root_.spec.JdkUnsignedInt.divZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#divZero(I)I" _root_.spec.JdkUnsignedInt.divZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#divZero(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.divZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#divZero(I)I" _root_.spec.JdkUnsignedInt.divZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#less(II)Z" _root_.spec.JdkUnsignedInt.less _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#less(II)Z" _root_.spec.JdkUnsignedInt.less _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#less(II)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.JdkUnsignedInt.less.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#less(II)Z" _root_.spec.JdkUnsignedInt.less [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#minU(II)I" _root_.spec.JdkUnsignedInt.minU _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#minU(II)I" _root_.spec.JdkUnsignedInt.minU _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#minU(II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.minU.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#minU(II)I" _root_.spec.JdkUnsignedInt.minU [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#quotRem(II)I" _root_.spec.JdkUnsignedInt.quotRem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#quotRem(II)I" _root_.spec.JdkUnsignedInt.quotRem _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#quotRem(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.quotRem.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#quotRem(II)I" _root_.spec.JdkUnsignedInt.quotRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#rem(II)I" _root_.spec.JdkUnsignedInt.rem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#rem(II)I" _root_.spec.JdkUnsignedInt.rem _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#rem(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#rem(II)I" _root_.spec.JdkUnsignedInt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#remConst(I)I" _root_.spec.JdkUnsignedInt.remConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#remConst(I)I" _root_.spec.JdkUnsignedInt.remConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#remConst(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.remConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#remConst(I)I" _root_.spec.JdkUnsignedInt.remConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#remZero(I)I" _root_.spec.JdkUnsignedInt.remZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#remZero(I)I" _root_.spec.JdkUnsignedInt.remZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#remZero(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedInt.remZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#remZero(I)I" _root_.spec.JdkUnsignedInt.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#wide(I)J" _root_.spec.JdkUnsignedInt.wide _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#wide(I)J" _root_.spec.JdkUnsignedInt.wide _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#wide(I)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedInt.wide.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#wide(I)J" _root_.spec.JdkUnsignedInt.wide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#widenSum(II)J" _root_.spec.JdkUnsignedInt.widenSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedInt#widenSum(II)J" _root_.spec.JdkUnsignedInt.widenSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedInt#widenSum(II)J"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedInt.widenSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedInt#widenSum(II)J" _root_.spec.JdkUnsignedInt.widenSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
