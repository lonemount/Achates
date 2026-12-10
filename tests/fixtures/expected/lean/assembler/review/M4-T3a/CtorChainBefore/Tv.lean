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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Box#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Box#<init>(J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CtorChainBefore#boxBefore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.Box"

achates_tv_class_position _root_.Ir.doc "review.Box"

achates_tv_word_vertex _root_.Ir.doc "review.Box"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.Pt"

achates_tv_class_position _root_.Ir.doc "review.Pt"

achates_tv_word_vertex _root_.Ir.doc "review.Pt"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.Wrap"

achates_tv_class_position _root_.Ir.doc "review.Wrap"

achates_tv_word_vertex _root_.Ir.doc "review.Wrap"

achates_tv_word_class_closed _root_.Ir.doc "review.Box"

achates_tv_word_class_closed _root_.Ir.doc "review.Pt"

achates_tv_word_class_closed _root_.Ir.doc "review.Wrap"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Box#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Box#<init>(J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CtorChainBefore#boxBefore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_activation_root _root_.Ir.doc "review.Box#<init>(I)V"

achates_tv_active_leaf "active:review.Box#<init>(I)V:0" ["review.Box#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Box#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Box#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Box#<init>(I)V:0") "review.Box#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Box#<init>(I)V") (achates_tv_active% "active:review.Box#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(I)V:0") (achates_tv_active% "active:review.Box#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Box#<init>(I)V" (achates_tv_active% "active:review.Box#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Box#<init>(I)V" (achates_tv_active% "active:review.Box#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "review.Box#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Box#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "review.Box#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(I)V:0") "review.Box#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(I)V:0") (achates_tv_active% "active:review.Box#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(I)V:0") "review.Box#<init>(I)V"

achates_tv_words _root_.Ir.doc "review.Box#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "review.Box#<init>(J)V"

achates_tv_activation_edge _root_.Ir.doc "review.Box#<init>(J)V" "review.Box#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "review.Box#<init>(J)V" "review.Box#<init>(J)V" "review.Box#<init>(I)V"

achates_tv_active_leaf "active:review.Box#<init>(J)V:0" ["review.Box#<init>(I)V", "review.Box#<init>(J)V"]

achates_tv_order_key (achates_tv_active% "active:review.Box#<init>(J)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Box#<init>(J)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Box#<init>(J)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Box#<init>(J)V:0") "review.Box#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.Box#<init>(J)V:0") "review.Box#<init>(J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Box#<init>(I)V") (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Box#<init>(J)V") (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(J)V:0") (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Box#<init>(J)V" (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Box#<init>(J)V" (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_reads _root_.Ir.doc "review.Box#<init>(J)V"

achates_tv_empty_reads _root_.Ir.doc "review.Box#<init>(J)V"

achates_tv_route_record _root_.Ir.doc "review.Box#<init>(J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(J)V:0") "review.Box#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(J)V:0") "review.Box#<init>(J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(J)V:0") (achates_tv_active% "active:review.Box#<init>(J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Box#<init>(J)V:0") "review.Box#<init>(J)V"

achates_tv_words _root_.Ir.doc "review.Box#<init>(J)V"

achates_tv_activation_root _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I" "review.Box#<init>(J)V"

achates_tv_activation_reach _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I" "review.CtorChainBefore#boxBefore(I)I" "review.Box#<init>(J)V"

achates_tv_activation_reach _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I" "review.Box#<init>(J)V" "review.Box#<init>(I)V"

achates_tv_active_leaf "active:review.CtorChainBefore#boxBefore(I)I:0" ["review.Box#<init>(I)V", "review.Box#<init>(J)V", "review.CtorChainBefore#boxBefore(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") "review.Box#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") "review.Box#<init>(J)V"

achates_tv_reached_member (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") "review.CtorChainBefore#boxBefore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Box#<init>(I)V") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Box#<init>(J)V") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I" (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I" (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I"

achates_tv_route_record _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") "review.Box#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") "review.Box#<init>(J)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") "review.CtorChainBefore#boxBefore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#boxBefore(I)I:0") "review.CtorChainBefore#boxBefore(I)I"

achates_tv_words _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_activation_reach _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_activation_edge _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V" "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_activation_reach _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" "review.Pt#<init>(JLreview/Wrap;)V" "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_active_leaf "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0" ["review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I", "review.Pt#<init>(ILreview/Wrap;B)V", "review.Pt#<init>(JLreview/Wrap;)V"]

achates_tv_order_key (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_reached_member (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_reads _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_route_record _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_route_record _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_route_record _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I:0") "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_words _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"

achates_tv_activation_root _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_active_leaf "active:review.Pt#<init>(ILreview/Wrap;B)V:0" ["review.Pt#<init>(ILreview/Wrap;B)V"]

achates_tv_order_key (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V" (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V" (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0")

achates_tv_reads _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_empty_reads _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(ILreview/Wrap;B)V:0") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_words _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_activation_root _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_activation_reach _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V" "review.Pt#<init>(JLreview/Wrap;)V" "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_active_leaf "active:review.Pt#<init>(JLreview/Wrap;)V:0" ["review.Pt#<init>(ILreview/Wrap;B)V", "review.Pt#<init>(JLreview/Wrap;)V"]

achates_tv_order_key (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_reached_member (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V" (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V" (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_reads _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_empty_reads _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") "review.Pt#<init>(ILreview/Wrap;B)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pt#<init>(JLreview/Wrap;)V:0") "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_words _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review.Box"

achates_tv_subclass_index _root_.Ir.doc "review.Box"

achates_tv_class_node_index _root_.Ir.doc "review.Box"

achates_tv_class_last _root_.Ir.doc "review.Box"

achates_tv_tree_root _root_.Ir.doc "review.Box"

achates_tv_class_fields _root_.Ir.doc "review.Box"

achates_tv_class_names _root_.Ir.doc "review.Box"

achates_tv_class_chain _root_.Ir.doc "review.Pt"

achates_tv_subclass_index _root_.Ir.doc "review.Pt"

achates_tv_class_node_index _root_.Ir.doc "review.Pt"

achates_tv_class_last _root_.Ir.doc "review.Pt"

achates_tv_tree_root _root_.Ir.doc "review.Pt"

achates_tv_class_fields _root_.Ir.doc "review.Pt"

achates_tv_class_names _root_.Ir.doc "review.Pt"

achates_tv_class_chain _root_.Ir.doc "review.Wrap"

achates_tv_subclass_index _root_.Ir.doc "review.Wrap"

achates_tv_class_node_index _root_.Ir.doc "review.Wrap"

achates_tv_class_last _root_.Ir.doc "review.Wrap"

achates_tv_tree_root _root_.Ir.doc "review.Wrap"

achates_tv_class_fields _root_.Ir.doc "review.Wrap"

achates_tv_class_names _root_.Ir.doc "review.Wrap"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review.Box"

achates_tv_variant_parent_index _root_.Ir.doc "review.Pt"

achates_tv_variant_parent_index _root_.Ir.doc "review.Wrap"

achates_tv_variant_selected _root_.Ir.doc "review.Box"

achates_tv_variant_selected _root_.Ir.doc "review.Pt"

achates_tv_variant_selected _root_.Ir.doc "review.Wrap"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.Wrap"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.Wrap"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "review.Pt"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review.Box"

achates_tv_value_fields _root_.Ir.doc "review.Pt"

achates_tv_value_fields _root_.Ir.doc "review.Wrap"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.Box"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.Pt"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.Wrap"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Box#<init>(I)V" _root_.review.Box.new_I_V

achates_tv_scalar_entry _root_.Ir.doc "review.Box#<init>(J)V" _root_.review.Box.new_J_V

achates_tv_scalar_entry _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I" _root_.review.CtorChainBefore.boxBefore

achates_tv_scalar_entry _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" _root_.review.CtorChainBefore.ptBefore

achates_tv_scalar_entry _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V" _root_.review.Pt.«new_ILreview/Wrap;B_V»

achates_tv_scalar_entry _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V" _root_.review.Pt.«new_JLreview/Wrap;_V»

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Box#<init>(I)V" _root_.review.Box.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Box#<init>(I)V" _root_.review.Box.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Box#<init>(I)V"
-- tv-kinds: constructor,expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem review.Box.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "review.Box#<init>(I)V" _root_.review.Box.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Box#<init>(J)V" _root_.review.Box.new_J_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Box#<init>(J)V" _root_.review.Box.new_J_V _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Box#<init>(J)V"
-- tv-kinds: call.exact,constructor,expr.const,expr.conv,expr.load,op.l2i,place.field,place.local,stmt.call,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,type.cls
-- tv-covered: yes
theorem review.Box.new_J_V.tv : _root_.Sem.tv _root_.Ir.doc "review.Box#<init>(J)V" _root_.review.Box.new_J_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.CtorChainBefore#boxBefore(I)I" _root_.review.CtorChainBefore.boxBefore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.CtorChainBefore#boxBefore(I)I" _root_.review.CtorChainBefore.boxBefore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.CtorChainBefore#boxBefore(I)I"
-- tv-kinds: call.exact,expr.alen,expr.binop,expr.conv,expr.load,expr.new,op.i2l,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem review.CtorChainBefore.boxBefore.tv : _root_.Sem.tv _root_.Ir.doc "review.CtorChainBefore#boxBefore(I)I" _root_.review.CtorChainBefore.boxBefore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Pt#<init>(ILreview/Wrap;B)V" _root_.review.Pt.«new_ILreview/Wrap;B_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Pt#<init>(ILreview/Wrap;B)V" _root_.review.Pt.«new_ILreview/Wrap;B_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Pt#<init>(ILreview/Wrap;B)V"
-- tv-kinds: constructor,expr.conv,expr.load,op.ofByte,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem review.Pt.«new_ILreview/Wrap;B_V».tv : _root_.Sem.tv _root_.Ir.doc "review.Pt#<init>(ILreview/Wrap;B)V" _root_.review.Pt.«new_ILreview/Wrap;B_V» [2] [(.nonnull 2), (.unshared 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Pt#<init>(JLreview/Wrap;)V" _root_.review.Pt.«new_JLreview/Wrap;_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Pt#<init>(JLreview/Wrap;)V" _root_.review.Pt.«new_JLreview/Wrap;_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Pt#<init>(JLreview/Wrap;)V"
-- tv-kinds: call.exact,constructor,expr.const,expr.conv,expr.load,op.l2i,place.field,place.local,stmt.call,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem review.Pt.«new_JLreview/Wrap;_V».tv : _root_.Sem.tv _root_.Ir.doc "review.Pt#<init>(JLreview/Wrap;)V" _root_.review.Pt.«new_JLreview/Wrap;_V» [2] [(.nonnull 2), (.unshared 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" _root_.review.CtorChainBefore.ptBefore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" _root_.review.CtorChainBefore.ptBefore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I"
-- tv-kinds: call.exact,expr.binop,expr.conv,expr.load,expr.new,op.i2l,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem review.CtorChainBefore.ptBefore.tv : _root_.Sem.tv _root_.Ir.doc "review.CtorChainBefore#ptBefore(Lreview/Wrap;I)I" _root_.review.CtorChainBefore.ptBefore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
