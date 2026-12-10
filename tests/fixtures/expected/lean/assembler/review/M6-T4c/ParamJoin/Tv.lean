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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.PJV1#thisStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.PJV2#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.PJN"

achates_tv_class_position _root_.Ir.doc "review.PJN"

achates_tv_word_vertex _root_.Ir.doc "review.PJN"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.PJV1"

achates_tv_class_position _root_.Ir.doc "review.PJV1"

achates_tv_word_vertex _root_.Ir.doc "review.PJV1"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.PJV2"

achates_tv_class_position _root_.Ir.doc "review.PJV2"

achates_tv_word_vertex _root_.Ir.doc "review.PJV2"

achates_tv_word_class_closed _root_.Ir.doc "review.PJN"

achates_tv_word_class_closed _root_.Ir.doc "review.PJV1"

achates_tv_word_class_closed _root_.Ir.doc "review.PJV2"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.PJV1#thisStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.PJV2#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_activation_root _root_.Ir.doc "review.PJV1#thisStore(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.PJV1#thisStore(I)I" "review.PJV2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.PJV1#thisStore(I)I" "review.PJV1#thisStore(I)I" "review.PJV2#<init>(I)V"

achates_tv_active_leaf "active:review.PJV1#thisStore(I)I:0" ["review.PJV1#thisStore(I)I", "review.PJV2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") "review.PJV1#thisStore(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") "review.PJV2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.PJV1#thisStore(I)I") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.PJV2#<init>(I)V") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.PJV1#thisStore(I)I" (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.PJV1#thisStore(I)I" (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.PJV1#thisStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.PJV1#thisStore(I)I"

achates_tv_route_record _root_.Ir.doc "review.PJV1#thisStore(I)I"

achates_tv_route_record _root_.Ir.doc "review.PJV2#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") "review.PJV1#thisStore(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") "review.PJV2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV1#thisStore(I)I:0") "review.PJV1#thisStore(I)I"

achates_tv_words _root_.Ir.doc "review.PJV1#thisStore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.PJV2#<init>(I)V"

achates_tv_active_leaf "active:review.PJV2#<init>(I)V:0" ["review.PJV2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.PJV2#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.PJV2#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.PJV2#<init>(I)V:0") "review.PJV2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.PJV2#<init>(I)V") (achates_tv_active% "active:review.PJV2#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV2#<init>(I)V:0") (achates_tv_active% "active:review.PJV2#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV2#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.PJV2#<init>(I)V" (achates_tv_active% "active:review.PJV2#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.PJV2#<init>(I)V" (achates_tv_active% "active:review.PJV2#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "review.PJV2#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.PJV2#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV2#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV2#<init>(I)V:0") "review.PJV2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV2#<init>(I)V:0") (achates_tv_active% "active:review.PJV2#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.PJV2#<init>(I)V:0") "review.PJV2#<init>(I)V"

achates_tv_words _root_.Ir.doc "review.PJV2#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_activation_edge _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I" "review.PJV2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I" "review.ParamJoin#ifStore(Lreview/PJV1;I)I" "review.PJV2#<init>(I)V"

achates_tv_active_leaf "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0" ["review.PJV2#<init>(I)V", "review.ParamJoin#ifStore(Lreview/PJV1;I)I"]

achates_tv_order_key (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") "review.PJV2#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.PJV2#<init>(I)V") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I" (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I" (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_reads _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_empty_reads _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_route_record _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") "review.PJV2#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStore(Lreview/PJV1;I)I:0") "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_words _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I"

achates_tv_activation_root _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_activation_edge _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" "review.PJV2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" "review.PJV2#<init>(I)V"

achates_tv_active_leaf "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0" ["review.PJV2#<init>(I)V", "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"]

achates_tv_order_key (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") "review.PJV2#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.PJV2#<init>(I)V") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_reads _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_empty_reads _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_route_record _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") "review.PJV2#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I:0") "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_words _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"

achates_tv_activation_root _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_activation_edge _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I" "review.PJV2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I" "review.ParamJoin#loopStore(Lreview/PJV1;I)I" "review.PJV2#<init>(I)V"

achates_tv_active_leaf "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0" ["review.PJV2#<init>(I)V", "review.ParamJoin#loopStore(Lreview/PJV1;I)I"]

achates_tv_order_key (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") "review.PJV2#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.PJV2#<init>(I)V") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I" (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I" (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_reads _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_empty_reads _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_route_record _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") "review.PJV2#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ParamJoin#loopStore(Lreview/PJV1;I)I:0") "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_words _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review.PJN"

achates_tv_subclass_index _root_.Ir.doc "review.PJN"

achates_tv_class_node_index _root_.Ir.doc "review.PJN"

achates_tv_class_last _root_.Ir.doc "review.PJN"

achates_tv_tree_root _root_.Ir.doc "review.PJN"

achates_tv_class_fields _root_.Ir.doc "review.PJN"

achates_tv_class_names _root_.Ir.doc "review.PJN"

achates_tv_class_chain _root_.Ir.doc "review.PJV1"

achates_tv_subclass_index _root_.Ir.doc "review.PJV1"

achates_tv_class_node_index _root_.Ir.doc "review.PJV1"

achates_tv_class_last _root_.Ir.doc "review.PJV1"

achates_tv_tree_root _root_.Ir.doc "review.PJV1"

achates_tv_class_fields _root_.Ir.doc "review.PJV1"

achates_tv_class_names _root_.Ir.doc "review.PJV1"

achates_tv_class_chain _root_.Ir.doc "review.PJV2"

achates_tv_subclass_index _root_.Ir.doc "review.PJV2"

achates_tv_class_node_index _root_.Ir.doc "review.PJV2"

achates_tv_class_last _root_.Ir.doc "review.PJV2"

achates_tv_tree_root _root_.Ir.doc "review.PJV2"

achates_tv_class_fields _root_.Ir.doc "review.PJV2"

achates_tv_class_names _root_.Ir.doc "review.PJV2"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "review.PJV2"

achates_tv_variants _root_.Ir.doc "review.PJV1"

achates_tv_permits_begin _root_.Ir.doc "review.PJN"

achates_tv_permits_visit _root_.Ir.doc "review.PJN" 0 "review.PJV1"

achates_tv_permits_visit _root_.Ir.doc "review.PJN" 1 "review.PJV2"

achates_tv_permits_end _root_.Ir.doc "review.PJN" 2

achates_tv_permits_finish _root_.Ir.doc "review.PJN" 1 "review.PJV2"

achates_tv_permits_finish _root_.Ir.doc "review.PJN" 0 "review.PJV1"

achates_tv_variants _root_.Ir.doc "review.PJN"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review.PJN"

achates_tv_variant_parent_index _root_.Ir.doc "review.PJV1"

achates_tv_variant_parent_index _root_.Ir.doc "review.PJV2"

achates_tv_variant_selected _root_.Ir.doc "review.PJV1"

achates_tv_variant_selected _root_.Ir.doc "review.PJV2"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review.PJN"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review.PJN"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review.PJN"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.PJV1"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.PJV1"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.PJV2"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.PJV2"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review.PJV2")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review.PJV1")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review.PJN" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review.PJN" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review.PJN" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "review.PJN"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review.PJV2")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review.PJV1")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review.PJN" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review.PJN" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review.PJN" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "review.PJN"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review.PJN"

achates_tv_value_fields _root_.Ir.doc "review.PJV1"

achates_tv_value_fields _root_.Ir.doc "review.PJV2"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review.PJN" (achates_tv_variant_values% _root_.Ir.doc "review.PJN")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review.PJN" (achates_tv_variant_values% _root_.Ir.doc "review.PJN")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review.PJN" (achates_tv_variant_values% _root_.Ir.doc "review.PJN")

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.PJV1"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.PJV2"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ParamJoin.loopStore.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.PJV1#thisStore(I)I" _root_.review.PJV1.thisStore

achates_tv_scalar_entry _root_.Ir.doc "review.PJV2#<init>(I)V" _root_.review.PJV2.new

achates_tv_scalar_entry _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I" _root_.review.ParamJoin.ifStore

achates_tv_scalar_entry _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" _root_.review.ParamJoin.ifStoreCopied

achates_tv_scalar_entry _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I" _root_.review.ParamJoin.loopStore

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.PJV2#<init>(I)V" _root_.review.PJV2.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.PJV2#<init>(I)V" _root_.review.PJV2.new _root_.Sem.Tv.Direction.backward

-- tv-method: "review.PJV2#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem review.PJV2.new.tv : _root_.Sem.tv _root_.Ir.doc "review.PJV2#<init>(I)V" _root_.review.PJV2.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.PJV1#thisStore(I)I" _root_.review.PJV1.thisStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.PJV1#thisStore(I)I" _root_.review.PJV1.thisStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.PJV1#thisStore(I)I"
-- tv-kinds: call.exact,cond.cmp,expr.const,expr.load,expr.new,expr.test,op.icmpgt,place.local,sealed,stmt.assign,stmt.call,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.PJV1.thisStore.tv : _root_.Sem.tv _root_.Ir.doc "review.PJV1#thisStore(I)I" _root_.review.PJV1.thisStore [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#ifStore(Lreview/PJV1;I)I" _root_.review.ParamJoin.ifStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#ifStore(Lreview/PJV1;I)I" _root_.review.ParamJoin.ifStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ParamJoin#ifStore(Lreview/PJV1;I)I"
-- tv-kinds: call.exact,cond.cmp,expr.const,expr.load,expr.new,expr.test,op.icmpgt,place.local,sealed,stmt.assign,stmt.call,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.ParamJoin.ifStore.tv : _root_.Sem.tv _root_.Ir.doc "review.ParamJoin#ifStore(Lreview/PJV1;I)I" _root_.review.ParamJoin.ifStore [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" _root_.review.ParamJoin.ifStoreCopied _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" _root_.review.ParamJoin.ifStoreCopied _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I"
-- tv-kinds: call.exact,cond.cmp,expr.const,expr.load,expr.new,expr.test,op.icmpgt,place.local,sealed,stmt.assign,stmt.call,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.ParamJoin.ifStoreCopied.tv : _root_.Sem.tv _root_.Ir.doc "review.ParamJoin#ifStoreCopied(Lreview/PJV1;I)I" _root_.review.ParamJoin.ifStoreCopied [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#loopStore(Lreview/PJV1;I)I" _root_.review.ParamJoin.loopStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ParamJoin#loopStore(Lreview/PJV1;I)I" _root_.review.ParamJoin.loopStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ParamJoin#loopStore(Lreview/PJV1;I)I"
-- tv-kinds: call.exact,cond.cmp,expr.binop,expr.const,expr.load,expr.new,expr.test,op.iadd,op.icmpge,op.icmpne,place.local,sealed,stmt.assign,stmt.break,stmt.call,stmt.if,stmt.loop,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.ParamJoin.loopStore.tv : _root_.Sem.tv _root_.Ir.doc "review.ParamJoin#loopStore(Lreview/PJV1;I)I" _root_.review.ParamJoin.loopStore [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
