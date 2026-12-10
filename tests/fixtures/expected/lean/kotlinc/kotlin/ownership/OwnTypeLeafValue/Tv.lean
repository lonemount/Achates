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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Tag#<init>(IJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Tag#weight()J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Slot"

achates_tv_class_position _root_.Ir.doc "ownership.Slot"

achates_tv_word_vertex _root_.Ir.doc "ownership.Slot"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Tag"

achates_tv_class_position _root_.Ir.doc "ownership.Tag"

achates_tv_word_vertex _root_.Ir.doc "ownership.Tag"

achates_tv_word_reaches _root_.Ir.doc "leaf" "ownership.Slot" "ownership.Tag"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Slot"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Tag"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#<init>(IJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#weight()J"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_active_leaf "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0" ["ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0") "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J" (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J" (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_route_record _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0") "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J:0") "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_words _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" "ownership.Tag#<init>(IJ)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" "ownership.Tag#<init>(IJ)V"

achates_tv_active_leaf "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0" ["ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;", "ownership.Tag#<init>(IJ)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") "ownership.Tag#<init>(IJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Tag#<init>(IJ)V") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_route_record _root_.Ir.doc "ownership.Tag#<init>(IJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") "ownership.Tag#<init>(IJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;:0") "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_words _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_active_leaf "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0" ["ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0") "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V" (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V" (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0") "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V:0") "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_words _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_active_leaf "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0" ["ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0") "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;" (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;" (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0") "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;:0") "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_words _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"

achates_tv_activation_root _root_.Ir.doc "ownership.Tag#<init>(IJ)V"

achates_tv_active_leaf "active:ownership.Tag#<init>(IJ)V:0" ["ownership.Tag#<init>(IJ)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0") "ownership.Tag#<init>(IJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Tag#<init>(IJ)V") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Tag#<init>(IJ)V" (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Tag#<init>(IJ)V" (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Tag#<init>(IJ)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Tag#<init>(IJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0") "ownership.Tag#<init>(IJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#<init>(IJ)V:0") "ownership.Tag#<init>(IJ)V"

achates_tv_words _root_.Ir.doc "ownership.Tag#<init>(IJ)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_activation_edge _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;" "ownership.Tag#<init>(IJ)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;" "ownership.Tag#shifted(I)Lownership/Tag;" "ownership.Tag#<init>(IJ)V"

achates_tv_active_leaf "active:ownership.Tag#shifted(I)Lownership/Tag;:0" ["ownership.Tag#<init>(IJ)V", "ownership.Tag#shifted(I)Lownership/Tag;"]

achates_tv_order_key (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") "ownership.Tag#<init>(IJ)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Tag#<init>(IJ)V") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;" (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;" (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_reads _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_empty_reads _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_route_record _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") "ownership.Tag#<init>(IJ)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#shifted(I)Lownership/Tag;:0") "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_words _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;"

achates_tv_activation_root _root_.Ir.doc "ownership.Tag#weight()J"

achates_tv_active_leaf "active:ownership.Tag#weight()J:0" ["ownership.Tag#weight()J"]

achates_tv_order_key (achates_tv_active% "active:ownership.Tag#weight()J:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Tag#weight()J:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Tag#weight()J:0") "ownership.Tag#weight()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Tag#weight()J") (achates_tv_active% "active:ownership.Tag#weight()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#weight()J:0") (achates_tv_active% "active:ownership.Tag#weight()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#weight()J:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Tag#weight()J" (achates_tv_active% "active:ownership.Tag#weight()J:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Tag#weight()J" (achates_tv_active% "active:ownership.Tag#weight()J:0")

achates_tv_reads _root_.Ir.doc "ownership.Tag#weight()J"

achates_tv_empty_reads _root_.Ir.doc "ownership.Tag#weight()J"

achates_tv_route_record _root_.Ir.doc "ownership.Tag#weight()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#weight()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#weight()J:0") "ownership.Tag#weight()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#weight()J:0") (achates_tv_active% "active:ownership.Tag#weight()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Tag#weight()J:0") "ownership.Tag#weight()J"

achates_tv_words _root_.Ir.doc "ownership.Tag#weight()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Slot"

achates_tv_subclass_index _root_.Ir.doc "ownership.Slot"

achates_tv_class_node_index _root_.Ir.doc "ownership.Slot"

achates_tv_class_last _root_.Ir.doc "ownership.Slot"

achates_tv_tree_root _root_.Ir.doc "ownership.Slot"

achates_tv_class_fields _root_.Ir.doc "ownership.Slot"

achates_tv_class_names _root_.Ir.doc "ownership.Slot"

achates_tv_class_chain _root_.Ir.doc "ownership.Tag"

achates_tv_subclass_index _root_.Ir.doc "ownership.Tag"

achates_tv_class_node_index _root_.Ir.doc "ownership.Tag"

achates_tv_class_last _root_.Ir.doc "ownership.Tag"

achates_tv_tree_root _root_.Ir.doc "ownership.Tag"

achates_tv_class_fields _root_.Ir.doc "ownership.Tag"

achates_tv_class_names _root_.Ir.doc "ownership.Tag"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Slot"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Tag"

achates_tv_variant_selected _root_.Ir.doc "ownership.Slot"

achates_tv_variant_selected _root_.Ir.doc "ownership.Tag"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Slot"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Tag"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Tag"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Slot"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Slot"

achates_tv_value_fields _root_.Ir.doc "ownership.Tag"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Slot"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J" _root_.ownership.OwnTypeLeafValueKt.mix

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" _root_.ownership.OwnTypeLeafValueKt.next

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V" _root_.ownership.OwnTypeLeafValueKt.put

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;" _root_.ownership.OwnTypeLeafValueKt.same

achates_tv_scalar_entry _root_.Ir.doc "ownership.Tag#<init>(IJ)V" _root_.ownership.Tag.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;" _root_.ownership.Tag.shifted

achates_tv_scalar_entry _root_.Ir.doc "ownership.Tag#weight()J" _root_.ownership.Tag.weight

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J" _root_.ownership.OwnTypeLeafValueKt.mix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J" _root_.ownership.OwnTypeLeafValueKt.mix _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,op.lmul,op.lsub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem ownership.OwnTypeLeafValueKt.mix.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnTypeLeafValueKt#mix(Lownership/Tag;Lownership/Tag;)J" _root_.ownership.OwnTypeLeafValueKt.mix [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#<init>(IJ)V" _root_.ownership.Tag.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#<init>(IJ)V" _root_.ownership.Tag.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Tag#<init>(IJ)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls
-- tv-covered: yes
theorem ownership.Tag.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Tag#<init>(IJ)V" _root_.ownership.Tag.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" _root_.ownership.OwnTypeLeafValueKt.next _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" _root_.ownership.OwnTypeLeafValueKt.next _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,expr.new,op.iadd,op.lmul,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem ownership.OwnTypeLeafValueKt.next.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnTypeLeafValueKt#next(Lownership/Tag;)Lownership/Tag;" _root_.ownership.OwnTypeLeafValueKt.next [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V" _root_.ownership.OwnTypeLeafValueKt.put _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V" _root_.ownership.OwnTypeLeafValueKt.put _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnTypeLeafValueKt.put.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnTypeLeafValueKt#put(Lownership/Slot;Lownership/Slot;Lownership/Tag;)V" _root_.ownership.OwnTypeLeafValueKt.put [0, 1] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;" _root_.ownership.OwnTypeLeafValueKt.same _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;" _root_.ownership.OwnTypeLeafValueKt.same _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;"
-- tv-kinds: expr.load,place.local,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem ownership.OwnTypeLeafValueKt.same.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnTypeLeafValueKt#same(Lownership/Tag;)Lownership/Tag;" _root_.ownership.OwnTypeLeafValueKt.same [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#shifted(I)Lownership/Tag;" _root_.ownership.Tag.shifted _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#shifted(I)Lownership/Tag;" _root_.ownership.Tag.shifted _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Tag#shifted(I)Lownership/Tag;"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem ownership.Tag.shifted.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Tag#shifted(I)Lownership/Tag;" _root_.ownership.Tag.shifted [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#weight()J" _root_.ownership.Tag.weight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Tag#weight()J" _root_.ownership.Tag.weight _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Tag#weight()J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.cls
-- tv-covered: yes
theorem ownership.Tag.weight.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Tag#weight()J" _root_.ownership.Tag.weight [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
