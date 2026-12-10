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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Impl#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Impl#bump(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Impl#size()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Impl"

achates_tv_class_position _root_.Ir.doc "spec.Impl"

achates_tv_word_vertex _root_.Ir.doc "spec.Impl"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Sized"

achates_tv_class_position _root_.Ir.doc "spec.Sized"

achates_tv_word_vertex _root_.Ir.doc "spec.Sized"

achates_tv_word_class_closed _root_.Ir.doc "spec.Impl"

achates_tv_word_class_closed _root_.Ir.doc "spec.Sized"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#bump(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#size()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" "spec.Impl#bump(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" "spec.Impl#bump(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" "spec.Impl#size()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" "spec.Impl#size()I"

achates_tv_active_leaf "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0" ["spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I", "spec.Impl#bump(I)V", "spec.Impl#size()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") "spec.Impl#bump(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") "spec.Impl#size()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#bump(I)V") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#size()I") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_route_record _root_.Ir.doc "spec.Impl#bump(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Impl#size()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") "spec.Impl#bump(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") "spec.Impl#size()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I:0") "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_words _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" "spec.Impl#size()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" "spec.Impl#size()I"

achates_tv_active_leaf "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0" ["spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I", "spec.Impl#size()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") "spec.Impl#size()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#size()I") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_route_record _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") "spec.Impl#size()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I:0") "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_words _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" "spec.Impl#size()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" "spec.Impl#size()I"

achates_tv_active_leaf "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0" ["spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I", "spec.Impl#size()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") "spec.Impl#size()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#size()I") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_route_record _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") "spec.Impl#size()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I:0") "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_words _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I" "spec.Impl#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I" "spec.CallInterfaceSingleKt#viaNew(I)I" "spec.Impl#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I" "spec.Impl#size()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I" "spec.CallInterfaceSingleKt#viaNew(I)I" "spec.Impl#size()I"

achates_tv_active_leaf "active:spec.CallInterfaceSingleKt#viaNew(I)I:0" ["spec.CallInterfaceSingleKt#viaNew(I)I", "spec.Impl#<init>(I)V", "spec.Impl#size()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") "spec.Impl#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") "spec.Impl#size()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#<init>(I)V") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#size()I") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I" (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I" (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Impl#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") "spec.Impl#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") "spec.Impl#size()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInterfaceSingleKt#viaNew(I)I:0") "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_words _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Impl#<init>(I)V"

achates_tv_active_leaf "active:spec.Impl#<init>(I)V:0" ["spec.Impl#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Impl#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Impl#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Impl#<init>(I)V:0") "spec.Impl#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#<init>(I)V") (achates_tv_active% "active:spec.Impl#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#<init>(I)V:0") (achates_tv_active% "active:spec.Impl#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Impl#<init>(I)V" (achates_tv_active% "active:spec.Impl#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Impl#<init>(I)V" (achates_tv_active% "active:spec.Impl#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Impl#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Impl#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#<init>(I)V:0") "spec.Impl#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#<init>(I)V:0") (achates_tv_active% "active:spec.Impl#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#<init>(I)V:0") "spec.Impl#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Impl#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Impl#bump(I)V"

achates_tv_active_leaf "active:spec.Impl#bump(I)V:0" ["spec.Impl#bump(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Impl#bump(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Impl#bump(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Impl#bump(I)V:0") "spec.Impl#bump(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#bump(I)V") (achates_tv_active% "active:spec.Impl#bump(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#bump(I)V:0") (achates_tv_active% "active:spec.Impl#bump(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#bump(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Impl#bump(I)V" (achates_tv_active% "active:spec.Impl#bump(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Impl#bump(I)V" (achates_tv_active% "active:spec.Impl#bump(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Impl#bump(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Impl#bump(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#bump(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#bump(I)V:0") "spec.Impl#bump(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#bump(I)V:0") (achates_tv_active% "active:spec.Impl#bump(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#bump(I)V:0") "spec.Impl#bump(I)V"

achates_tv_words _root_.Ir.doc "spec.Impl#bump(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Impl#size()I"

achates_tv_active_leaf "active:spec.Impl#size()I:0" ["spec.Impl#size()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Impl#size()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Impl#size()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Impl#size()I:0") "spec.Impl#size()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Impl#size()I") (achates_tv_active% "active:spec.Impl#size()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#size()I:0") (achates_tv_active% "active:spec.Impl#size()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#size()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Impl#size()I" (achates_tv_active% "active:spec.Impl#size()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Impl#size()I" (achates_tv_active% "active:spec.Impl#size()I:0")

achates_tv_reads _root_.Ir.doc "spec.Impl#size()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Impl#size()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#size()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#size()I:0") "spec.Impl#size()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#size()I:0") (achates_tv_active% "active:spec.Impl#size()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Impl#size()I:0") "spec.Impl#size()I"

achates_tv_words _root_.Ir.doc "spec.Impl#size()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Impl"

achates_tv_subclass_index _root_.Ir.doc "spec.Impl"

achates_tv_class_node_index _root_.Ir.doc "spec.Impl"

achates_tv_class_last _root_.Ir.doc "spec.Impl"

achates_tv_tree_root _root_.Ir.doc "spec.Impl"

achates_tv_class_fields _root_.Ir.doc "spec.Impl"

achates_tv_class_names _root_.Ir.doc "spec.Impl"

achates_tv_class_chain _root_.Ir.doc "spec.Sized"

achates_tv_subclass_index _root_.Ir.doc "spec.Sized"

achates_tv_class_node_index _root_.Ir.doc "spec.Sized"

achates_tv_class_last _root_.Ir.doc "spec.Sized"

achates_tv_tree_root _root_.Ir.doc "spec.Sized"

achates_tv_class_fields _root_.Ir.doc "spec.Sized"

achates_tv_class_names _root_.Ir.doc "spec.Sized"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Impl"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Sized"

achates_tv_variant_selected _root_.Ir.doc "spec.Impl"

achates_tv_variant_selected _root_.Ir.doc "spec.Sized"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Impl"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Impl"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Sized"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Sized"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Impl"

achates_tv_value_fields _root_.Ir.doc "spec.Sized"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" _root_.spec.CallInterfaceSingleKt.bumpIt

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" _root_.spec.CallInterfaceSingleKt.sizeOf

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" _root_.spec.CallInterfaceSingleKt.sumSizes

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I" _root_.spec.CallInterfaceSingleKt.viaNew

achates_tv_scalar_entry _root_.Ir.doc "spec.Impl#<init>(I)V" _root_.spec.Impl.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Impl#bump(I)V" _root_.spec.Impl.bump

achates_tv_scalar_entry _root_.Ir.doc "spec.Impl#size()I" _root_.spec.Impl.size

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#size()I" _root_.spec.Impl.size _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#size()I" _root_.spec.Impl.size _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Impl#size()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Impl.size.tv : _root_.Sem.tv _root_.Ir.doc "spec.Impl#size()I" _root_.spec.Impl.size [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#bump(I)V" _root_.spec.Impl.bump _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#bump(I)V" _root_.spec.Impl.bump _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Impl#bump(I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Impl.bump.tv : _root_.Sem.tv _root_.Ir.doc "spec.Impl#bump(I)V" _root_.spec.Impl.bump [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" _root_.spec.CallInterfaceSingleKt.bumpIt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" _root_.spec.CallInterfaceSingleKt.bumpIt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I"
-- tv-kinds: call.cha,call.exact,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallInterfaceSingleKt.bumpIt.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInterfaceSingleKt#bumpIt(Lspec/Impl;I)I" _root_.spec.CallInterfaceSingleKt.bumpIt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" _root_.spec.CallInterfaceSingleKt.sizeOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" _root_.spec.CallInterfaceSingleKt.sizeOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I"
-- tv-kinds: call.cha,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CallInterfaceSingleKt.sizeOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInterfaceSingleKt#sizeOf(Lspec/Impl;)I" _root_.spec.CallInterfaceSingleKt.sizeOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" _root_.spec.CallInterfaceSingleKt.sumSizes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" _root_.spec.CallInterfaceSingleKt.sumSizes _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I"
-- tv-kinds: call.cha,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CallInterfaceSingleKt.sumSizes.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInterfaceSingleKt#sumSizes(Lspec/Impl;Lspec/Impl;)I" _root_.spec.CallInterfaceSingleKt.sumSizes [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#<init>(I)V" _root_.spec.Impl.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Impl#<init>(I)V" _root_.spec.Impl.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Impl#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Impl.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Impl#<init>(I)V" _root_.spec.Impl.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#viaNew(I)I" _root_.spec.CallInterfaceSingleKt.viaNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInterfaceSingleKt#viaNew(I)I" _root_.spec.CallInterfaceSingleKt.viaNew _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInterfaceSingleKt#viaNew(I)I"
-- tv-kinds: call.cha,call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CallInterfaceSingleKt.viaNew.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInterfaceSingleKt#viaNew(I)I" _root_.spec.CallInterfaceSingleKt.viaNew [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
