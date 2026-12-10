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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedKt#fill([II)V:0" ["ownership.OwnStaticTablePassedKt#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0") "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0") "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#fill([II)V:0") "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" "ownership.OwnStaticTablePassedKt#passRead()I" "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedKt#passRead()I:0" ["ownership.OwnStaticTablePassedKt#passRead()I", "ownership.OwnStaticTablePassedKt#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedKt#passRead()I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRead()I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" "ownership.OwnStaticTablePassedKt#passRead()I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRead()I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "T" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRead()I:0") "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" "ownership.OwnStaticTablePassedKt#passRow(I)I" "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0" ["ownership.OwnStaticTablePassedKt#passRow(I)I", "ownership.OwnStaticTablePassedKt#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "M" (.arr (.arr .I)))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" "ownership.OwnStaticTablePassedKt#passRow(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "M" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "M" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "M" (.arr (.arr .I)))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passRow(I)I:0") "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" "ownership.OwnStaticTablePassedKt#passScaled()I" "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" "ownership.OwnStaticTablePassedKt#scaled([I)I" "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedKt#passScaled()I:0" ["ownership.OwnStaticTablePassedKt#passScaled()I", "ownership.OwnStaticTablePassedKt#scaled([I)I", "ownership.OwnStaticTablePassedKt#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedKt#passScaled()I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "K" .I), (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0") 0

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0") 1

achates_tv_order_merge (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0") 0 2

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" "ownership.OwnStaticTablePassedKt#scaled([I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "K" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "K" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "K" .I)

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" "ownership.OwnStaticTablePassedKt#passScaled()I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#passScaled()I:0") "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" "ownership.OwnStaticTablePassedKt#scaled([I)I" "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0" ["ownership.OwnStaticTablePassedKt#scaled([I)I", "ownership.OwnStaticTablePassedKt#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "K" .I)]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" "ownership.OwnStaticTablePassedKt#scaled([I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "K" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedKt" "K" .I)

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#scaled([I)I:0") "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0" ["ownership.OwnStaticTablePassedKt#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedKt#sumOf([I)I:0") "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticTablePassedKt.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnStaticTablePassedKt.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticTablePassedKt.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticTablePassedKt.sumOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnStaticTablePassedKt.sumOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticTablePassedKt.sumOf.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V" _root_.ownership.OwnStaticTablePassedKt.fill

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" _root_.ownership.OwnStaticTablePassedKt.passRead

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" _root_.ownership.OwnStaticTablePassedKt.passRow

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" _root_.ownership.OwnStaticTablePassedKt.passScaled

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" _root_.ownership.OwnStaticTablePassedKt.scaled

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I" _root_.ownership.OwnStaticTablePassedKt.sumOf

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#fill([II)V" _root_.ownership.OwnStaticTablePassedKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#fill([II)V" _root_.ownership.OwnStaticTablePassedKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedKt#fill([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedKt#fill([II)V" _root_.ownership.OwnStaticTablePassedKt.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#sumOf([I)I" _root_.ownership.OwnStaticTablePassedKt.sumOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#sumOf([I)I" _root_.ownership.OwnStaticTablePassedKt.sumOf _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedKt#sumOf([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedKt.sumOf.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedKt#sumOf([I)I" _root_.ownership.OwnStaticTablePassedKt.sumOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passRead()I" _root_.ownership.OwnStaticTablePassedKt.passRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passRead()I" _root_.ownership.OwnStaticTablePassedKt.passRead _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedKt#passRead()I"
-- tv-kinds: call.static,expr.load,place.local,place.static,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedKt.passRead.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRead()I" _root_.ownership.OwnStaticTablePassedKt.passRead [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passRow(I)I" _root_.ownership.OwnStaticTablePassedKt.passRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passRow(I)I" _root_.ownership.OwnStaticTablePassedKt.passRow _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedKt#passRow(I)I"
-- tv-kinds: call.static,expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedKt.passRow.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passRow(I)I" _root_.ownership.OwnStaticTablePassedKt.passRow [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#scaled([I)I" _root_.ownership.OwnStaticTablePassedKt.scaled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#scaled([I)I" _root_.ownership.OwnStaticTablePassedKt.scaled _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedKt#scaled([I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.imul,place.local,place.static,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedKt.scaled.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedKt#scaled([I)I" _root_.ownership.OwnStaticTablePassedKt.scaled [] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passScaled()I" _root_.ownership.OwnStaticTablePassedKt.passScaled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedKt#passScaled()I" _root_.ownership.OwnStaticTablePassedKt.passScaled _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedKt#passScaled()I"
-- tv-kinds: call.static,expr.load,place.local,place.static,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedKt.passScaled.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedKt#passScaled()I" _root_.ownership.OwnStaticTablePassedKt.passScaled [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
