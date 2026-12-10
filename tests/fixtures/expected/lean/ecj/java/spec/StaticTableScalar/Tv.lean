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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalar#b()B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalar#c()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalar#i()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalar#j()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalar#mixed()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalar#s()S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalar#widened()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticTableScalar#z()Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#b()B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#c()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#i()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#j()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#mixed()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#s()S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#widened()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#z()Z"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalar#b()B"

achates_tv_active_leaf "active:spec.StaticTableScalar#b()B:0" ["spec.StaticTableScalar#b()B"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalar#b()B:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalar#b()B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalar#b()B:0") "spec.StaticTableScalar#b()B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#b()B") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalar#b()B" (achates_tv_active% "active:spec.StaticTableScalar#b()B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalar#b()B" (achates_tv_active% "active:spec.StaticTableScalar#b()B:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalar#b()B"

achates_tv_read_leaf "read:spec.StaticTableScalar#b()B:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#b()B:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalar#b()B:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#b()B" "spec.StaticTableScalar#b()B" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#b()B:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalar#b()B" (achates_tv_read% "read:spec.StaticTableScalar#b()B:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalar#b()B" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#b()B") (achates_tv_read% "read:spec.StaticTableScalar#b()B:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalar#b()B" (achates_tv_active% "active:spec.StaticTableScalar#b()B:0") (achates_tv_read% "read:spec.StaticTableScalar#b()B:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalar#b()B" (achates_tv_read% "read:spec.StaticTableScalar#b()B:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalar#b()B"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalar#b()B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0") "spec.StaticTableScalar#b()B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#b()B:0") "spec.StaticTableScalar#b()B"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalar#b()B"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalar#c()C"

achates_tv_active_leaf "active:spec.StaticTableScalar#c()C:0" ["spec.StaticTableScalar#c()C"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalar#c()C:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalar#c()C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalar#c()C:0") "spec.StaticTableScalar#c()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#c()C") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalar#c()C" (achates_tv_active% "active:spec.StaticTableScalar#c()C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalar#c()C" (achates_tv_active% "active:spec.StaticTableScalar#c()C:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalar#c()C"

achates_tv_read_leaf "read:spec.StaticTableScalar#c()C:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "C" .C)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#c()C:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalar#c()C:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#c()C" "spec.StaticTableScalar#c()C" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "C" .C)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#c()C:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "C" .C)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "C" .C)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalar#c()C" (achates_tv_read% "read:spec.StaticTableScalar#c()C:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalar#c()C" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#c()C") (achates_tv_read% "read:spec.StaticTableScalar#c()C:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalar#c()C" (achates_tv_active% "active:spec.StaticTableScalar#c()C:0") (achates_tv_read% "read:spec.StaticTableScalar#c()C:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalar#c()C" (achates_tv_read% "read:spec.StaticTableScalar#c()C:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalar#c()C"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalar#c()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0") "spec.StaticTableScalar#c()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#c()C:0") "spec.StaticTableScalar#c()C"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalar#c()C"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalar#i()I"

achates_tv_active_leaf "active:spec.StaticTableScalar#i()I:0" ["spec.StaticTableScalar#i()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalar#i()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalar#i()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalar#i()I:0") "spec.StaticTableScalar#i()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#i()I") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalar#i()I" (achates_tv_active% "active:spec.StaticTableScalar#i()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalar#i()I" (achates_tv_active% "active:spec.StaticTableScalar#i()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalar#i()I"

achates_tv_read_leaf "read:spec.StaticTableScalar#i()I:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "I" .I)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#i()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalar#i()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#i()I" "spec.StaticTableScalar#i()I" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "I" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#i()I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "I" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "I" .I)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalar#i()I" (achates_tv_read% "read:spec.StaticTableScalar#i()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalar#i()I" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#i()I") (achates_tv_read% "read:spec.StaticTableScalar#i()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalar#i()I" (achates_tv_active% "active:spec.StaticTableScalar#i()I:0") (achates_tv_read% "read:spec.StaticTableScalar#i()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalar#i()I" (achates_tv_read% "read:spec.StaticTableScalar#i()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalar#i()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalar#i()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0") "spec.StaticTableScalar#i()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#i()I:0") "spec.StaticTableScalar#i()I"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalar#i()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalar#j()J"

achates_tv_active_leaf "active:spec.StaticTableScalar#j()J:0" ["spec.StaticTableScalar#j()J"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalar#j()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalar#j()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalar#j()J:0") "spec.StaticTableScalar#j()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#j()J") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalar#j()J" (achates_tv_active% "active:spec.StaticTableScalar#j()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalar#j()J" (achates_tv_active% "active:spec.StaticTableScalar#j()J:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalar#j()J"

achates_tv_read_leaf "read:spec.StaticTableScalar#j()J:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "J" .J)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#j()J:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalar#j()J:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#j()J" "spec.StaticTableScalar#j()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "J" .J)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#j()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "J" .J)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "J" .J)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalar#j()J" (achates_tv_read% "read:spec.StaticTableScalar#j()J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalar#j()J" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#j()J") (achates_tv_read% "read:spec.StaticTableScalar#j()J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalar#j()J" (achates_tv_active% "active:spec.StaticTableScalar#j()J:0") (achates_tv_read% "read:spec.StaticTableScalar#j()J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalar#j()J" (achates_tv_read% "read:spec.StaticTableScalar#j()J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalar#j()J"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalar#j()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0") "spec.StaticTableScalar#j()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#j()J:0") "spec.StaticTableScalar#j()J"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalar#j()J"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalar#mixed()J"

achates_tv_active_leaf "active:spec.StaticTableScalar#mixed()J:0" ["spec.StaticTableScalar#mixed()J"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0") "spec.StaticTableScalar#mixed()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#mixed()J") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalar#mixed()J" (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalar#mixed()J" (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalar#mixed()J"

achates_tv_read_leaf "read:spec.StaticTableScalar#mixed()J:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B), (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "C" .C), (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "I" .I), (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "J" .J), (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S), (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "Z" .Z)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 0

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 1

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 2

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 3

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 4

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 5

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 0 2

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 2 2

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 4 2

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 0 4

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 4 4

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") 0 8

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#mixed()J" "spec.StaticTableScalar#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#mixed()J" "spec.StaticTableScalar#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "C" .C)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "C" .C)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#mixed()J" "spec.StaticTableScalar#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "I" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "I" .I)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#mixed()J" "spec.StaticTableScalar#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "J" .J)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "J" .J)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#mixed()J" "spec.StaticTableScalar#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#mixed()J" "spec.StaticTableScalar#mixed()J" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "Z" .Z)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "Z" .Z)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "Z" .Z)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalar#mixed()J" (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalar#mixed()J" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#mixed()J") (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalar#mixed()J" (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0") (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalar#mixed()J" (achates_tv_read% "read:spec.StaticTableScalar#mixed()J:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalar#mixed()J"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalar#mixed()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0") "spec.StaticTableScalar#mixed()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#mixed()J:0") "spec.StaticTableScalar#mixed()J"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalar#mixed()J"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalar#s()S"

achates_tv_active_leaf "active:spec.StaticTableScalar#s()S:0" ["spec.StaticTableScalar#s()S"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalar#s()S:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalar#s()S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalar#s()S:0") "spec.StaticTableScalar#s()S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#s()S") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalar#s()S" (achates_tv_active% "active:spec.StaticTableScalar#s()S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalar#s()S" (achates_tv_active% "active:spec.StaticTableScalar#s()S:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalar#s()S"

achates_tv_read_leaf "read:spec.StaticTableScalar#s()S:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#s()S:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalar#s()S:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#s()S" "spec.StaticTableScalar#s()S" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#s()S:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalar#s()S" (achates_tv_read% "read:spec.StaticTableScalar#s()S:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalar#s()S" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#s()S") (achates_tv_read% "read:spec.StaticTableScalar#s()S:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalar#s()S" (achates_tv_active% "active:spec.StaticTableScalar#s()S:0") (achates_tv_read% "read:spec.StaticTableScalar#s()S:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalar#s()S" (achates_tv_read% "read:spec.StaticTableScalar#s()S:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalar#s()S"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalar#s()S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0") "spec.StaticTableScalar#s()S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#s()S:0") "spec.StaticTableScalar#s()S"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalar#s()S"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalar#widened()I"

achates_tv_active_leaf "active:spec.StaticTableScalar#widened()I:0" ["spec.StaticTableScalar#widened()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0") "spec.StaticTableScalar#widened()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#widened()I") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalar#widened()I" (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalar#widened()I" (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalar#widened()I"

achates_tv_read_leaf "read:spec.StaticTableScalar#widened()I:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B), (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0") 0

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0") 1

achates_tv_order_merge (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0") 0 2

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#widened()I" "spec.StaticTableScalar#widened()I" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "B" .B)

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#widened()I" "spec.StaticTableScalar#widened()I" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "S" .S)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalar#widened()I" (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalar#widened()I" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#widened()I") (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalar#widened()I" (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0") (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalar#widened()I" (achates_tv_read% "read:spec.StaticTableScalar#widened()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalar#widened()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalar#widened()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0") "spec.StaticTableScalar#widened()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#widened()I:0") "spec.StaticTableScalar#widened()I"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalar#widened()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticTableScalar#z()Z"

achates_tv_active_leaf "active:spec.StaticTableScalar#z()Z:0" ["spec.StaticTableScalar#z()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0") "spec.StaticTableScalar#z()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#z()Z") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticTableScalar#z()Z" (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticTableScalar#z()Z" (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0")

achates_tv_reads _root_.Ir.doc "spec.StaticTableScalar#z()Z"

achates_tv_read_leaf "read:spec.StaticTableScalar#z()Z:0" [(_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "Z" .Z)]

achates_tv_order_key (achates_tv_read% "read:spec.StaticTableScalar#z()Z:0") 0

achates_tv_order (achates_tv_read% "read:spec.StaticTableScalar#z()Z:0")

achates_tv_read_origin _root_.Ir.doc "spec.StaticTableScalar#z()Z" "spec.StaticTableScalar#z()Z" (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "Z" .Z)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.StaticTableScalar#z()Z:0") (_root_.Sem.FieldKey.mk "spec.StaticTableScalar" "Z" .Z)

achates_tv_read_inventory_part _root_.Ir.doc "spec.StaticTableScalar#z()Z" (achates_tv_read% "read:spec.StaticTableScalar#z()Z:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.StaticTableScalar#z()Z" (achates_tv_record% _root_.Ir.doc "spec.StaticTableScalar#z()Z") (achates_tv_read% "read:spec.StaticTableScalar#z()Z:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.StaticTableScalar#z()Z" (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0") (achates_tv_read% "read:spec.StaticTableScalar#z()Z:0")

achates_tv_read_inventory _root_.Ir.doc "spec.StaticTableScalar#z()Z" (achates_tv_read% "read:spec.StaticTableScalar#z()Z:0")

achates_tv_static_coverage _root_.Ir.doc "spec.StaticTableScalar#z()Z"

achates_tv_route_record _root_.Ir.doc "spec.StaticTableScalar#z()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0") "spec.StaticTableScalar#z()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticTableScalar#z()Z:0") "spec.StaticTableScalar#z()Z"

achates_tv_words _root_.Ir.doc "spec.StaticTableScalar#z()Z"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalar#b()B" _root_.spec.StaticTableScalar.b

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalar#c()C" _root_.spec.StaticTableScalar.c

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalar#i()I" _root_.spec.StaticTableScalar.i

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalar#j()J" _root_.spec.StaticTableScalar.j

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalar#mixed()J" _root_.spec.StaticTableScalar.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalar#s()S" _root_.spec.StaticTableScalar.s

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalar#widened()I" _root_.spec.StaticTableScalar.widened

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticTableScalar#z()Z" _root_.spec.StaticTableScalar.z

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#b()B" _root_.spec.StaticTableScalar.b _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#b()B" _root_.spec.StaticTableScalar.b _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalar#b()B"
-- tv-kinds: expr.conv,expr.load,op.toByte,place.local,place.static,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.StaticTableScalar.b.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalar#b()B" _root_.spec.StaticTableScalar.b [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#c()C" _root_.spec.StaticTableScalar.c _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#c()C" _root_.spec.StaticTableScalar.c _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalar#c()C"
-- tv-kinds: expr.conv,expr.load,op.toChar,place.local,place.static,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.StaticTableScalar.c.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalar#c()C" _root_.spec.StaticTableScalar.c [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#i()I" _root_.spec.StaticTableScalar.i _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#i()I" _root_.spec.StaticTableScalar.i _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalar#i()I"
-- tv-kinds: expr.load,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.StaticTableScalar.i.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalar#i()I" _root_.spec.StaticTableScalar.i [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#j()J" _root_.spec.StaticTableScalar.j _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#j()J" _root_.spec.StaticTableScalar.j _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalar#j()J"
-- tv-kinds: expr.load,place.local,place.static,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.StaticTableScalar.j.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalar#j()J" _root_.spec.StaticTableScalar.j [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#mixed()J" _root_.spec.StaticTableScalar.mixed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#mixed()J" _root_.spec.StaticTableScalar.mixed _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalar#mixed()J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpeq,op.ladd,place.local,place.static,stmt.assign,stmt.if,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z
-- tv-covered: yes
theorem spec.StaticTableScalar.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalar#mixed()J" _root_.spec.StaticTableScalar.mixed [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#s()S" _root_.spec.StaticTableScalar.s _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#s()S" _root_.spec.StaticTableScalar.s _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalar#s()S"
-- tv-kinds: expr.conv,expr.load,op.toShort,place.local,place.static,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.StaticTableScalar.s.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalar#s()S" _root_.spec.StaticTableScalar.s [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#widened()I" _root_.spec.StaticTableScalar.widened _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#widened()I" _root_.spec.StaticTableScalar.widened _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalar#widened()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,place.static,stmt.assign,stmt.return,type.B,type.I,type.S
-- tv-covered: yes
theorem spec.StaticTableScalar.widened.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalar#widened()I" _root_.spec.StaticTableScalar.widened [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#z()Z" _root_.spec.StaticTableScalar.z _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticTableScalar#z()Z" _root_.spec.StaticTableScalar.z _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticTableScalar#z()Z"
-- tv-kinds: expr.conv,expr.load,op.toBool,place.local,place.static,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.StaticTableScalar.z.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticTableScalar#z()Z" _root_.spec.StaticTableScalar.z [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
