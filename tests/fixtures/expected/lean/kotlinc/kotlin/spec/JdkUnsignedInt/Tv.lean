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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z" "spec.JdkUnsignedIntKt#atLeast(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.JdkUnsignedIntKt#atLeast(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z" (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z" (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#compareUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#atLeast(II)Z:0") "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I" "spec.JdkUnsignedIntKt#cmp(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#cmp(II)I:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.JdkUnsignedIntKt#cmp(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#cmp(II)I:0") "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I" "spec.JdkUnsignedIntKt#digits(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#digits(I)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.JdkUnsignedIntKt#digits(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#divideUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#digits(I)I:0") "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I" "spec.JdkUnsignedIntKt#div(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#div(II)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.JdkUnsignedIntKt#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#div(II)I:0") "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I" "spec.JdkUnsignedIntKt#divConst(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#divConst(I)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.JdkUnsignedIntKt#divConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divConst(I)I:0") "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I" "spec.JdkUnsignedIntKt#divZero(I)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#divZero(I)I:0" ["java.lang.Integer#divideUnsigned(II)I", "spec.JdkUnsignedIntKt#divZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#divZero(I)I:0") "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z" "spec.JdkUnsignedIntKt#less(II)Z" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#less(II)Z:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.JdkUnsignedIntKt#less(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z" (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z" (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#less(II)Z:0") "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I" "spec.JdkUnsignedIntKt#minU(II)I" "java.lang.Integer#compareUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#minU(II)I:0" ["java.lang.Integer#compareUnsigned(II)I", "spec.JdkUnsignedIntKt#minU(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") "java.lang.Integer#compareUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#minU(II)I:0") "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I" "spec.JdkUnsignedIntKt#quotRem(II)I" "java.lang.Integer#divideUnsigned(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I" "spec.JdkUnsignedIntKt#quotRem(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#quotRem(II)I:0" ["java.lang.Integer#divideUnsigned(II)I", "java.lang.Integer#remainderUnsigned(II)I", "spec.JdkUnsignedIntKt#quotRem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") "java.lang.Integer#divideUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#quotRem(II)I:0") "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I" "spec.JdkUnsignedIntKt#rem(II)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#rem(II)I:0" ["java.lang.Integer#remainderUnsigned(II)I", "spec.JdkUnsignedIntKt#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#rem(II)I:0") "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I" "spec.JdkUnsignedIntKt#remConst(I)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#remConst(I)I:0" ["java.lang.Integer#remainderUnsigned(II)I", "spec.JdkUnsignedIntKt#remConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remConst(I)I:0") "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I" "spec.JdkUnsignedIntKt#remZero(I)I" "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#remZero(I)I:0" ["java.lang.Integer#remainderUnsigned(II)I", "spec.JdkUnsignedIntKt#remZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I" (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") "java.lang.Integer#remainderUnsigned(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#remZero(I)I:0") "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J" "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J" "spec.JdkUnsignedIntKt#wide(I)J" "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#wide(I)J:0" ["java.lang.Integer#toUnsignedLong(I)J", "spec.JdkUnsignedIntKt#wide(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J" (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J" (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#wide(I)J:0") "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J" "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J" "spec.JdkUnsignedIntKt#widenSum(II)J" "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_active_leaf "active:spec.JdkUnsignedIntKt#widenSum(II)J:0" ["java.lang.Integer#toUnsignedLong(I)J", "spec.JdkUnsignedIntKt#widenSum(II)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J" (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J" (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") "java.lang.Integer#toUnsignedLong(I)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedIntKt#widenSum(II)J:0") "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkUnsignedIntKt.digits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkUnsignedIntKt.digits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkUnsignedIntKt.digits.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z" _root_.spec.JdkUnsignedIntKt.atLeast

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I" _root_.spec.JdkUnsignedIntKt.cmp

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I" _root_.spec.JdkUnsignedIntKt.digits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I" _root_.spec.JdkUnsignedIntKt.div

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I" _root_.spec.JdkUnsignedIntKt.divConst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I" _root_.spec.JdkUnsignedIntKt.divZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z" _root_.spec.JdkUnsignedIntKt.less

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I" _root_.spec.JdkUnsignedIntKt.minU

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I" _root_.spec.JdkUnsignedIntKt.quotRem

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I" _root_.spec.JdkUnsignedIntKt.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I" _root_.spec.JdkUnsignedIntKt.remConst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I" _root_.spec.JdkUnsignedIntKt.remZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J" _root_.spec.JdkUnsignedIntKt.wide

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J" _root_.spec.JdkUnsignedIntKt.widenSum

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#atLeast(II)Z" _root_.spec.JdkUnsignedIntKt.atLeast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#atLeast(II)Z" _root_.spec.JdkUnsignedIntKt.atLeast _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#atLeast(II)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmplt,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.atLeast.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#atLeast(II)Z" _root_.spec.JdkUnsignedIntKt.atLeast [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#cmp(II)I" _root_.spec.JdkUnsignedIntKt.cmp _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#cmp(II)I" _root_.spec.JdkUnsignedIntKt.cmp _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#cmp(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.cmp.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#cmp(II)I" _root_.spec.JdkUnsignedIntKt.cmp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#digits(I)I" _root_.spec.JdkUnsignedIntKt.digits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#digits(I)I" _root_.spec.JdkUnsignedIntKt.digits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#digits(I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.digits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#digits(I)I" _root_.spec.JdkUnsignedIntKt.digits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#div(II)I" _root_.spec.JdkUnsignedIntKt.div _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#div(II)I" _root_.spec.JdkUnsignedIntKt.div _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#div(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#div(II)I" _root_.spec.JdkUnsignedIntKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#divConst(I)I" _root_.spec.JdkUnsignedIntKt.divConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#divConst(I)I" _root_.spec.JdkUnsignedIntKt.divConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#divConst(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.divConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#divConst(I)I" _root_.spec.JdkUnsignedIntKt.divConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#divZero(I)I" _root_.spec.JdkUnsignedIntKt.divZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#divZero(I)I" _root_.spec.JdkUnsignedIntKt.divZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#divZero(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.divZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#divZero(I)I" _root_.spec.JdkUnsignedIntKt.divZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#less(II)Z" _root_.spec.JdkUnsignedIntKt.less _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#less(II)Z" _root_.spec.JdkUnsignedIntKt.less _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#less(II)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.less.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#less(II)Z" _root_.spec.JdkUnsignedIntKt.less [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#minU(II)I" _root_.spec.JdkUnsignedIntKt.minU _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#minU(II)I" _root_.spec.JdkUnsignedIntKt.minU _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#minU(II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.minU.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#minU(II)I" _root_.spec.JdkUnsignedIntKt.minU [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#quotRem(II)I" _root_.spec.JdkUnsignedIntKt.quotRem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#quotRem(II)I" _root_.spec.JdkUnsignedIntKt.quotRem _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#quotRem(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.quotRem.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#quotRem(II)I" _root_.spec.JdkUnsignedIntKt.quotRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#rem(II)I" _root_.spec.JdkUnsignedIntKt.rem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#rem(II)I" _root_.spec.JdkUnsignedIntKt.rem _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#rem(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#rem(II)I" _root_.spec.JdkUnsignedIntKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#remConst(I)I" _root_.spec.JdkUnsignedIntKt.remConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#remConst(I)I" _root_.spec.JdkUnsignedIntKt.remConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#remConst(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.remConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#remConst(I)I" _root_.spec.JdkUnsignedIntKt.remConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#remZero(I)I" _root_.spec.JdkUnsignedIntKt.remZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#remZero(I)I" _root_.spec.JdkUnsignedIntKt.remZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#remZero(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.remZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#remZero(I)I" _root_.spec.JdkUnsignedIntKt.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#wide(I)J" _root_.spec.JdkUnsignedIntKt.wide _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#wide(I)J" _root_.spec.JdkUnsignedIntKt.wide _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#wide(I)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.wide.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#wide(I)J" _root_.spec.JdkUnsignedIntKt.wide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#widenSum(II)J" _root_.spec.JdkUnsignedIntKt.widenSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedIntKt#widenSum(II)J" _root_.spec.JdkUnsignedIntKt.widenSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedIntKt#widenSum(II)J"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedIntKt.widenSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedIntKt#widenSum(II)J" _root_.spec.JdkUnsignedIntKt.widenSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
