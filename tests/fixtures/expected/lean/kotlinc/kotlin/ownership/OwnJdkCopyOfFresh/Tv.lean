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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#dropped(I)I:0") "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I:0") "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" "ownership.OwnJdkCopyOfFreshKt#independent(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFreshKt#independent(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" "ownership.OwnJdkCopyOfFreshKt#independent(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#independent(I)I:0") "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#sameLength(I)I:0") "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I:0") "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "GRID" (.arr (.arr .I)))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "GRID" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "GRID" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "GRID" (.arr (.arr .I)))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I:0") "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_read_leaf "read:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" (achates_tv_read% "read:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I:0") "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.dropped

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" _root_.ownership.OwnJdkCopyOfFreshKt.emptyCopy

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.independent

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.sameLength

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" _root_.ownership.OwnJdkCopyOfFreshKt.snapshot

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" _root_.ownership.OwnJdkCopyOfFreshKt.snapshotRow

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.twoCopies

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.dropped _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.dropped _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFreshKt#dropped(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,place.static,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFreshKt.dropped.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#dropped(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.dropped [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" _root_.ownership.OwnJdkCopyOfFreshKt.emptyCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" _root_.ownership.OwnJdkCopyOfFreshKt.emptyCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFreshKt.emptyCopy.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I" _root_.ownership.OwnJdkCopyOfFreshKt.emptyCopy [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#independent(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.independent _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#independent(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.independent _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFreshKt#independent(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFreshKt.independent.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#independent(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.independent [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.sameLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.sameLength _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFreshKt.sameLength.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.sameLength [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" _root_.ownership.OwnJdkCopyOfFreshKt.snapshot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" _root_.ownership.OwnJdkCopyOfFreshKt.snapshot _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I"
-- tv-kinds: call.jdk,expr.load,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFreshKt.snapshot.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I" _root_.ownership.OwnJdkCopyOfFreshKt.snapshot [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" _root_.ownership.OwnJdkCopyOfFreshKt.snapshotRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" _root_.ownership.OwnJdkCopyOfFreshKt.snapshotRow _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I"
-- tv-kinds: call.jdk,expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFreshKt.snapshotRow.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I" _root_.ownership.OwnJdkCopyOfFreshKt.snapshotRow [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.twoCopies _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.twoCopies _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnJdkCopyOfFreshKt.twoCopies.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I" _root_.ownership.OwnJdkCopyOfFreshKt.twoCopies [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
