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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#withX(I)Lspec/Point;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Tag#<init>(JZBCS)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Point"

achates_tv_class_position _root_.Ir.doc "spec.Point"

achates_tv_word_vertex _root_.Ir.doc "spec.Point"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Seg"

achates_tv_class_position _root_.Ir.doc "spec.Seg"

achates_tv_word_vertex _root_.Ir.doc "spec.Seg"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Tag"

achates_tv_class_position _root_.Ir.doc "spec.Tag"

achates_tv_word_vertex _root_.Ir.doc "spec.Tag"

achates_tv_word_class_closed _root_.Ir.doc "spec.Point"

achates_tv_word_class_closed _root_.Ir.doc "spec.Seg"

achates_tv_word_class_closed _root_.Ir.doc "spec.Tag"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#withX(I)Lspec/Point;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Tag#<init>(JZBCS)V"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_activation_edge _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0" ["spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;", "spec.Point#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.Point#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_activation_edge _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_active_leaf "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0" ["spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;", "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_route_record _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;:0") "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_active_leaf "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0" ["spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0") 0

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;" (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;" (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_activation_edge _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_active_leaf "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0" ["spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;", "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;:0") "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_active_leaf "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0" ["spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0") 0

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0") "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;" (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;" (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0") "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;:0") "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_activation_edge _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" "spec.Tag#<init>(JZBCS)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" "spec.Tag#<init>(JZBCS)V"

achates_tv_active_leaf "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0" ["spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;", "spec.Tag#<init>(JZBCS)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") "spec.Tag#<init>(JZBCS)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Tag#<init>(JZBCS)V") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_route_record _root_.Ir.doc "spec.Tag#<init>(JZBCS)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") "spec.Tag#<init>(JZBCS)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;:0") "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_active_leaf "active:spec.ImmutableValue#span(Lspec/Seg;)I:0" ["spec.ImmutableValue#span(Lspec/Seg;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0") "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I" (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I" (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0") "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#span(Lspec/Seg;)I:0") "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_active_leaf "active:spec.ImmutableValue#sum(Lspec/Point;)I:0" ["spec.ImmutableValue#sum(Lspec/Point;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0") "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I" (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I" (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0") "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#sum(Lspec/Point;)I:0") "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_activation_edge _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0" ["spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;", "spec.Point#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_reached_member (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_activation_included _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_reads _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_empty_reads _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;:0") "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_words _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"

achates_tv_activation_root _root_.Ir.doc "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.Point#<init>(II)V:0" ["spec.Point#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Point#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Point#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Point#<init>(II)V:0") "spec.Point#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.Point#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(II)V:0") (achates_tv_active% "active:spec.Point#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Point#<init>(II)V" (achates_tv_active% "active:spec.Point#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Point#<init>(II)V" (achates_tv_active% "active:spec.Point#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "spec.Point#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Point#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(II)V:0") "spec.Point#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(II)V:0") (achates_tv_active% "active:spec.Point#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(II)V:0") "spec.Point#<init>(II)V"

achates_tv_words _root_.Ir.doc "spec.Point#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_activation_edge _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;" "spec.Point#plus(Lspec/Point;)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0" ["spec.Point#<init>(II)V", "spec.Point#plus(Lspec/Point;)Lspec/Point;"]

achates_tv_order_key (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_activation_included _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;" (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;" (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_reads _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_empty_reads _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#plus(Lspec/Point;)Lspec/Point;:0") "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_words _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;"

achates_tv_activation_root _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;"

achates_tv_activation_edge _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;" "spec.Point#withX(I)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.Point#withX(I)Lspec/Point;:0" ["spec.Point#<init>(II)V", "spec.Point#withX(I)Lspec/Point;"]

achates_tv_order_key (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") "spec.Point#withX(I)Lspec/Point;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_activation_included _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;" (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;" (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_reads _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;"

achates_tv_empty_reads _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") "spec.Point#withX(I)Lspec/Point;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#withX(I)Lspec/Point;:0") "spec.Point#withX(I)Lspec/Point;"

achates_tv_words _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;"

achates_tv_activation_root _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_active_leaf "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0" ["spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V" (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V" (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0")

achates_tv_reads _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Seg#<init>(Lspec/Point;Lspec/Point;)V:0") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_words _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"

achates_tv_activation_root _root_.Ir.doc "spec.Tag#<init>(JZBCS)V"

achates_tv_active_leaf "active:spec.Tag#<init>(JZBCS)V:0" ["spec.Tag#<init>(JZBCS)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0") "spec.Tag#<init>(JZBCS)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Tag#<init>(JZBCS)V") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Tag#<init>(JZBCS)V" (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Tag#<init>(JZBCS)V" (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0")

achates_tv_reads _root_.Ir.doc "spec.Tag#<init>(JZBCS)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Tag#<init>(JZBCS)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0") "spec.Tag#<init>(JZBCS)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Tag#<init>(JZBCS)V:0") "spec.Tag#<init>(JZBCS)V"

achates_tv_words _root_.Ir.doc "spec.Tag#<init>(JZBCS)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Point"

achates_tv_subclass_index _root_.Ir.doc "spec.Point"

achates_tv_class_node_index _root_.Ir.doc "spec.Point"

achates_tv_class_last _root_.Ir.doc "spec.Point"

achates_tv_tree_root _root_.Ir.doc "spec.Point"

achates_tv_class_fields _root_.Ir.doc "spec.Point"

achates_tv_class_names _root_.Ir.doc "spec.Point"

achates_tv_class_chain _root_.Ir.doc "spec.Seg"

achates_tv_subclass_index _root_.Ir.doc "spec.Seg"

achates_tv_class_node_index _root_.Ir.doc "spec.Seg"

achates_tv_class_last _root_.Ir.doc "spec.Seg"

achates_tv_tree_root _root_.Ir.doc "spec.Seg"

achates_tv_class_fields _root_.Ir.doc "spec.Seg"

achates_tv_class_names _root_.Ir.doc "spec.Seg"

achates_tv_class_chain _root_.Ir.doc "spec.Tag"

achates_tv_subclass_index _root_.Ir.doc "spec.Tag"

achates_tv_class_node_index _root_.Ir.doc "spec.Tag"

achates_tv_class_last _root_.Ir.doc "spec.Tag"

achates_tv_tree_root _root_.Ir.doc "spec.Tag"

achates_tv_class_fields _root_.Ir.doc "spec.Tag"

achates_tv_class_names _root_.Ir.doc "spec.Tag"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Point"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Seg"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Tag"

achates_tv_variant_selected _root_.Ir.doc "spec.Point"

achates_tv_variant_selected _root_.Ir.doc "spec.Seg"

achates_tv_variant_selected _root_.Ir.doc "spec.Tag"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Point"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Point"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Tag"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Tag"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Seg"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Seg"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Point"

achates_tv_value_fields _root_.Ir.doc "spec.Seg"

achates_tv_value_fields _root_.Ir.doc "spec.Tag"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Seg"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Tag"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.add

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" _root_.spec.ImmutableValue.flip

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.identity

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" _root_.spec.ImmutableValue.mkSeg

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;" _root_.spec.ImmutableValue.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" _root_.spec.ImmutableValue.retag

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I" _root_.spec.ImmutableValue.span

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I" _root_.spec.ImmutableValue.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.swapXY

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#<init>(II)V" _root_.spec.Point.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;" _root_.spec.Point.plus

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;" _root_.spec.Point.withX

achates_tv_scalar_entry _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V" _root_.spec.Seg.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Tag#<init>(JZBCS)V" _root_.spec.Tag.new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(II)V" _root_.spec.Point.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(II)V" _root_.spec.Point.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Point.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#<init>(II)V" _root_.spec.Point.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.add _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.add _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#add(Lspec/Point;Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.add [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V" _root_.spec.Seg.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V" _root_.spec.Seg.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Seg.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Seg#<init>(Lspec/Point;Lspec/Point;)V" _root_.spec.Seg.new [] [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" _root_.spec.ImmutableValue.flip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" _root_.spec.ImmutableValue.flip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.flip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#flip(Lspec/Seg;)Lspec/Seg;" _root_.spec.ImmutableValue.flip [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.identity _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.identity _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;"
-- tv-kinds: expr.load,place.local,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.identity.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#identity(Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.identity [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" _root_.spec.ImmutableValue.mkSeg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" _root_.spec.ImmutableValue.mkSeg _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.mkSeg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#mkSeg(Lspec/Point;Lspec/Point;)Lspec/Seg;" _root_.spec.ImmutableValue.mkSeg [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;" _root_.spec.ImmutableValue.pick _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;" _root_.spec.ImmutableValue.pick _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#pick(Lspec/Point;Lspec/Point;I)Lspec/Point;" _root_.spec.ImmutableValue.pick [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Tag#<init>(JZBCS)V" _root_.spec.Tag.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Tag#<init>(JZBCS)V" _root_.spec.Tag.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Tag#<init>(JZBCS)V"
-- tv-kinds: constructor,expr.conv,expr.load,op.ofBool,op.ofByte,op.ofChar,op.ofShort,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.C,type.I,type.J,type.S,type.V,type.Z,type.cls
-- tv-covered: yes
theorem spec.Tag.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Tag#<init>(JZBCS)V" _root_.spec.Tag.new [] [(.inRange 2), (.inRange 3), (.inRange 4), (.inRange 5), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" _root_.spec.ImmutableValue.retag _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" _root_.spec.ImmutableValue.retag _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.C,type.I,type.J,type.S,type.Z,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.retag.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#retag(Lspec/Tag;J)Lspec/Tag;" _root_.spec.ImmutableValue.retag [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#span(Lspec/Seg;)I" _root_.spec.ImmutableValue.span _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#span(Lspec/Seg;)I" _root_.spec.ImmutableValue.span _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#span(Lspec/Seg;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.span.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#span(Lspec/Seg;)I" _root_.spec.ImmutableValue.span [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#sum(Lspec/Point;)I" _root_.spec.ImmutableValue.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#sum(Lspec/Point;)I" _root_.spec.ImmutableValue.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#sum(Lspec/Point;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#sum(Lspec/Point;)I" _root_.spec.ImmutableValue.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.swapXY _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.swapXY _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ImmutableValue.swapXY.tv : _root_.Sem.tv _root_.Ir.doc "spec.ImmutableValue#swapXY(Lspec/Point;)Lspec/Point;" _root_.spec.ImmutableValue.swapXY [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#plus(Lspec/Point;)Lspec/Point;" _root_.spec.Point.plus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#plus(Lspec/Point;)Lspec/Point;" _root_.spec.Point.plus _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#plus(Lspec/Point;)Lspec/Point;"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Point.plus.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#plus(Lspec/Point;)Lspec/Point;" _root_.spec.Point.plus [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#withX(I)Lspec/Point;" _root_.spec.Point.withX _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#withX(I)Lspec/Point;" _root_.spec.Point.withX _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#withX(I)Lspec/Point;"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Point.withX.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#withX(I)Lspec/Point;" _root_.spec.Point.withX [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
