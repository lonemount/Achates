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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V:0") "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V:0") "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V" "spec.JdkArraycopyMixed#nullThenRange([S)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyMixed#nullThenRange([S)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V" (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V" (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#nullThenRange([S)V:0") "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyMixed#sameTypeControl([I[II)V:0") "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" _root_.spec.JdkArraycopyMixed.nullDstTakesSrcType

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" _root_.spec.JdkArraycopyMixed.nullSrcTakesDstType

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V" _root_.spec.JdkArraycopyMixed.nullThenRange

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" _root_.spec.JdkArraycopyMixed.sameTypeControl

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" _root_.spec.JdkArraycopyMixed.nullDstTakesSrcType _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" _root_.spec.JdkArraycopyMixed.nullDstTakesSrcType _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.C,type.I,type.V,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyMixed.nullDstTakesSrcType.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyMixed#nullDstTakesSrcType([C)V" _root_.spec.JdkArraycopyMixed.nullDstTakesSrcType [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" _root_.spec.JdkArraycopyMixed.nullSrcTakesDstType _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" _root_.spec.JdkArraycopyMixed.nullSrcTakesDstType _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyMixed.nullSrcTakesDstType.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyMixed#nullSrcTakesDstType([J)V" _root_.spec.JdkArraycopyMixed.nullSrcTakesDstType [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullThenRange([S)V" _root_.spec.JdkArraycopyMixed.nullThenRange _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#nullThenRange([S)V" _root_.spec.JdkArraycopyMixed.nullThenRange _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyMixed#nullThenRange([S)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.S,type.V,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyMixed.nullThenRange.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyMixed#nullThenRange([S)V" _root_.spec.JdkArraycopyMixed.nullThenRange [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" _root_.spec.JdkArraycopyMixed.sameTypeControl _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" _root_.spec.JdkArraycopyMixed.sameTypeControl _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyMixed#sameTypeControl([I[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyMixed.sameTypeControl.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyMixed#sameTypeControl([I[II)V" _root_.spec.JdkArraycopyMixed.sameTypeControl [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
