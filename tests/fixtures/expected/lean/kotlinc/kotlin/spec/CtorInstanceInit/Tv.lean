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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Init#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Init#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Init#<init>(J)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Init"

achates_tv_class_position _root_.Ir.doc "spec.Init"

achates_tv_word_vertex _root_.Ir.doc "spec.Init"

achates_tv_word_class_closed _root_.Ir.doc "spec.Init"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>(J)V"

achates_tv_activation_root _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I" "spec.Init#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I" "spec.CtorInstanceInitKt#probe(I)I" "spec.Init#<init>(I)V"

achates_tv_active_leaf "active:spec.CtorInstanceInitKt#probe(I)I:0" ["spec.CtorInstanceInitKt#probe(I)I", "spec.Init#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") "spec.Init#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Init#<init>(I)V") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I" (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I" (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Init#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") "spec.Init#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probe(I)I:0") "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_words _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I" "spec.Init#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I" "spec.CtorInstanceInitKt#probeDefault()I" "spec.Init#<init>()V"

achates_tv_active_leaf "active:spec.CtorInstanceInitKt#probeDefault()I:0" ["spec.CtorInstanceInitKt#probeDefault()I", "spec.Init#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") "spec.Init#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Init#<init>()V") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I" (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I" (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_route_record _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_route_record _root_.Ir.doc "spec.Init#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") "spec.Init#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeDefault()I:0") "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_words _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I"

achates_tv_activation_root _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I" "spec.Init#<init>(J)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I" "spec.CtorInstanceInitKt#probeLong(J)I" "spec.Init#<init>(J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.Init#<init>(J)V" "spec.Init#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I" "spec.Init#<init>(J)V" "spec.Init#<init>(I)V"

achates_tv_active_leaf "active:spec.CtorInstanceInitKt#probeLong(J)I:0" ["spec.CtorInstanceInitKt#probeLong(J)I", "spec.Init#<init>(I)V", "spec.Init#<init>(J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") "spec.Init#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") "spec.Init#<init>(J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Init#<init>(I)V") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Init#<init>(J)V") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I" (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I" (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_route_record _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_route_record _root_.Ir.doc "spec.Init#<init>(J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") "spec.Init#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") "spec.Init#<init>(J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorInstanceInitKt#probeLong(J)I:0") "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_words _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.Init#<init>()V"

achates_tv_active_leaf "active:spec.Init#<init>()V:0" ["spec.Init#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:spec.Init#<init>()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Init#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Init#<init>()V:0") "spec.Init#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Init#<init>()V") (achates_tv_active% "active:spec.Init#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>()V:0") (achates_tv_active% "active:spec.Init#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Init#<init>()V" (achates_tv_active% "active:spec.Init#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Init#<init>()V" (achates_tv_active% "active:spec.Init#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.Init#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Init#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>()V:0") "spec.Init#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>()V:0") (achates_tv_active% "active:spec.Init#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>()V:0") "spec.Init#<init>()V"

achates_tv_words _root_.Ir.doc "spec.Init#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.Init#<init>(I)V"

achates_tv_active_leaf "active:spec.Init#<init>(I)V:0" ["spec.Init#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Init#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Init#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Init#<init>(I)V:0") "spec.Init#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Init#<init>(I)V") (achates_tv_active% "active:spec.Init#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(I)V:0") (achates_tv_active% "active:spec.Init#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Init#<init>(I)V" (achates_tv_active% "active:spec.Init#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Init#<init>(I)V" (achates_tv_active% "active:spec.Init#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Init#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Init#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(I)V:0") "spec.Init#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(I)V:0") (achates_tv_active% "active:spec.Init#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(I)V:0") "spec.Init#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Init#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Init#<init>(J)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Init#<init>(J)V" "spec.Init#<init>(J)V" "spec.Init#<init>(I)V"

achates_tv_active_leaf "active:spec.Init#<init>(J)V:0" ["spec.Init#<init>(I)V", "spec.Init#<init>(J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Init#<init>(J)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Init#<init>(J)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.Init#<init>(J)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Init#<init>(J)V:0") "spec.Init#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Init#<init>(J)V:0") "spec.Init#<init>(J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Init#<init>(I)V") (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Init#<init>(J)V") (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(J)V:0") (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Init#<init>(J)V" (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Init#<init>(J)V" (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_reads _root_.Ir.doc "spec.Init#<init>(J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Init#<init>(J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(J)V:0") "spec.Init#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(J)V:0") "spec.Init#<init>(J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(J)V:0") (achates_tv_active% "active:spec.Init#<init>(J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Init#<init>(J)V:0") "spec.Init#<init>(J)V"

achates_tv_words _root_.Ir.doc "spec.Init#<init>(J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Init"

achates_tv_subclass_index _root_.Ir.doc "spec.Init"

achates_tv_class_node_index _root_.Ir.doc "spec.Init"

achates_tv_class_last _root_.Ir.doc "spec.Init"

achates_tv_tree_root _root_.Ir.doc "spec.Init"

achates_tv_class_fields _root_.Ir.doc "spec.Init"

achates_tv_class_names _root_.Ir.doc "spec.Init"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Init"

achates_tv_variant_selected _root_.Ir.doc "spec.Init"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Init"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Init"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Init"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I" _root_.spec.CtorInstanceInitKt.probe

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I" _root_.spec.CtorInstanceInitKt.probeDefault

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I" _root_.spec.CtorInstanceInitKt.probeLong

achates_tv_scalar_entry _root_.Ir.doc "spec.Init#<init>()V" _root_.spec.Init.new__V

achates_tv_scalar_entry _root_.Ir.doc "spec.Init#<init>(I)V" _root_.spec.Init.new_I_V

achates_tv_scalar_entry _root_.Ir.doc "spec.Init#<init>(J)V" _root_.spec.Init.new_J_V

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>(I)V" _root_.spec.Init.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>(I)V" _root_.spec.Init.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Init#<init>(I)V"
-- tv-kinds: constructor,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.imul,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,type.cls
-- tv-covered: yes
theorem spec.Init.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Init#<init>(I)V" _root_.spec.Init.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probe(I)I" _root_.spec.CtorInstanceInitKt.probe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probe(I)I" _root_.spec.CtorInstanceInitKt.probe _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorInstanceInitKt#probe(I)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.conv,expr.load,expr.new,op.iadd,op.imul,op.l2i,op.lshr,place.elem,place.field,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr,type.cls
-- tv-covered: yes
theorem spec.CtorInstanceInitKt.probe.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorInstanceInitKt#probe(I)I" _root_.spec.CtorInstanceInitKt.probe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>()V" _root_.spec.Init.new__V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>()V" _root_.spec.Init.new__V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Init#<init>()V"
-- tv-kinds: constructor,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.imul,op.isub,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,type.cls
-- tv-covered: yes
theorem spec.Init.new__V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Init#<init>()V" _root_.spec.Init.new__V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probeDefault()I" _root_.spec.CtorInstanceInitKt.probeDefault _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probeDefault()I" _root_.spec.CtorInstanceInitKt.probeDefault _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorInstanceInitKt#probeDefault()I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.conv,expr.load,expr.new,op.iadd,op.imul,op.l2i,op.lshr,place.elem,place.field,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr,type.cls
-- tv-covered: yes
theorem spec.CtorInstanceInitKt.probeDefault.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorInstanceInitKt#probeDefault()I" _root_.spec.CtorInstanceInitKt.probeDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>(J)V" _root_.spec.Init.new_J_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Init#<init>(J)V" _root_.spec.Init.new_J_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Init#<init>(J)V"
-- tv-kinds: call.exact,constructor,expr.conv,expr.load,op.l2i,place.local,stmt.call,stmt.return,type.I,type.J,type.V,type.arr,type.cls
-- tv-covered: yes
theorem spec.Init.new_J_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Init#<init>(J)V" _root_.spec.Init.new_J_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probeLong(J)I" _root_.spec.CtorInstanceInitKt.probeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorInstanceInitKt#probeLong(J)I" _root_.spec.CtorInstanceInitKt.probeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorInstanceInitKt#probeLong(J)I"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr,type.cls
-- tv-covered: yes
theorem spec.CtorInstanceInitKt.probeLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorInstanceInitKt#probeLong(J)I" _root_.spec.CtorInstanceInitKt.probeLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
