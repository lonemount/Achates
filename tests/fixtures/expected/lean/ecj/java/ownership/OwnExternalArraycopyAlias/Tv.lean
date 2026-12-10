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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" "ownership.OwnExternalArraycopyAlias#move([I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V", "ownership.OwnExternalArraycopyAlias#move([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V:0") "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I" "ownership.OwnExternalArraycopyAlias#freshRead(II)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#freshRead(II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshRead(II)I:0") "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#freshShift(II)[I:0") "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V" "ownership.OwnExternalArraycopyAlias#move([I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#move([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#move([I[II)V:0") "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowLocal([[II)V:0") "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowShift([[II)V:0") "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#rowVar([[III)V:0") "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V" "ownership.OwnExternalArraycopyAlias#samePos([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#samePos([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#samePos([II)V:0") "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftDown([II)V:0") "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnExternalArraycopyAlias#shiftUp([II)V:0") "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" _root_.ownership.OwnExternalArraycopyAlias.callDisjoint

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I" _root_.ownership.OwnExternalArraycopyAlias.freshRead

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" _root_.ownership.OwnExternalArraycopyAlias.freshShift

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V" _root_.ownership.OwnExternalArraycopyAlias.move

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" _root_.ownership.OwnExternalArraycopyAlias.rowLocal

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" _root_.ownership.OwnExternalArraycopyAlias.rowShift

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" _root_.ownership.OwnExternalArraycopyAlias.rowVar

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V" _root_.ownership.OwnExternalArraycopyAlias.samePos

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" _root_.ownership.OwnExternalArraycopyAlias.shiftDown

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" _root_.ownership.OwnExternalArraycopyAlias.shiftUp

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#move([I[II)V" _root_.ownership.OwnExternalArraycopyAlias.move _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#move([I[II)V" _root_.ownership.OwnExternalArraycopyAlias.move _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#move([I[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.move.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#move([I[II)V" _root_.ownership.OwnExternalArraycopyAlias.move [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" _root_.ownership.OwnExternalArraycopyAlias.callDisjoint _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" _root_.ownership.OwnExternalArraycopyAlias.callDisjoint _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.callDisjoint.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#callDisjoint([I[II)V" _root_.ownership.OwnExternalArraycopyAlias.callDisjoint [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnExternalArraycopyAlias#callTwoRows([[II)V"
-- tv-kinds: call.overlap,call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: no

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#freshRead(II)I" _root_.ownership.OwnExternalArraycopyAlias.freshRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#freshRead(II)I" _root_.ownership.OwnExternalArraycopyAlias.freshRead _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#freshRead(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.freshRead.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshRead(II)I" _root_.ownership.OwnExternalArraycopyAlias.freshRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" _root_.ownership.OwnExternalArraycopyAlias.freshShift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" _root_.ownership.OwnExternalArraycopyAlias.freshShift _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#freshShift(II)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.freshShift.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#freshShift(II)[I" _root_.ownership.OwnExternalArraycopyAlias.freshShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" _root_.ownership.OwnExternalArraycopyAlias.rowLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" _root_.ownership.OwnExternalArraycopyAlias.rowLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.rowLocal.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowLocal([[II)V" _root_.ownership.OwnExternalArraycopyAlias.rowLocal [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" _root_.ownership.OwnExternalArraycopyAlias.rowShift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" _root_.ownership.OwnExternalArraycopyAlias.rowShift _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#rowShift([[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.rowShift.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowShift([[II)V" _root_.ownership.OwnExternalArraycopyAlias.rowShift [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" _root_.ownership.OwnExternalArraycopyAlias.rowVar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" _root_.ownership.OwnExternalArraycopyAlias.rowVar _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#rowVar([[III)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.rowVar.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#rowVar([[III)V" _root_.ownership.OwnExternalArraycopyAlias.rowVar [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#samePos([II)V" _root_.ownership.OwnExternalArraycopyAlias.samePos _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#samePos([II)V" _root_.ownership.OwnExternalArraycopyAlias.samePos _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#samePos([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.samePos.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#samePos([II)V" _root_.ownership.OwnExternalArraycopyAlias.samePos [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" _root_.ownership.OwnExternalArraycopyAlias.shiftDown _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" _root_.ownership.OwnExternalArraycopyAlias.shiftDown _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#shiftDown([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.shiftDown.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftDown([II)V" _root_.ownership.OwnExternalArraycopyAlias.shiftDown [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" _root_.ownership.OwnExternalArraycopyAlias.shiftUp _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" _root_.ownership.OwnExternalArraycopyAlias.shiftUp _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnExternalArraycopyAlias#shiftUp([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnExternalArraycopyAlias.shiftUp.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnExternalArraycopyAlias#shiftUp([II)V" _root_.ownership.OwnExternalArraycopyAlias.shiftUp [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
