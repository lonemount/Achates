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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticNestedClass$Cell#get()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.StaticNestedClass$Cell"

achates_tv_class_position _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_word_vertex _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.StaticNestedClass$Mid$Leaf"

achates_tv_class_position _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_word_vertex _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_word_class_closed _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_word_class_closed _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Cell#get()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_active_leaf "active:spec.StaticNestedClass$Cell#<init>(I)V:0" ["spec.StaticNestedClass$Cell#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V" (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V" (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#<init>(I)V:0") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I"

achates_tv_active_leaf "active:spec.StaticNestedClass$Cell#get()I:0" ["spec.StaticNestedClass$Cell#get()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0") "spec.StaticNestedClass$Cell#get()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I" (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I" (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I"

achates_tv_empty_reads _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0") "spec.StaticNestedClass$Cell#get()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Cell#get()I:0") "spec.StaticNestedClass$Cell#get()I"

achates_tv_words _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_active_leaf "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0" ["spec.StaticNestedClass$Mid$Leaf#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V" (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V" (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#<init>(I)V:0") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_active_leaf "active:spec.StaticNestedClass$Mid$Leaf#get()I:0" ["spec.StaticNestedClass$Mid$Leaf#get()I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0") "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I" (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I" (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_empty_reads _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_route_record _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0") "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClass$Mid$Leaf#get()I:0") "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_words _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_active_leaf "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0" ["spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0") "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V" (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V" (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0")

achates_tv_reads _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_route_record _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0") "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V:0") "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_words _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"

achates_tv_activation_root _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_activation_edge _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_active_leaf "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0" ["spec.StaticNestedClass$Cell#<init>(I)V", "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_reads _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_empty_reads _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_route_record _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;:0") "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_words _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"

achates_tv_activation_root _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I" "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I" "spec.StaticNestedClassKt#viaDeep(I)I" "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I" "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_activation_reach _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I" "spec.StaticNestedClassKt#viaDeep(I)I" "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_active_leaf "active:spec.StaticNestedClassKt#viaDeep(I)I:0" ["spec.StaticNestedClass$Mid$Leaf#<init>(I)V", "spec.StaticNestedClass$Mid$Leaf#get()I", "spec.StaticNestedClassKt#viaDeep(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I" (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I" (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") "spec.StaticNestedClass$Mid$Leaf#get()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaDeep(I)I:0") "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_words _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I" "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I" "spec.StaticNestedClassKt#viaNested(I)I" "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_active_leaf "active:spec.StaticNestedClassKt#viaNested(I)I:0" ["spec.StaticNestedClass$Cell#<init>(I)V", "spec.StaticNestedClassKt#viaNested(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I" (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I" (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") "spec.StaticNestedClass$Cell#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StaticNestedClassKt#viaNested(I)I:0") "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_words _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_subclass_index _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_class_node_index _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_class_last _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_tree_root _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_class_fields _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_class_names _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_class_chain _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_subclass_index _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_class_node_index _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_class_last _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_tree_root _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_class_fields _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_class_names _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_variant_parent_index _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_variant_selected _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_variant_selected _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.StaticNestedClass$Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.StaticNestedClass$Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.StaticNestedClass$Mid$Leaf"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.StaticNestedClass$Mid$Leaf"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.StaticNestedClass$Cell"

achates_tv_value_fields _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Cell"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Mid$Leaf"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V" _root_.spec.«StaticNestedClass$Cell».new

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I" _root_.spec.«StaticNestedClass$Cell».get

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V" _root_.spec.«StaticNestedClass$Mid$Leaf».new

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I" _root_.spec.«StaticNestedClass$Mid$Leaf».get

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V" _root_.spec.StaticNestedClassKt.bump

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" _root_.spec.StaticNestedClassKt.make

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I" _root_.spec.StaticNestedClassKt.viaDeep

achates_tv_scalar_entry _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I" _root_.spec.StaticNestedClassKt.viaNested

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Cell#<init>(I)V" _root_.spec.«StaticNestedClass$Cell».new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Cell#<init>(I)V" _root_.spec.«StaticNestedClass$Cell».new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticNestedClass$Cell#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.«StaticNestedClass$Cell».new.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticNestedClass$Cell#<init>(I)V" _root_.spec.«StaticNestedClass$Cell».new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Cell#get()I" _root_.spec.«StaticNestedClass$Cell».get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Cell#get()I" _root_.spec.«StaticNestedClass$Cell».get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticNestedClass$Cell#get()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.«StaticNestedClass$Cell».get.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticNestedClass$Cell#get()I" _root_.spec.«StaticNestedClass$Cell».get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V" _root_.spec.«StaticNestedClass$Mid$Leaf».new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Mid$Leaf#<init>(I)V" _root_.spec.«StaticNestedClass$Mid$Leaf».new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticNestedClass$Mid$Leaf#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.«StaticNestedClass$Mid$Leaf».new.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#<init>(I)V" _root_.spec.«StaticNestedClass$Mid$Leaf».new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Mid$Leaf#get()I" _root_.spec.«StaticNestedClass$Mid$Leaf».get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClass$Mid$Leaf#get()I" _root_.spec.«StaticNestedClass$Mid$Leaf».get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticNestedClass$Mid$Leaf#get()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.«StaticNestedClass$Mid$Leaf».get.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticNestedClass$Mid$Leaf#get()I" _root_.spec.«StaticNestedClass$Mid$Leaf».get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V" _root_.spec.StaticNestedClassKt.bump _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V" _root_.spec.StaticNestedClassKt.bump _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StaticNestedClassKt.bump.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V" _root_.spec.StaticNestedClassKt.bump [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" _root_.spec.StaticNestedClassKt.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" _root_.spec.StaticNestedClassKt.make _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.StaticNestedClassKt.make.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;" _root_.spec.StaticNestedClassKt.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#viaDeep(I)I" _root_.spec.StaticNestedClassKt.viaDeep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#viaDeep(I)I" _root_.spec.StaticNestedClassKt.viaDeep _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticNestedClassKt#viaDeep(I)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,expr.new,op.imul,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.StaticNestedClassKt.viaDeep.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticNestedClassKt#viaDeep(I)I" _root_.spec.StaticNestedClassKt.viaDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#viaNested(I)I" _root_.spec.StaticNestedClassKt.viaNested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StaticNestedClassKt#viaNested(I)I" _root_.spec.StaticNestedClassKt.viaNested _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StaticNestedClassKt#viaNested(I)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls
-- tv-covered: yes
theorem spec.StaticNestedClassKt.viaNested.tv : _root_.Sem.tv _root_.Ir.doc "spec.StaticNestedClassKt#viaNested(I)I" _root_.spec.StaticNestedClassKt.viaNested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
