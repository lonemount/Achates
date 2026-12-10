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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Pt#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Pt"

achates_tv_class_position _root_.Ir.doc "ownership.Pt"

achates_tv_word_vertex _root_.Ir.doc "ownership.Pt"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Seg"

achates_tv_class_position _root_.Ir.doc "ownership.Seg"

achates_tv_word_vertex _root_.Ir.doc "ownership.Seg"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Pt"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Seg"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" "ownership.Pt#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" "ownership.Pt#<init>(II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_active_leaf "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0" ["ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;", "ownership.Pt#<init>(II)V", "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Pt#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pt#<init>(II)V") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_route_record _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Pt#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;:0") "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_words _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_active_leaf "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0" ["ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0") "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;" (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;" (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0") "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;:0") "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_words _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_active_leaf "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0" ["ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0") "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I" (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I" (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0") "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I:0") "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_words _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"

achates_tv_activation_root _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_active_leaf "active:ownership.Pt#<init>(II)V:0" ["ownership.Pt#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") "ownership.Pt#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pt#<init>(II)V") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Pt#<init>(II)V" (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Pt#<init>(II)V" (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") "ownership.Pt#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") "ownership.Pt#<init>(II)V"

achates_tv_words _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_active_leaf "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0" ["ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V" (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V" (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V:0") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_words _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Pt"

achates_tv_subclass_index _root_.Ir.doc "ownership.Pt"

achates_tv_class_node_index _root_.Ir.doc "ownership.Pt"

achates_tv_class_last _root_.Ir.doc "ownership.Pt"

achates_tv_tree_root _root_.Ir.doc "ownership.Pt"

achates_tv_class_fields _root_.Ir.doc "ownership.Pt"

achates_tv_class_names _root_.Ir.doc "ownership.Pt"

achates_tv_class_chain _root_.Ir.doc "ownership.Seg"

achates_tv_subclass_index _root_.Ir.doc "ownership.Seg"

achates_tv_class_node_index _root_.Ir.doc "ownership.Seg"

achates_tv_class_last _root_.Ir.doc "ownership.Seg"

achates_tv_tree_root _root_.Ir.doc "ownership.Seg"

achates_tv_class_fields _root_.Ir.doc "ownership.Seg"

achates_tv_class_names _root_.Ir.doc "ownership.Seg"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Pt"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Seg"

achates_tv_variant_selected _root_.Ir.doc "ownership.Pt"

achates_tv_variant_selected _root_.Ir.doc "ownership.Seg"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Seg"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Seg"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Pt"

achates_tv_value_fields _root_.Ir.doc "ownership.Seg"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" _root_.ownership.OwnTypeImmutableNestedKt.grow

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;" _root_.ownership.OwnTypeImmutableNestedKt.start

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I" _root_.ownership.OwnTypeImmutableNestedKt.width

achates_tv_scalar_entry _root_.Ir.doc "ownership.Pt#<init>(II)V" _root_.ownership.Pt.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V" _root_.ownership.Seg.new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V" _root_.ownership.Seg.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V" _root_.ownership.Seg.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem ownership.Seg.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Seg#<init>(Lownership/Pt;Lownership/Pt;)V" _root_.ownership.Seg.new [] [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt#<init>(II)V" _root_.ownership.Pt.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt#<init>(II)V" _root_.ownership.Pt.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Pt#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem ownership.Pt.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Pt#<init>(II)V" _root_.ownership.Pt.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" _root_.ownership.OwnTypeImmutableNestedKt.grow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" _root_.ownership.OwnTypeImmutableNestedKt.grow _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnTypeImmutableNestedKt.grow.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#grow(Lownership/Seg;I)Lownership/Seg;" _root_.ownership.OwnTypeImmutableNestedKt.grow [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;" _root_.ownership.OwnTypeImmutableNestedKt.start _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;" _root_.ownership.OwnTypeImmutableNestedKt.start _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnTypeImmutableNestedKt.start.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#start(Lownership/Seg;)Lownership/Pt;" _root_.ownership.OwnTypeImmutableNestedKt.start [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I" _root_.ownership.OwnTypeImmutableNestedKt.width _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I" _root_.ownership.OwnTypeImmutableNestedKt.width _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnTypeImmutableNestedKt.width.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnTypeImmutableNestedKt#width(Lownership/Seg;)I" _root_.ownership.OwnTypeImmutableNestedKt.width [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
