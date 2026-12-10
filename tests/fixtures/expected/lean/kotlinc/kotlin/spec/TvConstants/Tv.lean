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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvConstantsKt#big(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvConstantsKt#lookup(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvConstantsKt#scale(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvConstantsKt#tableAt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvConstantsKt#tableLen()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvConstantsKt#tableSum()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvConstantsKt#wideAt(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#big(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#lookup(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#scale(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableAt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableLen()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableSum()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#wideAt(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvConstantsKt#big(J)J"

achates_tv_active_leaf "active:spec.TvConstantsKt#big(J)J:0" ["spec.TvConstantsKt#big(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0") "spec.TvConstantsKt#big(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#big(J)J") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvConstantsKt#big(J)J" (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvConstantsKt#big(J)J" (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvConstantsKt#big(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvConstantsKt#big(J)J"

achates_tv_route_record _root_.Ir.doc "spec.TvConstantsKt#big(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0") "spec.TvConstantsKt#big(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#big(J)J:0") "spec.TvConstantsKt#big(J)J"

achates_tv_words _root_.Ir.doc "spec.TvConstantsKt#big(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I"

achates_tv_active_leaf "active:spec.TvConstantsKt#lookup(I)I:0" ["spec.TvConstantsKt#lookup(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0") "spec.TvConstantsKt#lookup(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I"

achates_tv_read_leaf "read:spec.TvConstantsKt#lookup(I)I:0" [(_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.TvConstantsKt#lookup(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" "spec.TvConstantsKt#lookup(I)I" (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.TvConstantsKt#lookup(I)I:0") (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" (achates_tv_read% "read:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I") (achates_tv_read% "read:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0") (achates_tv_read% "read:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" (achates_tv_read% "read:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0") "spec.TvConstantsKt#lookup(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#lookup(I)I:0") "spec.TvConstantsKt#lookup(I)I"

achates_tv_words _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvConstantsKt#scale(I)I"

achates_tv_active_leaf "active:spec.TvConstantsKt#scale(I)I:0" ["spec.TvConstantsKt#scale(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0") "spec.TvConstantsKt#scale(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#scale(I)I") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvConstantsKt#scale(I)I" (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvConstantsKt#scale(I)I" (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvConstantsKt#scale(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvConstantsKt#scale(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvConstantsKt#scale(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0") "spec.TvConstantsKt#scale(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#scale(I)I:0") "spec.TvConstantsKt#scale(I)I"

achates_tv_words _root_.Ir.doc "spec.TvConstantsKt#scale(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I"

achates_tv_active_leaf "active:spec.TvConstantsKt#tableAt(I)I:0" ["spec.TvConstantsKt#tableAt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0") "spec.TvConstantsKt#tableAt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I"

achates_tv_read_leaf "read:spec.TvConstantsKt#tableAt(I)I:0" [(_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.TvConstantsKt#tableAt(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" "spec.TvConstantsKt#tableAt(I)I" (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.TvConstantsKt#tableAt(I)I:0") (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" (achates_tv_read% "read:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I") (achates_tv_read% "read:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0") (achates_tv_read% "read:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" (achates_tv_read% "read:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0") "spec.TvConstantsKt#tableAt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableAt(I)I:0") "spec.TvConstantsKt#tableAt(I)I"

achates_tv_words _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvConstantsKt#tableLen()I"

achates_tv_active_leaf "active:spec.TvConstantsKt#tableLen()I:0" ["spec.TvConstantsKt#tableLen()I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0") "spec.TvConstantsKt#tableLen()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#tableLen()I") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0")

achates_tv_reads _root_.Ir.doc "spec.TvConstantsKt#tableLen()I"

achates_tv_read_leaf "read:spec.TvConstantsKt#tableLen()I:0" [(_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.TvConstantsKt#tableLen()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.TvConstantsKt#tableLen()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" "spec.TvConstantsKt#tableLen()I" (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.TvConstantsKt#tableLen()I:0") (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" (achates_tv_read% "read:spec.TvConstantsKt#tableLen()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#tableLen()I") (achates_tv_read% "read:spec.TvConstantsKt#tableLen()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0") (achates_tv_read% "read:spec.TvConstantsKt#tableLen()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" (achates_tv_read% "read:spec.TvConstantsKt#tableLen()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.TvConstantsKt#tableLen()I"

achates_tv_route_record _root_.Ir.doc "spec.TvConstantsKt#tableLen()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0") "spec.TvConstantsKt#tableLen()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableLen()I:0") "spec.TvConstantsKt#tableLen()I"

achates_tv_words _root_.Ir.doc "spec.TvConstantsKt#tableLen()I"

achates_tv_activation_root _root_.Ir.doc "spec.TvConstantsKt#tableSum()I"

achates_tv_active_leaf "active:spec.TvConstantsKt#tableSum()I:0" ["spec.TvConstantsKt#tableSum()I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0") "spec.TvConstantsKt#tableSum()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#tableSum()I") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0")

achates_tv_reads _root_.Ir.doc "spec.TvConstantsKt#tableSum()I"

achates_tv_read_leaf "read:spec.TvConstantsKt#tableSum()I:0" [(_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.TvConstantsKt#tableSum()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.TvConstantsKt#tableSum()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" "spec.TvConstantsKt#tableSum()I" (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.TvConstantsKt#tableSum()I:0") (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" (achates_tv_read% "read:spec.TvConstantsKt#tableSum()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#tableSum()I") (achates_tv_read% "read:spec.TvConstantsKt#tableSum()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0") (achates_tv_read% "read:spec.TvConstantsKt#tableSum()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" (achates_tv_read% "read:spec.TvConstantsKt#tableSum()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.TvConstantsKt#tableSum()I"

achates_tv_route_record _root_.Ir.doc "spec.TvConstantsKt#tableSum()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0") "spec.TvConstantsKt#tableSum()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#tableSum()I:0") "spec.TvConstantsKt#tableSum()I"

achates_tv_words _root_.Ir.doc "spec.TvConstantsKt#tableSum()I"

achates_tv_activation_root _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J"

achates_tv_active_leaf "active:spec.TvConstantsKt#wideAt(I)J:0" ["spec.TvConstantsKt#wideAt(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0") "spec.TvConstantsKt#wideAt(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J"

achates_tv_read_leaf "read:spec.TvConstantsKt#wideAt(I)J:0" [(_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "WIDE" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:spec.TvConstantsKt#wideAt(I)J:0") 0

achates_tv_order (achates_tv_read% "read:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_read_origin _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" "spec.TvConstantsKt#wideAt(I)J" (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "WIDE" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.TvConstantsKt#wideAt(I)J:0") (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "WIDE" (.arr .J))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.TvConstantsKt" "WIDE" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" (achates_tv_read% "read:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" (achates_tv_record% _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J") (achates_tv_read% "read:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0") (achates_tv_read% "read:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" (achates_tv_read% "read:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J"

achates_tv_route_record _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0") "spec.TvConstantsKt#wideAt(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvConstantsKt#wideAt(I)J:0") "spec.TvConstantsKt#wideAt(I)J"

achates_tv_words _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.lookup.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.tableSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvConstantsKt.tableSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvConstantsKt.tableSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvConstantsKt#big(J)J" _root_.spec.TvConstantsKt.big

achates_tv_scalar_entry _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" _root_.spec.TvConstantsKt.lookup

achates_tv_scalar_entry _root_.Ir.doc "spec.TvConstantsKt#scale(I)I" _root_.spec.TvConstantsKt.scale

achates_tv_scalar_entry _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" _root_.spec.TvConstantsKt.tableAt

achates_tv_scalar_entry _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" _root_.spec.TvConstantsKt.tableLen

achates_tv_scalar_entry _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" _root_.spec.TvConstantsKt.tableSum

achates_tv_scalar_entry _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" _root_.spec.TvConstantsKt.wideAt

-- tv-method: "spec.TvConstantsKt#big(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.TvConstantsKt.big.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvConstantsKt#big(J)J" _root_.spec.TvConstantsKt.big [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#lookup(I)I" _root_.spec.TvConstantsKt.lookup _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#lookup(I)I" _root_.spec.TvConstantsKt.lookup _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvConstantsKt#lookup(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmple,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvConstantsKt.lookup.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvConstantsKt#lookup(I)I" _root_.spec.TvConstantsKt.lookup [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvConstantsKt#scale(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvConstantsKt.scale.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvConstantsKt#scale(I)I" _root_.spec.TvConstantsKt.scale [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableAt(I)I" _root_.spec.TvConstantsKt.tableAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableAt(I)I" _root_.spec.TvConstantsKt.tableAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvConstantsKt#tableAt(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvConstantsKt.tableAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvConstantsKt#tableAt(I)I" _root_.spec.TvConstantsKt.tableAt [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableLen()I" _root_.spec.TvConstantsKt.tableLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableLen()I" _root_.spec.TvConstantsKt.tableLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvConstantsKt#tableLen()I"
-- tv-kinds: expr.alen,expr.load,place.local,place.static,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvConstantsKt.tableLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvConstantsKt#tableLen()I" _root_.spec.TvConstantsKt.tableLen [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableSum()I" _root_.spec.TvConstantsKt.tableSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#tableSum()I" _root_.spec.TvConstantsKt.tableSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvConstantsKt#tableSum()I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvConstantsKt.tableSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvConstantsKt#tableSum()I" _root_.spec.TvConstantsKt.tableSum [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#wideAt(I)J" _root_.spec.TvConstantsKt.wideAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvConstantsKt#wideAt(I)J" _root_.spec.TvConstantsKt.wideAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvConstantsKt#wideAt(I)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.TvConstantsKt.wideAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvConstantsKt#wideAt(I)J" _root_.spec.TvConstantsKt.wideAt [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
