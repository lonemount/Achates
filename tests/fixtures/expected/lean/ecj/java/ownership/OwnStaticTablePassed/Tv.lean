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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassed#fill([II)V:0" ["ownership.OwnStaticTablePassed#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0") "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V" (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V" (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0") "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#fill([II)V:0") "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" "ownership.OwnStaticTablePassed#passRead()I" "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassed#passRead()I:0" ["ownership.OwnStaticTablePassed#passRead()I", "ownership.OwnStaticTablePassed#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassed#passRead()I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRead()I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" "ownership.OwnStaticTablePassed#passRead()I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRead()I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "T" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRead()I:0") "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" "ownership.OwnStaticTablePassed#passRow(I)I" "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassed#passRow(I)I:0" ["ownership.OwnStaticTablePassed#passRow(I)I", "ownership.OwnStaticTablePassed#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassed#passRow(I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "M" (.arr (.arr .I)))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRow(I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" "ownership.OwnStaticTablePassed#passRow(I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "M" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRow(I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "M" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "M" (.arr (.arr .I)))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passRow(I)I:0") "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" "ownership.OwnStaticTablePassed#passScaled()I" "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" "ownership.OwnStaticTablePassed#scaled([I)I" "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassed#passScaled()I:0" ["ownership.OwnStaticTablePassed#passScaled()I", "ownership.OwnStaticTablePassed#scaled([I)I", "ownership.OwnStaticTablePassed#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassed#passScaled()I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "K" .I), (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0") 0

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0") 1

achates_tv_order_merge (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0") 0 2

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" "ownership.OwnStaticTablePassed#scaled([I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "K" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "K" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "K" .I)

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" "ownership.OwnStaticTablePassed#passScaled()I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" (achates_tv_read% "read:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#passScaled()I:0") "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" "ownership.OwnStaticTablePassed#scaled([I)I" "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassed#scaled([I)I:0" ["ownership.OwnStaticTablePassed#scaled([I)I", "ownership.OwnStaticTablePassed#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassed#scaled([I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "K" .I)]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#scaled([I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" "ownership.OwnStaticTablePassed#scaled([I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "K" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassed#scaled([I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassed" "K" .I)

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#scaled([I)I:0") "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassed#sumOf([I)I:0" ["ownership.OwnStaticTablePassed#sumOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassed#sumOf([I)I:0") "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticTablePassed.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnStaticTablePassed.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticTablePassed.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticTablePassed.sumOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnStaticTablePassed.sumOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnStaticTablePassed.sumOf.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V" _root_.ownership.OwnStaticTablePassed.fill

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" _root_.ownership.OwnStaticTablePassed.passRead

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" _root_.ownership.OwnStaticTablePassed.passRow

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" _root_.ownership.OwnStaticTablePassed.passScaled

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" _root_.ownership.OwnStaticTablePassed.scaled

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I" _root_.ownership.OwnStaticTablePassed.sumOf

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#fill([II)V" _root_.ownership.OwnStaticTablePassed.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#fill([II)V" _root_.ownership.OwnStaticTablePassed.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassed#fill([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassed.fill.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassed#fill([II)V" _root_.ownership.OwnStaticTablePassed.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#sumOf([I)I" _root_.ownership.OwnStaticTablePassed.sumOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#sumOf([I)I" _root_.ownership.OwnStaticTablePassed.sumOf _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassed#sumOf([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassed.sumOf.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassed#sumOf([I)I" _root_.ownership.OwnStaticTablePassed.sumOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passRead()I" _root_.ownership.OwnStaticTablePassed.passRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passRead()I" _root_.ownership.OwnStaticTablePassed.passRead _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassed#passRead()I"
-- tv-kinds: call.static,expr.load,place.local,place.static,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassed.passRead.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassed#passRead()I" _root_.ownership.OwnStaticTablePassed.passRead [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passRow(I)I" _root_.ownership.OwnStaticTablePassed.passRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passRow(I)I" _root_.ownership.OwnStaticTablePassed.passRow _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassed#passRow(I)I"
-- tv-kinds: call.static,expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassed.passRow.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassed#passRow(I)I" _root_.ownership.OwnStaticTablePassed.passRow [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#scaled([I)I" _root_.ownership.OwnStaticTablePassed.scaled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#scaled([I)I" _root_.ownership.OwnStaticTablePassed.scaled _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassed#scaled([I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.imul,place.local,place.static,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassed.scaled.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassed#scaled([I)I" _root_.ownership.OwnStaticTablePassed.scaled [] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passScaled()I" _root_.ownership.OwnStaticTablePassed.passScaled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassed#passScaled()I" _root_.ownership.OwnStaticTablePassed.passScaled _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassed#passScaled()I"
-- tv-kinds: call.static,expr.load,place.local,place.static,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnStaticTablePassed.passScaled.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassed#passScaled()I" _root_.ownership.OwnStaticTablePassed.passScaled [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
