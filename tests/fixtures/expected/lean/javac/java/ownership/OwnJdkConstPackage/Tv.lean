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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Mixer#mix(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Mixer#mix(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Mixer#mix(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.Mixer#mix(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.Mixer#mix(I)I" "ownership.Mixer#mix(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.Mixer#mix(I)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.Mixer#mix(I)I" "ownership.Mixer#mix(I)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:ownership.Mixer#mix(I)I:0" ["java.lang.Math#abs(I)I", "java.lang.Math#max(II)I", "ownership.Mixer#mix(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.Mixer#mix(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") "ownership.Mixer#mix(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Mixer#mix(I)I") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Mixer#mix(I)I" (achates_tv_active% "active:ownership.Mixer#mix(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Mixer#mix(I)I" (achates_tv_active% "active:ownership.Mixer#mix(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.Mixer#mix(I)I"

achates_tv_read_leaf "read:ownership.Mixer#mix(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.Tables" "M" (.arr (.arr .I))), (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.Mixer#mix(I)I:0") 0

achates_tv_order_key (achates_tv_read% "read:ownership.Mixer#mix(I)I:0") 1

achates_tv_order_merge (achates_tv_read% "read:ownership.Mixer#mix(I)I:0") 0 2

achates_tv_order (achates_tv_read% "read:ownership.Mixer#mix(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.Mixer#mix(I)I" "ownership.Mixer#mix(I)I" (_root_.Sem.FieldKey.mk "ownership.Tables" "M" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.Mixer#mix(I)I:0") (_root_.Sem.FieldKey.mk "ownership.Tables" "M" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.Tables" "M" (.arr (.arr .I)))

achates_tv_read_origin _root_.Ir.doc "ownership.Mixer#mix(I)I" "ownership.Mixer#mix(I)I" (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.Mixer#mix(I)I:0") (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.Mixer#mix(I)I" (achates_tv_read% "read:ownership.Mixer#mix(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.Mixer#mix(I)I" (achates_tv_record% _root_.Ir.doc "ownership.Mixer#mix(I)I") (achates_tv_read% "read:ownership.Mixer#mix(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.Mixer#mix(I)I" (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") (achates_tv_read% "read:ownership.Mixer#mix(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.Mixer#mix(I)I" (achates_tv_read% "read:ownership.Mixer#mix(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.Mixer#mix(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "ownership.Mixer#mix(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") "ownership.Mixer#mix(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Mixer#mix(I)I:0") "ownership.Mixer#mix(I)I"

achates_tv_words _root_.Ir.doc "ownership.Mixer#mix(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" "ownership.OwnJdkConstPackage#load([I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackage#load([I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "ownership.OwnJdkConstPackage#load([I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackage#load([I)V:0" [(_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#load([I)V:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" "ownership.OwnJdkConstPackage#load([I)V" (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#load([I)V:0") (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" (achates_tv_read% "read:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V") (achates_tv_read% "read:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") (achates_tv_read% "read:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" (achates_tv_read% "read:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#load([I)V:0") "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" "ownership.OwnJdkConstPackage#scaled(I)[I" "java.lang.Math#max(II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" "ownership.OwnJdkConstPackage#scaled(I)[I" "java.lang.Math#min(II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" "ownership.OwnJdkConstPackage#scaled(I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackage#scaled(I)[I:0" ["java.lang.Math#max(II)I", "java.lang.Math#min(II)I", "java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkConstPackage#scaled(I)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") 3

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "java.lang.Math#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "java.lang.Math#min(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackage#scaled(I)[I:0" [(_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#scaled(I)[I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" "ownership.OwnJdkConstPackage#scaled(I)[I" (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#scaled(I)[I:0") (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" (achates_tv_read% "read:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I") (achates_tv_read% "read:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" (achates_tv_read% "read:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(II)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#scaled(I)[I:0") "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" "ownership.OwnJdkConstPackage#score(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" "ownership.OwnJdkConstPackage#score(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackage#score(I)I:0" ["java.lang.Integer#bitCount(I)I", "java.lang.Math#abs(I)I", "ownership.OwnJdkConstPackage#score(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackage#score(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#score(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" "ownership.OwnJdkConstPackage#score(I)I" (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#score(I)I:0") (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I") (achates_tv_read% "read:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#score(I)I:0") "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" "ownership.OwnJdkConstPackage#viaHelper(I)I" "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" "ownership.Mixer#mix(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" "ownership.OwnJdkConstPackage#viaHelper(I)I" "ownership.Mixer#mix(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" "ownership.Mixer#mix(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" "ownership.Mixer#mix(I)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0" ["java.lang.Integer#numberOfTrailingZeros(I)I", "java.lang.Math#abs(I)I", "java.lang.Math#max(II)I", "ownership.Mixer#mix(I)I", "ownership.OwnJdkConstPackage#viaHelper(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 3

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 0 8

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "ownership.Mixer#mix(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Mixer#mix(I)I") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.Tables" "M" (.arr (.arr .I))), (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 0

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 1

achates_tv_order_merge (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0") 0 2

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" "ownership.Mixer#mix(I)I" (_root_.Sem.FieldKey.mk "ownership.Tables" "M" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0") (_root_.Sem.FieldKey.mk "ownership.Tables" "M" (.arr (.arr .I)))

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" "ownership.Mixer#mix(I)I" (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0") (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" (achates_tv_record% _root_.Ir.doc "ownership.Mixer#mix(I)I") (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I") (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" (achates_tv_read% "read:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "java.lang.Integer#numberOfTrailingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "ownership.Mixer#mix(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#viaHelper(I)I:0") "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" "ownership.OwnJdkConstPackage#window([II)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackage#window([II)I:0" ["java.lang.Math#min(II)I", "ownership.OwnJdkConstPackage#window([II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_read_leaf "read:ownership.OwnJdkConstPackage#window([II)I:0" [(_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#window([II)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" "ownership.OwnJdkConstPackage#window([II)I" (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkConstPackage#window([II)I:0") (_root_.Sem.FieldKey.mk "ownership.Tables" "W" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" (achates_tv_read% "read:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I") (achates_tv_read% "read:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") (achates_tv_read% "read:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" (achates_tv_read% "read:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#window([II)I:0") "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" "ownership.OwnJdkConstPackage#wipe([II)V" "java.lang.Math#abs(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" "ownership.OwnJdkConstPackage#wipe([II)V" "java.lang.Math#min(II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" "ownership.OwnJdkConstPackage#wipe([II)V" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:ownership.OwnJdkConstPackage#wipe([II)V:0" ["java.lang.Math#abs(I)I", "java.lang.Math#min(II)I", "java.util.Arrays#fill([II)V", "ownership.OwnJdkConstPackage#wipe([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") 3

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "java.lang.Math#min(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkConstPackage#wipe([II)V:0") "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnJdkConstPackage.scaled.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnJdkConstPackage.scaled.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnJdkConstPackage.scaled.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnJdkConstPackage.window.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnJdkConstPackage.window.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnJdkConstPackage.window.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.Mixer#mix(I)I" _root_.ownership.Mixer.mix

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" _root_.ownership.OwnJdkConstPackage.load

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" _root_.ownership.OwnJdkConstPackage.scaled

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" _root_.ownership.OwnJdkConstPackage.score

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" _root_.ownership.OwnJdkConstPackage.viaHelper

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" _root_.ownership.OwnJdkConstPackage.window

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" _root_.ownership.OwnJdkConstPackage.wipe

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Mixer#mix(I)I" _root_.ownership.Mixer.mix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Mixer#mix(I)I" _root_.ownership.Mixer.mix _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Mixer#mix(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iand,op.ishr,op.ixor,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.Mixer.mix.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Mixer#mix(I)I" _root_.ownership.Mixer.mix [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#load([I)V" _root_.ownership.OwnJdkConstPackage.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#load([I)V" _root_.ownership.OwnJdkConstPackage.load _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackage#load([I)V"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,place.static,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnJdkConstPackage.load.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackage#load([I)V" _root_.ownership.OwnJdkConstPackage.load [0] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#scaled(I)[I" _root_.ownership.OwnJdkConstPackage.scaled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#scaled(I)[I" _root_.ownership.OwnJdkConstPackage.scaled _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackage#scaled(I)[I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkConstPackage.scaled.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackage#scaled(I)[I" _root_.ownership.OwnJdkConstPackage.scaled [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#score(I)I" _root_.ownership.OwnJdkConstPackage.score _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#score(I)I" _root_.ownership.OwnJdkConstPackage.score _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackage#score(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.iand,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkConstPackage.score.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackage#score(I)I" _root_.ownership.OwnJdkConstPackage.score [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#viaHelper(I)I" _root_.ownership.OwnJdkConstPackage.viaHelper _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#viaHelper(I)I" _root_.ownership.OwnJdkConstPackage.viaHelper _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackage#viaHelper(I)I"
-- tv-kinds: call.jdk,call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnJdkConstPackage.viaHelper.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackage#viaHelper(I)I" _root_.ownership.OwnJdkConstPackage.viaHelper [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#window([II)I" _root_.ownership.OwnJdkConstPackage.window _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#window([II)I" _root_.ownership.OwnJdkConstPackage.window _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackage#window([II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkConstPackage.window.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackage#window([II)I" _root_.ownership.OwnJdkConstPackage.window [] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#wipe([II)V" _root_.ownership.OwnJdkConstPackage.wipe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkConstPackage#wipe([II)V" _root_.ownership.OwnJdkConstPackage.wipe _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkConstPackage#wipe([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnJdkConstPackage.wipe.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkConstPackage#wipe([II)V" _root_.ownership.OwnJdkConstPackage.wipe [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
