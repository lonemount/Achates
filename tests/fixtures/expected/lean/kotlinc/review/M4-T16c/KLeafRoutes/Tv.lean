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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.KCtr#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.KCtr#next()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.KFrame#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.KFrame#k2()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.KCtr"

achates_tv_class_position _root_.Ir.doc "review.KCtr"

achates_tv_word_vertex _root_.Ir.doc "review.KCtr"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.KFrame"

achates_tv_class_position _root_.Ir.doc "review.KFrame"

achates_tv_word_vertex _root_.Ir.doc "review.KFrame"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.KOpen"

achates_tv_class_position _root_.Ir.doc "review.KOpen"

achates_tv_word_vertex _root_.Ir.doc "review.KOpen"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.KSub"

achates_tv_class_position _root_.Ir.doc "review.KSub"

achates_tv_word_vertex _root_.Ir.doc "review.KSub"

achates_tv_word_reaches _root_.Ir.doc "leaf" "review.KFrame" "review.KCtr"

achates_tv_word_class_closed _root_.Ir.doc "review.KCtr"

achates_tv_word_class_closed _root_.Ir.doc "review.KFrame"

achates_tv_word_class_closed _root_.Ir.doc "review.KOpen"

achates_tv_word_class_closed _root_.Ir.doc "review.KSub"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.KCtr#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.KCtr#next()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.KFrame#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.KFrame#k2()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_activation_root _root_.Ir.doc "review.KCtr#<init>(I)V"

achates_tv_active_leaf "active:review.KCtr#<init>(I)V:0" ["review.KCtr#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.KCtr#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.KCtr#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.KCtr#<init>(I)V:0") "review.KCtr#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KCtr#<init>(I)V") (achates_tv_active% "active:review.KCtr#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#<init>(I)V:0") (achates_tv_active% "active:review.KCtr#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.KCtr#<init>(I)V" (achates_tv_active% "active:review.KCtr#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.KCtr#<init>(I)V" (achates_tv_active% "active:review.KCtr#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "review.KCtr#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.KCtr#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "review.KCtr#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#<init>(I)V:0") "review.KCtr#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#<init>(I)V:0") (achates_tv_active% "active:review.KCtr#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#<init>(I)V:0") "review.KCtr#<init>(I)V"

achates_tv_words _root_.Ir.doc "review.KCtr#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "review.KCtr#next()I"

achates_tv_active_leaf "active:review.KCtr#next()I:0" ["review.KCtr#next()I"]

achates_tv_order_key (achates_tv_active% "active:review.KCtr#next()I:0") 0

achates_tv_order (achates_tv_active% "active:review.KCtr#next()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.KCtr#next()I:0") "review.KCtr#next()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KCtr#next()I") (achates_tv_active% "active:review.KCtr#next()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#next()I:0") (achates_tv_active% "active:review.KCtr#next()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#next()I:0")

achates_tv_activation_included _root_.Ir.doc "review.KCtr#next()I" (achates_tv_active% "active:review.KCtr#next()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.KCtr#next()I" (achates_tv_active% "active:review.KCtr#next()I:0")

achates_tv_reads _root_.Ir.doc "review.KCtr#next()I"

achates_tv_empty_reads _root_.Ir.doc "review.KCtr#next()I"

achates_tv_route_record _root_.Ir.doc "review.KCtr#next()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#next()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#next()I:0") "review.KCtr#next()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#next()I:0") (achates_tv_active% "active:review.KCtr#next()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KCtr#next()I:0") "review.KCtr#next()I"

achates_tv_words _root_.Ir.doc "review.KCtr#next()I"

achates_tv_activation_root _root_.Ir.doc "review.KFrame#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "review.KFrame#<init>(I)V" "review.KCtr#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.KFrame#<init>(I)V" "review.KFrame#<init>(I)V" "review.KCtr#<init>(I)V"

achates_tv_active_leaf "active:review.KFrame#<init>(I)V:0" ["review.KCtr#<init>(I)V", "review.KFrame#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.KFrame#<init>(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.KFrame#<init>(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.KFrame#<init>(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.KFrame#<init>(I)V:0") "review.KCtr#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.KFrame#<init>(I)V:0") "review.KFrame#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KCtr#<init>(I)V") (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KFrame#<init>(I)V") (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#<init>(I)V:0") (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.KFrame#<init>(I)V" (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.KFrame#<init>(I)V" (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "review.KFrame#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.KFrame#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "review.KFrame#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#<init>(I)V:0") "review.KCtr#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#<init>(I)V:0") "review.KFrame#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#<init>(I)V:0") (achates_tv_active% "active:review.KFrame#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#<init>(I)V:0") "review.KFrame#<init>(I)V"

achates_tv_words _root_.Ir.doc "review.KFrame#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "review.KFrame#k2()I"

achates_tv_active_leaf "active:review.KFrame#k2()I:0" ["review.KFrame#k2()I"]

achates_tv_order_key (achates_tv_active% "active:review.KFrame#k2()I:0") 0

achates_tv_order (achates_tv_active% "active:review.KFrame#k2()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.KFrame#k2()I:0") "review.KFrame#k2()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KFrame#k2()I") (achates_tv_active% "active:review.KFrame#k2()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#k2()I:0") (achates_tv_active% "active:review.KFrame#k2()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#k2()I:0")

achates_tv_activation_included _root_.Ir.doc "review.KFrame#k2()I" (achates_tv_active% "active:review.KFrame#k2()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.KFrame#k2()I" (achates_tv_active% "active:review.KFrame#k2()I:0")

achates_tv_reads _root_.Ir.doc "review.KFrame#k2()I"

achates_tv_empty_reads _root_.Ir.doc "review.KFrame#k2()I"

achates_tv_route_record _root_.Ir.doc "review.KFrame#k2()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#k2()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#k2()I:0") "review.KFrame#k2()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#k2()I:0") (achates_tv_active% "active:review.KFrame#k2()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KFrame#k2()I:0") "review.KFrame#k2()I"

achates_tv_words _root_.Ir.doc "review.KFrame#k2()I"

achates_tv_activation_root _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_active_leaf "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0" ["review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"]

achates_tv_order_key (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0") 0

achates_tv_order (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0") "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0")

achates_tv_activation_included _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I" (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I" (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0")

achates_tv_reads _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_empty_reads _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_route_record _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0") "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#frameK(Lreview/KFrame;)I:0") "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_words _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"

achates_tv_activation_root _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_activation_edge _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" "review.KCtr#next()I"

achates_tv_activation_reach _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" "review.KCtr#next()I"

achates_tv_active_leaf "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0" ["review.KCtr#next()I", "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"]

achates_tv_order_key (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") "review.KCtr#next()I"

achates_tv_reached_member (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KCtr#next()I") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_activation_included _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_reads _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_empty_reads _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_route_record _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") "review.KCtr#next()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#tickK(Lreview/KCtr;)I:0") "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_words _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"

achates_tv_activation_root _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_active_leaf "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0" ["review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"]

achates_tv_order_key (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0") 0

achates_tv_order (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0") "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0")

achates_tv_activation_included _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I" (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I" (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0")

achates_tv_reads _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_empty_reads _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_route_record _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0") "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I:0") "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_words _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review.KCtr"

achates_tv_subclass_index _root_.Ir.doc "review.KCtr"

achates_tv_class_node_index _root_.Ir.doc "review.KCtr"

achates_tv_class_last _root_.Ir.doc "review.KCtr"

achates_tv_tree_root _root_.Ir.doc "review.KCtr"

achates_tv_class_fields _root_.Ir.doc "review.KCtr"

achates_tv_class_names _root_.Ir.doc "review.KCtr"

achates_tv_class_chain _root_.Ir.doc "review.KFrame"

achates_tv_subclass_index _root_.Ir.doc "review.KFrame"

achates_tv_class_node_index _root_.Ir.doc "review.KFrame"

achates_tv_class_last _root_.Ir.doc "review.KFrame"

achates_tv_tree_root _root_.Ir.doc "review.KFrame"

achates_tv_class_fields _root_.Ir.doc "review.KFrame"

achates_tv_class_names _root_.Ir.doc "review.KFrame"

achates_tv_class_chain _root_.Ir.doc "review.KOpen"

achates_tv_subclass_index _root_.Ir.doc "review.KOpen"

achates_tv_class_node_index _root_.Ir.doc "review.KOpen"

achates_tv_class_last _root_.Ir.doc "review.KOpen"

achates_tv_tree_root _root_.Ir.doc "review.KOpen"

achates_tv_class_fields _root_.Ir.doc "review.KOpen"

achates_tv_class_names _root_.Ir.doc "review.KOpen"

achates_tv_class_chain _root_.Ir.doc "review.KSub"

achates_tv_subclass_index _root_.Ir.doc "review.KSub"

achates_tv_class_node_index _root_.Ir.doc "review.KSub"

achates_tv_class_last _root_.Ir.doc "review.KSub"

achates_tv_tree_root _root_.Ir.doc "review.KSub"

achates_tv_class_fields _root_.Ir.doc "review.KSub"

achates_tv_class_names _root_.Ir.doc "review.KSub"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review.KCtr"

achates_tv_variant_parent_index _root_.Ir.doc "review.KFrame"

achates_tv_variant_parent_index _root_.Ir.doc "review.KOpen"

achates_tv_variant_parent_index _root_.Ir.doc "review.KSub"

achates_tv_variant_selected _root_.Ir.doc "review.KCtr"

achates_tv_variant_selected _root_.Ir.doc "review.KFrame"

achates_tv_variant_selected _root_.Ir.doc "review.KOpen"

achates_tv_variant_selected _root_.Ir.doc "review.KSub"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.KCtr"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.KCtr"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.KFrame"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.KOpen"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.KOpen"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.KSub"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.KSub"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.KFrame"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "review.KCtr"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review.KCtr"

achates_tv_value_fields _root_.Ir.doc "review.KFrame"

achates_tv_value_fields _root_.Ir.doc "review.KOpen"

achates_tv_value_fields _root_.Ir.doc "review.KSub"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.KCtr"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.KFrame"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.KCtr#<init>(I)V" _root_.review.KCtr.new

achates_tv_scalar_entry _root_.Ir.doc "review.KCtr#next()I" _root_.review.KCtr.next

achates_tv_scalar_entry _root_.Ir.doc "review.KFrame#<init>(I)V" _root_.review.KFrame.new

achates_tv_scalar_entry _root_.Ir.doc "review.KFrame#k2()I" _root_.review.KFrame.k2

achates_tv_scalar_entry _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I" _root_.review.KLeafRoutesKt.frameK

achates_tv_scalar_entry _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" _root_.review.KLeafRoutesKt.tickK

achates_tv_scalar_entry _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I" _root_.review.KLeafRoutesKt.useKCtr

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KCtr#<init>(I)V" _root_.review.KCtr.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KCtr#<init>(I)V" _root_.review.KCtr.new _root_.Sem.Tv.Direction.backward

-- tv-method: "review.KCtr#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem review.KCtr.new.tv : _root_.Sem.tv _root_.Ir.doc "review.KCtr#<init>(I)V" _root_.review.KCtr.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KCtr#next()I" _root_.review.KCtr.next _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KCtr#next()I" _root_.review.KCtr.next _root_.Sem.Tv.Direction.backward

-- tv-method: "review.KCtr#next()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem review.KCtr.next.tv : _root_.Sem.tv _root_.Ir.doc "review.KCtr#next()I" _root_.review.KCtr.next [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KFrame#<init>(I)V" _root_.review.KFrame.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KFrame#<init>(I)V" _root_.review.KFrame.new _root_.Sem.Tv.Direction.backward

-- tv-method: "review.KFrame#<init>(I)V"
-- tv-kinds: call.exact,constructor,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem review.KFrame.new.tv : _root_.Sem.tv _root_.Ir.doc "review.KFrame#<init>(I)V" _root_.review.KFrame.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KFrame#k2()I" _root_.review.KFrame.k2 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KFrame#k2()I" _root_.review.KFrame.k2 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.KFrame#k2()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.KFrame.k2.tv : _root_.Sem.tv _root_.Ir.doc "review.KFrame#k2()I" _root_.review.KFrame.k2 [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I" _root_.review.KLeafRoutesKt.frameK _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I" _root_.review.KLeafRoutesKt.frameK _root_.Sem.Tv.Direction.backward

-- tv-method: "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.KLeafRoutesKt.frameK.tv : _root_.Sem.tv _root_.Ir.doc "review.KLeafRoutesKt#frameK(Lreview/KFrame;)I" _root_.review.KLeafRoutesKt.frameK [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" _root_.review.KLeafRoutesKt.tickK _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" _root_.review.KLeafRoutesKt.tickK _root_.Sem.Tv.Direction.backward

-- tv-method: "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I"
-- tv-kinds: call.exact,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem review.KLeafRoutesKt.tickK.tv : _root_.Sem.tv _root_.Ir.doc "review.KLeafRoutesKt#tickK(Lreview/KCtr;)I" _root_.review.KLeafRoutesKt.tickK [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I" _root_.review.KLeafRoutesKt.useKCtr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I" _root_.review.KLeafRoutesKt.useKCtr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.KLeafRoutesKt.useKCtr.tv : _root_.Sem.tv _root_.Ir.doc "review.KLeafRoutesKt#useKCtr(Lreview/KCtr;)I" _root_.review.KLeafRoutesKt.useKCtr [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
