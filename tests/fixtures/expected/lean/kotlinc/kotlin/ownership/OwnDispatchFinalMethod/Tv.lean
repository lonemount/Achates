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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Gauge#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Gauge#raise(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Gauge#read()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Gauge"

achates_tv_class_position _root_.Ir.doc "ownership.Gauge"

achates_tv_word_vertex _root_.Ir.doc "ownership.Gauge"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Gauge"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#raise(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#read()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.Gauge#<init>(I)V"

achates_tv_active_leaf "active:ownership.Gauge#<init>(I)V:0" ["ownership.Gauge#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0") "ownership.Gauge#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Gauge#<init>(I)V") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Gauge#<init>(I)V" (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Gauge#<init>(I)V" (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Gauge#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Gauge#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.Gauge#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0") "ownership.Gauge#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#<init>(I)V:0") "ownership.Gauge#<init>(I)V"

achates_tv_words _root_.Ir.doc "ownership.Gauge#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Gauge#raise(I)V"

achates_tv_active_leaf "active:ownership.Gauge#raise(I)V:0" ["ownership.Gauge#raise(I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Gauge#raise(I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Gauge#raise(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Gauge#raise(I)V:0") "ownership.Gauge#raise(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Gauge#raise(I)V") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Gauge#raise(I)V" (achates_tv_active% "active:ownership.Gauge#raise(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Gauge#raise(I)V" (achates_tv_active% "active:ownership.Gauge#raise(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Gauge#raise(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Gauge#raise(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.Gauge#raise(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0") "ownership.Gauge#raise(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#raise(I)V:0") "ownership.Gauge#raise(I)V"

achates_tv_words _root_.Ir.doc "ownership.Gauge#raise(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Gauge#read()I"

achates_tv_active_leaf "active:ownership.Gauge#read()I:0" ["ownership.Gauge#read()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Gauge#read()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Gauge#read()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Gauge#read()I:0") "ownership.Gauge#read()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Gauge#read()I") (achates_tv_active% "active:ownership.Gauge#read()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#read()I:0") (achates_tv_active% "active:ownership.Gauge#read()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#read()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Gauge#read()I" (achates_tv_active% "active:ownership.Gauge#read()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Gauge#read()I" (achates_tv_active% "active:ownership.Gauge#read()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Gauge#read()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Gauge#read()I"

achates_tv_route_record _root_.Ir.doc "ownership.Gauge#read()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#read()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#read()I:0") "ownership.Gauge#read()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#read()I:0") (achates_tv_active% "active:ownership.Gauge#read()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Gauge#read()I:0") "ownership.Gauge#read()I"

achates_tv_words _root_.Ir.doc "ownership.Gauge#read()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" "ownership.Gauge#raise(I)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" "ownership.Gauge#raise(I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" "ownership.Gauge#read()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" "ownership.Gauge#read()I"

achates_tv_active_leaf "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0" ["ownership.Gauge#raise(I)V", "ownership.Gauge#read()I", "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") "ownership.Gauge#raise(I)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") "ownership.Gauge#read()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Gauge#raise(I)V") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Gauge#read()I") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") "ownership.Gauge#raise(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") "ownership.Gauge#read()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I:0") "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.Gauge#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.Gauge#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.Gauge#raise(I)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.Gauge#raise(I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.Gauge#read()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" "ownership.Gauge#read()I"

achates_tv_active_leaf "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0" ["ownership.Gauge#<init>(I)V", "ownership.Gauge#raise(I)V", "ownership.Gauge#read()I", "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.Gauge#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.Gauge#raise(I)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.Gauge#read()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Gauge#<init>(I)V") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Gauge#raise(I)V") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Gauge#read()I") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.Gauge#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.Gauge#raise(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.Gauge#read()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnDispatchFinalMethodKt#viaNew(I)I:0") "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Gauge"

achates_tv_subclass_index _root_.Ir.doc "ownership.Gauge"

achates_tv_class_node_index _root_.Ir.doc "ownership.Gauge"

achates_tv_class_last _root_.Ir.doc "ownership.Gauge"

achates_tv_tree_root _root_.Ir.doc "ownership.Gauge"

achates_tv_class_fields _root_.Ir.doc "ownership.Gauge"

achates_tv_class_names _root_.Ir.doc "ownership.Gauge"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Gauge"

achates_tv_variant_selected _root_.Ir.doc "ownership.Gauge"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Gauge"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Gauge"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Gauge"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.Gauge#<init>(I)V" _root_.ownership.Gauge.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.Gauge#raise(I)V" _root_.ownership.Gauge.raise

achates_tv_scalar_entry _root_.Ir.doc "ownership.Gauge#read()I" _root_.ownership.Gauge.read

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" _root_.ownership.OwnDispatchFinalMethodKt.run

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" _root_.ownership.OwnDispatchFinalMethodKt.viaNew

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#<init>(I)V" _root_.ownership.Gauge.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#<init>(I)V" _root_.ownership.Gauge.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Gauge#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem ownership.Gauge.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Gauge#<init>(I)V" _root_.ownership.Gauge.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#raise(I)V" _root_.ownership.Gauge.raise _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#raise(I)V" _root_.ownership.Gauge.raise _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Gauge#raise(I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.Gauge.raise.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Gauge#raise(I)V" _root_.ownership.Gauge.raise [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#read()I" _root_.ownership.Gauge.read _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Gauge#read()I" _root_.ownership.Gauge.read _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Gauge#read()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Gauge.read.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Gauge#read()I" _root_.ownership.Gauge.read [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" _root_.ownership.OwnDispatchFinalMethodKt.run _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" _root_.ownership.OwnDispatchFinalMethodKt.run _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I"
-- tv-kinds: call.exact,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnDispatchFinalMethodKt.run.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#run(Lownership/Gauge;I)I" _root_.ownership.OwnDispatchFinalMethodKt.run [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" _root_.ownership.OwnDispatchFinalMethodKt.viaNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" _root_.ownership.OwnDispatchFinalMethodKt.viaNew _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnDispatchFinalMethodKt#viaNew(I)I"
-- tv-kinds: call.exact,expr.const,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnDispatchFinalMethodKt.viaNew.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnDispatchFinalMethodKt#viaNew(I)I" _root_.ownership.OwnDispatchFinalMethodKt.viaNew [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
