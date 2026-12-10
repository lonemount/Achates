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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Seg#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Seg#component1()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Seg#component2()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Seg"

achates_tv_class_position _root_.Ir.doc "ownership.Seg"

achates_tv_word_vertex _root_.Ir.doc "ownership.Seg"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Seg"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#component1()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#component2()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#component1()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#component1()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#component2()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#component2()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_activation_edge _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;" "ownership.Seg#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" "ownership.Seg#copy(II)Lownership/Seg;" "ownership.Seg#<init>(II)V"

achates_tv_active_leaf "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0" ["ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;", "ownership.Seg#<init>(II)V", "ownership.Seg#component1()I", "ownership.Seg#component2()I", "ownership.Seg#copy(II)Lownership/Seg;"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 3

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") 0 8

achates_tv_order (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#component1()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#component2()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#<init>(II)V") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#component1()I") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#component2()I") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_route_record _root_.Ir.doc "ownership.Seg#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.Seg#component1()I"

achates_tv_route_record _root_.Ir.doc "ownership.Seg#component2()I"

achates_tv_route_record _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#component1()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#component2()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;:0") "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_words _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" "ownership.Seg#component1()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" "ownership.Seg#component1()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" "ownership.Seg#component2()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" "ownership.Seg#component2()I"

achates_tv_active_leaf "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0" ["ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I", "ownership.Seg#component1()I", "ownership.Seg#component2()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") "ownership.Seg#component1()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") "ownership.Seg#component2()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#component1()I") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#component2()I") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") "ownership.Seg#component1()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") "ownership.Seg#component2()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I:0") "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.Seg#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.Seg#<init>(II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.Seg#component1()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.Seg#component1()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.Seg#component2()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" "ownership.Seg#component2()I"

achates_tv_active_leaf "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0" ["ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;", "ownership.Seg#<init>(II)V", "ownership.Seg#component1()I", "ownership.Seg#component2()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") 3

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.Seg#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.Seg#component1()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.Seg#component2()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#<init>(II)V") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#component1()I") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#component2()I") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.Seg#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.Seg#component1()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.Seg#component2()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;:0") "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_words _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"

achates_tv_activation_root _root_.Ir.doc "ownership.Seg#<init>(II)V"

achates_tv_active_leaf "active:ownership.Seg#<init>(II)V:0" ["ownership.Seg#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Seg#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Seg#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Seg#<init>(II)V:0") "ownership.Seg#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#<init>(II)V") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Seg#<init>(II)V" (achates_tv_active% "active:ownership.Seg#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Seg#<init>(II)V" (achates_tv_active% "active:ownership.Seg#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Seg#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Seg#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0") "ownership.Seg#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#<init>(II)V:0") "ownership.Seg#<init>(II)V"

achates_tv_words _root_.Ir.doc "ownership.Seg#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Seg#component1()I"

achates_tv_active_leaf "active:ownership.Seg#component1()I:0" ["ownership.Seg#component1()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Seg#component1()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Seg#component1()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Seg#component1()I:0") "ownership.Seg#component1()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#component1()I") (achates_tv_active% "active:ownership.Seg#component1()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component1()I:0") (achates_tv_active% "active:ownership.Seg#component1()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component1()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Seg#component1()I" (achates_tv_active% "active:ownership.Seg#component1()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Seg#component1()I" (achates_tv_active% "active:ownership.Seg#component1()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Seg#component1()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Seg#component1()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component1()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component1()I:0") "ownership.Seg#component1()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component1()I:0") (achates_tv_active% "active:ownership.Seg#component1()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component1()I:0") "ownership.Seg#component1()I"

achates_tv_words _root_.Ir.doc "ownership.Seg#component1()I"

achates_tv_activation_root _root_.Ir.doc "ownership.Seg#component2()I"

achates_tv_active_leaf "active:ownership.Seg#component2()I:0" ["ownership.Seg#component2()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Seg#component2()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Seg#component2()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Seg#component2()I:0") "ownership.Seg#component2()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#component2()I") (achates_tv_active% "active:ownership.Seg#component2()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component2()I:0") (achates_tv_active% "active:ownership.Seg#component2()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component2()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Seg#component2()I" (achates_tv_active% "active:ownership.Seg#component2()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Seg#component2()I" (achates_tv_active% "active:ownership.Seg#component2()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Seg#component2()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Seg#component2()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component2()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component2()I:0") "ownership.Seg#component2()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component2()I:0") (achates_tv_active% "active:ownership.Seg#component2()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#component2()I:0") "ownership.Seg#component2()I"

achates_tv_words _root_.Ir.doc "ownership.Seg#component2()I"

achates_tv_activation_root _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_activation_reach _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;" "ownership.Seg#copy(II)Lownership/Seg;" "ownership.Seg#<init>(II)V"

achates_tv_active_leaf "active:ownership.Seg#copy(II)Lownership/Seg;:0" ["ownership.Seg#<init>(II)V", "ownership.Seg#copy(II)Lownership/Seg;"]

achates_tv_order_key (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") "ownership.Seg#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#<init>(II)V") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;" (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;" (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_reads _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_empty_reads _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") "ownership.Seg#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Seg#copy(II)Lownership/Seg;:0") "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_words _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Seg"

achates_tv_subclass_index _root_.Ir.doc "ownership.Seg"

achates_tv_class_node_index _root_.Ir.doc "ownership.Seg"

achates_tv_class_last _root_.Ir.doc "ownership.Seg"

achates_tv_tree_root _root_.Ir.doc "ownership.Seg"

achates_tv_class_fields _root_.Ir.doc "ownership.Seg"

achates_tv_class_names _root_.Ir.doc "ownership.Seg"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Seg"

achates_tv_variant_selected _root_.Ir.doc "ownership.Seg"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Seg"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Seg"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Seg"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" _root_.ownership.OwnKtDataClassCopyKt.moveRight

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" _root_.ownership.OwnKtDataClassCopyKt.sumParts

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" _root_.ownership.OwnKtDataClassCopyKt.swapped

achates_tv_scalar_entry _root_.Ir.doc "ownership.Seg#<init>(II)V" _root_.ownership.Seg.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.Seg#component1()I" _root_.ownership.Seg.component1

achates_tv_scalar_entry _root_.Ir.doc "ownership.Seg#component2()I" _root_.ownership.Seg.component2

achates_tv_scalar_entry _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;" _root_.ownership.Seg.copy

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#<init>(II)V" _root_.ownership.Seg.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#<init>(II)V" _root_.ownership.Seg.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Seg#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem ownership.Seg.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Seg#<init>(II)V" _root_.ownership.Seg.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#copy(II)Lownership/Seg;" _root_.ownership.Seg.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#copy(II)Lownership/Seg;" _root_.ownership.Seg.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Seg#copy(II)Lownership/Seg;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Seg.copy.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Seg#copy(II)Lownership/Seg;" _root_.ownership.Seg.copy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#component2()I" _root_.ownership.Seg.component2 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#component2()I" _root_.ownership.Seg.component2 _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Seg#component2()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Seg.component2.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Seg#component2()I" _root_.ownership.Seg.component2 [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#component1()I" _root_.ownership.Seg.component1 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Seg#component1()I" _root_.ownership.Seg.component1 _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Seg#component1()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Seg.component1.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Seg#component1()I" _root_.ownership.Seg.component1 [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" _root_.ownership.OwnKtDataClassCopyKt.moveRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" _root_.ownership.OwnKtDataClassCopyKt.moveRight _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;"
-- tv-kinds: call.exact,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnKtDataClassCopyKt.moveRight.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#moveRight(Lownership/Seg;I)Lownership/Seg;" _root_.ownership.OwnKtDataClassCopyKt.moveRight [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" _root_.ownership.OwnKtDataClassCopyKt.sumParts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" _root_.ownership.OwnKtDataClassCopyKt.sumParts _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I"
-- tv-kinds: call.exact,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnKtDataClassCopyKt.sumParts.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#sumParts(Lownership/Seg;)I" _root_.ownership.OwnKtDataClassCopyKt.sumParts [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" _root_.ownership.OwnKtDataClassCopyKt.swapped _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" _root_.ownership.OwnKtDataClassCopyKt.swapped _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnKtDataClassCopyKt.swapped.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtDataClassCopyKt#swapped(Lownership/Seg;)Lownership/Seg;" _root_.ownership.OwnKtDataClassCopyKt.swapped [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
