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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Acct#<init>(J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Acct#deposit(J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Acct#sign()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Acct"

achates_tv_class_position _root_.Ir.doc "spec.Acct"

achates_tv_word_vertex _root_.Ir.doc "spec.Acct"

achates_tv_word_class_closed _root_.Ir.doc "spec.Acct"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#<init>(J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#deposit(J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#sign()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.Acct#<init>(J)V"

achates_tv_active_leaf "active:spec.Acct#<init>(J)V:0" ["spec.Acct#<init>(J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Acct#<init>(J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Acct#<init>(J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Acct#<init>(J)V:0") "spec.Acct#<init>(J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Acct#<init>(J)V") (achates_tv_active% "active:spec.Acct#<init>(J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#<init>(J)V:0") (achates_tv_active% "active:spec.Acct#<init>(J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#<init>(J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Acct#<init>(J)V" (achates_tv_active% "active:spec.Acct#<init>(J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Acct#<init>(J)V" (achates_tv_active% "active:spec.Acct#<init>(J)V:0")

achates_tv_reads _root_.Ir.doc "spec.Acct#<init>(J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Acct#<init>(J)V"

achates_tv_route_record _root_.Ir.doc "spec.Acct#<init>(J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#<init>(J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#<init>(J)V:0") "spec.Acct#<init>(J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#<init>(J)V:0") (achates_tv_active% "active:spec.Acct#<init>(J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#<init>(J)V:0") "spec.Acct#<init>(J)V"

achates_tv_words _root_.Ir.doc "spec.Acct#<init>(J)V"

achates_tv_activation_root _root_.Ir.doc "spec.Acct#deposit(J)V"

achates_tv_active_leaf "active:spec.Acct#deposit(J)V:0" ["spec.Acct#deposit(J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Acct#deposit(J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Acct#deposit(J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Acct#deposit(J)V:0") "spec.Acct#deposit(J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Acct#deposit(J)V") (achates_tv_active% "active:spec.Acct#deposit(J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#deposit(J)V:0") (achates_tv_active% "active:spec.Acct#deposit(J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#deposit(J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Acct#deposit(J)V" (achates_tv_active% "active:spec.Acct#deposit(J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Acct#deposit(J)V" (achates_tv_active% "active:spec.Acct#deposit(J)V:0")

achates_tv_reads _root_.Ir.doc "spec.Acct#deposit(J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Acct#deposit(J)V"

achates_tv_route_record _root_.Ir.doc "spec.Acct#deposit(J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#deposit(J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#deposit(J)V:0") "spec.Acct#deposit(J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#deposit(J)V:0") (achates_tv_active% "active:spec.Acct#deposit(J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#deposit(J)V:0") "spec.Acct#deposit(J)V"

achates_tv_words _root_.Ir.doc "spec.Acct#deposit(J)V"

achates_tv_activation_root _root_.Ir.doc "spec.Acct#sign()I"

achates_tv_active_leaf "active:spec.Acct#sign()I:0" ["spec.Acct#sign()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Acct#sign()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Acct#sign()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Acct#sign()I:0") "spec.Acct#sign()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Acct#sign()I") (achates_tv_active% "active:spec.Acct#sign()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#sign()I:0") (achates_tv_active% "active:spec.Acct#sign()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#sign()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Acct#sign()I" (achates_tv_active% "active:spec.Acct#sign()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Acct#sign()I" (achates_tv_active% "active:spec.Acct#sign()I:0")

achates_tv_reads _root_.Ir.doc "spec.Acct#sign()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Acct#sign()I"

achates_tv_route_record _root_.Ir.doc "spec.Acct#sign()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#sign()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#sign()I:0") "spec.Acct#sign()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#sign()I:0") (achates_tv_active% "active:spec.Acct#sign()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Acct#sign()I:0") "spec.Acct#sign()I"

achates_tv_words _root_.Ir.doc "spec.Acct#sign()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" "spec.Acct#deposit(J)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" "spec.Acct#deposit(J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" "spec.Acct#sign()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" "spec.Acct#sign()I"

achates_tv_active_leaf "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0" ["spec.Acct#deposit(J)V", "spec.Acct#sign()I", "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") "spec.Acct#deposit(J)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") "spec.Acct#sign()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Acct#deposit(J)V") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Acct#sign()I") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_route_record _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") "spec.Acct#deposit(J)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") "spec.Acct#sign()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#run(Lspec/Acct;J)I:0") "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_words _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" "spec.Acct#<init>(J)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" "spec.CallFinalMethodKt#viaNew(J)I" "spec.Acct#<init>(J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" "spec.Acct#deposit(J)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" "spec.CallFinalMethodKt#viaNew(J)I" "spec.Acct#deposit(J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" "spec.Acct#sign()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" "spec.CallFinalMethodKt#viaNew(J)I" "spec.Acct#sign()I"

achates_tv_active_leaf "active:spec.CallFinalMethodKt#viaNew(J)I:0" ["spec.Acct#<init>(J)V", "spec.Acct#deposit(J)V", "spec.Acct#sign()I", "spec.CallFinalMethodKt#viaNew(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.Acct#<init>(J)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.Acct#deposit(J)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.Acct#sign()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Acct#<init>(J)V") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Acct#deposit(J)V") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Acct#sign()I") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_route_record _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.Acct#<init>(J)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.Acct#deposit(J)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.Acct#sign()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallFinalMethodKt#viaNew(J)I:0") "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_words _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Acct"

achates_tv_subclass_index _root_.Ir.doc "spec.Acct"

achates_tv_class_node_index _root_.Ir.doc "spec.Acct"

achates_tv_class_last _root_.Ir.doc "spec.Acct"

achates_tv_tree_root _root_.Ir.doc "spec.Acct"

achates_tv_class_fields _root_.Ir.doc "spec.Acct"

achates_tv_class_names _root_.Ir.doc "spec.Acct"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Acct"

achates_tv_variant_selected _root_.Ir.doc "spec.Acct"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Acct"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Acct"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Acct"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Acct#<init>(J)V" _root_.spec.Acct.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Acct#deposit(J)V" _root_.spec.Acct.deposit

achates_tv_scalar_entry _root_.Ir.doc "spec.Acct#sign()I" _root_.spec.Acct.sign

achates_tv_scalar_entry _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" _root_.spec.CallFinalMethodKt.run

achates_tv_scalar_entry _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" _root_.spec.CallFinalMethodKt.viaNew

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#<init>(J)V" _root_.spec.Acct.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#<init>(J)V" _root_.spec.Acct.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Acct#<init>(J)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.J,type.V,type.cls
-- tv-covered: yes
theorem spec.Acct.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Acct#<init>(J)V" _root_.spec.Acct.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#deposit(J)V" _root_.spec.Acct.deposit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#deposit(J)V" _root_.spec.Acct.deposit _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Acct#deposit(J)V"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Acct.deposit.tv : _root_.Sem.tv _root_.Ir.doc "spec.Acct#deposit(J)V" _root_.spec.Acct.deposit [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#sign()I" _root_.spec.Acct.sign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Acct#sign()I" _root_.spec.Acct.sign _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Acct#sign()I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.icmpgt,op.lcmp,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.Acct.sign.tv : _root_.Sem.tv _root_.Ir.doc "spec.Acct#sign()I" _root_.spec.Acct.sign [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" _root_.spec.CallFinalMethodKt.run _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" _root_.spec.CallFinalMethodKt.run _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallFinalMethodKt#run(Lspec/Acct;J)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallFinalMethodKt.run.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallFinalMethodKt#run(Lspec/Acct;J)I" _root_.spec.CallFinalMethodKt.run [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallFinalMethodKt#viaNew(J)I" _root_.spec.CallFinalMethodKt.viaNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallFinalMethodKt#viaNew(J)I" _root_.spec.CallFinalMethodKt.viaNew _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallFinalMethodKt#viaNew(J)I"
-- tv-kinds: call.exact,expr.load,expr.new,expr.unop,op.lneg,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.CallFinalMethodKt.viaNew.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallFinalMethodKt#viaNew(J)I" _root_.spec.CallFinalMethodKt.viaNew [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
