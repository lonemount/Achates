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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Item#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Item#get()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Item"

achates_tv_class_position _root_.Ir.doc "spec.Item"

achates_tv_word_vertex _root_.Ir.doc "spec.Item"

achates_tv_word_class_closed _root_.Ir.doc "spec.Item"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Item#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Item#get()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_activation_root _root_.Ir.doc "spec.Item#<init>(I)V"

achates_tv_active_leaf "active:spec.Item#<init>(I)V:0" ["spec.Item#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Item#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Item#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Item#<init>(I)V:0") "spec.Item#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Item#<init>(I)V") (achates_tv_active% "active:spec.Item#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#<init>(I)V:0") (achates_tv_active% "active:spec.Item#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Item#<init>(I)V" (achates_tv_active% "active:spec.Item#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Item#<init>(I)V" (achates_tv_active% "active:spec.Item#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Item#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Item#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Item#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#<init>(I)V:0") "spec.Item#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#<init>(I)V:0") (achates_tv_active% "active:spec.Item#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#<init>(I)V:0") "spec.Item#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Item#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Item#get()I"

achates_tv_active_leaf "active:spec.Item#get()I:0" ["spec.Item#get()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Item#get()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Item#get()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Item#get()I:0") "spec.Item#get()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Item#get()I") (achates_tv_active% "active:spec.Item#get()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#get()I:0") (achates_tv_active% "active:spec.Item#get()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#get()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Item#get()I" (achates_tv_active% "active:spec.Item#get()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Item#get()I" (achates_tv_active% "active:spec.Item#get()I:0")

achates_tv_reads _root_.Ir.doc "spec.Item#get()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Item#get()I"

achates_tv_route_record _root_.Ir.doc "spec.Item#get()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#get()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#get()I:0") "spec.Item#get()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#get()I:0") (achates_tv_active% "active:spec.Item#get()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Item#get()I:0") "spec.Item#get()I"

achates_tv_words _root_.Ir.doc "spec.Item#get()I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;" "spec.Item#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;" "spec.ObjNewGetKt#make(I)Lspec/Item;" "spec.Item#<init>(I)V"

achates_tv_active_leaf "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0" ["spec.Item#<init>(I)V", "spec.ObjNewGetKt#make(I)Lspec/Item;"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") "spec.Item#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Item#<init>(I)V") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;" (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;" (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_reads _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_route_record _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") "spec.Item#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#make(I)Lspec/Item;:0") "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_words _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;"

achates_tv_activation_root _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I" "spec.Item#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I" "spec.ObjNewGetKt#roundTrip(I)I" "spec.Item#<init>(I)V"

achates_tv_active_leaf "active:spec.ObjNewGetKt#roundTrip(I)I:0" ["spec.Item#<init>(I)V", "spec.ObjNewGetKt#roundTrip(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") "spec.Item#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Item#<init>(I)V") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I" (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I" (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") "spec.Item#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#roundTrip(I)I:0") "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_words _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I" "spec.Item#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I" "spec.ObjNewGetKt#twoObjects(II)I" "spec.Item#<init>(I)V"

achates_tv_active_leaf "active:spec.ObjNewGetKt#twoObjects(II)I:0" ["spec.Item#<init>(I)V", "spec.ObjNewGetKt#twoObjects(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") "spec.Item#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Item#<init>(I)V") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I" (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I" (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") "spec.Item#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#twoObjects(II)I:0") "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_words _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_active_leaf "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0" ["spec.ObjNewGetKt#viaParam(Lspec/Item;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0") "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I" (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I" (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0") "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjNewGetKt#viaParam(Lspec/Item;)I:0") "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_words _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Item"

achates_tv_subclass_index _root_.Ir.doc "spec.Item"

achates_tv_class_node_index _root_.Ir.doc "spec.Item"

achates_tv_class_last _root_.Ir.doc "spec.Item"

achates_tv_tree_root _root_.Ir.doc "spec.Item"

achates_tv_class_fields _root_.Ir.doc "spec.Item"

achates_tv_class_names _root_.Ir.doc "spec.Item"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Item"

achates_tv_variant_selected _root_.Ir.doc "spec.Item"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Item"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Item"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Item"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Item"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Item#<init>(I)V" _root_.spec.Item.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Item#get()I" _root_.spec.Item.get

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;" _root_.spec.ObjNewGetKt.make

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I" _root_.spec.ObjNewGetKt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I" _root_.spec.ObjNewGetKt.twoObjects

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I" _root_.spec.ObjNewGetKt.viaParam

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Item#<init>(I)V" _root_.spec.Item.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Item#<init>(I)V" _root_.spec.Item.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Item#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Item.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Item#<init>(I)V" _root_.spec.Item.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Item#get()I" _root_.spec.Item.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Item#get()I" _root_.spec.Item.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Item#get()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Item.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.Item#get()I" _root_.spec.Item.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#make(I)Lspec/Item;" _root_.spec.ObjNewGetKt.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#make(I)Lspec/Item;" _root_.spec.ObjNewGetKt.make _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjNewGetKt#make(I)Lspec/Item;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjNewGetKt.make.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjNewGetKt#make(I)Lspec/Item;" _root_.spec.ObjNewGetKt.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#roundTrip(I)I" _root_.spec.ObjNewGetKt.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#roundTrip(I)I" _root_.spec.ObjNewGetKt.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjNewGetKt#roundTrip(I)I"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjNewGetKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjNewGetKt#roundTrip(I)I" _root_.spec.ObjNewGetKt.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#twoObjects(II)I" _root_.spec.ObjNewGetKt.twoObjects _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#twoObjects(II)I" _root_.spec.ObjNewGetKt.twoObjects _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjNewGetKt#twoObjects(II)I"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.isub,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjNewGetKt.twoObjects.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjNewGetKt#twoObjects(II)I" _root_.spec.ObjNewGetKt.twoObjects [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#viaParam(Lspec/Item;)I" _root_.spec.ObjNewGetKt.viaParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjNewGetKt#viaParam(Lspec/Item;)I" _root_.spec.ObjNewGetKt.viaParam _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjNewGetKt#viaParam(Lspec/Item;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjNewGetKt.viaParam.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjNewGetKt#viaParam(Lspec/Item;)I" _root_.spec.ObjNewGetKt.viaParam [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
