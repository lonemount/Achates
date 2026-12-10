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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInstanceKt#viaNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#add(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#addTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#get()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#reset()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#scaled(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#sumInto([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Counter"

achates_tv_class_position _root_.Ir.doc "spec.Counter"

achates_tv_word_vertex _root_.Ir.doc "spec.Counter"

achates_tv_word_class_closed _root_.Ir.doc "spec.Counter"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#viaNew(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#add(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#addTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#get()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#reset()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#scaled(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#sumInto([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J" "spec.Counter#scaled(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J" "spec.CallInstanceKt#scale(Lspec/Counter;J)J" "spec.Counter#scaled(J)J"

achates_tv_active_leaf "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0" ["spec.CallInstanceKt#scale(Lspec/Counter;J)J", "spec.Counter#scaled(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") "spec.Counter#scaled(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#scaled(J)J") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J" (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J" (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_route_record _root_.Ir.doc "spec.Counter#scaled(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") "spec.Counter#scaled(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#scale(Lspec/Counter;J)J:0") "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_words _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I" "spec.Counter#add(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I" "spec.CallInstanceKt#tick(Lspec/Counter;I)I" "spec.Counter#add(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I" "spec.Counter#get()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I" "spec.CallInstanceKt#tick(Lspec/Counter;I)I" "spec.Counter#get()I"

achates_tv_active_leaf "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0" ["spec.CallInstanceKt#tick(Lspec/Counter;I)I", "spec.Counter#add(I)V", "spec.Counter#get()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") "spec.Counter#add(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") "spec.Counter#get()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#add(I)V") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#get()I") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I" (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I" (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_route_record _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Counter#get()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") "spec.Counter#add(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") "spec.Counter#get()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#tick(Lspec/Counter;I)I:0") "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_words _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I" "spec.Counter#sumInto([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I" "spec.CallInstanceKt#total(Lspec/Counter;[I)I" "spec.Counter#sumInto([I)I"

achates_tv_active_leaf "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0" ["spec.CallInstanceKt#total(Lspec/Counter;[I)I", "spec.Counter#sumInto([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") "spec.Counter#sumInto([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#sumInto([I)I") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I" (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I" (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_route_record _root_.Ir.doc "spec.Counter#sumInto([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") "spec.Counter#sumInto([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#total(Lspec/Counter;[I)I:0") "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_words _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" "spec.Counter#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" "spec.CallInstanceKt#viaNew(I)I" "spec.Counter#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" "spec.Counter#add(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" "spec.CallInstanceKt#viaNew(I)I" "spec.Counter#add(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" "spec.Counter#get()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" "spec.CallInstanceKt#viaNew(I)I" "spec.Counter#get()I"

achates_tv_active_leaf "active:spec.CallInstanceKt#viaNew(I)I:0" ["spec.CallInstanceKt#viaNew(I)I", "spec.Counter#<init>(I)V", "spec.Counter#add(I)V", "spec.Counter#get()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.CallInstanceKt#viaNew(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.Counter#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.Counter#add(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.Counter#get()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#<init>(I)V") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#add(I)V") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#get()I") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Counter#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.CallInstanceKt#viaNew(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.Counter#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.Counter#add(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.Counter#get()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#viaNew(I)I:0") "spec.CallInstanceKt#viaNew(I)I"

achates_tv_words _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V" "spec.Counter#reset()V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V" "spec.CallInstanceKt#wipe(Lspec/Counter;)V" "spec.Counter#reset()V"

achates_tv_active_leaf "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0" ["spec.CallInstanceKt#wipe(Lspec/Counter;)V", "spec.Counter#reset()V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") "spec.Counter#reset()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#reset()V") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V" (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V" (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_route_record _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_route_record _root_.Ir.doc "spec.Counter#reset()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") "spec.Counter#reset()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallInstanceKt#wipe(Lspec/Counter;)V:0") "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_words _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#<init>(I)V"

achates_tv_active_leaf "active:spec.Counter#<init>(I)V:0" ["spec.Counter#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#<init>(I)V:0") "spec.Counter#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#<init>(I)V") (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0") (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#<init>(I)V" (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#<init>(I)V" (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0") "spec.Counter#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0") (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0") "spec.Counter#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Counter#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_active_leaf "active:spec.Counter#add(I)V:0" ["spec.Counter#add(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#add(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#add(I)V:0") "spec.Counter#add(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#add(I)V") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#add(I)V" (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#add(I)V" (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0") "spec.Counter#add(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0") (achates_tv_active% "active:spec.Counter#add(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#add(I)V:0") "spec.Counter#add(I)V"

achates_tv_words _root_.Ir.doc "spec.Counter#add(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#addTwice(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.Counter#addTwice(I)I" "spec.Counter#add(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Counter#addTwice(I)I" "spec.Counter#addTwice(I)I" "spec.Counter#add(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.Counter#addTwice(I)I" "spec.Counter#get()I"

achates_tv_activation_reach _root_.Ir.doc "spec.Counter#addTwice(I)I" "spec.Counter#addTwice(I)I" "spec.Counter#get()I"

achates_tv_active_leaf "active:spec.Counter#addTwice(I)I:0" ["spec.Counter#add(I)V", "spec.Counter#addTwice(I)I", "spec.Counter#get()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") "spec.Counter#add(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") "spec.Counter#addTwice(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") "spec.Counter#get()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#add(I)V") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#addTwice(I)I") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#get()I") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#addTwice(I)I" (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#addTwice(I)I" (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#addTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#addTwice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Counter#addTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") "spec.Counter#add(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") "spec.Counter#addTwice(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") "spec.Counter#get()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#addTwice(I)I:0") "spec.Counter#addTwice(I)I"

achates_tv_words _root_.Ir.doc "spec.Counter#addTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#get()I"

achates_tv_active_leaf "active:spec.Counter#get()I:0" ["spec.Counter#get()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#get()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#get()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#get()I:0") "spec.Counter#get()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#get()I") (achates_tv_active% "active:spec.Counter#get()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#get()I:0") (achates_tv_active% "active:spec.Counter#get()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#get()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#get()I" (achates_tv_active% "active:spec.Counter#get()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#get()I" (achates_tv_active% "active:spec.Counter#get()I:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#get()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#get()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#get()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#get()I:0") "spec.Counter#get()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#get()I:0") (achates_tv_active% "active:spec.Counter#get()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#get()I:0") "spec.Counter#get()I"

achates_tv_words _root_.Ir.doc "spec.Counter#get()I"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_active_leaf "active:spec.Counter#plus(Lspec/Counter;)I:0" ["spec.Counter#plus(Lspec/Counter;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0") "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I" (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I" (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_route_record _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0") "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#plus(Lspec/Counter;)I:0") "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_words _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#reset()V"

achates_tv_active_leaf "active:spec.Counter#reset()V:0" ["spec.Counter#reset()V"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#reset()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#reset()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#reset()V:0") "spec.Counter#reset()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#reset()V") (achates_tv_active% "active:spec.Counter#reset()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#reset()V:0") (achates_tv_active% "active:spec.Counter#reset()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#reset()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#reset()V" (achates_tv_active% "active:spec.Counter#reset()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#reset()V" (achates_tv_active% "active:spec.Counter#reset()V:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#reset()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#reset()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#reset()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#reset()V:0") "spec.Counter#reset()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#reset()V:0") (achates_tv_active% "active:spec.Counter#reset()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#reset()V:0") "spec.Counter#reset()V"

achates_tv_words _root_.Ir.doc "spec.Counter#reset()V"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#scaled(J)J"

achates_tv_active_leaf "active:spec.Counter#scaled(J)J:0" ["spec.Counter#scaled(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#scaled(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#scaled(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#scaled(J)J:0") "spec.Counter#scaled(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#scaled(J)J") (achates_tv_active% "active:spec.Counter#scaled(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#scaled(J)J:0") (achates_tv_active% "active:spec.Counter#scaled(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#scaled(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#scaled(J)J" (achates_tv_active% "active:spec.Counter#scaled(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#scaled(J)J" (achates_tv_active% "active:spec.Counter#scaled(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#scaled(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#scaled(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#scaled(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#scaled(J)J:0") "spec.Counter#scaled(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#scaled(J)J:0") (achates_tv_active% "active:spec.Counter#scaled(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#scaled(J)J:0") "spec.Counter#scaled(J)J"

achates_tv_words _root_.Ir.doc "spec.Counter#scaled(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.Counter#sumInto([I)I"

achates_tv_active_leaf "active:spec.Counter#sumInto([I)I:0" ["spec.Counter#sumInto([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Counter#sumInto([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Counter#sumInto([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Counter#sumInto([I)I:0") "spec.Counter#sumInto([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#sumInto([I)I") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Counter#sumInto([I)I" (achates_tv_active% "active:spec.Counter#sumInto([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Counter#sumInto([I)I" (achates_tv_active% "active:spec.Counter#sumInto([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Counter#sumInto([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Counter#sumInto([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0") "spec.Counter#sumInto([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#sumInto([I)I:0") "spec.Counter#sumInto([I)I"

achates_tv_words _root_.Ir.doc "spec.Counter#sumInto([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Counter"

achates_tv_subclass_index _root_.Ir.doc "spec.Counter"

achates_tv_class_node_index _root_.Ir.doc "spec.Counter"

achates_tv_class_last _root_.Ir.doc "spec.Counter"

achates_tv_tree_root _root_.Ir.doc "spec.Counter"

achates_tv_class_fields _root_.Ir.doc "spec.Counter"

achates_tv_class_names _root_.Ir.doc "spec.Counter"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Counter"

achates_tv_variant_selected _root_.Ir.doc "spec.Counter"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Counter"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Counter"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Counter"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.Counter.sumInto.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.Counter.sumInto.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.Counter.sumInto.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J" _root_.spec.CallInstanceKt.scale

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I" _root_.spec.CallInstanceKt.tick

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I" _root_.spec.CallInstanceKt.total

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" _root_.spec.CallInstanceKt.viaNew

achates_tv_scalar_entry _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V" _root_.spec.CallInstanceKt.wipe

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#<init>(I)V" _root_.spec.Counter.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#add(I)V" _root_.spec.Counter.add

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#addTwice(I)I" _root_.spec.Counter.addTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#get()I" _root_.spec.Counter.get

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I" _root_.spec.Counter.plus

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#reset()V" _root_.spec.Counter.reset

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#scaled(J)J" _root_.spec.Counter.scaled

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#sumInto([I)I" _root_.spec.Counter.sumInto

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#scaled(J)J" _root_.spec.Counter.scaled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#scaled(J)J" _root_.spec.Counter.scaled _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#scaled(J)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,op.lmul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Counter.scaled.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#scaled(J)J" _root_.spec.Counter.scaled [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#scale(Lspec/Counter;J)J" _root_.spec.CallInstanceKt.scale _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#scale(Lspec/Counter;J)J" _root_.spec.CallInstanceKt.scale _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInstanceKt#scale(Lspec/Counter;J)J"
-- tv-kinds: call.exact,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallInstanceKt.scale.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInstanceKt#scale(Lspec/Counter;J)J" _root_.spec.CallInstanceKt.scale [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#plus(Lspec/Counter;)I" _root_.spec.Counter.plus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#plus(Lspec/Counter;)I" _root_.spec.Counter.plus _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#plus(Lspec/Counter;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.Counter.plus.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#plus(Lspec/Counter;)I" _root_.spec.Counter.plus [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallInstanceKt#selfPlus(Lspec/Counter;)I"
-- tv-kinds: call.exact,call.overlap,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: no

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#add(I)V" _root_.spec.Counter.add _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#add(I)V" _root_.spec.Counter.add _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#add(I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Counter.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#add(I)V" _root_.spec.Counter.add [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#get()I" _root_.spec.Counter.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#get()I" _root_.spec.Counter.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#get()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.Counter.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#get()I" _root_.spec.Counter.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#tick(Lspec/Counter;I)I" _root_.spec.CallInstanceKt.tick _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#tick(Lspec/Counter;I)I" _root_.spec.CallInstanceKt.tick _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInstanceKt#tick(Lspec/Counter;I)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallInstanceKt.tick.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInstanceKt#tick(Lspec/Counter;I)I" _root_.spec.CallInstanceKt.tick [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#sumInto([I)I" _root_.spec.Counter.sumInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#sumInto([I)I" _root_.spec.Counter.sumInto _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#sumInto([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.field,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Counter.sumInto.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#sumInto([I)I" _root_.spec.Counter.sumInto [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#total(Lspec/Counter;[I)I" _root_.spec.CallInstanceKt.total _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#total(Lspec/Counter;[I)I" _root_.spec.CallInstanceKt.total _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInstanceKt#total(Lspec/Counter;[I)I"
-- tv-kinds: call.exact,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallInstanceKt.total.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInstanceKt#total(Lspec/Counter;[I)I" _root_.spec.CallInstanceKt.total [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#<init>(I)V" _root_.spec.Counter.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#<init>(I)V" _root_.spec.Counter.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls
-- tv-covered: yes
theorem spec.Counter.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#<init>(I)V" _root_.spec.Counter.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#viaNew(I)I" _root_.spec.CallInstanceKt.viaNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#viaNew(I)I" _root_.spec.CallInstanceKt.viaNew _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInstanceKt#viaNew(I)I"
-- tv-kinds: call.exact,expr.const,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem spec.CallInstanceKt.viaNew.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInstanceKt#viaNew(I)I" _root_.spec.CallInstanceKt.viaNew [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#reset()V" _root_.spec.Counter.reset _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#reset()V" _root_.spec.Counter.reset _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#reset()V"
-- tv-kinds: expr.const,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Counter.reset.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#reset()V" _root_.spec.Counter.reset [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#wipe(Lspec/Counter;)V" _root_.spec.CallInstanceKt.wipe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallInstanceKt#wipe(Lspec/Counter;)V" _root_.spec.CallInstanceKt.wipe _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallInstanceKt#wipe(Lspec/Counter;)V"
-- tv-kinds: call.exact,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallInstanceKt.wipe.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallInstanceKt#wipe(Lspec/Counter;)V" _root_.spec.CallInstanceKt.wipe [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#addTwice(I)I" _root_.spec.Counter.addTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#addTwice(I)I" _root_.spec.Counter.addTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#addTwice(I)I"
-- tv-kinds: call.exact,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Counter.addTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#addTwice(I)I" _root_.spec.Counter.addTwice [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
