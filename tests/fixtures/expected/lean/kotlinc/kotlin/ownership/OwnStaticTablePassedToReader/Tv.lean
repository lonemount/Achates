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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0" ["ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0" ["ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "M" (.arr (.arr .I)))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "M" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "M" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "M" (.arr (.arr .I)))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0" ["ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_active_leaf "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0" ["ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I", "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_read_leaf "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0" [(_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") 0

achates_tv_order (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_read_origin _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") (_root_.Sem.FieldKey.mk "ownership.OwnStaticTablePassedToReaderKt" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" (achates_tv_record% _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_read_inventory _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" (achates_tv_read% "read:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_static_coverage _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnStaticTablePassedToReaderKt#passClean([I)I:0") "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mix

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mixM

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mixT

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.passClean

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mix _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedToReaderKt.mix.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mix([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mix [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mixM _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mixM _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedToReaderKt.mixM.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixM([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mixM [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mixT _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mixT _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedToReaderKt.mixT.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#mixT([I[I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.mixT [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.passClean _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.passClean _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I"
-- tv-kinds: call.static,expr.load,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnStaticTablePassedToReaderKt.passClean.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnStaticTablePassedToReaderKt#passClean([I)I" _root_.ownership.OwnStaticTablePassedToReaderKt.passClean [0] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
