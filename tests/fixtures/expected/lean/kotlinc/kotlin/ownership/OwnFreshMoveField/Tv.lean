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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Box#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Box"

achates_tv_class_position _root_.Ir.doc "ownership.Box"

achates_tv_word_vertex _root_.Ir.doc "ownership.Box"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Cell"

achates_tv_class_position _root_.Ir.doc "ownership.Cell"

achates_tv_word_vertex _root_.Ir.doc "ownership.Cell"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.OwnFreshMoveField"

achates_tv_class_position _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_word_vertex _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Box"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Cell"

achates_tv_word_class_closed _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Box#<init>(II)V"

achates_tv_active_leaf "active:ownership.Box#<init>(II)V:0" ["ownership.Box#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Box#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Box#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Box#<init>(II)V:0") "ownership.Box#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Box#<init>(II)V") (achates_tv_active% "active:ownership.Box#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>(II)V:0") (achates_tv_active% "active:ownership.Box#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Box#<init>(II)V" (achates_tv_active% "active:ownership.Box#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Box#<init>(II)V" (achates_tv_active% "active:ownership.Box#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Box#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Box#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.Box#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>(II)V:0") "ownership.Box#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>(II)V:0") (achates_tv_active% "active:ownership.Box#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>(II)V:0") "ownership.Box#<init>(II)V"

achates_tv_words _root_.Ir.doc "ownership.Box#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_active_leaf "active:ownership.OwnFreshMoveField#reset(I)V:0" ["ownership.OwnFreshMoveField#reset(I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0") "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V" (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V" (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0") "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveField#reset(I)V:0") "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" "ownership.Box#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" "ownership.Box#<init>(II)V"

achates_tv_active_leaf "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0" ["ownership.Box#<init>(II)V", "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") "ownership.Box#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Box#<init>(II)V") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") "ownership.Box#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;:0") "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_words _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" "ownership.Box#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" "ownership.Box#<init>(II)V"

achates_tv_active_leaf "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0" ["ownership.Box#<init>(II)V", "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") "ownership.Box#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Box#<init>(II)V") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") "ownership.Box#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V:0") "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_active_leaf "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0" ["ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0") "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V" (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V" (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0") "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V:0") "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Box"

achates_tv_subclass_index _root_.Ir.doc "ownership.Box"

achates_tv_class_node_index _root_.Ir.doc "ownership.Box"

achates_tv_class_last _root_.Ir.doc "ownership.Box"

achates_tv_tree_root _root_.Ir.doc "ownership.Box"

achates_tv_class_fields _root_.Ir.doc "ownership.Box"

achates_tv_class_names _root_.Ir.doc "ownership.Box"

achates_tv_class_chain _root_.Ir.doc "ownership.Cell"

achates_tv_subclass_index _root_.Ir.doc "ownership.Cell"

achates_tv_class_node_index _root_.Ir.doc "ownership.Cell"

achates_tv_class_last _root_.Ir.doc "ownership.Cell"

achates_tv_tree_root _root_.Ir.doc "ownership.Cell"

achates_tv_class_fields _root_.Ir.doc "ownership.Cell"

achates_tv_class_names _root_.Ir.doc "ownership.Cell"

achates_tv_class_chain _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_subclass_index _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_class_node_index _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_class_last _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_tree_root _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_class_fields _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_class_names _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Box"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Cell"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_variant_selected _root_.Ir.doc "ownership.Box"

achates_tv_variant_selected _root_.Ir.doc "ownership.Cell"

achates_tv_variant_selected _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.OwnFreshMoveField"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.OwnFreshMoveField"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Cell"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Box"

achates_tv_value_fields _root_.Ir.doc "ownership.Cell"

achates_tv_value_fields _root_.Ir.doc "ownership.OwnFreshMoveField"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Cell"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveField"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.Box#<init>(II)V" _root_.ownership.Box.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V" _root_.ownership.OwnFreshMoveField.reset

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" _root_.ownership.OwnFreshMoveFieldKt.make

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" _root_.ownership.OwnFreshMoveFieldKt.makeStore

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V" _root_.ownership.OwnFreshMoveFieldKt.setNew

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box#<init>(II)V" _root_.ownership.Box.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box#<init>(II)V" _root_.ownership.Box.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Box#<init>(II)V"
-- tv-kinds: constructor,expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.Box.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Box#<init>(II)V" _root_.ownership.Box.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveField#reset(I)V" _root_.ownership.OwnFreshMoveField.reset _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveField#reset(I)V" _root_.ownership.OwnFreshMoveField.reset _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFreshMoveField#reset(I)V"
-- tv-kinds: expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnFreshMoveField.reset.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFreshMoveField#reset(I)V" _root_.ownership.OwnFreshMoveField.reset [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" _root_.ownership.OwnFreshMoveFieldKt.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" _root_.ownership.OwnFreshMoveFieldKt.make _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnFreshMoveFieldKt.make.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#make(I)Lownership/Box;" _root_.ownership.OwnFreshMoveFieldKt.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" _root_.ownership.OwnFreshMoveFieldKt.makeStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" _root_.ownership.OwnFreshMoveFieldKt.makeStore _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnFreshMoveFieldKt.makeStore.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#makeStore(Lownership/Cell;I)V" _root_.ownership.OwnFreshMoveFieldKt.makeStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V" _root_.ownership.OwnFreshMoveFieldKt.setNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V" _root_.ownership.OwnFreshMoveFieldKt.setNew _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V"
-- tv-kinds: expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnFreshMoveFieldKt.setNew.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFreshMoveFieldKt#setNew(Lownership/Box;I)V" _root_.ownership.OwnFreshMoveFieldKt.setNew [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
