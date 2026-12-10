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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#bitCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([JI)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JHolder#copyVToNew(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JHolder#crossFields(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JHolder#fillThenRead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JHolder#shiftW(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkObjects#copyChain([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkObjects#freshSelf(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkObjects#inSwitch([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkObjects#loopShift([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkObjects#recShift([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.JHolder"

achates_tv_class_position _root_.Ir.doc "review.JHolder"

achates_tv_word_vertex _root_.Ir.doc "review.JHolder"

achates_tv_word_class_closed _root_.Ir.doc "review.JHolder"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#copyVToNew(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#crossFields(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#fillThenRead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#shiftW(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#copyChain([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#freshSelf(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#inSwitch([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#loopShift([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#recShift([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JHolder#copyVToNew(I)V"

achates_tv_activation_edge _root_.Ir.doc "review.JHolder#copyVToNew(I)V" "java.util.Arrays#copyOf([JI)[J"

achates_tv_activation_reach _root_.Ir.doc "review.JHolder#copyVToNew(I)V" "review.JHolder#copyVToNew(I)V" "java.util.Arrays#copyOf([JI)[J"

achates_tv_active_leaf "active:review.JHolder#copyVToNew(I)V:0" ["java.util.Arrays#copyOf([JI)[J", "review.JHolder#copyVToNew(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([JI)[J"

achates_tv_reached_member (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_reached_member (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") "review.JHolder#copyVToNew(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JHolder#copyVToNew(I)V") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JHolder#copyVToNew(I)V" (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JHolder#copyVToNew(I)V" (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0")

achates_tv_reads _root_.Ir.doc "review.JHolder#copyVToNew(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.JHolder#copyVToNew(I)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([JI)[J"

achates_tv_route_record _root_.Ir.doc "review.JHolder#copyVToNew(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") "review.JHolder#copyVToNew(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#copyVToNew(I)V:0") "review.JHolder#copyVToNew(I)V"

achates_tv_words _root_.Ir.doc "review.JHolder#copyVToNew(I)V"

achates_tv_activation_root _root_.Ir.doc "review.JHolder#crossFields(I)V"

achates_tv_activation_edge _root_.Ir.doc "review.JHolder#crossFields(I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JHolder#crossFields(I)V" "review.JHolder#crossFields(I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JHolder#crossFields(I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JHolder#crossFields(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JHolder#crossFields(I)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") "review.JHolder#crossFields(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JHolder#crossFields(I)V") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JHolder#crossFields(I)V" (achates_tv_active% "active:review.JHolder#crossFields(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JHolder#crossFields(I)V" (achates_tv_active% "active:review.JHolder#crossFields(I)V:0")

achates_tv_reads _root_.Ir.doc "review.JHolder#crossFields(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.JHolder#crossFields(I)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "review.JHolder#crossFields(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") "review.JHolder#crossFields(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#crossFields(I)V:0") "review.JHolder#crossFields(I)V"

achates_tv_words _root_.Ir.doc "review.JHolder#crossFields(I)V"

achates_tv_activation_root _root_.Ir.doc "review.JHolder#fillThenRead(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.JHolder#fillThenRead(I)I" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JHolder#fillThenRead(I)I" "review.JHolder#fillThenRead(I)I" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JHolder#fillThenRead(I)I:0" ["java.util.Arrays#fill([II)V", "review.JHolder#fillThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") "review.JHolder#fillThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JHolder#fillThenRead(I)I") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JHolder#fillThenRead(I)I" (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JHolder#fillThenRead(I)I" (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "review.JHolder#fillThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.JHolder#fillThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([II)V"

achates_tv_route_record _root_.Ir.doc "review.JHolder#fillThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") "review.JHolder#fillThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#fillThenRead(I)I:0") "review.JHolder#fillThenRead(I)I"

achates_tv_words _root_.Ir.doc "review.JHolder#fillThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "review.JHolder#shiftW(I)V"

achates_tv_activation_edge _root_.Ir.doc "review.JHolder#shiftW(I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JHolder#shiftW(I)V" "review.JHolder#shiftW(I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JHolder#shiftW(I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JHolder#shiftW(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JHolder#shiftW(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") "review.JHolder#shiftW(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JHolder#shiftW(I)V") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JHolder#shiftW(I)V" (achates_tv_active% "active:review.JHolder#shiftW(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JHolder#shiftW(I)V" (achates_tv_active% "active:review.JHolder#shiftW(I)V:0")

achates_tv_reads _root_.Ir.doc "review.JHolder#shiftW(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.JHolder#shiftW(I)V"

achates_tv_route_record _root_.Ir.doc "review.JHolder#shiftW(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") "review.JHolder#shiftW(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JHolder#shiftW(I)V:0") "review.JHolder#shiftW(I)V"

achates_tv_words _root_.Ir.doc "review.JHolder#shiftW(I)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkObjects#copyChain([I)[I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#copyChain([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#copyChain([I)[I" "review.JdkObjects#copyChain([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#copyChain([I)[I" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#copyChain([I)[I" "review.JdkObjects#copyChain([I)[I" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkObjects#copyChain([I)[I:0" ["java.util.Arrays#copyOf([II)[I", "java.util.Arrays#fill([II)V", "review.JdkObjects#copyChain([I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") "review.JdkObjects#copyChain([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkObjects#copyChain([I)[I") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkObjects#copyChain([I)[I" (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkObjects#copyChain([I)[I" (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0")

achates_tv_reads _root_.Ir.doc "review.JdkObjects#copyChain([I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkObjects#copyChain([I)[I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "review.JdkObjects#copyChain([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") "review.JdkObjects#copyChain([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#copyChain([I)[I:0") "review.JdkObjects#copyChain([I)[I"

achates_tv_words _root_.Ir.doc "review.JdkObjects#copyChain([I)[I"

achates_tv_activation_root _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I" "review.JdkObjects#freshSelf(I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkObjects#freshSelf(I)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkObjects#freshSelf(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") "review.JdkObjects#freshSelf(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I" (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I" (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I"

achates_tv_route_record _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") "review.JdkObjects#freshSelf(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#freshSelf(I)[I:0") "review.JdkObjects#freshSelf(I)[I"

achates_tv_words _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.JdkObjects#inSwitch([II)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "review.JdkObjects#inSwitch([II)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "review.JdkObjects#inSwitch([II)I" "java.lang.Math#max(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "review.JdkObjects#inSwitch([II)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "review.JdkObjects#inSwitch([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" "review.JdkObjects#inSwitch([II)I" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkObjects#inSwitch([II)I:0" ["java.lang.Integer#bitCount(I)I", "java.lang.Math#max(II)I", "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "java.util.Arrays#copyOf([II)[I", "java.util.Arrays#fill([II)V", "review.JdkObjects#inSwitch([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 2

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 3

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 4

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 5

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") 0 8

achates_tv_order (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "review.JdkObjects#inSwitch([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkObjects#inSwitch([II)I") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkObjects#inSwitch([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkObjects#inSwitch([II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "review.JdkObjects#inSwitch([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "review.JdkObjects#inSwitch([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#inSwitch([II)I:0") "review.JdkObjects#inSwitch([II)I"

achates_tv_words _root_.Ir.doc "review.JdkObjects#inSwitch([II)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkObjects#loopShift([II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#loopShift([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#loopShift([II)V" "review.JdkObjects#loopShift([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkObjects#loopShift([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkObjects#loopShift([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") "review.JdkObjects#loopShift([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkObjects#loopShift([II)V") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkObjects#loopShift([II)V" (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkObjects#loopShift([II)V" (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkObjects#loopShift([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkObjects#loopShift([II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkObjects#loopShift([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") "review.JdkObjects#loopShift([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#loopShift([II)V:0") "review.JdkObjects#loopShift([II)V"

achates_tv_words _root_.Ir.doc "review.JdkObjects#loopShift([II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkObjects#recShift([II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#recShift([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#recShift([II)V" "review.JdkObjects#recShift([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkObjects#recShift([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkObjects#recShift([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") "review.JdkObjects#recShift([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkObjects#recShift([II)V") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkObjects#recShift([II)V" (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkObjects#recShift([II)V" (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkObjects#recShift([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkObjects#recShift([II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkObjects#recShift([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") "review.JdkObjects#recShift([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#recShift([II)V:0") "review.JdkObjects#recShift([II)V"

achates_tv_words _root_.Ir.doc "review.JdkObjects#recShift([II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V" "review.JdkObjects#replaceRow([[I[II)V" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:review.JdkObjects#replaceRow([[I[II)V:0" ["java.util.Arrays#copyOf([II)[I", "review.JdkObjects#replaceRow([[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V" (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V" (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkObjects#replaceRow([[I[II)V:0") "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_words _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review.JHolder"

achates_tv_subclass_index _root_.Ir.doc "review.JHolder"

achates_tv_class_node_index _root_.Ir.doc "review.JHolder"

achates_tv_class_last _root_.Ir.doc "review.JHolder"

achates_tv_tree_root _root_.Ir.doc "review.JHolder"

achates_tv_class_fields _root_.Ir.doc "review.JHolder"

achates_tv_class_names _root_.Ir.doc "review.JHolder"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review.JHolder"

achates_tv_variant_selected _root_.Ir.doc "review.JHolder"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.JHolder"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.JHolder"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review.JHolder"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.JdkObjects.loopShift.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.JdkObjects.loopShift.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.JdkObjects.loopShift.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.JdkObjects.recShift "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.JdkObjects.recShift
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.JdkObjects.recShift

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.review.JdkObjects.recShift "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.JHolder#copyVToNew(I)V" _root_.review.JHolder.copyVToNew

achates_tv_scalar_entry _root_.Ir.doc "review.JHolder#crossFields(I)V" _root_.review.JHolder.crossFields

achates_tv_scalar_entry _root_.Ir.doc "review.JHolder#fillThenRead(I)I" _root_.review.JHolder.fillThenRead

achates_tv_scalar_entry _root_.Ir.doc "review.JHolder#shiftW(I)V" _root_.review.JHolder.shiftW

achates_tv_scalar_entry _root_.Ir.doc "review.JdkObjects#copyChain([I)[I" _root_.review.JdkObjects.copyChain

achates_tv_scalar_entry _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I" _root_.review.JdkObjects.freshSelf

achates_tv_scalar_entry _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" _root_.review.JdkObjects.inSwitch

achates_tv_scalar_entry _root_.Ir.doc "review.JdkObjects#loopShift([II)V" _root_.review.JdkObjects.loopShift

achates_tv_scalar_entry _root_.Ir.doc "review.JdkObjects#recShift([II)V" _root_.review.JdkObjects.recShift

achates_tv_scalar_entry _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V" _root_.review.JdkObjects.replaceRow

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#copyVToNew(I)V" _root_.review.JHolder.copyVToNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#copyVToNew(I)V" _root_.review.JHolder.copyVToNew _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JHolder#copyVToNew(I)V"
-- tv-kinds: call.jdk,expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.JHolder.copyVToNew.tv : _root_.Sem.tv _root_.Ir.doc "review.JHolder#copyVToNew(I)V" _root_.review.JHolder.copyVToNew [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#crossFields(I)V" _root_.review.JHolder.crossFields _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#crossFields(I)V" _root_.review.JHolder.crossFields _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JHolder#crossFields(I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.JHolder.crossFields.tv : _root_.Sem.tv _root_.Ir.doc "review.JHolder#crossFields(I)V" _root_.review.JHolder.crossFields [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#fillThenRead(I)I" _root_.review.JHolder.fillThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#fillThenRead(I)I" _root_.review.JHolder.fillThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JHolder#fillThenRead(I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.elem,place.field,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.JHolder.fillThenRead.tv : _root_.Sem.tv _root_.Ir.doc "review.JHolder#fillThenRead(I)I" _root_.review.JHolder.fillThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#shiftW(I)V" _root_.review.JHolder.shiftW _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JHolder#shiftW(I)V" _root_.review.JHolder.shiftW _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JHolder#shiftW(I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.JHolder.shiftW.tv : _root_.Sem.tv _root_.Ir.doc "review.JHolder#shiftW(I)V" _root_.review.JHolder.shiftW [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#copyChain([I)[I" _root_.review.JdkObjects.copyChain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#copyChain([I)[I" _root_.review.JdkObjects.copyChain _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkObjects#copyChain([I)[I"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.JdkObjects.copyChain.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkObjects#copyChain([I)[I" _root_.review.JdkObjects.copyChain [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#freshSelf(I)[I" _root_.review.JdkObjects.freshSelf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#freshSelf(I)[I" _root_.review.JdkObjects.freshSelf _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkObjects#freshSelf(I)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,expr.newarray,expr.unop,op.ineg,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.JdkObjects.freshSelf.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkObjects#freshSelf(I)[I" _root_.review.JdkObjects.freshSelf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#inSwitch([II)I" _root_.review.JdkObjects.inSwitch _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#inSwitch([II)I" _root_.review.JdkObjects.inSwitch _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkObjects#inSwitch([II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iand,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.switch,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkObjects.inSwitch.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkObjects#inSwitch([II)I" _root_.review.JdkObjects.inSwitch [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#loopShift([II)V" _root_.review.JdkObjects.loopShift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#loopShift([II)V" _root_.review.JdkObjects.loopShift _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkObjects#loopShift([II)V"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkObjects.loopShift.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkObjects#loopShift([II)V" _root_.review.JdkObjects.loopShift [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#recShift([II)V" _root_.review.JdkObjects.recShift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#recShift([II)V" _root_.review.JdkObjects.recShift _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkObjects#recShift([II)V"
-- tv-kinds: call.jdk,call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkObjects.recShift.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkObjects#recShift([II)V" _root_.review.JdkObjects.recShift [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#replaceRow([[I[II)V" _root_.review.JdkObjects.replaceRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkObjects#replaceRow([[I[II)V" _root_.review.JdkObjects.replaceRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkObjects#replaceRow([[I[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkObjects.replaceRow.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkObjects#replaceRow([[I[II)V" _root_.review.JdkObjects.replaceRow [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
