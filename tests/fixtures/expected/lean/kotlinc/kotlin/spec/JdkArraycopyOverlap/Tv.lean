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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I" "spec.JdkArraycopyOverlapKt#freshShift(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#freshShift(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShift(I)[I:0") "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I:0") "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V" "spec.JdkArraycopyOverlapKt#insertAt([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#insertAt([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#insertAt([II)V:0") "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V" "spec.JdkArraycopyOverlapKt#removeAt([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#removeAt([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#removeAt([II)V:0") "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V" "spec.JdkArraycopyOverlapKt#rowShift([[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#rowShift([[III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#rowShift([[III)V:0") "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V" "spec.JdkArraycopyOverlapKt#selfEqual([III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#selfEqual([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#selfEqual([III)V:0") "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftBy([IIII)V:0") "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeft([II)V:0") "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V:0") "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V" "spec.JdkArraycopyOverlapKt#shiftRight([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#shiftRight([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRight([II)V:0") "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V:0") "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkArraycopyOverlapKt.freshShift.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkArraycopyOverlapKt.freshShift.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkArraycopyOverlapKt.freshShift.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkArraycopyOverlapKt.freshShiftLeft.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkArraycopyOverlapKt.freshShiftLeft.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkArraycopyOverlapKt.freshShiftLeft.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I" _root_.spec.JdkArraycopyOverlapKt.freshShift

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" _root_.spec.JdkArraycopyOverlapKt.freshShiftLeft

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V" _root_.spec.JdkArraycopyOverlapKt.insertAt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V" _root_.spec.JdkArraycopyOverlapKt.removeAt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V" _root_.spec.JdkArraycopyOverlapKt.rowShift

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V" _root_.spec.JdkArraycopyOverlapKt.selfEqual

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" _root_.spec.JdkArraycopyOverlapKt.shiftBy

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" _root_.spec.JdkArraycopyOverlapKt.shiftLeft

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" _root_.spec.JdkArraycopyOverlapKt.shiftLeftByte

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V" _root_.spec.JdkArraycopyOverlapKt.shiftRight

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" _root_.spec.JdkArraycopyOverlapKt.shiftRightLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#freshShift(I)[I" _root_.spec.JdkArraycopyOverlapKt.freshShift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#freshShift(I)[I" _root_.spec.JdkArraycopyOverlapKt.freshShift _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#freshShift(I)[I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.freshShift.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShift(I)[I" _root_.spec.JdkArraycopyOverlapKt.freshShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" _root_.spec.JdkArraycopyOverlapKt.freshShiftLeft _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" _root_.spec.JdkArraycopyOverlapKt.freshShiftLeft _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.freshShiftLeft.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#freshShiftLeft(I)[I" _root_.spec.JdkArraycopyOverlapKt.freshShiftLeft [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#insertAt([II)V" _root_.spec.JdkArraycopyOverlapKt.insertAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#insertAt([II)V" _root_.spec.JdkArraycopyOverlapKt.insertAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#insertAt([II)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isub,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.insertAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#insertAt([II)V" _root_.spec.JdkArraycopyOverlapKt.insertAt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#removeAt([II)V" _root_.spec.JdkArraycopyOverlapKt.removeAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#removeAt([II)V" _root_.spec.JdkArraycopyOverlapKt.removeAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#removeAt([II)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isub,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.removeAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#removeAt([II)V" _root_.spec.JdkArraycopyOverlapKt.removeAt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#rowShift([[III)V" _root_.spec.JdkArraycopyOverlapKt.rowShift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#rowShift([[III)V" _root_.spec.JdkArraycopyOverlapKt.rowShift _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#rowShift([[III)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.rowShift.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#rowShift([[III)V" _root_.spec.JdkArraycopyOverlapKt.rowShift [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#selfEqual([III)V" _root_.spec.JdkArraycopyOverlapKt.selfEqual _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#selfEqual([III)V" _root_.spec.JdkArraycopyOverlapKt.selfEqual _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#selfEqual([III)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.selfEqual.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#selfEqual([III)V" _root_.spec.JdkArraycopyOverlapKt.selfEqual [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" _root_.spec.JdkArraycopyOverlapKt.shiftBy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" _root_.spec.JdkArraycopyOverlapKt.shiftBy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.shiftBy.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftBy([IIII)V" _root_.spec.JdkArraycopyOverlapKt.shiftBy [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" _root_.spec.JdkArraycopyOverlapKt.shiftLeft _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" _root_.spec.JdkArraycopyOverlapKt.shiftLeft _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#shiftLeft([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.shiftLeft.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeft([II)V" _root_.spec.JdkArraycopyOverlapKt.shiftLeft [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" _root_.spec.JdkArraycopyOverlapKt.shiftLeftByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" _root_.spec.JdkArraycopyOverlapKt.shiftLeftByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.shiftLeftByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftLeftByte([BI)V" _root_.spec.JdkArraycopyOverlapKt.shiftLeftByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftRight([II)V" _root_.spec.JdkArraycopyOverlapKt.shiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftRight([II)V" _root_.spec.JdkArraycopyOverlapKt.shiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#shiftRight([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.shiftRight.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRight([II)V" _root_.spec.JdkArraycopyOverlapKt.shiftRight [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" _root_.spec.JdkArraycopyOverlapKt.shiftRightLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" _root_.spec.JdkArraycopyOverlapKt.shiftRightLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlapKt.shiftRightLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlapKt#shiftRightLong([JI)V" _root_.spec.JdkArraycopyOverlapKt.shiftRightLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
