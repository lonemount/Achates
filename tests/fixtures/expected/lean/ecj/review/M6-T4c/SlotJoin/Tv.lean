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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SlotJoin#ifElse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SlotJoin#loopBack(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SlotJoin#loopFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SlotJoin#varThenIf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SlotJoin$V1#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SlotJoin$V2#<init>(I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.SlotJoin$N"

achates_tv_class_position _root_.Ir.doc "review.SlotJoin$N"

achates_tv_word_vertex _root_.Ir.doc "review.SlotJoin$N"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.SlotJoin$V1"

achates_tv_class_position _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_word_vertex _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.SlotJoin$V2"

achates_tv_class_position _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_word_vertex _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_word_class_closed _root_.Ir.doc "review.SlotJoin$N"

achates_tv_word_class_closed _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_word_class_closed _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#ifElse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#loopBack(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#loopFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#varThenIf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin$V1#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin$V2#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "review.SlotJoin#ifElse(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.SlotJoin#ifElse(I)I" "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.SlotJoin#ifElse(I)I" "review.SlotJoin#ifElse(I)I" "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "review.SlotJoin#ifElse(I)I" "review.SlotJoin$V2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.SlotJoin#ifElse(I)I" "review.SlotJoin#ifElse(I)I" "review.SlotJoin$V2#<init>(I)V"

achates_tv_active_leaf "active:review.SlotJoin#ifElse(I)I:0" ["review.SlotJoin#ifElse(I)I", "review.SlotJoin$V1#<init>(I)V", "review.SlotJoin$V2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") "review.SlotJoin#ifElse(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin#ifElse(I)I") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SlotJoin#ifElse(I)I" (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SlotJoin#ifElse(I)I" (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SlotJoin#ifElse(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SlotJoin#ifElse(I)I"

achates_tv_route_record _root_.Ir.doc "review.SlotJoin#ifElse(I)I"

achates_tv_route_record _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") "review.SlotJoin#ifElse(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#ifElse(I)I:0") "review.SlotJoin#ifElse(I)I"

achates_tv_words _root_.Ir.doc "review.SlotJoin#ifElse(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SlotJoin#loopBack(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.SlotJoin#loopBack(I)I" "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.SlotJoin#loopBack(I)I" "review.SlotJoin#loopBack(I)I" "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "review.SlotJoin#loopBack(I)I" "review.SlotJoin$V2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.SlotJoin#loopBack(I)I" "review.SlotJoin#loopBack(I)I" "review.SlotJoin$V2#<init>(I)V"

achates_tv_active_leaf "active:review.SlotJoin#loopBack(I)I:0" ["review.SlotJoin#loopBack(I)I", "review.SlotJoin$V1#<init>(I)V", "review.SlotJoin$V2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") "review.SlotJoin#loopBack(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin#loopBack(I)I") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SlotJoin#loopBack(I)I" (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SlotJoin#loopBack(I)I" (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SlotJoin#loopBack(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SlotJoin#loopBack(I)I"

achates_tv_route_record _root_.Ir.doc "review.SlotJoin#loopBack(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") "review.SlotJoin#loopBack(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopBack(I)I:0") "review.SlotJoin#loopBack(I)I"

achates_tv_words _root_.Ir.doc "review.SlotJoin#loopBack(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SlotJoin#loopFirst(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.SlotJoin#loopFirst(I)I" "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.SlotJoin#loopFirst(I)I" "review.SlotJoin#loopFirst(I)I" "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "review.SlotJoin#loopFirst(I)I" "review.SlotJoin$V2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.SlotJoin#loopFirst(I)I" "review.SlotJoin#loopFirst(I)I" "review.SlotJoin$V2#<init>(I)V"

achates_tv_active_leaf "active:review.SlotJoin#loopFirst(I)I:0" ["review.SlotJoin#loopFirst(I)I", "review.SlotJoin$V1#<init>(I)V", "review.SlotJoin$V2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") "review.SlotJoin#loopFirst(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin#loopFirst(I)I") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SlotJoin#loopFirst(I)I" (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SlotJoin#loopFirst(I)I" (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SlotJoin#loopFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SlotJoin#loopFirst(I)I"

achates_tv_route_record _root_.Ir.doc "review.SlotJoin#loopFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") "review.SlotJoin#loopFirst(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#loopFirst(I)I:0") "review.SlotJoin#loopFirst(I)I"

achates_tv_words _root_.Ir.doc "review.SlotJoin#loopFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SlotJoin#varThenIf(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.SlotJoin#varThenIf(I)I" "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.SlotJoin#varThenIf(I)I" "review.SlotJoin#varThenIf(I)I" "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "review.SlotJoin#varThenIf(I)I" "review.SlotJoin$V2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.SlotJoin#varThenIf(I)I" "review.SlotJoin#varThenIf(I)I" "review.SlotJoin$V2#<init>(I)V"

achates_tv_active_leaf "active:review.SlotJoin#varThenIf(I)I:0" ["review.SlotJoin#varThenIf(I)I", "review.SlotJoin$V1#<init>(I)V", "review.SlotJoin$V2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") "review.SlotJoin#varThenIf(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin#varThenIf(I)I") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SlotJoin#varThenIf(I)I" (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SlotJoin#varThenIf(I)I" (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SlotJoin#varThenIf(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SlotJoin#varThenIf(I)I"

achates_tv_route_record _root_.Ir.doc "review.SlotJoin#varThenIf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") "review.SlotJoin#varThenIf(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin#varThenIf(I)I:0") "review.SlotJoin#varThenIf(I)I"

achates_tv_words _root_.Ir.doc "review.SlotJoin#varThenIf(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V"

achates_tv_active_leaf "active:review.SlotJoin$V1#<init>(I)V:0" ["review.SlotJoin$V1#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V" (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V" (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V1#<init>(I)V:0") "review.SlotJoin$V1#<init>(I)V"

achates_tv_words _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V"

achates_tv_active_leaf "active:review.SlotJoin$V2#<init>(I)V:0" ["review.SlotJoin$V2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V" (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V" (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SlotJoin$V2#<init>(I)V:0") "review.SlotJoin$V2#<init>(I)V"

achates_tv_words _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review.SlotJoin$N"

achates_tv_subclass_index _root_.Ir.doc "review.SlotJoin$N"

achates_tv_class_node_index _root_.Ir.doc "review.SlotJoin$N"

achates_tv_class_last _root_.Ir.doc "review.SlotJoin$N"

achates_tv_tree_root _root_.Ir.doc "review.SlotJoin$N"

achates_tv_class_fields _root_.Ir.doc "review.SlotJoin$N"

achates_tv_class_names _root_.Ir.doc "review.SlotJoin$N"

achates_tv_class_chain _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_subclass_index _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_class_node_index _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_class_last _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_tree_root _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_class_fields _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_class_names _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_class_chain _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_subclass_index _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_class_node_index _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_class_last _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_tree_root _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_class_fields _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_class_names _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_variants _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_permits_begin _root_.Ir.doc "review.SlotJoin$N"

achates_tv_permits_visit _root_.Ir.doc "review.SlotJoin$N" 0 "review.SlotJoin$V1"

achates_tv_permits_visit _root_.Ir.doc "review.SlotJoin$N" 1 "review.SlotJoin$V2"

achates_tv_permits_end _root_.Ir.doc "review.SlotJoin$N" 2

achates_tv_permits_finish _root_.Ir.doc "review.SlotJoin$N" 1 "review.SlotJoin$V2"

achates_tv_permits_finish _root_.Ir.doc "review.SlotJoin$N" 0 "review.SlotJoin$V1"

achates_tv_variants _root_.Ir.doc "review.SlotJoin$N"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review.SlotJoin$N"

achates_tv_variant_parent_index _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_variant_parent_index _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_variant_selected _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_variant_selected _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review.SlotJoin$N"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review.SlotJoin$N"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review.SlotJoin$N"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.SlotJoin$V1"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.SlotJoin$V1"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.SlotJoin$V2"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.SlotJoin$V2"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review.SlotJoin$V2")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review.SlotJoin$V1")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review.SlotJoin$N" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review.SlotJoin$N" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review.SlotJoin$N" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "review.SlotJoin$N"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review.SlotJoin$V2")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review.SlotJoin$V1")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review.SlotJoin$N" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review.SlotJoin$N" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review.SlotJoin$N" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "review.SlotJoin$N"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review.SlotJoin$N"

achates_tv_value_fields _root_.Ir.doc "review.SlotJoin$V1"

achates_tv_value_fields _root_.Ir.doc "review.SlotJoin$V2"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review.SlotJoin$N" (achates_tv_variant_values% _root_.Ir.doc "review.SlotJoin$N")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review.SlotJoin$N" (achates_tv_variant_values% _root_.Ir.doc "review.SlotJoin$N")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review.SlotJoin$N" (achates_tv_variant_values% _root_.Ir.doc "review.SlotJoin$N")

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin$V1"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin$V2"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopBack.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SlotJoin.loopFirst.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.SlotJoin#ifElse(I)I" _root_.review.SlotJoin.ifElse

achates_tv_scalar_entry _root_.Ir.doc "review.SlotJoin#loopBack(I)I" _root_.review.SlotJoin.loopBack

achates_tv_scalar_entry _root_.Ir.doc "review.SlotJoin#loopFirst(I)I" _root_.review.SlotJoin.loopFirst

achates_tv_scalar_entry _root_.Ir.doc "review.SlotJoin#varThenIf(I)I" _root_.review.SlotJoin.varThenIf

achates_tv_scalar_entry _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V" _root_.review.«SlotJoin$V1».new

achates_tv_scalar_entry _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V" _root_.review.«SlotJoin$V2».new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin$V2#<init>(I)V" _root_.review.«SlotJoin$V2».new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin$V2#<init>(I)V" _root_.review.«SlotJoin$V2».new _root_.Sem.Tv.Direction.backward

-- tv-method: "review.SlotJoin$V2#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem review.«SlotJoin$V2».new.tv : _root_.Sem.tv _root_.Ir.doc "review.SlotJoin$V2#<init>(I)V" _root_.review.«SlotJoin$V2».new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin$V1#<init>(I)V" _root_.review.«SlotJoin$V1».new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin$V1#<init>(I)V" _root_.review.«SlotJoin$V1».new _root_.Sem.Tv.Direction.backward

-- tv-method: "review.SlotJoin$V1#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem review.«SlotJoin$V1».new.tv : _root_.Sem.tv _root_.Ir.doc "review.SlotJoin$V1#<init>(I)V" _root_.review.«SlotJoin$V1».new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#ifElse(I)I" _root_.review.SlotJoin.ifElse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#ifElse(I)I" _root_.review.SlotJoin.ifElse _root_.Sem.Tv.Direction.backward

-- tv-method: "review.SlotJoin#ifElse(I)I"
-- tv-kinds: call.exact,cond.cmp,expr.const,expr.load,expr.new,expr.test,op.icmpeq,op.icmple,place.local,sealed,stmt.assign,stmt.call,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.SlotJoin.ifElse.tv : _root_.Sem.tv _root_.Ir.doc "review.SlotJoin#ifElse(I)I" _root_.review.SlotJoin.ifElse [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#loopBack(I)I" _root_.review.SlotJoin.loopBack _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#loopBack(I)I" _root_.review.SlotJoin.loopBack _root_.Sem.Tv.Direction.backward

-- tv-method: "review.SlotJoin#loopBack(I)I"
-- tv-kinds: call.exact,cond.cmp,expr.binop,expr.const,expr.load,expr.new,expr.test,op.iadd,op.icmpge,op.icmpne,place.local,sealed,stmt.assign,stmt.break,stmt.call,stmt.if,stmt.loop,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.SlotJoin.loopBack.tv : _root_.Sem.tv _root_.Ir.doc "review.SlotJoin#loopBack(I)I" _root_.review.SlotJoin.loopBack [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#loopFirst(I)I" _root_.review.SlotJoin.loopFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#loopFirst(I)I" _root_.review.SlotJoin.loopFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "review.SlotJoin#loopFirst(I)I"
-- tv-kinds: call.exact,cond.cmp,expr.binop,expr.const,expr.load,expr.new,expr.test,op.iadd,op.icmpge,op.icmplt,op.icmpne,place.local,sealed,stmt.assign,stmt.break,stmt.call,stmt.if,stmt.loop,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.SlotJoin.loopFirst.tv : _root_.Sem.tv _root_.Ir.doc "review.SlotJoin#loopFirst(I)I" _root_.review.SlotJoin.loopFirst [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#varThenIf(I)I" _root_.review.SlotJoin.varThenIf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.SlotJoin#varThenIf(I)I" _root_.review.SlotJoin.varThenIf _root_.Sem.Tv.Direction.backward

-- tv-method: "review.SlotJoin#varThenIf(I)I"
-- tv-kinds: call.exact,cond.cmp,expr.const,expr.load,expr.new,expr.test,op.icmpeq,op.icmpgt,place.local,sealed,stmt.assign,stmt.call,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.SlotJoin.varThenIf.tv : _root_.Sem.tv _root_.Ir.doc "review.SlotJoin#varThenIf(I)I" _root_.review.SlotJoin.varThenIf [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
