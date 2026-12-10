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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Box#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Box"

achates_tv_class_position _root_.Ir.doc "ownership.Box"

achates_tv_word_vertex _root_.Ir.doc "ownership.Box"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Box"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.Box#<init>()V"

achates_tv_active_leaf "active:ownership.Box#<init>()V:0" ["ownership.Box#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Box#<init>()V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Box#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Box#<init>()V:0") "ownership.Box#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Box#<init>()V") (achates_tv_active% "active:ownership.Box#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>()V:0") (achates_tv_active% "active:ownership.Box#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Box#<init>()V" (achates_tv_active% "active:ownership.Box#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Box#<init>()V" (achates_tv_active% "active:ownership.Box#<init>()V:0")

achates_tv_reads _root_.Ir.doc "ownership.Box#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Box#<init>()V"

achates_tv_route_record _root_.Ir.doc "ownership.Box#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>()V:0") "ownership.Box#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>()V:0") (achates_tv_active% "active:ownership.Box#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Box#<init>()V:0") "ownership.Box#<init>()V"

achates_tv_words _root_.Ir.doc "ownership.Box#<init>()V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_active_leaf "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0" ["ownership.OwnArgsFreshAndParamKt#copy([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copy([I[I)V:0") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_active_leaf "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0" ["ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V:0") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_words _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_active_leaf "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0" ["ownership.OwnArgsFreshAndParamKt#copy([I[I)V", "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V:0") "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" "ownership.Box#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" "ownership.Box#<init>()V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_active_leaf "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0" ["ownership.Box#<init>()V", "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V", "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") "ownership.Box#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Box#<init>()V") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") "ownership.Box#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I:0") "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_words _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_active_leaf "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0" ["ownership.OwnArgsFreshAndParamKt#copy([I[I)V", "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnArgsFreshAndParamKt#useFresh([I)I:0") "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"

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

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Box"

achates_tv_variant_selected _root_.Ir.doc "ownership.Box"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Box"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Box"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.Box#<init>()V" _root_.ownership.Box.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V" _root_.ownership.OwnArgsFreshAndParamKt.copy

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V" _root_.ownership.OwnArgsFreshAndParamKt.copyX

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" _root_.ownership.OwnArgsFreshAndParamKt.freshAndParam

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" _root_.ownership.OwnArgsFreshAndParamKt.freshBox

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" _root_.ownership.OwnArgsFreshAndParamKt.useFresh

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box#<init>()V" _root_.ownership.Box.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box#<init>()V" _root_.ownership.Box.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Box#<init>()V"
-- tv-kinds: constructor,expr.const,expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.Box.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Box#<init>()V" _root_.ownership.Box.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V" _root_.ownership.OwnArgsFreshAndParamKt.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#copy([I[I)V" _root_.ownership.OwnArgsFreshAndParamKt.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnArgsFreshAndParamKt#copy([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnArgsFreshAndParamKt.copy.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copy([I[I)V" _root_.ownership.OwnArgsFreshAndParamKt.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V" _root_.ownership.OwnArgsFreshAndParamKt.copyX _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V" _root_.ownership.OwnArgsFreshAndParamKt.copyX _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnArgsFreshAndParamKt.copyX.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#copyX(Lownership/Box;Lownership/Box;)V" _root_.ownership.OwnArgsFreshAndParamKt.copyX [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" _root_.ownership.OwnArgsFreshAndParamKt.freshAndParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" _root_.ownership.OwnArgsFreshAndParamKt.freshAndParam _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.call,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr
-- tv-covered: yes
theorem ownership.OwnArgsFreshAndParamKt.freshAndParam.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshAndParam([I)V" _root_.ownership.OwnArgsFreshAndParamKt.freshAndParam [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" _root_.ownership.OwnArgsFreshAndParamKt.freshBox _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" _root_.ownership.OwnArgsFreshAndParamKt.freshBox _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I"
-- tv-kinds: call.exact,call.static,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnArgsFreshAndParamKt.freshBox.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#freshBox(Lownership/Box;)I" _root_.ownership.OwnArgsFreshAndParamKt.freshBox [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" _root_.ownership.OwnArgsFreshAndParamKt.useFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" _root_.ownership.OwnArgsFreshAndParamKt.useFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnArgsFreshAndParamKt#useFresh([I)I"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnArgsFreshAndParamKt.useFresh.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnArgsFreshAndParamKt#useFresh([I)I" _root_.ownership.OwnArgsFreshAndParamKt.useFresh [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
