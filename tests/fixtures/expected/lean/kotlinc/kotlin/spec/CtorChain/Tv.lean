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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Chain#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Chain#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Chain#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Chain#<init>(III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorChainKt#sumOf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorChainKt#viaDefault()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CtorChainKt#viaTwo(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Chain"

achates_tv_class_position _root_.Ir.doc "spec.Chain"

achates_tv_word_vertex _root_.Ir.doc "spec.Chain"

achates_tv_word_class_closed _root_.Ir.doc "spec.Chain"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#sumOf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#viaDefault()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#viaTwo(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Chain#<init>()V"

achates_tv_activation_edge _root_.Ir.doc "spec.Chain#<init>()V" "spec.Chain#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Chain#<init>()V" "spec.Chain#<init>()V" "spec.Chain#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.Chain#<init>(I)V" "spec.Chain#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Chain#<init>()V" "spec.Chain#<init>(I)V" "spec.Chain#<init>(II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.Chain#<init>(II)V" "spec.Chain#<init>(III)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Chain#<init>()V" "spec.Chain#<init>(II)V" "spec.Chain#<init>(III)V"

achates_tv_active_leaf "active:spec.Chain#<init>()V:0" ["spec.Chain#<init>()V", "spec.Chain#<init>(I)V", "spec.Chain#<init>(II)V", "spec.Chain#<init>(III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>()V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>()V:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>()V:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>()V:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.Chain#<init>()V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.Chain#<init>()V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.Chain#<init>()V:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>(III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>()V") (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(I)V") (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(II)V") (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(III)V") (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0") (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Chain#<init>()V" (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Chain#<init>()V" (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.Chain#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Chain#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Chain#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Chain#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Chain#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "spec.Chain#<init>(III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>(III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0") (achates_tv_active% "active:spec.Chain#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>()V:0") "spec.Chain#<init>()V"

achates_tv_words _root_.Ir.doc "spec.Chain#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.Chain#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Chain#<init>(I)V" "spec.Chain#<init>(I)V" "spec.Chain#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Chain#<init>(I)V" "spec.Chain#<init>(II)V" "spec.Chain#<init>(III)V"

achates_tv_active_leaf "active:spec.Chain#<init>(I)V:0" ["spec.Chain#<init>(I)V", "spec.Chain#<init>(II)V", "spec.Chain#<init>(III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>(I)V:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>(I)V:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.Chain#<init>(I)V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.Chain#<init>(I)V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.Chain#<init>(I)V:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>(I)V:0") "spec.Chain#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>(I)V:0") "spec.Chain#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>(I)V:0") "spec.Chain#<init>(III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(I)V") (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(II)V") (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(III)V") (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(I)V:0") (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Chain#<init>(I)V" (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Chain#<init>(I)V" (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Chain#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Chain#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(I)V:0") "spec.Chain#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(I)V:0") "spec.Chain#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(I)V:0") "spec.Chain#<init>(III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(I)V:0") (achates_tv_active% "active:spec.Chain#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(I)V:0") "spec.Chain#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Chain#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Chain#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Chain#<init>(II)V" "spec.Chain#<init>(II)V" "spec.Chain#<init>(III)V"

achates_tv_active_leaf "active:spec.Chain#<init>(II)V:0" ["spec.Chain#<init>(II)V", "spec.Chain#<init>(III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>(II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>(II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.Chain#<init>(II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>(II)V:0") "spec.Chain#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>(II)V:0") "spec.Chain#<init>(III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(II)V") (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(III)V") (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(II)V:0") (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Chain#<init>(II)V" (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Chain#<init>(II)V" (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "spec.Chain#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Chain#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(II)V:0") "spec.Chain#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(II)V:0") "spec.Chain#<init>(III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(II)V:0") (achates_tv_active% "active:spec.Chain#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(II)V:0") "spec.Chain#<init>(II)V"

achates_tv_words _root_.Ir.doc "spec.Chain#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "spec.Chain#<init>(III)V"

achates_tv_active_leaf "active:spec.Chain#<init>(III)V:0" ["spec.Chain#<init>(III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Chain#<init>(III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Chain#<init>(III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Chain#<init>(III)V:0") "spec.Chain#<init>(III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(III)V") (achates_tv_active% "active:spec.Chain#<init>(III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(III)V:0") (achates_tv_active% "active:spec.Chain#<init>(III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Chain#<init>(III)V" (achates_tv_active% "active:spec.Chain#<init>(III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Chain#<init>(III)V" (achates_tv_active% "active:spec.Chain#<init>(III)V:0")

achates_tv_reads _root_.Ir.doc "spec.Chain#<init>(III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Chain#<init>(III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(III)V:0") "spec.Chain#<init>(III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(III)V:0") (achates_tv_active% "active:spec.Chain#<init>(III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Chain#<init>(III)V:0") "spec.Chain#<init>(III)V"

achates_tv_words _root_.Ir.doc "spec.Chain#<init>(III)V"

achates_tv_activation_root _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I" "spec.Chain#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I" "spec.CtorChainKt#sumOf(I)I" "spec.Chain#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I" "spec.Chain#<init>(I)V" "spec.Chain#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I" "spec.Chain#<init>(II)V" "spec.Chain#<init>(III)V"

achates_tv_active_leaf "active:spec.CtorChainKt#sumOf(I)I:0" ["spec.Chain#<init>(I)V", "spec.Chain#<init>(II)V", "spec.Chain#<init>(III)V", "spec.CtorChainKt#sumOf(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.Chain#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.Chain#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.Chain#<init>(III)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.CtorChainKt#sumOf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(I)V") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(II)V") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(III)V") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I" (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I" (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.Chain#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.Chain#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.Chain#<init>(III)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.CtorChainKt#sumOf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#sumOf(I)I:0") "spec.CtorChainKt#sumOf(I)I"

achates_tv_words _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_active_leaf "active:spec.CtorChainKt#total(Lspec/Chain;)I:0" ["spec.CtorChainKt#total(Lspec/Chain;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0") "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I" (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I" (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_route_record _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0") "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#total(Lspec/Chain;)I:0") "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_words _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I"

achates_tv_activation_root _root_.Ir.doc "spec.CtorChainKt#viaDefault()I"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" "spec.Chain#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" "spec.CtorChainKt#viaDefault()I" "spec.Chain#<init>()V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" "spec.Chain#<init>()V" "spec.Chain#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" "spec.Chain#<init>(I)V" "spec.Chain#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" "spec.Chain#<init>(II)V" "spec.Chain#<init>(III)V"

achates_tv_active_leaf "active:spec.CtorChainKt#viaDefault()I:0" ["spec.Chain#<init>()V", "spec.Chain#<init>(I)V", "spec.Chain#<init>(II)V", "spec.Chain#<init>(III)V", "spec.CtorChainKt#viaDefault()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 3

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 4

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") 0 8

achates_tv_order (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.Chain#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.Chain#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.Chain#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.Chain#<init>(III)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.CtorChainKt#viaDefault()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>()V") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(I)V") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(II)V") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(III)V") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorChainKt#viaDefault()I") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorChainKt#viaDefault()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorChainKt#viaDefault()I"

achates_tv_route_record _root_.Ir.doc "spec.CtorChainKt#viaDefault()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.Chain#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.Chain#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.Chain#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.Chain#<init>(III)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.CtorChainKt#viaDefault()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaDefault()I:0") "spec.CtorChainKt#viaDefault()I"

achates_tv_words _root_.Ir.doc "spec.CtorChainKt#viaDefault()I"

achates_tv_activation_root _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I" "spec.Chain#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I" "spec.CtorChainKt#viaTwo(II)I" "spec.Chain#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I" "spec.Chain#<init>(II)V" "spec.Chain#<init>(III)V"

achates_tv_active_leaf "active:spec.CtorChainKt#viaTwo(II)I:0" ["spec.Chain#<init>(II)V", "spec.Chain#<init>(III)V", "spec.CtorChainKt#viaTwo(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") "spec.Chain#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") "spec.Chain#<init>(III)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") "spec.CtorChainKt#viaTwo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(II)V") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Chain#<init>(III)V") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I" (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I" (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") "spec.Chain#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") "spec.Chain#<init>(III)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") "spec.CtorChainKt#viaTwo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CtorChainKt#viaTwo(II)I:0") "spec.CtorChainKt#viaTwo(II)I"

achates_tv_words _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Chain"

achates_tv_subclass_index _root_.Ir.doc "spec.Chain"

achates_tv_class_node_index _root_.Ir.doc "spec.Chain"

achates_tv_class_last _root_.Ir.doc "spec.Chain"

achates_tv_tree_root _root_.Ir.doc "spec.Chain"

achates_tv_class_fields _root_.Ir.doc "spec.Chain"

achates_tv_class_names _root_.Ir.doc "spec.Chain"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Chain"

achates_tv_variant_selected _root_.Ir.doc "spec.Chain"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Chain"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Chain"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Chain"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Chain#<init>()V" _root_.spec.Chain.new__V

achates_tv_scalar_entry _root_.Ir.doc "spec.Chain#<init>(I)V" _root_.spec.Chain.new_I_V

achates_tv_scalar_entry _root_.Ir.doc "spec.Chain#<init>(II)V" _root_.spec.Chain.new_II_V

achates_tv_scalar_entry _root_.Ir.doc "spec.Chain#<init>(III)V" _root_.spec.Chain.new_III_V

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I" _root_.spec.CtorChainKt.sumOf

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I" _root_.spec.CtorChainKt.total

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" _root_.spec.CtorChainKt.viaDefault

achates_tv_scalar_entry _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I" _root_.spec.CtorChainKt.viaTwo

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(III)V" _root_.spec.Chain.new_III_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(III)V" _root_.spec.Chain.new_III_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Chain#<init>(III)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Chain.new_III_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Chain#<init>(III)V" _root_.spec.Chain.new_III_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(II)V" _root_.spec.Chain.new_II_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(II)V" _root_.spec.Chain.new_II_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Chain#<init>(II)V"
-- tv-kinds: call.exact,constructor,expr.binop,expr.load,op.iadd,place.local,stmt.call,stmt.return,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Chain.new_II_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Chain#<init>(II)V" _root_.spec.Chain.new_II_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(I)V" _root_.spec.Chain.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>(I)V" _root_.spec.Chain.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Chain#<init>(I)V"
-- tv-kinds: call.exact,constructor,expr.binop,expr.const,expr.load,op.imul,place.local,stmt.call,stmt.return,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Chain.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Chain#<init>(I)V" _root_.spec.Chain.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>()V" _root_.spec.Chain.new__V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Chain#<init>()V" _root_.spec.Chain.new__V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Chain#<init>()V"
-- tv-kinds: call.exact,constructor,expr.const,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Chain.new__V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Chain#<init>()V" _root_.spec.Chain.new__V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#sumOf(I)I" _root_.spec.CtorChainKt.sumOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#sumOf(I)I" _root_.spec.CtorChainKt.sumOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorChainKt#sumOf(I)I"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CtorChainKt.sumOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorChainKt#sumOf(I)I" _root_.spec.CtorChainKt.sumOf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#total(Lspec/Chain;)I" _root_.spec.CtorChainKt.total _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#total(Lspec/Chain;)I" _root_.spec.CtorChainKt.total _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorChainKt#total(Lspec/Chain;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CtorChainKt.total.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorChainKt#total(Lspec/Chain;)I" _root_.spec.CtorChainKt.total [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#viaDefault()I" _root_.spec.CtorChainKt.viaDefault _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#viaDefault()I" _root_.spec.CtorChainKt.viaDefault _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorChainKt#viaDefault()I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,expr.new,op.iadd,op.imul,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CtorChainKt.viaDefault.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorChainKt#viaDefault()I" _root_.spec.CtorChainKt.viaDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#viaTwo(II)I" _root_.spec.CtorChainKt.viaTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CtorChainKt#viaTwo(II)I" _root_.spec.CtorChainKt.viaTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CtorChainKt#viaTwo(II)I"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CtorChainKt.viaTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.CtorChainKt#viaTwo(II)I" _root_.spec.CtorChainKt.viaTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
