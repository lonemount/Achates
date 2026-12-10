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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 3

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 4

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 5

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Circle#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Counter#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Rect#<init>(II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Circle"

achates_tv_class_position _root_.Ir.doc "spec.Circle"

achates_tv_word_vertex _root_.Ir.doc "spec.Circle"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Counter"

achates_tv_class_position _root_.Ir.doc "spec.Counter"

achates_tv_word_vertex _root_.Ir.doc "spec.Counter"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Flag"

achates_tv_class_position _root_.Ir.doc "spec.Flag"

achates_tv_word_vertex _root_.Ir.doc "spec.Flag"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Item"

achates_tv_class_position _root_.Ir.doc "spec.Item"

achates_tv_word_vertex _root_.Ir.doc "spec.Item"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Rect"

achates_tv_class_position _root_.Ir.doc "spec.Rect"

achates_tv_word_vertex _root_.Ir.doc "spec.Rect"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape"

achates_tv_class_position _root_.Ir.doc "spec.Shape"

achates_tv_word_vertex _root_.Ir.doc "spec.Shape"

achates_tv_word_class_closed _root_.Ir.doc "spec.Circle"

achates_tv_word_class_closed _root_.Ir.doc "spec.Counter"

achates_tv_word_class_closed _root_.Ir.doc "spec.Flag"

achates_tv_word_class_closed _root_.Ir.doc "spec.Item"

achates_tv_word_class_closed _root_.Ir.doc "spec.Rect"

achates_tv_word_class_closed _root_.Ir.doc "spec.Shape"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "spec.Circle#<init>(I)V"

achates_tv_active_leaf "active:spec.Circle#<init>(I)V:0" ["spec.Circle#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Circle#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Circle#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Circle#<init>(I)V:0") "spec.Circle#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Circle#<init>(I)V") (achates_tv_active% "active:spec.Circle#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#<init>(I)V:0") (achates_tv_active% "active:spec.Circle#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Circle#<init>(I)V" (achates_tv_active% "active:spec.Circle#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Circle#<init>(I)V" (achates_tv_active% "active:spec.Circle#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Circle#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Circle#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Circle#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#<init>(I)V:0") "spec.Circle#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#<init>(I)V:0") (achates_tv_active% "active:spec.Circle#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#<init>(I)V:0") "spec.Circle#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Circle#<init>(I)V"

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

achates_tv_route_record _root_.Ir.doc "spec.Counter#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0") "spec.Counter#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0") (achates_tv_active% "active:spec.Counter#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Counter#<init>(I)V:0") "spec.Counter#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Counter#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" "spec.Circle#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" "spec.Circle#<init>(I)V"

achates_tv_active_leaf "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0" ["spec.Circle#<init>(I)V", "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") "spec.Circle#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Circle#<init>(I)V") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") "spec.Circle#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_words _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" "spec.Counter#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" "spec.Counter#<init>(I)V"

achates_tv_active_leaf "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0" ["spec.Counter#<init>(I)V", "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") "spec.Counter#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Counter#<init>(I)V") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") "spec.Counter#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;:0") "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_words _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" "spec.Circle#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" "spec.Circle#<init>(I)V"

achates_tv_active_leaf "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0" ["spec.Circle#<init>(I)V", "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") "spec.Circle#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Circle#<init>(I)V") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") "spec.Circle#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_words _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" "spec.Rect#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" "spec.Rect#<init>(II)V"

achates_tv_active_leaf "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0" ["spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;", "spec.Rect#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") "spec.Rect#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Rect#<init>(II)V") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_route_record _root_.Ir.doc "spec.Rect#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") "spec.Rect#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_words _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_active_leaf "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0" ["spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0") "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0") "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;:0") "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_words _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I" "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I" "spec.ObjSealedResultKt#useResult(I)I" "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I" "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" "spec.Circle#<init>(I)V"

achates_tv_active_leaf "active:spec.ObjSealedResultKt#useResult(I)I:0" ["spec.Circle#<init>(I)V", "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;", "spec.ObjSealedResultKt#useResult(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") "spec.Circle#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Circle#<init>(I)V") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I" (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I" (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") "spec.Circle#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#useResult(I)I:0") "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" "spec.Circle#<init>(I)V"

achates_tv_active_leaf "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0" ["spec.Circle#<init>(I)V", "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;", "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") "spec.Circle#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Circle#<init>(I)V") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") "spec.Circle#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;:0") "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_words _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"

achates_tv_activation_root _root_.Ir.doc "spec.Rect#<init>(II)V"

achates_tv_active_leaf "active:spec.Rect#<init>(II)V:0" ["spec.Rect#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Rect#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Rect#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Rect#<init>(II)V:0") "spec.Rect#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Rect#<init>(II)V") (achates_tv_active% "active:spec.Rect#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#<init>(II)V:0") (achates_tv_active% "active:spec.Rect#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Rect#<init>(II)V" (achates_tv_active% "active:spec.Rect#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Rect#<init>(II)V" (achates_tv_active% "active:spec.Rect#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "spec.Rect#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Rect#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#<init>(II)V:0") "spec.Rect#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#<init>(II)V:0") (achates_tv_active% "active:spec.Rect#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#<init>(II)V:0") "spec.Rect#<init>(II)V"

achates_tv_words _root_.Ir.doc "spec.Rect#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Shape"

achates_tv_subclass_index _root_.Ir.doc "spec.Shape"

achates_tv_class_node_index _root_.Ir.doc "spec.Shape"

achates_tv_class_last _root_.Ir.doc "spec.Shape"

achates_tv_tree_root _root_.Ir.doc "spec.Shape"

achates_tv_class_fields _root_.Ir.doc "spec.Shape"

achates_tv_class_names _root_.Ir.doc "spec.Shape"

achates_tv_class_chain _root_.Ir.doc "spec.Circle"

achates_tv_subclass_index _root_.Ir.doc "spec.Circle"

achates_tv_class_node_index _root_.Ir.doc "spec.Circle"

achates_tv_class_last _root_.Ir.doc "spec.Circle"

achates_tv_tree_root _root_.Ir.doc "spec.Circle"

achates_tv_class_fields _root_.Ir.doc "spec.Circle"

achates_tv_class_names _root_.Ir.doc "spec.Circle"

achates_tv_class_chain _root_.Ir.doc "spec.Item"

achates_tv_subclass_index _root_.Ir.doc "spec.Item"

achates_tv_class_node_index _root_.Ir.doc "spec.Item"

achates_tv_class_last _root_.Ir.doc "spec.Item"

achates_tv_tree_root _root_.Ir.doc "spec.Item"

achates_tv_class_fields _root_.Ir.doc "spec.Item"

achates_tv_class_names _root_.Ir.doc "spec.Item"

achates_tv_class_chain _root_.Ir.doc "spec.Counter"

achates_tv_subclass_index _root_.Ir.doc "spec.Counter"

achates_tv_class_node_index _root_.Ir.doc "spec.Counter"

achates_tv_class_last _root_.Ir.doc "spec.Counter"

achates_tv_tree_root _root_.Ir.doc "spec.Counter"

achates_tv_class_fields _root_.Ir.doc "spec.Counter"

achates_tv_class_names _root_.Ir.doc "spec.Counter"

achates_tv_class_chain _root_.Ir.doc "spec.Flag"

achates_tv_subclass_index _root_.Ir.doc "spec.Flag"

achates_tv_class_node_index _root_.Ir.doc "spec.Flag"

achates_tv_class_last _root_.Ir.doc "spec.Flag"

achates_tv_tree_root _root_.Ir.doc "spec.Flag"

achates_tv_class_fields _root_.Ir.doc "spec.Flag"

achates_tv_class_names _root_.Ir.doc "spec.Flag"

achates_tv_class_chain _root_.Ir.doc "spec.Rect"

achates_tv_subclass_index _root_.Ir.doc "spec.Rect"

achates_tv_class_node_index _root_.Ir.doc "spec.Rect"

achates_tv_class_last _root_.Ir.doc "spec.Rect"

achates_tv_tree_root _root_.Ir.doc "spec.Rect"

achates_tv_class_fields _root_.Ir.doc "spec.Rect"

achates_tv_class_names _root_.Ir.doc "spec.Rect"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "spec.Rect"

achates_tv_variants _root_.Ir.doc "spec.Flag"

achates_tv_variants _root_.Ir.doc "spec.Counter"

achates_tv_permits_begin _root_.Ir.doc "spec.Item"

achates_tv_permits_visit _root_.Ir.doc "spec.Item" 0 "spec.Counter"

achates_tv_permits_visit _root_.Ir.doc "spec.Item" 1 "spec.Flag"

achates_tv_permits_end _root_.Ir.doc "spec.Item" 2

achates_tv_permits_finish _root_.Ir.doc "spec.Item" 1 "spec.Flag"

achates_tv_permits_finish _root_.Ir.doc "spec.Item" 0 "spec.Counter"

achates_tv_variants _root_.Ir.doc "spec.Item"

achates_tv_variants _root_.Ir.doc "spec.Circle"

achates_tv_permits_begin _root_.Ir.doc "spec.Shape"

achates_tv_permits_visit _root_.Ir.doc "spec.Shape" 0 "spec.Circle"

achates_tv_permits_visit _root_.Ir.doc "spec.Shape" 1 "spec.Rect"

achates_tv_permits_end _root_.Ir.doc "spec.Shape" 2

achates_tv_permits_finish _root_.Ir.doc "spec.Shape" 1 "spec.Rect"

achates_tv_permits_finish _root_.Ir.doc "spec.Shape" 0 "spec.Circle"

achates_tv_variants _root_.Ir.doc "spec.Shape"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Shape"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Circle"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Item"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Counter"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Flag"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Rect"

achates_tv_variant_selected _root_.Ir.doc "spec.Circle"

achates_tv_variant_selected _root_.Ir.doc "spec.Counter"

achates_tv_variant_selected _root_.Ir.doc "spec.Flag"

achates_tv_variant_selected _root_.Ir.doc "spec.Rect"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Item"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Item"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Item"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Circle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Circle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Counter"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Counter"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Flag"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Flag"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Rect"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Rect"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Flag")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Counter")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Item" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Item" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Item" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Item"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Flag")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Counter")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Item" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Item" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Item" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Item"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Rect")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Circle")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Shape"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Rect")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Circle")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Shape"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Shape"

achates_tv_value_fields _root_.Ir.doc "spec.Circle"

achates_tv_value_fields _root_.Ir.doc "spec.Item"

achates_tv_value_fields _root_.Ir.doc "spec.Counter"

achates_tv_value_fields _root_.Ir.doc "spec.Flag"

achates_tv_value_fields _root_.Ir.doc "spec.Rect"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Item" (achates_tv_variant_values% _root_.Ir.doc "spec.Item")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Item" (achates_tv_variant_values% _root_.Ir.doc "spec.Item")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Item" (achates_tv_variant_values% _root_.Ir.doc "spec.Item")

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Circle#<init>(I)V" _root_.spec.Circle.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Counter#<init>(I)V" _root_.spec.Counter.new

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeCircle

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" _root_.spec.ObjSealedResultKt.makeCounter

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeRect

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;" _root_.spec.ObjSealedResultKt.same

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I" _root_.spec.ObjSealedResultKt.useResult

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.viaCallee

achates_tv_scalar_entry _root_.Ir.doc "spec.Rect#<init>(II)V" _root_.spec.Rect.new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle#<init>(I)V" _root_.spec.Circle.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle#<init>(I)V" _root_.spec.Circle.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Circle#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Circle.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Circle#<init>(I)V" _root_.spec.Circle.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#<init>(I)V" _root_.spec.Counter.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Counter#<init>(I)V" _root_.spec.Counter.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Counter#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Counter.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Counter#<init>(I)V" _root_.spec.Counter.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeCircle _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeCircle _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,sealed,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedResultKt.makeCircle.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedResultKt#makeCircle(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeCircle [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" _root_.spec.ObjSealedResultKt.makeCounter _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" _root_.spec.ObjSealedResultKt.makeCounter _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,sealed,stmt.assign,stmt.call,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.ObjSealedResultKt.makeCounter.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedResultKt#makeCounter(I)Lspec/Item;" _root_.spec.ObjSealedResultKt.makeCounter [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,sealed,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedResultKt.makeLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedResultKt#makeLocal(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeLocal [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect#<init>(II)V" _root_.spec.Rect.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect#<init>(II)V" _root_.spec.Rect.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Rect#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Rect.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Rect#<init>(II)V" _root_.spec.Rect.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeRect _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeRect _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,sealed,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedResultKt.makeRect.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedResultKt#makeRect(II)Lspec/Shape;" _root_.spec.ObjSealedResultKt.makeRect [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;" _root_.spec.ObjSealedResultKt.same _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;" _root_.spec.ObjSealedResultKt.same _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;"
-- tv-kinds: expr.load,place.local,sealed,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedResultKt.same.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedResultKt#same(Lspec/Shape;)Lspec/Shape;" _root_.spec.ObjSealedResultKt.same [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#useResult(I)I" _root_.spec.ObjSealedResultKt.useResult _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#useResult(I)I" _root_.spec.ObjSealedResultKt.useResult _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedResultKt#useResult(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedResultKt.useResult.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedResultKt#useResult(I)I" _root_.spec.ObjSealedResultKt.useResult [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.viaCallee _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.viaCallee _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,sealed,stmt.assign,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedResultKt.viaCallee.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedResultKt#viaCallee(I)Lspec/Shape;" _root_.spec.ObjSealedResultKt.viaCallee [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
