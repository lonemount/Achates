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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Ctr#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Ctr#bumpTwice()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Ctr#next()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Ctr"

achates_tv_class_position _root_.Ir.doc "ownership.Ctr"

achates_tv_word_vertex _root_.Ir.doc "ownership.Ctr"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Ctr"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#bumpTwice()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#next()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_activation_root _root_.Ir.doc "ownership.Ctr#<init>(I)V"

achates_tv_active_leaf "active:ownership.Ctr#<init>(I)V:0" ["ownership.Ctr#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0") "ownership.Ctr#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Ctr#<init>(I)V") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Ctr#<init>(I)V" (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Ctr#<init>(I)V" (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Ctr#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Ctr#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.Ctr#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0") "ownership.Ctr#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#<init>(I)V:0") "ownership.Ctr#<init>(I)V"

achates_tv_words _root_.Ir.doc "ownership.Ctr#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Ctr#bumpTwice()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.Ctr#bumpTwice()I" "ownership.Ctr#next()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.Ctr#bumpTwice()I" "ownership.Ctr#bumpTwice()I" "ownership.Ctr#next()I"

achates_tv_active_leaf "active:ownership.Ctr#bumpTwice()I:0" ["ownership.Ctr#bumpTwice()I", "ownership.Ctr#next()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") "ownership.Ctr#bumpTwice()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") "ownership.Ctr#next()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Ctr#bumpTwice()I") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Ctr#next()I") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Ctr#bumpTwice()I" (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Ctr#bumpTwice()I" (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Ctr#bumpTwice()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Ctr#bumpTwice()I"

achates_tv_route_record _root_.Ir.doc "ownership.Ctr#bumpTwice()I"

achates_tv_route_record _root_.Ir.doc "ownership.Ctr#next()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") "ownership.Ctr#bumpTwice()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") "ownership.Ctr#next()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#bumpTwice()I:0") "ownership.Ctr#bumpTwice()I"

achates_tv_words _root_.Ir.doc "ownership.Ctr#bumpTwice()I"

achates_tv_activation_root _root_.Ir.doc "ownership.Ctr#next()I"

achates_tv_active_leaf "active:ownership.Ctr#next()I:0" ["ownership.Ctr#next()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Ctr#next()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Ctr#next()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Ctr#next()I:0") "ownership.Ctr#next()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Ctr#next()I") (achates_tv_active% "active:ownership.Ctr#next()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#next()I:0") (achates_tv_active% "active:ownership.Ctr#next()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#next()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Ctr#next()I" (achates_tv_active% "active:ownership.Ctr#next()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Ctr#next()I" (achates_tv_active% "active:ownership.Ctr#next()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Ctr#next()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Ctr#next()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#next()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#next()I:0") "ownership.Ctr#next()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#next()I:0") (achates_tv_active% "active:ownership.Ctr#next()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Ctr#next()I:0") "ownership.Ctr#next()I"

achates_tv_words _root_.Ir.doc "ownership.Ctr#next()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I" "ownership.Ctr#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I" "ownership.OwnDispatchLeafKt#run(I)I" "ownership.Ctr#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I" "ownership.Ctr#next()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I" "ownership.OwnDispatchLeafKt#run(I)I" "ownership.Ctr#next()I"

achates_tv_active_leaf "active:ownership.OwnDispatchLeafKt#run(I)I:0" ["ownership.Ctr#<init>(I)V", "ownership.Ctr#next()I", "ownership.OwnDispatchLeafKt#run(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") "ownership.Ctr#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") "ownership.Ctr#next()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Ctr#<init>(I)V") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Ctr#next()I") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I" (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I" (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") "ownership.Ctr#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") "ownership.Ctr#next()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#run(I)I:0") "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" "ownership.Ctr#next()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" "ownership.Ctr#next()I"

achates_tv_active_leaf "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0" ["ownership.Ctr#next()I", "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") "ownership.Ctr#next()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Ctr#next()I") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") "ownership.Ctr#next()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I:0") "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_words _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" "ownership.Ctr#next()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" "ownership.Ctr#next()I"

achates_tv_active_leaf "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0" ["ownership.Ctr#next()I", "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") "ownership.Ctr#next()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Ctr#next()I") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") "ownership.Ctr#next()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I:0") "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_words _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Ctr"

achates_tv_subclass_index _root_.Ir.doc "ownership.Ctr"

achates_tv_class_node_index _root_.Ir.doc "ownership.Ctr"

achates_tv_class_last _root_.Ir.doc "ownership.Ctr"

achates_tv_tree_root _root_.Ir.doc "ownership.Ctr"

achates_tv_class_fields _root_.Ir.doc "ownership.Ctr"

achates_tv_class_names _root_.Ir.doc "ownership.Ctr"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Ctr"

achates_tv_variant_selected _root_.Ir.doc "ownership.Ctr"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Ctr"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Ctr"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Ctr"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.Ctr#<init>(I)V" _root_.ownership.Ctr.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.Ctr#bumpTwice()I" _root_.ownership.Ctr.bumpTwice

achates_tv_scalar_entry _root_.Ir.doc "ownership.Ctr#next()I" _root_.ownership.Ctr.next

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I" _root_.ownership.OwnDispatchLeafKt.run

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" _root_.ownership.OwnDispatchLeafKt.tick

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" _root_.ownership.OwnDispatchLeafKt.twice

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#<init>(I)V" _root_.ownership.Ctr.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#<init>(I)V" _root_.ownership.Ctr.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Ctr#<init>(I)V"
-- tv-kinds: constructor,expr.const,expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.Ctr.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Ctr#<init>(I)V" _root_.ownership.Ctr.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#next()I" _root_.ownership.Ctr.next _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#next()I" _root_.ownership.Ctr.next _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Ctr#next()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.Ctr.next.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Ctr#next()I" _root_.ownership.Ctr.next [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#bumpTwice()I" _root_.ownership.Ctr.bumpTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Ctr#bumpTwice()I" _root_.ownership.Ctr.bumpTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Ctr#bumpTwice()I"
-- tv-kinds: call.cha,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.Ctr.bumpTwice.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Ctr#bumpTwice()I" _root_.ownership.Ctr.bumpTwice [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#run(I)I" _root_.ownership.OwnDispatchLeafKt.run _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#run(I)I" _root_.ownership.OwnDispatchLeafKt.run _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnDispatchLeafKt#run(I)I"
-- tv-kinds: call.cha,call.exact,expr.binop,expr.const,expr.load,expr.new,op.imul,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnDispatchLeafKt.run.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnDispatchLeafKt#run(I)I" _root_.ownership.OwnDispatchLeafKt.run [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" _root_.ownership.OwnDispatchLeafKt.tick _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" _root_.ownership.OwnDispatchLeafKt.tick _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I"
-- tv-kinds: call.cha,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnDispatchLeafKt.tick.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnDispatchLeafKt#tick(Lownership/Ctr;)I" _root_.ownership.OwnDispatchLeafKt.tick [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" _root_.ownership.OwnDispatchLeafKt.twice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" _root_.ownership.OwnDispatchLeafKt.twice _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I"
-- tv-kinds: call.cha,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnDispatchLeafKt.twice.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnDispatchLeafKt#twice(Lownership/Ctr;)I" _root_.ownership.OwnDispatchLeafKt.twice [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
