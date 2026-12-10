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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#bitCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#min(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" "ownership.OwnJdkConstPackageKt#load([I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackageKt#load([I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnJdkConstPackageKt#load([I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackageKt#load([I)V:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#load([I)V:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" "ownership.OwnJdkConstPackageKt#load([I)V" (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#load([I)V:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#load([I)V:0") "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackageKt#mix(I)I:0" ["java.lang.Math#abs(I)I", "java.lang.Math#max(II)I", "ownership.OwnJdkConstPackageKt#mix(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackageKt#mix(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I))), (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0") 0

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0") 1

achates_tv_order_merge (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0") 0 2

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I)))

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#mix(I)I:0") "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" "ownership.OwnJdkConstPackageKt#scaled(I)[I" "java.lang.Math#max(II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" "ownership.OwnJdkConstPackageKt#scaled(I)[I" "java.lang.Math#min(II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" "ownership.OwnJdkConstPackageKt#scaled(I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0" ["java.lang.Math#max(II)I", "java.lang.Math#min(II)I", "java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkConstPackageKt#scaled(I)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") 3

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "java.lang.Math#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "java.lang.Math#min(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackageKt#scaled(I)[I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" "ownership.OwnJdkConstPackageKt#scaled(I)[I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(II)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#scaled(I)[I:0") "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" "ownership.OwnJdkConstPackageKt#score(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" "ownership.OwnJdkConstPackageKt#score(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackageKt#score(I)I:0" ["java.lang.Integer#bitCount(I)I", "java.lang.Math#abs(I)I", "ownership.OwnJdkConstPackageKt#score(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackageKt#score(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#score(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" "ownership.OwnJdkConstPackageKt#score(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#score(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#score(I)I:0") "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "java.lang.Math#abs(I)I", "java.lang.Math#max(II)I", "ownership.OwnJdkConstPackageKt#mix(I)I", "ownership.OwnJdkConstPackageKt#viaHelper(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 3

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 0 8

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I))), (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 0

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 1

achates_tv_order_merge (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") 0 2

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I)))

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" "ownership.OwnJdkConstPackageKt#mix(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "ownership.OwnJdkConstPackageKt#mix(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#viaHelper(I)I:0") "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" "ownership.OwnJdkConstPackageKt#window([II)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackageKt#window([II)I:0" ["java.lang.Math#min(II)I", "ownership.OwnJdkConstPackageKt#window([II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackageKt#window([II)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#window([II)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" "ownership.OwnJdkConstPackageKt#window([II)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#window([II)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkConstPackageKt" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" (achates_tv_read% "read:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#window([II)I:0") "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" "ownership.OwnJdkConstPackageKt#wipe([II)V" "java.lang.Math#abs(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" "ownership.OwnJdkConstPackageKt#wipe([II)V" "java.lang.Math#min(II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" "ownership.OwnJdkConstPackageKt#wipe([II)V" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0" ["java.lang.Math#abs(I)I", "java.lang.Math#min(II)I", "java.util.Arrays#fill([II)V", "ownership.OwnJdkConstPackageKt#wipe([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") 3

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "java.lang.Math#min(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackageKt#wipe([II)V:0") "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnJdkConstPackageKt.scaled.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnJdkConstPackageKt.scaled.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnJdkConstPackageKt.scaled.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnJdkConstPackageKt.window.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnJdkConstPackageKt.window.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnJdkConstPackageKt.window.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" _root_.ownership.OwnJdkConstPackageKt.load

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" _root_.ownership.OwnJdkConstPackageKt.mix

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" _root_.ownership.OwnJdkConstPackageKt.scaled

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" _root_.ownership.OwnJdkConstPackageKt.score

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" _root_.ownership.OwnJdkConstPackageKt.viaHelper

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" _root_.ownership.OwnJdkConstPackageKt.window

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" _root_.ownership.OwnJdkConstPackageKt.wipe

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#load([I)V" _root_.ownership.OwnJdkConstPackageKt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#load([I)V" _root_.ownership.OwnJdkConstPackageKt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackageKt#load([I)V"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,place.static,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnJdkConstPackageKt.load.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackageKt#load([I)V" _root_.ownership.OwnJdkConstPackageKt.load [0] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#mix(I)I" _root_.ownership.OwnJdkConstPackageKt.mix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#mix(I)I" _root_.ownership.OwnJdkConstPackageKt.mix _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackageKt#mix(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iand,op.ishr,op.ixor,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkConstPackageKt.mix.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackageKt#mix(I)I" _root_.ownership.OwnJdkConstPackageKt.mix [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#scaled(I)[I" _root_.ownership.OwnJdkConstPackageKt.scaled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#scaled(I)[I" _root_.ownership.OwnJdkConstPackageKt.scaled _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackageKt#scaled(I)[I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkConstPackageKt.scaled.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackageKt#scaled(I)[I" _root_.ownership.OwnJdkConstPackageKt.scaled [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#score(I)I" _root_.ownership.OwnJdkConstPackageKt.score _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#score(I)I" _root_.ownership.OwnJdkConstPackageKt.score _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackageKt#score(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.iand,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkConstPackageKt.score.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackageKt#score(I)I" _root_.ownership.OwnJdkConstPackageKt.score [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#viaHelper(I)I" _root_.ownership.OwnJdkConstPackageKt.viaHelper _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#viaHelper(I)I" _root_.ownership.OwnJdkConstPackageKt.viaHelper _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackageKt#viaHelper(I)I"
-- tv-kinds: call.jdk,call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnJdkConstPackageKt.viaHelper.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackageKt#viaHelper(I)I" _root_.ownership.OwnJdkConstPackageKt.viaHelper [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#window([II)I" _root_.ownership.OwnJdkConstPackageKt.window _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#window([II)I" _root_.ownership.OwnJdkConstPackageKt.window _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackageKt#window([II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkConstPackageKt.window.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackageKt#window([II)I" _root_.ownership.OwnJdkConstPackageKt.window [] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#wipe([II)V" _root_.ownership.OwnJdkConstPackageKt.wipe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackageKt#wipe([II)V" _root_.ownership.OwnJdkConstPackageKt.wipe _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackageKt#wipe([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnJdkConstPackageKt.wipe.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackageKt#wipe([II)V" _root_.ownership.OwnJdkConstPackageKt.wipe [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
