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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I" "spec.JdkArraycopyOverlap#freshShift(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#freshShift(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I" (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I" (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShift(I)[I:0") "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#freshShiftLeft(I)[I:0") "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V" "spec.JdkArraycopyOverlap#insertAt([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#insertAt([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#insertAt([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#insertAt([II)V:0") "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V" "spec.JdkArraycopyOverlap#removeAt([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#removeAt([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#removeAt([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#removeAt([II)V:0") "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V" "spec.JdkArraycopyOverlap#rowShift([[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#rowShift([[III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#rowShift([[III)V:0") "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V" "spec.JdkArraycopyOverlap#selfEqual([III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#selfEqual([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#selfEqual([III)V:0") "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V" "spec.JdkArraycopyOverlap#shiftBy([IIII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#shiftBy([IIII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftBy([IIII)V:0") "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V" "spec.JdkArraycopyOverlap#shiftLeft([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#shiftLeft([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeft([II)V:0") "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftLeftByte([BI)V:0") "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V" "spec.JdkArraycopyOverlap#shiftRight([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#shiftRight([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRight([II)V:0") "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyOverlap#shiftRightLong([JI)V:0") "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkArraycopyOverlap.freshShift.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkArraycopyOverlap.freshShift.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkArraycopyOverlap.freshShift.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkArraycopyOverlap.freshShiftLeft.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkArraycopyOverlap.freshShiftLeft.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkArraycopyOverlap.freshShiftLeft.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I" _root_.spec.JdkArraycopyOverlap.freshShift

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" _root_.spec.JdkArraycopyOverlap.freshShiftLeft

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V" _root_.spec.JdkArraycopyOverlap.insertAt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V" _root_.spec.JdkArraycopyOverlap.removeAt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V" _root_.spec.JdkArraycopyOverlap.rowShift

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V" _root_.spec.JdkArraycopyOverlap.selfEqual

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V" _root_.spec.JdkArraycopyOverlap.shiftBy

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V" _root_.spec.JdkArraycopyOverlap.shiftLeft

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" _root_.spec.JdkArraycopyOverlap.shiftLeftByte

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V" _root_.spec.JdkArraycopyOverlap.shiftRight

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" _root_.spec.JdkArraycopyOverlap.shiftRightLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#freshShift(I)[I" _root_.spec.JdkArraycopyOverlap.freshShift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#freshShift(I)[I" _root_.spec.JdkArraycopyOverlap.freshShift _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#freshShift(I)[I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.freshShift.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShift(I)[I" _root_.spec.JdkArraycopyOverlap.freshShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" _root_.spec.JdkArraycopyOverlap.freshShiftLeft _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" _root_.spec.JdkArraycopyOverlap.freshShiftLeft _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.freshShiftLeft.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#freshShiftLeft(I)[I" _root_.spec.JdkArraycopyOverlap.freshShiftLeft [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#insertAt([II)V" _root_.spec.JdkArraycopyOverlap.insertAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#insertAt([II)V" _root_.spec.JdkArraycopyOverlap.insertAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#insertAt([II)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isub,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.insertAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#insertAt([II)V" _root_.spec.JdkArraycopyOverlap.insertAt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#removeAt([II)V" _root_.spec.JdkArraycopyOverlap.removeAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#removeAt([II)V" _root_.spec.JdkArraycopyOverlap.removeAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#removeAt([II)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.isub,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.removeAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#removeAt([II)V" _root_.spec.JdkArraycopyOverlap.removeAt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#rowShift([[III)V" _root_.spec.JdkArraycopyOverlap.rowShift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#rowShift([[III)V" _root_.spec.JdkArraycopyOverlap.rowShift _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#rowShift([[III)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.rowShift.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#rowShift([[III)V" _root_.spec.JdkArraycopyOverlap.rowShift [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#selfEqual([III)V" _root_.spec.JdkArraycopyOverlap.selfEqual _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#selfEqual([III)V" _root_.spec.JdkArraycopyOverlap.selfEqual _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#selfEqual([III)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.selfEqual.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#selfEqual([III)V" _root_.spec.JdkArraycopyOverlap.selfEqual [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftBy([IIII)V" _root_.spec.JdkArraycopyOverlap.shiftBy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftBy([IIII)V" _root_.spec.JdkArraycopyOverlap.shiftBy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#shiftBy([IIII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.shiftBy.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftBy([IIII)V" _root_.spec.JdkArraycopyOverlap.shiftBy [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftLeft([II)V" _root_.spec.JdkArraycopyOverlap.shiftLeft _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftLeft([II)V" _root_.spec.JdkArraycopyOverlap.shiftLeft _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#shiftLeft([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.shiftLeft.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeft([II)V" _root_.spec.JdkArraycopyOverlap.shiftLeft [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" _root_.spec.JdkArraycopyOverlap.shiftLeftByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" _root_.spec.JdkArraycopyOverlap.shiftLeftByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.shiftLeftByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftLeftByte([BI)V" _root_.spec.JdkArraycopyOverlap.shiftLeftByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftRight([II)V" _root_.spec.JdkArraycopyOverlap.shiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftRight([II)V" _root_.spec.JdkArraycopyOverlap.shiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#shiftRight([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.shiftRight.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRight([II)V" _root_.spec.JdkArraycopyOverlap.shiftRight [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" _root_.spec.JdkArraycopyOverlap.shiftRightLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" _root_.spec.JdkArraycopyOverlap.shiftRightLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyOverlap#shiftRightLong([JI)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyOverlap.shiftRightLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyOverlap#shiftRightLong([JI)V" _root_.spec.JdkArraycopyOverlap.shiftRightLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
