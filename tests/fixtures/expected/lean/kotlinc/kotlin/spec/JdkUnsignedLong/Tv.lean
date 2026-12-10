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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z" "spec.JdkUnsignedLongKt#atLeast(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.JdkUnsignedLongKt#atLeast(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z" (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z" (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#atLeast(JJ)Z:0") "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I" "spec.JdkUnsignedLongKt#cmp(JJ)I" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.JdkUnsignedLongKt#cmp(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I" (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I" (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#cmp(JJ)I:0") "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I" "spec.JdkUnsignedLongKt#digitSum(J)I" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I" "spec.JdkUnsignedLongKt#digitSum(J)I" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#digitSum(J)I:0" ["java.lang.Long#divideUnsigned(JJ)J", "java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLongKt#digitSum(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I" (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I" (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#digitSum(J)I:0") "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J" "spec.JdkUnsignedLongKt#div(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#div(JJ)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "spec.JdkUnsignedLongKt#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#div(JJ)J:0") "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J" "spec.JdkUnsignedLongKt#divConst(J)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#divConst(J)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "spec.JdkUnsignedLongKt#divConst(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divConst(J)J:0") "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J" "spec.JdkUnsignedLongKt#divZero(J)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#divZero(J)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "spec.JdkUnsignedLongKt#divZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#divZero(J)J:0") "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z" "spec.JdkUnsignedLongKt#less(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#less(JJ)Z:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.JdkUnsignedLongKt#less(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z" (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z" (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#less(JJ)Z:0") "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J" "spec.JdkUnsignedLongKt#maxU(JJ)J" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.JdkUnsignedLongKt#maxU(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#maxU(JJ)J:0") "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J" "spec.JdkUnsignedLongKt#quotRem(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J" "spec.JdkUnsignedLongKt#quotRem(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLongKt#quotRem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#quotRem(JJ)J:0") "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J" "spec.JdkUnsignedLongKt#rem(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#rem(JJ)J:0" ["java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLongKt#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#rem(JJ)J:0") "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J" "spec.JdkUnsignedLongKt#remConst(J)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#remConst(J)J:0" ["java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLongKt#remConst(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remConst(J)J:0") "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J" "spec.JdkUnsignedLongKt#remZero(J)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLongKt#remZero(J)J:0" ["java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLongKt#remZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J" (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLongKt#remZero(J)J:0") "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkUnsignedLongKt.digitSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkUnsignedLongKt.digitSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkUnsignedLongKt.digitSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z" _root_.spec.JdkUnsignedLongKt.atLeast

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I" _root_.spec.JdkUnsignedLongKt.cmp

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I" _root_.spec.JdkUnsignedLongKt.digitSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J" _root_.spec.JdkUnsignedLongKt.div

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J" _root_.spec.JdkUnsignedLongKt.divConst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J" _root_.spec.JdkUnsignedLongKt.divZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z" _root_.spec.JdkUnsignedLongKt.less

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J" _root_.spec.JdkUnsignedLongKt.maxU

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J" _root_.spec.JdkUnsignedLongKt.quotRem

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J" _root_.spec.JdkUnsignedLongKt.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J" _root_.spec.JdkUnsignedLongKt.remConst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J" _root_.spec.JdkUnsignedLongKt.remZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#atLeast(JJ)Z" _root_.spec.JdkUnsignedLongKt.atLeast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#atLeast(JJ)Z" _root_.spec.JdkUnsignedLongKt.atLeast _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#atLeast(JJ)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmplt,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.atLeast.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#atLeast(JJ)Z" _root_.spec.JdkUnsignedLongKt.atLeast [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#cmp(JJ)I" _root_.spec.JdkUnsignedLongKt.cmp _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#cmp(JJ)I" _root_.spec.JdkUnsignedLongKt.cmp _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#cmp(JJ)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.cmp.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#cmp(JJ)I" _root_.spec.JdkUnsignedLongKt.cmp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#digitSum(J)I" _root_.spec.JdkUnsignedLongKt.digitSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#digitSum(J)I" _root_.spec.JdkUnsignedLongKt.digitSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#digitSum(J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.l2i,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.digitSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#digitSum(J)I" _root_.spec.JdkUnsignedLongKt.digitSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#div(JJ)J" _root_.spec.JdkUnsignedLongKt.div _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#div(JJ)J" _root_.spec.JdkUnsignedLongKt.div _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#div(JJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#div(JJ)J" _root_.spec.JdkUnsignedLongKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#divConst(J)J" _root_.spec.JdkUnsignedLongKt.divConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#divConst(J)J" _root_.spec.JdkUnsignedLongKt.divConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#divConst(J)J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.divConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#divConst(J)J" _root_.spec.JdkUnsignedLongKt.divConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#divZero(J)J" _root_.spec.JdkUnsignedLongKt.divZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#divZero(J)J" _root_.spec.JdkUnsignedLongKt.divZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#divZero(J)J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.divZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#divZero(J)J" _root_.spec.JdkUnsignedLongKt.divZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#less(JJ)Z" _root_.spec.JdkUnsignedLongKt.less _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#less(JJ)Z" _root_.spec.JdkUnsignedLongKt.less _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#less(JJ)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.less.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#less(JJ)Z" _root_.spec.JdkUnsignedLongKt.less [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#maxU(JJ)J" _root_.spec.JdkUnsignedLongKt.maxU _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#maxU(JJ)J" _root_.spec.JdkUnsignedLongKt.maxU _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#maxU(JJ)J"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.maxU.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#maxU(JJ)J" _root_.spec.JdkUnsignedLongKt.maxU [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#quotRem(JJ)J" _root_.spec.JdkUnsignedLongKt.quotRem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#quotRem(JJ)J" _root_.spec.JdkUnsignedLongKt.quotRem _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#quotRem(JJ)J"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.quotRem.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#quotRem(JJ)J" _root_.spec.JdkUnsignedLongKt.quotRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#rem(JJ)J" _root_.spec.JdkUnsignedLongKt.rem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#rem(JJ)J" _root_.spec.JdkUnsignedLongKt.rem _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#rem(JJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#rem(JJ)J" _root_.spec.JdkUnsignedLongKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#remConst(J)J" _root_.spec.JdkUnsignedLongKt.remConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#remConst(J)J" _root_.spec.JdkUnsignedLongKt.remConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#remConst(J)J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.remConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#remConst(J)J" _root_.spec.JdkUnsignedLongKt.remConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#remZero(J)J" _root_.spec.JdkUnsignedLongKt.remZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLongKt#remZero(J)J" _root_.spec.JdkUnsignedLongKt.remZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLongKt#remZero(J)J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLongKt.remZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLongKt#remZero(J)J" _root_.spec.JdkUnsignedLongKt.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
