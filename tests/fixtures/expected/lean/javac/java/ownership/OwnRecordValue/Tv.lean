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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Pair#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Pair#x()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Pair#y()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Pair"

achates_tv_class_position _root_.Ir.doc "ownership.Pair"

achates_tv_word_vertex _root_.Ir.doc "ownership.Pair"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Pair"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#x()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#y()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;" "ownership.Pair#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;" "ownership.OwnRecordValue#make(II)Lownership/Pair;" "ownership.Pair#<init>(II)V"

achates_tv_active_leaf "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0" ["ownership.OwnRecordValue#make(II)Lownership/Pair;", "ownership.Pair#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") "ownership.Pair#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#<init>(II)V") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;" (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;" (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_route_record _root_.Ir.doc "ownership.Pair#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") "ownership.Pair#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#make(II)Lownership/Pair;:0") "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_words _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.Pair#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.Pair#<init>(II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.Pair#x()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.Pair#x()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.Pair#y()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" "ownership.Pair#y()I"

achates_tv_active_leaf "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0" ["ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;", "ownership.Pair#<init>(II)V", "ownership.Pair#x()I", "ownership.Pair#y()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") 2

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") 3

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.Pair#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.Pair#x()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.Pair#y()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#<init>(II)V") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#x()I") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#y()I") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_route_record _root_.Ir.doc "ownership.Pair#x()I"

achates_tv_route_record _root_.Ir.doc "ownership.Pair#y()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.Pair#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.Pair#x()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.Pair#y()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;:0") "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_words _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I" "ownership.Pair#x()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I" "ownership.OwnRecordValue#sum(Lownership/Pair;)I" "ownership.Pair#x()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I" "ownership.Pair#y()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I" "ownership.OwnRecordValue#sum(Lownership/Pair;)I" "ownership.Pair#y()I"

achates_tv_active_leaf "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0" ["ownership.OwnRecordValue#sum(Lownership/Pair;)I", "ownership.Pair#x()I", "ownership.Pair#y()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") "ownership.Pair#x()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") "ownership.Pair#y()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#x()I") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#y()I") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I" (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I" (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") "ownership.Pair#x()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") "ownership.Pair#y()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnRecordValue#sum(Lownership/Pair;)I:0") "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_words _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I"

achates_tv_activation_root _root_.Ir.doc "ownership.Pair#<init>(II)V"

achates_tv_active_leaf "active:ownership.Pair#<init>(II)V:0" ["ownership.Pair#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Pair#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Pair#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Pair#<init>(II)V:0") "ownership.Pair#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#<init>(II)V") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Pair#<init>(II)V" (achates_tv_active% "active:ownership.Pair#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Pair#<init>(II)V" (achates_tv_active% "active:ownership.Pair#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Pair#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Pair#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0") "ownership.Pair#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#<init>(II)V:0") "ownership.Pair#<init>(II)V"

achates_tv_words _root_.Ir.doc "ownership.Pair#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Pair#x()I"

achates_tv_active_leaf "active:ownership.Pair#x()I:0" ["ownership.Pair#x()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Pair#x()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Pair#x()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Pair#x()I:0") "ownership.Pair#x()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#x()I") (achates_tv_active% "active:ownership.Pair#x()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#x()I:0") (achates_tv_active% "active:ownership.Pair#x()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#x()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Pair#x()I" (achates_tv_active% "active:ownership.Pair#x()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Pair#x()I" (achates_tv_active% "active:ownership.Pair#x()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Pair#x()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Pair#x()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#x()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#x()I:0") "ownership.Pair#x()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#x()I:0") (achates_tv_active% "active:ownership.Pair#x()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#x()I:0") "ownership.Pair#x()I"

achates_tv_words _root_.Ir.doc "ownership.Pair#x()I"

achates_tv_activation_root _root_.Ir.doc "ownership.Pair#y()I"

achates_tv_active_leaf "active:ownership.Pair#y()I:0" ["ownership.Pair#y()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Pair#y()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Pair#y()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Pair#y()I:0") "ownership.Pair#y()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pair#y()I") (achates_tv_active% "active:ownership.Pair#y()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#y()I:0") (achates_tv_active% "active:ownership.Pair#y()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#y()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Pair#y()I" (achates_tv_active% "active:ownership.Pair#y()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Pair#y()I" (achates_tv_active% "active:ownership.Pair#y()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Pair#y()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Pair#y()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#y()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#y()I:0") "ownership.Pair#y()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#y()I:0") (achates_tv_active% "active:ownership.Pair#y()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pair#y()I:0") "ownership.Pair#y()I"

achates_tv_words _root_.Ir.doc "ownership.Pair#y()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Record"

achates_tv_class_position _root_.Ir.doc "java.lang.Record"

achates_tv_class_chain _root_.Ir.doc "java.lang.Record"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Record"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Record"

achates_tv_class_last _root_.Ir.doc "java.lang.Record"

achates_tv_tree_root _root_.Ir.doc "java.lang.Record"

achates_tv_class_fields _root_.Ir.doc "java.lang.Record"

achates_tv_class_names _root_.Ir.doc "java.lang.Record"

achates_tv_class_chain _root_.Ir.doc "ownership.Pair"

achates_tv_subclass_index _root_.Ir.doc "ownership.Pair"

achates_tv_class_node_index _root_.Ir.doc "ownership.Pair"

achates_tv_class_last _root_.Ir.doc "ownership.Pair"

achates_tv_tree_root _root_.Ir.doc "ownership.Pair"

achates_tv_class_fields _root_.Ir.doc "ownership.Pair"

achates_tv_class_names _root_.Ir.doc "ownership.Pair"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Record"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Pair"

achates_tv_variant_selected _root_.Ir.doc "ownership.Pair"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Pair"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Pair"

achates_tv_value_fields _root_.Ir.doc "java.lang.Record"

achates_tv_value_fields _root_.Ir.doc "ownership.Pair"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;" _root_.ownership.OwnRecordValue.make

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" _root_.ownership.OwnRecordValue.shift

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I" _root_.ownership.OwnRecordValue.sum

achates_tv_scalar_entry _root_.Ir.doc "ownership.Pair#<init>(II)V" _root_.ownership.Pair.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.Pair#x()I" _root_.ownership.Pair.x

achates_tv_scalar_entry _root_.Ir.doc "ownership.Pair#y()I" _root_.ownership.Pair.y

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#<init>(II)V" _root_.ownership.Pair.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#<init>(II)V" _root_.ownership.Pair.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Pair#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem ownership.Pair.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Pair#<init>(II)V" _root_.ownership.Pair.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#make(II)Lownership/Pair;" _root_.ownership.OwnRecordValue.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#make(II)Lownership/Pair;" _root_.ownership.OwnRecordValue.make _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnRecordValue#make(II)Lownership/Pair;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnRecordValue.make.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnRecordValue#make(II)Lownership/Pair;" _root_.ownership.OwnRecordValue.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#y()I" _root_.ownership.Pair.y _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#y()I" _root_.ownership.Pair.y _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Pair#y()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Pair.y.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Pair#y()I" _root_.ownership.Pair.y [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#x()I" _root_.ownership.Pair.x _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pair#x()I" _root_.ownership.Pair.x _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Pair#x()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Pair.x.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Pair#x()I" _root_.ownership.Pair.x [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" _root_.ownership.OwnRecordValue.shift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" _root_.ownership.OwnRecordValue.shift _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnRecordValue.shift.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnRecordValue#shift(Lownership/Pair;I)Lownership/Pair;" _root_.ownership.OwnRecordValue.shift [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#sum(Lownership/Pair;)I" _root_.ownership.OwnRecordValue.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnRecordValue#sum(Lownership/Pair;)I" _root_.ownership.OwnRecordValue.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnRecordValue#sum(Lownership/Pair;)I"
-- tv-kinds: call.exact,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnRecordValue.sum.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnRecordValue#sum(Lownership/Pair;)I" _root_.ownership.OwnRecordValue.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
