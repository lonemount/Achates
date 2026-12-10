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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallChaKt#areaNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallChaKt#callsInside(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Sq#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Sq#area()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Sq#cells()[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Sq#grow(I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Sq"

achates_tv_class_position _root_.Ir.doc "spec.Sq"

achates_tv_word_vertex _root_.Ir.doc "spec.Sq"

achates_tv_word_class_closed _root_.Ir.doc "spec.Sq"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#areaNew(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#callsInside(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#area()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#cells()[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#grow(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallChaKt#areaNew(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallChaKt#areaNew(I)I" "spec.Sq#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#areaNew(I)I" "spec.CallChaKt#areaNew(I)I" "spec.Sq#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallChaKt#areaNew(I)I" "spec.Sq#area()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#areaNew(I)I" "spec.CallChaKt#areaNew(I)I" "spec.Sq#area()I"

achates_tv_active_leaf "active:spec.CallChaKt#areaNew(I)I:0" ["spec.CallChaKt#areaNew(I)I", "spec.Sq#<init>(I)V", "spec.Sq#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") "spec.CallChaKt#areaNew(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") "spec.Sq#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") "spec.Sq#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallChaKt#areaNew(I)I") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#<init>(I)V") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#area()I") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallChaKt#areaNew(I)I" (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallChaKt#areaNew(I)I" (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallChaKt#areaNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallChaKt#areaNew(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallChaKt#areaNew(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Sq#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Sq#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") "spec.CallChaKt#areaNew(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") "spec.Sq#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") "spec.Sq#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaNew(I)I:0") "spec.CallChaKt#areaNew(I)I"

achates_tv_words _root_.Ir.doc "spec.CallChaKt#areaNew(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I" "spec.Sq#area()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I" "spec.CallChaKt#areaOf(Lspec/Sq;)I" "spec.Sq#area()I"

achates_tv_active_leaf "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0" ["spec.CallChaKt#areaOf(Lspec/Sq;)I", "spec.Sq#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") "spec.Sq#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#area()I") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I" (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I" (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_route_record _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") "spec.Sq#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#areaOf(Lspec/Sq;)I:0") "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_words _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallChaKt#callsInside(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallChaKt#callsInside(I)I" "spec.CallChaKt#areaNew(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#callsInside(I)I" "spec.CallChaKt#callsInside(I)I" "spec.CallChaKt#areaNew(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#callsInside(I)I" "spec.CallChaKt#areaNew(I)I" "spec.Sq#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#callsInside(I)I" "spec.CallChaKt#areaNew(I)I" "spec.Sq#area()I"

achates_tv_active_leaf "active:spec.CallChaKt#callsInside(I)I:0" ["spec.CallChaKt#areaNew(I)I", "spec.CallChaKt#callsInside(I)I", "spec.Sq#<init>(I)V", "spec.Sq#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.CallChaKt#areaNew(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.CallChaKt#callsInside(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.Sq#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.Sq#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallChaKt#areaNew(I)I") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallChaKt#callsInside(I)I") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#<init>(I)V") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#area()I") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallChaKt#callsInside(I)I" (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallChaKt#callsInside(I)I" (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallChaKt#callsInside(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallChaKt#callsInside(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallChaKt#callsInside(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.CallChaKt#areaNew(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.CallChaKt#callsInside(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.Sq#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.Sq#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#callsInside(I)I:0") "spec.CallChaKt#callsInside(I)I"

achates_tv_words _root_.Ir.doc "spec.CallChaKt#callsInside(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" "spec.Sq#cells()[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" "spec.Sq#cells()[I"

achates_tv_active_leaf "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0" ["spec.CallChaKt#cellsOf(Lspec/Sq;)[I", "spec.Sq#cells()[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") "spec.Sq#cells()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#cells()[I") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_route_record _root_.Ir.doc "spec.Sq#cells()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") "spec.Sq#cells()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#cellsOf(Lspec/Sq;)[I:0") "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_words _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I" "spec.Sq#area()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I" "spec.CallChaKt#grow(Lspec/Sq;I)I" "spec.Sq#area()I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I" "spec.Sq#grow(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I" "spec.CallChaKt#grow(Lspec/Sq;I)I" "spec.Sq#grow(I)V"

achates_tv_active_leaf "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0" ["spec.CallChaKt#grow(Lspec/Sq;I)I", "spec.Sq#area()I", "spec.Sq#grow(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") "spec.Sq#area()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") "spec.Sq#grow(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#area()I") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#grow(I)V") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I" (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I" (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_route_record _root_.Ir.doc "spec.Sq#grow(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") "spec.Sq#area()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") "spec.Sq#grow(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallChaKt#grow(Lspec/Sq;I)I:0") "spec.CallChaKt#grow(Lspec/Sq;I)I"

achates_tv_words _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I"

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

achates_tv_activation_root _root_.Ir.doc "spec.Sq#cells()[I"

achates_tv_active_leaf "active:spec.Sq#cells()[I:0" ["spec.Sq#cells()[I"]

achates_tv_order_key (achates_tv_active% "active:spec.Sq#cells()[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Sq#cells()[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Sq#cells()[I:0") "spec.Sq#cells()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#cells()[I") (achates_tv_active% "active:spec.Sq#cells()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#cells()[I:0") (achates_tv_active% "active:spec.Sq#cells()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#cells()[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Sq#cells()[I" (achates_tv_active% "active:spec.Sq#cells()[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Sq#cells()[I" (achates_tv_active% "active:spec.Sq#cells()[I:0")

achates_tv_reads _root_.Ir.doc "spec.Sq#cells()[I"

achates_tv_empty_reads _root_.Ir.doc "spec.Sq#cells()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#cells()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#cells()[I:0") "spec.Sq#cells()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#cells()[I:0") (achates_tv_active% "active:spec.Sq#cells()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#cells()[I:0") "spec.Sq#cells()[I"

achates_tv_words _root_.Ir.doc "spec.Sq#cells()[I"

achates_tv_activation_root _root_.Ir.doc "spec.Sq#grow(I)V"

achates_tv_active_leaf "active:spec.Sq#grow(I)V:0" ["spec.Sq#grow(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Sq#grow(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Sq#grow(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Sq#grow(I)V:0") "spec.Sq#grow(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Sq#grow(I)V") (achates_tv_active% "active:spec.Sq#grow(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#grow(I)V:0") (achates_tv_active% "active:spec.Sq#grow(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#grow(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Sq#grow(I)V" (achates_tv_active% "active:spec.Sq#grow(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Sq#grow(I)V" (achates_tv_active% "active:spec.Sq#grow(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Sq#grow(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Sq#grow(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#grow(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#grow(I)V:0") "spec.Sq#grow(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#grow(I)V:0") (achates_tv_active% "active:spec.Sq#grow(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Sq#grow(I)V:0") "spec.Sq#grow(I)V"

achates_tv_words _root_.Ir.doc "spec.Sq#grow(I)V"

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

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Sq"

achates_tv_variant_selected _root_.Ir.doc "spec.Sq"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Sq"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Sq"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Sq"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.Sq.cells.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.Sq.cells.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.Sq.cells.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallChaKt#areaNew(I)I" _root_.spec.CallChaKt.areaNew

achates_tv_scalar_entry _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I" _root_.spec.CallChaKt.areaOf

achates_tv_scalar_entry _root_.Ir.doc "spec.CallChaKt#callsInside(I)I" _root_.spec.CallChaKt.callsInside

achates_tv_scalar_entry _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" _root_.spec.CallChaKt.cellsOf

achates_tv_scalar_entry _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I" _root_.spec.CallChaKt.grow

achates_tv_scalar_entry _root_.Ir.doc "spec.Sq#<init>(I)V" _root_.spec.Sq.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Sq#area()I" _root_.spec.Sq.area

achates_tv_scalar_entry _root_.Ir.doc "spec.Sq#cells()[I" _root_.spec.Sq.cells

achates_tv_scalar_entry _root_.Ir.doc "spec.Sq#grow(I)V" _root_.spec.Sq.grow

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#<init>(I)V" _root_.spec.Sq.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#<init>(I)V" _root_.spec.Sq.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Sq#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Sq.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Sq#<init>(I)V" _root_.spec.Sq.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#area()I" _root_.spec.Sq.area _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#area()I" _root_.spec.Sq.area _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Sq#area()I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Sq.area.tv : _root_.Sem.tv _root_.Ir.doc "spec.Sq#area()I" _root_.spec.Sq.area [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#areaNew(I)I" _root_.spec.CallChaKt.areaNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#areaNew(I)I" _root_.spec.CallChaKt.areaNew _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallChaKt#areaNew(I)I"
-- tv-kinds: call.cha,call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CallChaKt.areaNew.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallChaKt#areaNew(I)I" _root_.spec.CallChaKt.areaNew [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#areaOf(Lspec/Sq;)I" _root_.spec.CallChaKt.areaOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#areaOf(Lspec/Sq;)I" _root_.spec.CallChaKt.areaOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallChaKt#areaOf(Lspec/Sq;)I"
-- tv-kinds: call.cha,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CallChaKt.areaOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallChaKt#areaOf(Lspec/Sq;)I" _root_.spec.CallChaKt.areaOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#callsInside(I)I" _root_.spec.CallChaKt.callsInside _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#callsInside(I)I" _root_.spec.CallChaKt.callsInside _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallChaKt#callsInside(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallChaKt.callsInside.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallChaKt#callsInside(I)I" _root_.spec.CallChaKt.callsInside [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#cells()[I" _root_.spec.Sq.cells _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#cells()[I" _root_.spec.Sq.cells _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Sq#cells()[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.field,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,type.cls
-- tv-covered: yes
theorem spec.Sq.cells.tv : _root_.Sem.tv _root_.Ir.doc "spec.Sq#cells()[I" _root_.spec.Sq.cells [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" _root_.spec.CallChaKt.cellsOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" _root_.spec.CallChaKt.cellsOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallChaKt#cellsOf(Lspec/Sq;)[I"
-- tv-kinds: call.cha,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem spec.CallChaKt.cellsOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallChaKt#cellsOf(Lspec/Sq;)[I" _root_.spec.CallChaKt.cellsOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#grow(I)V" _root_.spec.Sq.grow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Sq#grow(I)V" _root_.spec.Sq.grow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Sq#grow(I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Sq.grow.tv : _root_.Sem.tv _root_.Ir.doc "spec.Sq#grow(I)V" _root_.spec.Sq.grow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#grow(Lspec/Sq;I)I" _root_.spec.CallChaKt.grow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallChaKt#grow(Lspec/Sq;I)I" _root_.spec.CallChaKt.grow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallChaKt#grow(Lspec/Sq;I)I"
-- tv-kinds: call.cha,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallChaKt.grow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallChaKt#grow(Lspec/Sq;I)I" _root_.spec.CallChaKt.grow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
