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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Sq#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Sq#area()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Sq2#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Sq2#area()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Sq"

achates_tv_class_position _root_.Ir.doc "spec.Sq"

achates_tv_word_vertex _root_.Ir.doc "spec.Sq"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Sq2"

achates_tv_class_position _root_.Ir.doc "spec.Sq2"

achates_tv_word_vertex _root_.Ir.doc "spec.Sq2"

achates_tv_word_class_closed _root_.Ir.doc "spec.Sq"

achates_tv_word_class_closed _root_.Ir.doc "spec.Sq2"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#area()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq2#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq2#area()I"

achates_tv_activation_root _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" "spec.Sq2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" "spec.Sq2#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" "spec.Sq2#area()I"

achates_tv_activation_reach _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" "spec.Sq2#area()I"

achates_tv_active_leaf "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0" ["spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I", "spec.Sq2#<init>(I)V", "spec.Sq2#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") "spec.Sq2#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") "spec.Sq2#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq2#<init>(I)V") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq2#area()I") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Sq2#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Sq2#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") "spec.Sq2#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") "spec.Sq2#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I:0") "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I" "spec.Sq#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I" "spec.DispatchUnreferencedImplKt#viaClass(I)I" "spec.Sq#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I" "spec.Sq#area()I"

achates_tv_activation_reach _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I" "spec.DispatchUnreferencedImplKt#viaClass(I)I" "spec.Sq#area()I"

achates_tv_active_leaf "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0" ["spec.DispatchUnreferencedImplKt#viaClass(I)I", "spec.Sq#<init>(I)V", "spec.Sq#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") "spec.Sq#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") "spec.Sq#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#<init>(I)V") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#area()I") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I" (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I" (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_route_record _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Sq#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Sq#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") "spec.Sq#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") "spec.Sq#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.DispatchUnreferencedImplKt#viaClass(I)I:0") "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_words _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Sq#<init>(I)V"

achates_tv_active_leaf "active:spec.Sq#<init>(I)V:0" ["spec.Sq#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Sq#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Sq#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Sq#<init>(I)V:0") "spec.Sq#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#<init>(I)V") (achates_tv_active% "active:spec.Sq#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#<init>(I)V:0") (achates_tv_active% "active:spec.Sq#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Sq#<init>(I)V" (achates_tv_active% "active:spec.Sq#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Sq#<init>(I)V" (achates_tv_active% "active:spec.Sq#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Sq#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Sq#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#<init>(I)V:0") "spec.Sq#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#<init>(I)V:0") (achates_tv_active% "active:spec.Sq#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#<init>(I)V:0") "spec.Sq#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Sq#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Sq#area()I"

achates_tv_active_leaf "active:spec.Sq#area()I:0" ["spec.Sq#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Sq#area()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Sq#area()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Sq#area()I:0") "spec.Sq#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#area()I") (achates_tv_active% "active:spec.Sq#area()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#area()I:0") (achates_tv_active% "active:spec.Sq#area()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#area()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Sq#area()I" (achates_tv_active% "active:spec.Sq#area()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Sq#area()I" (achates_tv_active% "active:spec.Sq#area()I:0")

achates_tv_reads _root_.Ir.doc "spec.Sq#area()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Sq#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#area()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#area()I:0") "spec.Sq#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#area()I:0") (achates_tv_active% "active:spec.Sq#area()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#area()I:0") "spec.Sq#area()I"

achates_tv_words _root_.Ir.doc "spec.Sq#area()I"

achates_tv_activation_root _root_.Ir.doc "spec.Sq2#<init>(I)V"

achates_tv_active_leaf "active:spec.Sq2#<init>(I)V:0" ["spec.Sq2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Sq2#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Sq2#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Sq2#<init>(I)V:0") "spec.Sq2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq2#<init>(I)V") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Sq2#<init>(I)V" (achates_tv_active% "active:spec.Sq2#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Sq2#<init>(I)V" (achates_tv_active% "active:spec.Sq2#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Sq2#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Sq2#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0") "spec.Sq2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#<init>(I)V:0") "spec.Sq2#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Sq2#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Sq2#area()I"

achates_tv_active_leaf "active:spec.Sq2#area()I:0" ["spec.Sq2#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Sq2#area()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Sq2#area()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Sq2#area()I:0") "spec.Sq2#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq2#area()I") (achates_tv_active% "active:spec.Sq2#area()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#area()I:0") (achates_tv_active% "active:spec.Sq2#area()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#area()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Sq2#area()I" (achates_tv_active% "active:spec.Sq2#area()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Sq2#area()I" (achates_tv_active% "active:spec.Sq2#area()I:0")

achates_tv_reads _root_.Ir.doc "spec.Sq2#area()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Sq2#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#area()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#area()I:0") "spec.Sq2#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#area()I:0") (achates_tv_active% "active:spec.Sq2#area()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq2#area()I:0") "spec.Sq2#area()I"

achates_tv_words _root_.Ir.doc "spec.Sq2#area()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Sq"

achates_tv_subclass_index _root_.Ir.doc "spec.Sq"

achates_tv_class_node_index _root_.Ir.doc "spec.Sq"

achates_tv_class_last _root_.Ir.doc "spec.Sq"

achates_tv_tree_root _root_.Ir.doc "spec.Sq"

achates_tv_class_fields _root_.Ir.doc "spec.Sq"

achates_tv_class_names _root_.Ir.doc "spec.Sq"

achates_tv_class_chain _root_.Ir.doc "spec.Sq2"

achates_tv_subclass_index _root_.Ir.doc "spec.Sq2"

achates_tv_class_node_index _root_.Ir.doc "spec.Sq2"

achates_tv_class_last _root_.Ir.doc "spec.Sq2"

achates_tv_tree_root _root_.Ir.doc "spec.Sq2"

achates_tv_class_fields _root_.Ir.doc "spec.Sq2"

achates_tv_class_names _root_.Ir.doc "spec.Sq2"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Sq"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Sq2"

achates_tv_variant_selected _root_.Ir.doc "spec.Sq"

achates_tv_variant_selected _root_.Ir.doc "spec.Sq2"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Sq"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Sq"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Sq2"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Sq2"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Sq"

achates_tv_value_fields _root_.Ir.doc "spec.Sq2"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq2"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" _root_.spec.DispatchUnreferencedImplKt.viaAbstractOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I" _root_.spec.DispatchUnreferencedImplKt.viaClass

achates_tv_scalar_entry _root_.Ir.doc "spec.Sq#<init>(I)V" _root_.spec.Sq.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Sq#area()I" _root_.spec.Sq.area

achates_tv_scalar_entry _root_.Ir.doc "spec.Sq2#<init>(I)V" _root_.spec.Sq2.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Sq2#area()I" _root_.spec.Sq2.area

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq2#<init>(I)V" _root_.spec.Sq2.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq2#<init>(I)V" _root_.spec.Sq2.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Sq2#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Sq2.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Sq2#<init>(I)V" _root_.spec.Sq2.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq2#area()I" _root_.spec.Sq2.area _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq2#area()I" _root_.spec.Sq2.area _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Sq2#area()I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Sq2.area.tv : _root_.Sem.tv _root_.Ir.doc "spec.Sq2#area()I" _root_.spec.Sq2.area [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" _root_.spec.DispatchUnreferencedImplKt.viaAbstractOnly _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" _root_.spec.DispatchUnreferencedImplKt.viaAbstractOnly _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I"
-- tv-kinds: call.cha,call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.DispatchUnreferencedImplKt.viaAbstractOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaAbstractOnly(I)I" _root_.spec.DispatchUnreferencedImplKt.viaAbstractOnly [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#<init>(I)V" _root_.spec.Sq.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#<init>(I)V" _root_.spec.Sq.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Sq#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Sq.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Sq#<init>(I)V" _root_.spec.Sq.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#area()I" _root_.spec.Sq.area _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#area()I" _root_.spec.Sq.area _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Sq#area()I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Sq.area.tv : _root_.Sem.tv _root_.Ir.doc "spec.Sq#area()I" _root_.spec.Sq.area [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.DispatchUnreferencedImplKt#viaClass(I)I" _root_.spec.DispatchUnreferencedImplKt.viaClass _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.DispatchUnreferencedImplKt#viaClass(I)I" _root_.spec.DispatchUnreferencedImplKt.viaClass _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.DispatchUnreferencedImplKt#viaClass(I)I"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.DispatchUnreferencedImplKt.viaClass.tv : _root_.Sem.tv _root_.Ir.doc "spec.DispatchUnreferencedImplKt#viaClass(I)I" _root_.spec.DispatchUnreferencedImplKt.viaClass [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
