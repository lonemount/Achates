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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V" "spec.JdkArraycopyBadKt#badBytes([B[B)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#badBytes([B[B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#badBytes([B[B)V:0") "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V" "spec.JdkArraycopyBadKt#copyAny([II[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#copyAny([II[III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#copyAny([II[III)V:0") "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstPastEnd([I[I)V:0") "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#dstTooShort([I[I)V:0") "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V" "spec.JdkArraycopyBadKt#lengthMax([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#lengthMax([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#lengthMax([I[I)V:0") "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V" "spec.JdkArraycopyBadKt#negDstPos([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#negDstPos([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negDstPos([I[I)V:0") "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V" "spec.JdkArraycopyBadKt#negLength([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#negLength([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negLength([I[I)V:0") "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#negSrcPos([I[I)V:0") "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullBeforeRange([B)V:0") "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V" "spec.JdkArraycopyBadKt#nullDst([J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#nullDst([J)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#nullDst([J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullDst([J)V:0") "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V" "spec.JdkArraycopyBadKt#nullSrc([I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#nullSrc([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#nullSrc([I)V:0") "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V" "spec.JdkArraycopyBadKt#positionMin([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#positionMin([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#positionMin([I[I)V:0") "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcPastEnd([I[I)V:0") "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#srcTooShort([I[I)V:0") "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V:0") "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V:0") "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V:0") "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V:0") "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V:0") "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V" _root_.spec.JdkArraycopyBadKt.badBytes

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V" _root_.spec.JdkArraycopyBadKt.copyAny

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" _root_.spec.JdkArraycopyBadKt.dstPastEnd

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" _root_.spec.JdkArraycopyBadKt.dstTooShort

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V" _root_.spec.JdkArraycopyBadKt.lengthMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V" _root_.spec.JdkArraycopyBadKt.negDstPos

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V" _root_.spec.JdkArraycopyBadKt.negLength

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" _root_.spec.JdkArraycopyBadKt.negSrcPos

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" _root_.spec.JdkArraycopyBadKt.nullBeforeRange

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V" _root_.spec.JdkArraycopyBadKt.nullDst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V" _root_.spec.JdkArraycopyBadKt.nullSrc

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V" _root_.spec.JdkArraycopyBadKt.positionMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" _root_.spec.JdkArraycopyBadKt.srcPastEnd

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" _root_.spec.JdkArraycopyBadKt.srcTooShort

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" _root_.spec.JdkArraycopyBadKt.sumOverflowDst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" _root_.spec.JdkArraycopyBadKt.sumOverflowSrc

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" _root_.spec.JdkArraycopyBadKt.zeroLenBadDst

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" _root_.spec.JdkArraycopyBadKt.zeroLenBadSrc

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" _root_.spec.JdkArraycopyBadKt.zeroLenBeyond

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#badBytes([B[B)V" _root_.spec.JdkArraycopyBadKt.badBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#badBytes([B[B)V" _root_.spec.JdkArraycopyBadKt.badBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#badBytes([B[B)V"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.badBytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#badBytes([B[B)V" _root_.spec.JdkArraycopyBadKt.badBytes [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#copyAny([II[III)V" _root_.spec.JdkArraycopyBadKt.copyAny _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#copyAny([II[III)V" _root_.spec.JdkArraycopyBadKt.copyAny _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#copyAny([II[III)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.copyAny.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#copyAny([II[III)V" _root_.spec.JdkArraycopyBadKt.copyAny [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" _root_.spec.JdkArraycopyBadKt.dstPastEnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" _root_.spec.JdkArraycopyBadKt.dstPastEnd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.dstPastEnd.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#dstPastEnd([I[I)V" _root_.spec.JdkArraycopyBadKt.dstPastEnd [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" _root_.spec.JdkArraycopyBadKt.dstTooShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" _root_.spec.JdkArraycopyBadKt.dstTooShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#dstTooShort([I[I)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.dstTooShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#dstTooShort([I[I)V" _root_.spec.JdkArraycopyBadKt.dstTooShort [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#lengthMax([I[I)V" _root_.spec.JdkArraycopyBadKt.lengthMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#lengthMax([I[I)V" _root_.spec.JdkArraycopyBadKt.lengthMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#lengthMax([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.lengthMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#lengthMax([I[I)V" _root_.spec.JdkArraycopyBadKt.lengthMax [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negDstPos([I[I)V" _root_.spec.JdkArraycopyBadKt.negDstPos _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negDstPos([I[I)V" _root_.spec.JdkArraycopyBadKt.negDstPos _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#negDstPos([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.negDstPos.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#negDstPos([I[I)V" _root_.spec.JdkArraycopyBadKt.negDstPos [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negLength([I[I)V" _root_.spec.JdkArraycopyBadKt.negLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negLength([I[I)V" _root_.spec.JdkArraycopyBadKt.negLength _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#negLength([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.negLength.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#negLength([I[I)V" _root_.spec.JdkArraycopyBadKt.negLength [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" _root_.spec.JdkArraycopyBadKt.negSrcPos _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" _root_.spec.JdkArraycopyBadKt.negSrcPos _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#negSrcPos([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.negSrcPos.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#negSrcPos([I[I)V" _root_.spec.JdkArraycopyBadKt.negSrcPos [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" _root_.spec.JdkArraycopyBadKt.nullBeforeRange _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" _root_.spec.JdkArraycopyBadKt.nullBeforeRange _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#nullBeforeRange([B)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.I,type.V,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.nullBeforeRange.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#nullBeforeRange([B)V" _root_.spec.JdkArraycopyBadKt.nullBeforeRange [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullDst([J)V" _root_.spec.JdkArraycopyBadKt.nullDst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullDst([J)V" _root_.spec.JdkArraycopyBadKt.nullDst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#nullDst([J)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.nullDst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#nullDst([J)V" _root_.spec.JdkArraycopyBadKt.nullDst [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullSrc([I)V" _root_.spec.JdkArraycopyBadKt.nullSrc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#nullSrc([I)V" _root_.spec.JdkArraycopyBadKt.nullSrc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#nullSrc([I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.nullSrc.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#nullSrc([I)V" _root_.spec.JdkArraycopyBadKt.nullSrc [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#positionMin([I[I)V" _root_.spec.JdkArraycopyBadKt.positionMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#positionMin([I[I)V" _root_.spec.JdkArraycopyBadKt.positionMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#positionMin([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.positionMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#positionMin([I[I)V" _root_.spec.JdkArraycopyBadKt.positionMin [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" _root_.spec.JdkArraycopyBadKt.srcPastEnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" _root_.spec.JdkArraycopyBadKt.srcPastEnd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.srcPastEnd.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#srcPastEnd([I[I)V" _root_.spec.JdkArraycopyBadKt.srcPastEnd [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" _root_.spec.JdkArraycopyBadKt.srcTooShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" _root_.spec.JdkArraycopyBadKt.srcTooShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#srcTooShort([I[I)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.srcTooShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#srcTooShort([I[I)V" _root_.spec.JdkArraycopyBadKt.srcTooShort [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" _root_.spec.JdkArraycopyBadKt.sumOverflowDst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" _root_.spec.JdkArraycopyBadKt.sumOverflowDst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.sumOverflowDst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowDst([I[I)V" _root_.spec.JdkArraycopyBadKt.sumOverflowDst [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" _root_.spec.JdkArraycopyBadKt.sumOverflowSrc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" _root_.spec.JdkArraycopyBadKt.sumOverflowSrc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.sumOverflowSrc.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#sumOverflowSrc([I[I)V" _root_.spec.JdkArraycopyBadKt.sumOverflowSrc [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" _root_.spec.JdkArraycopyBadKt.zeroLenBadDst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" _root_.spec.JdkArraycopyBadKt.zeroLenBadDst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.zeroLenBadDst.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadDst([I[I)V" _root_.spec.JdkArraycopyBadKt.zeroLenBadDst [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" _root_.spec.JdkArraycopyBadKt.zeroLenBadSrc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" _root_.spec.JdkArraycopyBadKt.zeroLenBadSrc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.zeroLenBadSrc.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBadSrc([I[I)V" _root_.spec.JdkArraycopyBadKt.zeroLenBadSrc [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" _root_.spec.JdkArraycopyBadKt.zeroLenBeyond _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" _root_.spec.JdkArraycopyBadKt.zeroLenBeyond _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopyBadKt.zeroLenBeyond.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopyBadKt#zeroLenBeyond([J[J)V" _root_.spec.JdkArraycopyBadKt.zeroLenBeyond [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
