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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.Counter#access$getBASE$cp()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.Counter$Companion#capped(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.Counter$Companion#getBASE()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.Counter$Companion#inc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.Counter$Companion#twice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtCompanionKt#viaField(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Counter$Companion"

achates_tv_class_position _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_word_vertex _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter#access$getBASE$cp()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#capped(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#getBASE()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#inc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#twice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtCompanionKt#viaField(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I"

achates_tv_active_leaf "active:tricky.Counter#access$getBASE$cp()I:0" ["tricky.Counter#access$getBASE$cp()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0") "tricky.Counter#access$getBASE$cp()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_reads _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I"

achates_tv_read_leaf "read:tricky.Counter#access$getBASE$cp()I:0" [(_root_.Sem.FieldKey.mk "tricky.Counter" "BASE" .I)]

achates_tv_order_key (achates_tv_read% "read:tricky.Counter#access$getBASE$cp()I:0") 0

achates_tv_order (achates_tv_read% "read:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_read_origin _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" "tricky.Counter#access$getBASE$cp()I" (_root_.Sem.FieldKey.mk "tricky.Counter" "BASE" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:tricky.Counter#access$getBASE$cp()I:0") (_root_.Sem.FieldKey.mk "tricky.Counter" "BASE" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "tricky.Counter" "BASE" .I)

achates_tv_read_inventory_part _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" (achates_tv_read% "read:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" (achates_tv_record% _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I") (achates_tv_read% "read:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0") (achates_tv_read% "read:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_read_inventory _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" (achates_tv_read% "read:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_static_coverage _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I"

achates_tv_route_record _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0") "tricky.Counter#access$getBASE$cp()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter#access$getBASE$cp()I:0") "tricky.Counter#access$getBASE$cp()I"

achates_tv_words _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I"

achates_tv_activation_root _root_.Ir.doc "tricky.Counter$Companion#capped(J)J"

achates_tv_active_leaf "active:tricky.Counter$Companion#capped(J)J:0" ["tricky.Counter$Companion#capped(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0") "tricky.Counter$Companion#capped(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.Counter$Companion#capped(J)J") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.Counter$Companion#capped(J)J" (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.Counter$Companion#capped(J)J" (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.Counter$Companion#capped(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.Counter$Companion#capped(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.Counter$Companion#capped(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0") "tricky.Counter$Companion#capped(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#capped(J)J:0") "tricky.Counter$Companion#capped(J)J"

achates_tv_words _root_.Ir.doc "tricky.Counter$Companion#capped(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.Counter$Companion#getBASE()I"

achates_tv_activation_edge _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" "tricky.Counter#access$getBASE$cp()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" "tricky.Counter$Companion#getBASE()I" "tricky.Counter#access$getBASE$cp()I"

achates_tv_active_leaf "active:tricky.Counter$Companion#getBASE()I:0" ["tricky.Counter#access$getBASE$cp()I", "tricky.Counter$Companion#getBASE()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") "tricky.Counter#access$getBASE$cp()I"

achates_tv_reached_member (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") "tricky.Counter$Companion#getBASE()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.Counter$Companion#getBASE()I") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_reads _root_.Ir.doc "tricky.Counter$Companion#getBASE()I"

achates_tv_read_leaf "read:tricky.Counter$Companion#getBASE()I:0" [(_root_.Sem.FieldKey.mk "tricky.Counter" "BASE" .I)]

achates_tv_order_key (achates_tv_read% "read:tricky.Counter$Companion#getBASE()I:0") 0

achates_tv_order (achates_tv_read% "read:tricky.Counter$Companion#getBASE()I:0")

achates_tv_read_origin _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" "tricky.Counter#access$getBASE$cp()I" (_root_.Sem.FieldKey.mk "tricky.Counter" "BASE" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:tricky.Counter$Companion#getBASE()I:0") (_root_.Sem.FieldKey.mk "tricky.Counter" "BASE" .I)

achates_tv_read_inventory_part _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" (achates_tv_read% "read:tricky.Counter$Companion#getBASE()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" (achates_tv_record% _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I") (achates_tv_read% "read:tricky.Counter$Companion#getBASE()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" (achates_tv_record% _root_.Ir.doc "tricky.Counter$Companion#getBASE()I") (achates_tv_read% "read:tricky.Counter$Companion#getBASE()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") (achates_tv_read% "read:tricky.Counter$Companion#getBASE()I:0")

achates_tv_read_inventory _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" (achates_tv_read% "read:tricky.Counter$Companion#getBASE()I:0")

achates_tv_static_coverage _root_.Ir.doc "tricky.Counter$Companion#getBASE()I"

achates_tv_route_record _root_.Ir.doc "tricky.Counter$Companion#getBASE()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") "tricky.Counter#access$getBASE$cp()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") "tricky.Counter$Companion#getBASE()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#getBASE()I:0") "tricky.Counter$Companion#getBASE()I"

achates_tv_words _root_.Ir.doc "tricky.Counter$Companion#getBASE()I"

achates_tv_activation_root _root_.Ir.doc "tricky.Counter$Companion#inc(I)I"

achates_tv_active_leaf "active:tricky.Counter$Companion#inc(I)I:0" ["tricky.Counter$Companion#inc(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0") "tricky.Counter$Companion#inc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.Counter$Companion#inc(I)I") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.Counter$Companion#inc(I)I" (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.Counter$Companion#inc(I)I" (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.Counter$Companion#inc(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.Counter$Companion#inc(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.Counter$Companion#inc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0") "tricky.Counter$Companion#inc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#inc(I)I:0") "tricky.Counter$Companion#inc(I)I"

achates_tv_words _root_.Ir.doc "tricky.Counter$Companion#inc(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.Counter$Companion#twice(I)I"

achates_tv_active_leaf "active:tricky.Counter$Companion#twice(I)I:0" ["tricky.Counter$Companion#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0") "tricky.Counter$Companion#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.Counter$Companion#twice(I)I") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.Counter$Companion#twice(I)I" (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.Counter$Companion#twice(I)I" (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.Counter$Companion#twice(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.Counter$Companion#twice(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.Counter$Companion#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0") "tricky.Counter$Companion#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Counter$Companion#twice(I)I:0") "tricky.Counter$Companion#twice(I)I"

achates_tv_words _root_.Ir.doc "tricky.Counter$Companion#twice(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_active_leaf "active:tricky.KtCompanionKt#viaConst(I)I:0" ["tricky.KtCompanionKt#viaConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0") "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I" (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I" (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0") "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaConst(I)I:0") "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I"

achates_tv_active_leaf "active:tricky.KtCompanionKt#viaField(I)I:0" ["tricky.KtCompanionKt#viaField(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0") "tricky.KtCompanionKt#viaField(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I"

achates_tv_read_leaf "read:tricky.KtCompanionKt#viaField(I)I:0" [(_root_.Sem.FieldKey.mk "tricky.Counter" "SCALE" .I)]

achates_tv_order_key (achates_tv_read% "read:tricky.KtCompanionKt#viaField(I)I:0") 0

achates_tv_order (achates_tv_read% "read:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_read_origin _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" "tricky.KtCompanionKt#viaField(I)I" (_root_.Sem.FieldKey.mk "tricky.Counter" "SCALE" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:tricky.KtCompanionKt#viaField(I)I:0") (_root_.Sem.FieldKey.mk "tricky.Counter" "SCALE" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "tricky.Counter" "SCALE" .I)

achates_tv_read_inventory_part _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" (achates_tv_read% "read:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" (achates_tv_record% _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I") (achates_tv_read% "read:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0") (achates_tv_read% "read:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" (achates_tv_read% "read:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0") "tricky.KtCompanionKt#viaField(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaField(I)I:0") "tricky.KtCompanionKt#viaField(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_active_leaf "active:tricky.KtCompanionKt#viaLong(J)J:0" ["tricky.KtCompanionKt#viaLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0") "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J" (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J" (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0") "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtCompanionKt#viaLong(J)J:0") "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_subclass_index _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_class_node_index _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_class_last _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_tree_root _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_class_fields _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_class_names _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_variant_selected _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Counter$Companion"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Counter$Companion"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "tricky.Counter$Companion"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" _root_.tricky.Counter.«access$getBASE$cp»

achates_tv_scalar_entry _root_.Ir.doc "tricky.Counter$Companion#capped(J)J" _root_.tricky.«Counter$Companion».capped

achates_tv_scalar_entry _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" _root_.tricky.«Counter$Companion».getBASE

achates_tv_scalar_entry _root_.Ir.doc "tricky.Counter$Companion#inc(I)I" _root_.tricky.«Counter$Companion».inc

achates_tv_scalar_entry _root_.Ir.doc "tricky.Counter$Companion#twice(I)I" _root_.tricky.«Counter$Companion».twice

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I" _root_.tricky.KtCompanionKt.viaConst

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" _root_.tricky.KtCompanionKt.viaField

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J" _root_.tricky.KtCompanionKt.viaLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter#access$getBASE$cp()I" _root_.tricky.Counter.«access$getBASE$cp» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter#access$getBASE$cp()I" _root_.tricky.Counter.«access$getBASE$cp» _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.Counter#access$getBASE$cp()I"
-- tv-kinds: expr.load,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.Counter.«access$getBASE$cp».tv : _root_.Sem.tv _root_.Ir.doc "tricky.Counter#access$getBASE$cp()I" _root_.tricky.Counter.«access$getBASE$cp» [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#capped(J)J" _root_.tricky.«Counter$Companion».capped _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#capped(J)J" _root_.tricky.«Counter$Companion».capped _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.Counter$Companion#capped(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem tricky.«Counter$Companion».capped.tv : _root_.Sem.tv _root_.Ir.doc "tricky.Counter$Companion#capped(J)J" _root_.tricky.«Counter$Companion».capped [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#getBASE()I" _root_.tricky.«Counter$Companion».getBASE _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#getBASE()I" _root_.tricky.«Counter$Companion».getBASE _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.Counter$Companion#getBASE()I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.«Counter$Companion».getBASE.tv : _root_.Sem.tv _root_.Ir.doc "tricky.Counter$Companion#getBASE()I" _root_.tricky.«Counter$Companion».getBASE [] [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#inc(I)I" _root_.tricky.«Counter$Companion».inc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#inc(I)I" _root_.tricky.«Counter$Companion».inc _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.Counter$Companion#inc(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.«Counter$Companion».inc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.Counter$Companion#inc(I)I" _root_.tricky.«Counter$Companion».inc [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#twice(I)I" _root_.tricky.«Counter$Companion».twice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Counter$Companion#twice(I)I" _root_.tricky.«Counter$Companion».twice _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.Counter$Companion#twice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem tricky.«Counter$Companion».twice.tv : _root_.Sem.tv _root_.Ir.doc "tricky.Counter$Companion#twice(I)I" _root_.tricky.«Counter$Companion».twice [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtCompanionKt#viaConst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtCompanionKt.viaConst.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtCompanionKt#viaConst(I)I" _root_.tricky.KtCompanionKt.viaConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtCompanionKt#viaField(I)I" _root_.tricky.KtCompanionKt.viaField _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtCompanionKt#viaField(I)I" _root_.tricky.KtCompanionKt.viaField _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.KtCompanionKt#viaField(I)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtCompanionKt.viaField.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtCompanionKt#viaField(I)I" _root_.tricky.KtCompanionKt.viaField [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtCompanionKt#viaLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem tricky.KtCompanionKt.viaLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtCompanionKt#viaLong(J)J" _root_.tricky.KtCompanionKt.viaLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
