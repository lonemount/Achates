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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" "ownership.OwnJdkCopyOfFresh#dropped(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFresh#dropped(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFresh#dropped(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" "ownership.OwnJdkCopyOfFresh#dropped(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#dropped(I)I:0") "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#emptyCopy()[I:0") "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" "ownership.OwnJdkCopyOfFresh#independent(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFresh#independent(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFresh#independent(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#independent(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" "ownership.OwnJdkCopyOfFresh#independent(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#independent(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#independent(I)I:0") "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" "ownership.OwnJdkCopyOfFresh#sameLength(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFresh#sameLength(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" "ownership.OwnJdkCopyOfFresh#sameLength(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#sameLength(I)I:0") "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshot(I)[I:0") "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "GRID" (.arr (.arr .I)))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "GRID" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "GRID" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "GRID" (.arr (.arr .I)))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I:0") "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFresh#twoCopies(I)I:0") "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" _root_.ownership.OwnJdkCopyOfFresh.dropped

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" _root_.ownership.OwnJdkCopyOfFresh.emptyCopy

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" _root_.ownership.OwnJdkCopyOfFresh.independent

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" _root_.ownership.OwnJdkCopyOfFresh.sameLength

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" _root_.ownership.OwnJdkCopyOfFresh.snapshot

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" _root_.ownership.OwnJdkCopyOfFresh.snapshotRow

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" _root_.ownership.OwnJdkCopyOfFresh.twoCopies

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#dropped(I)I" _root_.ownership.OwnJdkCopyOfFresh.dropped _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#dropped(I)I" _root_.ownership.OwnJdkCopyOfFresh.dropped _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFresh#dropped(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,place.static,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFresh.dropped.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#dropped(I)I" _root_.ownership.OwnJdkCopyOfFresh.dropped [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" _root_.ownership.OwnJdkCopyOfFresh.emptyCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" _root_.ownership.OwnJdkCopyOfFresh.emptyCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFresh#emptyCopy()[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFresh.emptyCopy.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#emptyCopy()[I" _root_.ownership.OwnJdkCopyOfFresh.emptyCopy [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#independent(I)I" _root_.ownership.OwnJdkCopyOfFresh.independent _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#independent(I)I" _root_.ownership.OwnJdkCopyOfFresh.independent _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFresh#independent(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFresh.independent.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#independent(I)I" _root_.ownership.OwnJdkCopyOfFresh.independent [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#sameLength(I)I" _root_.ownership.OwnJdkCopyOfFresh.sameLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#sameLength(I)I" _root_.ownership.OwnJdkCopyOfFresh.sameLength _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFresh#sameLength(I)I"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFresh.sameLength.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#sameLength(I)I" _root_.ownership.OwnJdkCopyOfFresh.sameLength [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" _root_.ownership.OwnJdkCopyOfFresh.snapshot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" _root_.ownership.OwnJdkCopyOfFresh.snapshot _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFresh#snapshot(I)[I"
-- tv-kinds: call.jdk,expr.load,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFresh.snapshot.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshot(I)[I" _root_.ownership.OwnJdkCopyOfFresh.snapshot [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" _root_.ownership.OwnJdkCopyOfFresh.snapshotRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" _root_.ownership.OwnJdkCopyOfFresh.snapshotRow _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I"
-- tv-kinds: call.jdk,expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFresh.snapshotRow.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I" _root_.ownership.OwnJdkCopyOfFresh.snapshotRow [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" _root_.ownership.OwnJdkCopyOfFresh.twoCopies _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" _root_.ownership.OwnJdkCopyOfFresh.twoCopies _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFresh#twoCopies(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFresh.twoCopies.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFresh#twoCopies(I)I" _root_.ownership.OwnJdkCopyOfFresh.twoCopies [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
