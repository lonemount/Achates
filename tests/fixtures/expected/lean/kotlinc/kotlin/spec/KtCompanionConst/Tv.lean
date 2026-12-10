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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#distance(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#pack(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#room(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#tableSum()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#distance(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#pack(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#room(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#tableSum()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#codeAt(I)I:0" ["spec.KtCompanionConstKt#codeAt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0") "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_read_leaf "read:spec.KtCompanionConstKt#codeAt(I)I:0" [(_root_.Sem.FieldKey.mk "spec.Registry" "CODES" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.KtCompanionConstKt#codeAt(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" "spec.KtCompanionConstKt#codeAt(I)I" (_root_.Sem.FieldKey.mk "spec.Registry" "CODES" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.KtCompanionConstKt#codeAt(I)I:0") (_root_.Sem.FieldKey.mk "spec.Registry" "CODES" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.Registry" "CODES" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" (achates_tv_read% "read:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I") (achates_tv_read% "read:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0") (achates_tv_read% "read:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" (achates_tv_read% "read:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0") "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#codeAt(I)I:0") "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#distance(J)J:0" ["spec.KtCompanionConstKt#distance(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0") "spec.KtCompanionConstKt#distance(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J" (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J" (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0") "spec.KtCompanionConstKt#distance(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#distance(J)J:0") "spec.KtCompanionConstKt#distance(J)J"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#flagged(I)I:0" ["spec.KtCompanionConstKt#flagged(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0") "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0") "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#flagged(I)I:0") "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#narrow(I)I:0" ["spec.KtCompanionConstKt#narrow(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0") "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0") "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#narrow(I)I:0") "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#pack(II)I:0" ["spec.KtCompanionConstKt#pack(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0") "spec.KtCompanionConstKt#pack(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I" (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I" (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0") "spec.KtCompanionConstKt#pack(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#pack(II)I:0") "spec.KtCompanionConstKt#pack(II)I"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#room(I)I:0" ["spec.KtCompanionConstKt#room(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0") "spec.KtCompanionConstKt#room(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0") "spec.KtCompanionConstKt#room(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#room(I)I:0") "spec.KtCompanionConstKt#room(I)I"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#rowAt(II)I:0" ["spec.KtCompanionConstKt#rowAt(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0") "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_read_leaf "read:spec.KtCompanionConstKt#rowAt(II)I:0" [(_root_.Sem.FieldKey.mk "spec.Limits" "ROWS" (.arr (.arr .I)))]

achates_tv_order_key (achates_tv_read% "read:spec.KtCompanionConstKt#rowAt(II)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" "spec.KtCompanionConstKt#rowAt(II)I" (_root_.Sem.FieldKey.mk "spec.Limits" "ROWS" (.arr (.arr .I)))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.KtCompanionConstKt#rowAt(II)I:0") (_root_.Sem.FieldKey.mk "spec.Limits" "ROWS" (.arr (.arr .I)))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.Limits" "ROWS" (.arr (.arr .I)))

achates_tv_read_inventory_part _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" (achates_tv_read% "read:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I") (achates_tv_read% "read:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0") (achates_tv_read% "read:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" (achates_tv_read% "read:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0") "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#rowAt(II)I:0") "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#tableAt(I)I:0" ["spec.KtCompanionConstKt#tableAt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0") "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_read_leaf "read:spec.KtCompanionConstKt#tableAt(I)I:0" [(_root_.Sem.FieldKey.mk "spec.Limits" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.KtCompanionConstKt#tableAt(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" "spec.KtCompanionConstKt#tableAt(I)I" (_root_.Sem.FieldKey.mk "spec.Limits" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.KtCompanionConstKt#tableAt(I)I:0") (_root_.Sem.FieldKey.mk "spec.Limits" "TABLE" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.Limits" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" (achates_tv_read% "read:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I") (achates_tv_read% "read:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0") (achates_tv_read% "read:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" (achates_tv_read% "read:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0") "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableAt(I)I:0") "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#tableSum()I:0" ["spec.KtCompanionConstKt#tableSum()I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0") "spec.KtCompanionConstKt#tableSum()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I"

achates_tv_read_leaf "read:spec.KtCompanionConstKt#tableSum()I:0" [(_root_.Sem.FieldKey.mk "spec.Limits" "TABLE" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.KtCompanionConstKt#tableSum()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" "spec.KtCompanionConstKt#tableSum()I" (_root_.Sem.FieldKey.mk "spec.Limits" "TABLE" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.KtCompanionConstKt#tableSum()I:0") (_root_.Sem.FieldKey.mk "spec.Limits" "TABLE" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" (achates_tv_read% "read:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I") (achates_tv_read% "read:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0") (achates_tv_read% "read:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" (achates_tv_read% "read:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0") "spec.KtCompanionConstKt#tableSum()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#tableSum()I:0") "spec.KtCompanionConstKt#tableSum()I"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I"

achates_tv_activation_root _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_active_leaf "active:spec.KtCompanionConstKt#wideAt(I)J:0" ["spec.KtCompanionConstKt#wideAt(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0") "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_read_leaf "read:spec.KtCompanionConstKt#wideAt(I)J:0" [(_root_.Sem.FieldKey.mk "spec.Limits" "WIDE" (.arr .J))]

achates_tv_order_key (achates_tv_read% "read:spec.KtCompanionConstKt#wideAt(I)J:0") 0

achates_tv_order (achates_tv_read% "read:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_read_origin _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" "spec.KtCompanionConstKt#wideAt(I)J" (_root_.Sem.FieldKey.mk "spec.Limits" "WIDE" (.arr .J))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.KtCompanionConstKt#wideAt(I)J:0") (_root_.Sem.FieldKey.mk "spec.Limits" "WIDE" (.arr .J))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.Limits" "WIDE" (.arr .J))

achates_tv_read_inventory_part _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" (achates_tv_read% "read:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" (achates_tv_record% _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J") (achates_tv_read% "read:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0") (achates_tv_read% "read:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" (achates_tv_read% "read:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_route_record _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0") "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtCompanionConstKt#wideAt(I)J:0") "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_words _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtCompanionConstKt.tableSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtCompanionConstKt.tableSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtCompanionConstKt.tableSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" _root_.spec.KtCompanionConstKt.codeAt

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J" _root_.spec.KtCompanionConstKt.distance

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I" _root_.spec.KtCompanionConstKt.flagged

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I" _root_.spec.KtCompanionConstKt.narrow

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I" _root_.spec.KtCompanionConstKt.pack

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I" _root_.spec.KtCompanionConstKt.room

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" _root_.spec.KtCompanionConstKt.rowAt

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" _root_.spec.KtCompanionConstKt.tableAt

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" _root_.spec.KtCompanionConstKt.tableSum

achates_tv_scalar_entry _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" _root_.spec.KtCompanionConstKt.wideAt

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#codeAt(I)I" _root_.spec.KtCompanionConstKt.codeAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#codeAt(I)I" _root_.spec.KtCompanionConstKt.codeAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtCompanionConstKt#codeAt(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtCompanionConstKt.codeAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#codeAt(I)I" _root_.spec.KtCompanionConstKt.codeAt [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.KtCompanionConstKt#distance(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.KtCompanionConstKt.distance.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#distance(J)J" _root_.spec.KtCompanionConstKt.distance [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.KtCompanionConstKt#flagged(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.KtCompanionConstKt.flagged.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#flagged(I)I" _root_.spec.KtCompanionConstKt.flagged [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.KtCompanionConstKt#narrow(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.KtCompanionConstKt.narrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#narrow(I)I" _root_.spec.KtCompanionConstKt.narrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.KtCompanionConstKt#pack(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ior,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.KtCompanionConstKt.pack.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#pack(II)I" _root_.spec.KtCompanionConstKt.pack [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.KtCompanionConstKt#room(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.KtCompanionConstKt.room.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#room(I)I" _root_.spec.KtCompanionConstKt.room [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#rowAt(II)I" _root_.spec.KtCompanionConstKt.rowAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#rowAt(II)I" _root_.spec.KtCompanionConstKt.rowAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtCompanionConstKt#rowAt(II)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtCompanionConstKt.rowAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#rowAt(II)I" _root_.spec.KtCompanionConstKt.rowAt [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#tableAt(I)I" _root_.spec.KtCompanionConstKt.tableAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#tableAt(I)I" _root_.spec.KtCompanionConstKt.tableAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtCompanionConstKt#tableAt(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtCompanionConstKt.tableAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#tableAt(I)I" _root_.spec.KtCompanionConstKt.tableAt [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#tableSum()I" _root_.spec.KtCompanionConstKt.tableSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#tableSum()I" _root_.spec.KtCompanionConstKt.tableSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtCompanionConstKt#tableSum()I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,place.static,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtCompanionConstKt.tableSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#tableSum()I" _root_.spec.KtCompanionConstKt.tableSum [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#wideAt(I)J" _root_.spec.KtCompanionConstKt.wideAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtCompanionConstKt#wideAt(I)J" _root_.spec.KtCompanionConstKt.wideAt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtCompanionConstKt#wideAt(I)J"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.KtCompanionConstKt.wideAt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtCompanionConstKt#wideAt(I)J" _root_.spec.KtCompanionConstKt.wideAt [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
