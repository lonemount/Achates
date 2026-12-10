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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Circle#area()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Rect#area()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Shape#tag()I"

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

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle#area()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect#area()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Shape#tag()I"

achates_tv_activation_root _root_.Ir.doc "spec.Circle#area()I"

achates_tv_active_leaf "active:spec.Circle#area()I:0" ["spec.Circle#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Circle#area()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Circle#area()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Circle#area()I:0") "spec.Circle#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Circle#area()I") (achates_tv_active% "active:spec.Circle#area()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#area()I:0") (achates_tv_active% "active:spec.Circle#area()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#area()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Circle#area()I" (achates_tv_active% "active:spec.Circle#area()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Circle#area()I" (achates_tv_active% "active:spec.Circle#area()I:0")

achates_tv_reads _root_.Ir.doc "spec.Circle#area()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Circle#area()I"

achates_tv_route_record _root_.Ir.doc "spec.Circle#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#area()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#area()I:0") "spec.Circle#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#area()I:0") (achates_tv_active% "active:spec.Circle#area()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Circle#area()I:0") "spec.Circle#area()I"

achates_tv_words _root_.Ir.doc "spec.Circle#area()I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_active_leaf "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0" ["spec.ObjSealedParamKt#bump(Lspec/Item;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V" (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V" (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bump(Lspec/Item;)V:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_words _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_active_leaf "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0" ["spec.ObjSealedParamKt#bump(Lspec/Item;)V", "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I:0") "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_active_leaf "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0" ["spec.ObjSealedParamKt#bump(Lspec/Item;)V", "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V:0") "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_words _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_active_leaf "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0" ["spec.ObjSealedParamKt#bump(Lspec/Item;)V", "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") "spec.ObjSealedParamKt#bump(Lspec/Item;)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V:0") "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_words _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0" ["spec.ObjSealedParamKt#radius(Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#radius(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0" ["spec.ObjSealedParamKt#radius(Lspec/Shape;)I", "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I:0") "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" "spec.Shape#tag()I"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" "spec.Shape#tag()I"

achates_tv_active_leaf "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0" ["spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I", "spec.Shape#tag()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") "spec.Shape#tag()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Shape#tag()I") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.Shape#tag()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") "spec.Shape#tag()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0" ["spec.ObjSealedParamKt#radius(Lspec/Shape;)I", "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I:0") "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.Rect#area()I"

achates_tv_active_leaf "active:spec.Rect#area()I:0" ["spec.Rect#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Rect#area()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Rect#area()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Rect#area()I:0") "spec.Rect#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Rect#area()I") (achates_tv_active% "active:spec.Rect#area()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#area()I:0") (achates_tv_active% "active:spec.Rect#area()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#area()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Rect#area()I" (achates_tv_active% "active:spec.Rect#area()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Rect#area()I" (achates_tv_active% "active:spec.Rect#area()I:0")

achates_tv_reads _root_.Ir.doc "spec.Rect#area()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Rect#area()I"

achates_tv_route_record _root_.Ir.doc "spec.Rect#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#area()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#area()I:0") "spec.Rect#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#area()I:0") (achates_tv_active% "active:spec.Rect#area()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Rect#area()I:0") "spec.Rect#area()I"

achates_tv_words _root_.Ir.doc "spec.Rect#area()I"

achates_tv_activation_root _root_.Ir.doc "spec.Shape#tag()I"

achates_tv_active_leaf "active:spec.Shape#tag()I:0" ["spec.Shape#tag()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Shape#tag()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Shape#tag()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Shape#tag()I:0") "spec.Shape#tag()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Shape#tag()I") (achates_tv_active% "active:spec.Shape#tag()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Shape#tag()I:0") (achates_tv_active% "active:spec.Shape#tag()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Shape#tag()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Shape#tag()I" (achates_tv_active% "active:spec.Shape#tag()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Shape#tag()I" (achates_tv_active% "active:spec.Shape#tag()I:0")

achates_tv_reads _root_.Ir.doc "spec.Shape#tag()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Shape#tag()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Shape#tag()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Shape#tag()I:0") "spec.Shape#tag()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Shape#tag()I:0") (achates_tv_active% "active:spec.Shape#tag()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Shape#tag()I:0") "spec.Shape#tag()I"

achates_tv_words _root_.Ir.doc "spec.Shape#tag()I"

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

achates_tv_scalar_entry _root_.Ir.doc "spec.Circle#area()I" _root_.spec.Circle.area

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bump

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" _root_.spec.ObjSealedParamKt.bumpAndRead

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bumpBoth

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bumpTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.radius

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.readBoth

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.tagOf

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.viaCallee

achates_tv_scalar_entry _root_.Ir.doc "spec.Rect#area()I" _root_.spec.Rect.area

achates_tv_scalar_entry _root_.Ir.doc "spec.Shape#tag()I" _root_.spec.Shape.tag

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle#area()I" _root_.spec.Circle.area _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle#area()I" _root_.spec.Circle.area _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Circle#area()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Circle.area.tv : _root_.Sem.tv _root_.Ir.doc "spec.Circle#area()I" _root_.spec.Circle.area [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bump(Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bump _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bump(Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bump _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedParamKt#bump(Lspec/Item;)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.test,narrow,op.iadd,op.icmpne,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.ObjSealedParamKt.bump.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedParamKt#bump(Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bump [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" _root_.spec.ObjSealedParamKt.bumpAndRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" _root_.spec.ObjSealedParamKt.bumpAndRead _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.ObjSealedParamKt.bumpAndRead.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedParamKt#bumpAndRead(Lspec/Item;)I" _root_.spec.ObjSealedParamKt.bumpAndRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bumpBoth _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bumpBoth _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V"
-- tv-kinds: call.static,expr.load,place.local,sealed,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.ObjSealedParamKt.bumpBoth.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedParamKt#bumpBoth(Lspec/Item;Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bumpBoth [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bumpTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bumpTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V"
-- tv-kinds: call.static,expr.load,place.local,sealed,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.ObjSealedParamKt.bumpTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedParamKt#bumpTwice(Lspec/Item;)V" _root_.spec.ObjSealedParamKt.bumpTwice [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.radius _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.radius _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedParamKt#radius(Lspec/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedParamKt.radius.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedParamKt#radius(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.radius [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.readBoth _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.readBoth _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedParamKt.readBoth.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedParamKt#readBoth(Lspec/Shape;Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.readBoth [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Shape#tag()I" _root_.spec.Shape.tag _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Shape#tag()I" _root_.spec.Shape.tag _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Shape#tag()I"
-- tv-kinds: expr.const,sealed,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Shape.tag.tv : _root_.Sem.tv _root_.Ir.doc "spec.Shape#tag()I" _root_.spec.Shape.tag [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.tagOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.tagOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I"
-- tv-kinds: call.exact,expr.load,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedParamKt.tagOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedParamKt#tagOf(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.tagOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.viaCallee _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.viaCallee _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjSealedParamKt.viaCallee.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjSealedParamKt#viaCallee(Lspec/Shape;)I" _root_.spec.ObjSealedParamKt.viaCallee [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect#area()I" _root_.spec.Rect.area _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect#area()I" _root_.spec.Rect.area _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Rect#area()I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Rect.area.tv : _root_.Sem.tv _root_.Ir.doc "spec.Rect#area()I" _root_.spec.Rect.area [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
