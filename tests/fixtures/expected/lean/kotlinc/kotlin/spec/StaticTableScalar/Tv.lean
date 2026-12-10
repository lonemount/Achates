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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 3

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 4

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 5

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalarKt#b()B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalarKt#c()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalarKt#i()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalarKt#j()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalarKt#mixed()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalarKt#s()S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalarKt#widened()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalarKt#z()Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#b()B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#c()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#i()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#j()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#mixed()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#s()S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#widened()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#z()Z"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalarKt#b()B"

achates_tv_active_leaf "active:spec.StaticTableScalarKt#b()B:0" ["spec.StaticTableScalarKt#b()B"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0") "spec.StaticTableScalarKt#b()B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#b()B") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalarKt#b()B" (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalarKt#b()B" (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalarKt#b()B"

achates_tv_read_leaf "read:spec.StaticTableScalarKt#b()B:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#b()B:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalarKt#b()B:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#b()B" "spec.StaticTableScalarKt#b()B" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#b()B:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalarKt#b()B" (achates_tv_read% "read:spec.StaticTableScalarKt#b()B:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalarKt#b()B" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#b()B") (achates_tv_read% "read:spec.StaticTableScalarKt#b()B:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalarKt#b()B" (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0") (achates_tv_read% "read:spec.StaticTableScalarKt#b()B:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalarKt#b()B" (achates_tv_read% "read:spec.StaticTableScalarKt#b()B:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalarKt#b()B"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalarKt#b()B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0") "spec.StaticTableScalarKt#b()B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#b()B:0") "spec.StaticTableScalarKt#b()B"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalarKt#b()B"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalarKt#c()C"

achates_tv_active_leaf "active:spec.StaticTableScalarKt#c()C:0" ["spec.StaticTableScalarKt#c()C"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0") "spec.StaticTableScalarKt#c()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#c()C") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalarKt#c()C" (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalarKt#c()C" (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalarKt#c()C"

achates_tv_read_leaf "read:spec.StaticTableScalarKt#c()C:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "C" .C)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#c()C:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalarKt#c()C:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#c()C" "spec.StaticTableScalarKt#c()C" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "C" .C)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#c()C:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "C" .C)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "C" .C)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalarKt#c()C" (achates_tv_read% "read:spec.StaticTableScalarKt#c()C:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalarKt#c()C" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#c()C") (achates_tv_read% "read:spec.StaticTableScalarKt#c()C:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalarKt#c()C" (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0") (achates_tv_read% "read:spec.StaticTableScalarKt#c()C:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalarKt#c()C" (achates_tv_read% "read:spec.StaticTableScalarKt#c()C:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalarKt#c()C"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalarKt#c()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0") "spec.StaticTableScalarKt#c()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#c()C:0") "spec.StaticTableScalarKt#c()C"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalarKt#c()C"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalarKt#i()I"

achates_tv_active_leaf "active:spec.StaticTableScalarKt#i()I:0" ["spec.StaticTableScalarKt#i()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0") "spec.StaticTableScalarKt#i()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#i()I") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalarKt#i()I" (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalarKt#i()I" (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalarKt#i()I"

achates_tv_read_leaf "read:spec.StaticTableScalarKt#i()I:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "I" .I)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#i()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalarKt#i()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#i()I" "spec.StaticTableScalarKt#i()I" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "I" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#i()I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "I" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "I" .I)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalarKt#i()I" (achates_tv_read% "read:spec.StaticTableScalarKt#i()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalarKt#i()I" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#i()I") (achates_tv_read% "read:spec.StaticTableScalarKt#i()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalarKt#i()I" (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0") (achates_tv_read% "read:spec.StaticTableScalarKt#i()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalarKt#i()I" (achates_tv_read% "read:spec.StaticTableScalarKt#i()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalarKt#i()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalarKt#i()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0") "spec.StaticTableScalarKt#i()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#i()I:0") "spec.StaticTableScalarKt#i()I"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalarKt#i()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalarKt#j()J"

achates_tv_active_leaf "active:spec.StaticTableScalarKt#j()J:0" ["spec.StaticTableScalarKt#j()J"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0") "spec.StaticTableScalarKt#j()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#j()J") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalarKt#j()J" (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalarKt#j()J" (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalarKt#j()J"

achates_tv_read_leaf "read:spec.StaticTableScalarKt#j()J:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "J" .J)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#j()J:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalarKt#j()J:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#j()J" "spec.StaticTableScalarKt#j()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "J" .J)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#j()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "J" .J)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "J" .J)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalarKt#j()J" (achates_tv_read% "read:spec.StaticTableScalarKt#j()J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalarKt#j()J" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#j()J") (achates_tv_read% "read:spec.StaticTableScalarKt#j()J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalarKt#j()J" (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0") (achates_tv_read% "read:spec.StaticTableScalarKt#j()J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalarKt#j()J" (achates_tv_read% "read:spec.StaticTableScalarKt#j()J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalarKt#j()J"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalarKt#j()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0") "spec.StaticTableScalarKt#j()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#j()J:0") "spec.StaticTableScalarKt#j()J"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalarKt#j()J"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J"

achates_tv_active_leaf "active:spec.StaticTableScalarKt#mixed()J:0" ["spec.StaticTableScalarKt#mixed()J"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0") "spec.StaticTableScalarKt#mixed()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J"

achates_tv_read_leaf "read:spec.StaticTableScalarKt#mixed()J:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B), (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "C" .C), (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "I" .I), (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "J" .J), (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S), (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "Z" .Z)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 0

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 1

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 2

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 3

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 4

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 5

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 0 2

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 2 2

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 4 2

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 0 4

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 4 4

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") 0 8

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" "spec.StaticTableScalarKt#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" "spec.StaticTableScalarKt#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "C" .C)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "C" .C)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" "spec.StaticTableScalarKt#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "I" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "I" .I)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" "spec.StaticTableScalarKt#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "J" .J)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "J" .J)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" "spec.StaticTableScalarKt#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" "spec.StaticTableScalarKt#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "Z" .Z)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "Z" .Z)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "Z" .Z)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J") (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0") (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" (achates_tv_read% "read:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0") "spec.StaticTableScalarKt#mixed()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#mixed()J:0") "spec.StaticTableScalarKt#mixed()J"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalarKt#s()S"

achates_tv_active_leaf "active:spec.StaticTableScalarKt#s()S:0" ["spec.StaticTableScalarKt#s()S"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0") "spec.StaticTableScalarKt#s()S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#s()S") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalarKt#s()S" (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalarKt#s()S" (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalarKt#s()S"

achates_tv_read_leaf "read:spec.StaticTableScalarKt#s()S:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#s()S:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalarKt#s()S:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#s()S" "spec.StaticTableScalarKt#s()S" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#s()S:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalarKt#s()S" (achates_tv_read% "read:spec.StaticTableScalarKt#s()S:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalarKt#s()S" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#s()S") (achates_tv_read% "read:spec.StaticTableScalarKt#s()S:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalarKt#s()S" (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0") (achates_tv_read% "read:spec.StaticTableScalarKt#s()S:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalarKt#s()S" (achates_tv_read% "read:spec.StaticTableScalarKt#s()S:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalarKt#s()S"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalarKt#s()S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0") "spec.StaticTableScalarKt#s()S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#s()S:0") "spec.StaticTableScalarKt#s()S"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalarKt#s()S"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalarKt#widened()I"

achates_tv_active_leaf "active:spec.StaticTableScalarKt#widened()I:0" ["spec.StaticTableScalarKt#widened()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0") "spec.StaticTableScalarKt#widened()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#widened()I") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalarKt#widened()I"

achates_tv_read_leaf "read:spec.StaticTableScalarKt#widened()I:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B), (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0") 0

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0") 1

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0") 0 2

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" "spec.StaticTableScalarKt#widened()I" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "B" .B)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" "spec.StaticTableScalarKt#widened()I" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "S" .S)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#widened()I") (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0") (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" (achates_tv_read% "read:spec.StaticTableScalarKt#widened()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalarKt#widened()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalarKt#widened()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0") "spec.StaticTableScalarKt#widened()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#widened()I:0") "spec.StaticTableScalarKt#widened()I"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalarKt#widened()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalarKt#z()Z"

achates_tv_active_leaf "active:spec.StaticTableScalarKt#z()Z:0" ["spec.StaticTableScalarKt#z()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0") "spec.StaticTableScalarKt#z()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#z()Z") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalarKt#z()Z"

achates_tv_read_leaf "read:spec.StaticTableScalarKt#z()Z:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "Z" .Z)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalarKt#z()Z:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalarKt#z()Z:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" "spec.StaticTableScalarKt#z()Z" (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "Z" .Z)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalarKt#z()Z:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalarKt" "Z" .Z)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" (achates_tv_read% "read:spec.StaticTableScalarKt#z()Z:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalarKt#z()Z") (achates_tv_read% "read:spec.StaticTableScalarKt#z()Z:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0") (achates_tv_read% "read:spec.StaticTableScalarKt#z()Z:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" (achates_tv_read% "read:spec.StaticTableScalarKt#z()Z:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalarKt#z()Z"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalarKt#z()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0") "spec.StaticTableScalarKt#z()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalarKt#z()Z:0") "spec.StaticTableScalarKt#z()Z"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalarKt#z()Z"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalarKt#b()B" _root_.spec.StaticTableScalarKt.b

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalarKt#c()C" _root_.spec.StaticTableScalarKt.c

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalarKt#i()I" _root_.spec.StaticTableScalarKt.i

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalarKt#j()J" _root_.spec.StaticTableScalarKt.j

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" _root_.spec.StaticTableScalarKt.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalarKt#s()S" _root_.spec.StaticTableScalarKt.s

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" _root_.spec.StaticTableScalarKt.widened

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" _root_.spec.StaticTableScalarKt.z

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#b()B" _root_.spec.StaticTableScalarKt.b _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#b()B" _root_.spec.StaticTableScalarKt.b _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalarKt#b()B"
-- tv-kinds: expr.conv,expr.load,op.toByte,place.local,place.static,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.StaticTableScalarKt.b.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalarKt#b()B" _root_.spec.StaticTableScalarKt.b [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#c()C" _root_.spec.StaticTableScalarKt.c _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#c()C" _root_.spec.StaticTableScalarKt.c _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalarKt#c()C"
-- tv-kinds: expr.conv,expr.load,op.toChar,place.local,place.static,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.StaticTableScalarKt.c.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalarKt#c()C" _root_.spec.StaticTableScalarKt.c [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#i()I" _root_.spec.StaticTableScalarKt.i _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#i()I" _root_.spec.StaticTableScalarKt.i _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalarKt#i()I"
-- tv-kinds: expr.load,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.StaticTableScalarKt.i.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalarKt#i()I" _root_.spec.StaticTableScalarKt.i [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#j()J" _root_.spec.StaticTableScalarKt.j _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#j()J" _root_.spec.StaticTableScalarKt.j _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalarKt#j()J"
-- tv-kinds: expr.load,place.local,place.static,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.StaticTableScalarKt.j.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalarKt#j()J" _root_.spec.StaticTableScalarKt.j [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#mixed()J" _root_.spec.StaticTableScalarKt.mixed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#mixed()J" _root_.spec.StaticTableScalarKt.mixed _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalarKt#mixed()J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpeq,op.ladd,place.local,place.static,stmt.assign,stmt.if,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z
-- tv-covered: yes
theorem spec.StaticTableScalarKt.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalarKt#mixed()J" _root_.spec.StaticTableScalarKt.mixed [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#s()S" _root_.spec.StaticTableScalarKt.s _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#s()S" _root_.spec.StaticTableScalarKt.s _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalarKt#s()S"
-- tv-kinds: expr.conv,expr.load,op.toShort,place.local,place.static,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.StaticTableScalarKt.s.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalarKt#s()S" _root_.spec.StaticTableScalarKt.s [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#widened()I" _root_.spec.StaticTableScalarKt.widened _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#widened()I" _root_.spec.StaticTableScalarKt.widened _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalarKt#widened()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,place.static,stmt.assign,stmt.return,type.B,type.I,type.S
-- tv-covered: yes
theorem spec.StaticTableScalarKt.widened.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalarKt#widened()I" _root_.spec.StaticTableScalarKt.widened [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#z()Z" _root_.spec.StaticTableScalarKt.z _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalarKt#z()Z" _root_.spec.StaticTableScalarKt.z _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalarKt#z()Z"
-- tv-kinds: expr.conv,expr.load,op.toBool,place.local,place.static,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.StaticTableScalarKt.z.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalarKt#z()Z" _root_.spec.StaticTableScalarKt.z [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
