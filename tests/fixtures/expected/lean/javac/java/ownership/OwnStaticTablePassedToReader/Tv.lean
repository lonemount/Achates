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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0" ["ownership.OwnStaticTablePassedToReader#mix([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mix([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0" ["ownership.OwnStaticTablePassedToReader#mixM([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "M" (.arr (.arr .I)))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "M" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "M" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "M" (.arr (.arr .I)))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixM([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0" ["ownership.OwnStaticTablePassedToReader#mixT([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#mixT([I[I)I:0") "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" "ownership.OwnStaticTablePassedToReader#passClean([I)I" "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0" ["ownership.OwnStaticTablePassedToReader#mix([I[I)I", "ownership.OwnStaticTablePassedToReader#passClean([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" "ownership.OwnStaticTablePassedToReader#passClean([I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") "ownership.OwnStaticTablePassedToReader#mix([I[I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReader#passClean([I)I:0") "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mix

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mixM

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mixT

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" _root_.ownership.OwnStaticTablePassedToReader.passClean

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mix([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mix([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mix _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedToReader#mix([I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedToReader.mix.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mix([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mix [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mixM _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mixM _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedToReader#mixM([I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedToReader.mixM.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mixM [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mixT _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mixT _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedToReader#mixT([I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedToReader.mixT.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" _root_.ownership.OwnStaticTablePassedToReader.mixT [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#passClean([I)I" _root_.ownership.OwnStaticTablePassedToReader.passClean _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReader#passClean([I)I" _root_.ownership.OwnStaticTablePassedToReader.passClean _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedToReader#passClean([I)I"
-- tv-kinds: call.static,expr.load,place.local,place.static,stmt.assign,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedToReader.passClean.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedToReader#passClean([I)I" _root_.ownership.OwnStaticTablePassedToReader.passClean [0] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
