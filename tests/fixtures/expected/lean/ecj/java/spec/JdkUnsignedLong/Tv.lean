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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z" "spec.JdkUnsignedLong#atLeast(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.JdkUnsignedLong#atLeast(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z" (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z" (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#atLeast(JJ)Z:0") "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I" "spec.JdkUnsignedLong#cmp(JJ)I" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#cmp(JJ)I:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.JdkUnsignedLong#cmp(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I" (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I" (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#cmp(JJ)I:0") "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I" "spec.JdkUnsignedLong#digitSum(J)I" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I" "spec.JdkUnsignedLong#digitSum(J)I" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#digitSum(J)I:0" ["java.lang.Long#divideUnsigned(JJ)J", "java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLong#digitSum(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I" (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I" (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#digitSum(J)I:0") "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J" "spec.JdkUnsignedLong#div(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#div(JJ)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "spec.JdkUnsignedLong#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#div(JJ)J:0") "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J" "spec.JdkUnsignedLong#divConst(J)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#divConst(J)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "spec.JdkUnsignedLong#divConst(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J" (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J" (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divConst(J)J:0") "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J" "spec.JdkUnsignedLong#divZero(J)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#divZero(J)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "spec.JdkUnsignedLong#divZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J" (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J" (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#divZero(J)J:0") "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z" "spec.JdkUnsignedLong#less(JJ)Z" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#less(JJ)Z:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.JdkUnsignedLong#less(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z" (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z" (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#less(JJ)Z:0") "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J" "spec.JdkUnsignedLong#maxU(JJ)J" "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#maxU(JJ)J:0" ["java.lang.Long#compareUnsigned(JJ)I", "spec.JdkUnsignedLong#maxU(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") "java.lang.Long#compareUnsigned(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#maxU(JJ)J:0") "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J" "spec.JdkUnsignedLong#quotRem(JJ)J" "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J" "spec.JdkUnsignedLong#quotRem(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#quotRem(JJ)J:0" ["java.lang.Long#divideUnsigned(JJ)J", "java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLong#quotRem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") "java.lang.Long#divideUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#quotRem(JJ)J:0") "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J" "spec.JdkUnsignedLong#rem(JJ)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#rem(JJ)J:0" ["java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLong#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J" (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#rem(JJ)J:0") "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J" "spec.JdkUnsignedLong#remConst(J)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#remConst(J)J:0" ["java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLong#remConst(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J" (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J" (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remConst(J)J:0") "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J" "spec.JdkUnsignedLong#remZero(J)J" "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_active_leaf "active:spec.JdkUnsignedLong#remZero(J)J:0" ["java.lang.Long#remainderUnsigned(JJ)J", "spec.JdkUnsignedLong#remZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J" (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J" (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") "java.lang.Long#remainderUnsigned(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkUnsignedLong#remZero(J)J:0") "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkUnsignedLong.digitSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkUnsignedLong.digitSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkUnsignedLong.digitSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z" _root_.spec.JdkUnsignedLong.atLeast

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I" _root_.spec.JdkUnsignedLong.cmp

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I" _root_.spec.JdkUnsignedLong.digitSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J" _root_.spec.JdkUnsignedLong.div

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J" _root_.spec.JdkUnsignedLong.divConst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J" _root_.spec.JdkUnsignedLong.divZero

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z" _root_.spec.JdkUnsignedLong.less

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J" _root_.spec.JdkUnsignedLong.maxU

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J" _root_.spec.JdkUnsignedLong.quotRem

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J" _root_.spec.JdkUnsignedLong.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J" _root_.spec.JdkUnsignedLong.remConst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J" _root_.spec.JdkUnsignedLong.remZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#atLeast(JJ)Z" _root_.spec.JdkUnsignedLong.atLeast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#atLeast(JJ)Z" _root_.spec.JdkUnsignedLong.atLeast _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#atLeast(JJ)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmplt,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.JdkUnsignedLong.atLeast.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#atLeast(JJ)Z" _root_.spec.JdkUnsignedLong.atLeast [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#cmp(JJ)I" _root_.spec.JdkUnsignedLong.cmp _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#cmp(JJ)I" _root_.spec.JdkUnsignedLong.cmp _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#cmp(JJ)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.cmp.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#cmp(JJ)I" _root_.spec.JdkUnsignedLong.cmp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#digitSum(J)I" _root_.spec.JdkUnsignedLong.digitSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#digitSum(J)I" _root_.spec.JdkUnsignedLong.digitSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#digitSum(J)I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.l2i,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.digitSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#digitSum(J)I" _root_.spec.JdkUnsignedLong.digitSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#div(JJ)J" _root_.spec.JdkUnsignedLong.div _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#div(JJ)J" _root_.spec.JdkUnsignedLong.div _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#div(JJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#div(JJ)J" _root_.spec.JdkUnsignedLong.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#divConst(J)J" _root_.spec.JdkUnsignedLong.divConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#divConst(J)J" _root_.spec.JdkUnsignedLong.divConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#divConst(J)J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.divConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#divConst(J)J" _root_.spec.JdkUnsignedLong.divConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#divZero(J)J" _root_.spec.JdkUnsignedLong.divZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#divZero(J)J" _root_.spec.JdkUnsignedLong.divZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#divZero(J)J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.divZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#divZero(J)J" _root_.spec.JdkUnsignedLong.divZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#less(JJ)Z" _root_.spec.JdkUnsignedLong.less _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#less(JJ)Z" _root_.spec.JdkUnsignedLong.less _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#less(JJ)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.JdkUnsignedLong.less.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#less(JJ)Z" _root_.spec.JdkUnsignedLong.less [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#maxU(JJ)J" _root_.spec.JdkUnsignedLong.maxU _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#maxU(JJ)J" _root_.spec.JdkUnsignedLong.maxU _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#maxU(JJ)J"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.maxU.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#maxU(JJ)J" _root_.spec.JdkUnsignedLong.maxU [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#quotRem(JJ)J" _root_.spec.JdkUnsignedLong.quotRem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#quotRem(JJ)J" _root_.spec.JdkUnsignedLong.quotRem _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#quotRem(JJ)J"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.quotRem.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#quotRem(JJ)J" _root_.spec.JdkUnsignedLong.quotRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#rem(JJ)J" _root_.spec.JdkUnsignedLong.rem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#rem(JJ)J" _root_.spec.JdkUnsignedLong.rem _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#rem(JJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#rem(JJ)J" _root_.spec.JdkUnsignedLong.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#remConst(J)J" _root_.spec.JdkUnsignedLong.remConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#remConst(J)J" _root_.spec.JdkUnsignedLong.remConst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#remConst(J)J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.remConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#remConst(J)J" _root_.spec.JdkUnsignedLong.remConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#remZero(J)J" _root_.spec.JdkUnsignedLong.remZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkUnsignedLong#remZero(J)J" _root_.spec.JdkUnsignedLong.remZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkUnsignedLong#remZero(J)J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkUnsignedLong.remZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkUnsignedLong#remZero(J)J" _root_.spec.JdkUnsignedLong.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
