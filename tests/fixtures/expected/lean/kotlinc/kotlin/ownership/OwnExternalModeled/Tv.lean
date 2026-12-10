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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#bitCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I" "ownership.OwnExternalModeledKt#absBits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I" "ownership.OwnExternalModeledKt#absBits(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:ownership.OwnExternalModeledKt#absBits(I)I:0" ["java.lang.Integer#bitCount(I)I", "java.lang.Math#abs(I)I", "ownership.OwnExternalModeledKt#absBits(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I" (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I" (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absBits(I)I:0") "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I" "ownership.OwnExternalModeledKt#absOf(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:ownership.OwnExternalModeledKt#absOf(I)I:0" ["java.lang.Math#abs(I)I", "ownership.OwnExternalModeledKt#absOf(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I" (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I" (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#absOf(I)I:0") "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I" "ownership.OwnExternalModeledKt#bits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_active_leaf "active:ownership.OwnExternalModeledKt#bits(I)I:0" ["java.lang.Integer#bitCount(I)I", "ownership.OwnExternalModeledKt#bits(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I" (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I" (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#bits(I)I:0") "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V" "ownership.OwnExternalModeledKt#copy([I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalModeledKt#copy([I[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalModeledKt#copy([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V" (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V" (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copy([I[II)V:0") "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalModeledKt#copyThenRead([I[II)I:0") "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I" _root_.ownership.OwnExternalModeledKt.absBits

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I" _root_.ownership.OwnExternalModeledKt.absOf

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I" _root_.ownership.OwnExternalModeledKt.bits

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V" _root_.ownership.OwnExternalModeledKt.copy

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" _root_.ownership.OwnExternalModeledKt.copyThenRead

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#absBits(I)I" _root_.ownership.OwnExternalModeledKt.absBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#absBits(I)I" _root_.ownership.OwnExternalModeledKt.absBits _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalModeledKt#absBits(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnExternalModeledKt.absBits.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalModeledKt#absBits(I)I" _root_.ownership.OwnExternalModeledKt.absBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#absOf(I)I" _root_.ownership.OwnExternalModeledKt.absOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#absOf(I)I" _root_.ownership.OwnExternalModeledKt.absOf _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalModeledKt#absOf(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnExternalModeledKt.absOf.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalModeledKt#absOf(I)I" _root_.ownership.OwnExternalModeledKt.absOf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#bits(I)I" _root_.ownership.OwnExternalModeledKt.bits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#bits(I)I" _root_.ownership.OwnExternalModeledKt.bits _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalModeledKt#bits(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnExternalModeledKt.bits.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalModeledKt#bits(I)I" _root_.ownership.OwnExternalModeledKt.bits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#copy([I[II)V" _root_.ownership.OwnExternalModeledKt.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#copy([I[II)V" _root_.ownership.OwnExternalModeledKt.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalModeledKt#copy([I[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalModeledKt.copy.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalModeledKt#copy([I[II)V" _root_.ownership.OwnExternalModeledKt.copy [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" _root_.ownership.OwnExternalModeledKt.copyThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" _root_.ownership.OwnExternalModeledKt.copyThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalModeledKt#copyThenRead([I[II)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalModeledKt.copyThenRead.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalModeledKt#copyThenRead([I[II)I" _root_.ownership.OwnExternalModeledKt.copyThenRead [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
