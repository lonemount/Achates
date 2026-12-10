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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 3

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ABox#<init>([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ABox#fill([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ShareArgs#copy([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ShareArgs#wEv([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.ShareArgs#wOd([I[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.ABox"

achates_tv_class_position _root_.Ir.doc "review.ABox"

achates_tv_word_vertex _root_.Ir.doc "review.ABox"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.ACell"

achates_tv_class_position _root_.Ir.doc "review.ACell"

achates_tv_word_vertex _root_.Ir.doc "review.ACell"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.AFrame"

achates_tv_class_position _root_.Ir.doc "review.AFrame"

achates_tv_word_vertex _root_.Ir.doc "review.AFrame"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.ANode"

achates_tv_class_position _root_.Ir.doc "review.ANode"

achates_tv_word_vertex _root_.Ir.doc "review.ANode"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.AOuter"

achates_tv_class_position _root_.Ir.doc "review.AOuter"

achates_tv_word_vertex _root_.Ir.doc "review.AOuter"

achates_tv_word_class_closed _root_.Ir.doc "review.ABox"

achates_tv_word_class_closed _root_.Ir.doc "review.ACell"

achates_tv_word_class_closed _root_.Ir.doc "review.AFrame"

achates_tv_word_class_closed _root_.Ir.doc "review.ANode"

achates_tv_word_class_closed _root_.Ir.doc "review.AOuter"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ABox#<init>([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ABox#fill([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#copy([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#wEv([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#wOd([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.ABox#<init>([I[I)V"

achates_tv_active_leaf "active:review.ABox#<init>([I[I)V:0" ["review.ABox#<init>([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.ABox#<init>([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.ABox#<init>([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ABox#<init>([I[I)V:0") "review.ABox#<init>([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ABox#<init>([I[I)V") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.ABox#<init>([I[I)V" (achates_tv_active% "active:review.ABox#<init>([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ABox#<init>([I[I)V" (achates_tv_active% "active:review.ABox#<init>([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.ABox#<init>([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.ABox#<init>([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.ABox#<init>([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0") "review.ABox#<init>([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#<init>([I[I)V:0") "review.ABox#<init>([I[I)V"

achates_tv_words _root_.Ir.doc "review.ABox#<init>([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.ABox#fill([I)V"

achates_tv_active_leaf "active:review.ABox#fill([I)V:0" ["review.ABox#fill([I)V"]

achates_tv_order_key (achates_tv_active% "active:review.ABox#fill([I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.ABox#fill([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ABox#fill([I)V:0") "review.ABox#fill([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ABox#fill([I)V") (achates_tv_active% "active:review.ABox#fill([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#fill([I)V:0") (achates_tv_active% "active:review.ABox#fill([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#fill([I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.ABox#fill([I)V" (achates_tv_active% "active:review.ABox#fill([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ABox#fill([I)V" (achates_tv_active% "active:review.ABox#fill([I)V:0")

achates_tv_reads _root_.Ir.doc "review.ABox#fill([I)V"

achates_tv_empty_reads _root_.Ir.doc "review.ABox#fill([I)V"

achates_tv_route_record _root_.Ir.doc "review.ABox#fill([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#fill([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#fill([I)V:0") "review.ABox#fill([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#fill([I)V:0") (achates_tv_active% "active:review.ABox#fill([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ABox#fill([I)V:0") "review.ABox#fill([I)V"

achates_tv_words _root_.Ir.doc "review.ABox#fill([I)V"

achates_tv_activation_root _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_activation_edge _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V" "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_activation_reach _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V" "review.ANode#ping(Lreview/ANode;I)V" "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_active_leaf "active:review.ANode#ping(Lreview/ANode;I)V:0" ["review.ANode#ping(Lreview/ANode;I)V", "review.ANode#pong(Lreview/ANode;I)V"]

achates_tv_order_key (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_reached_member (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V" (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V" (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_reads _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_empty_reads _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_route_record _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_route_record _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_words _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_activation_root _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_activation_edge _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V" "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_activation_reach _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V" "review.ANode#pong(Lreview/ANode;I)V" "review.ANode#ping(Lreview/ANode;I)V"

achates_tv_activation_included _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V" (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V" (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0")

achates_tv_reads _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_empty_reads _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ANode#ping(Lreview/ANode;I)V:0") "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_words _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V"

achates_tv_activation_root _root_.Ir.doc "review.ShareArgs#copy([I[I)V"

achates_tv_active_leaf "active:review.ShareArgs#copy([I[I)V:0" ["review.ShareArgs#copy([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0") "review.ShareArgs#copy([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ShareArgs#copy([I[I)V") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.ShareArgs#copy([I[I)V" (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ShareArgs#copy([I[I)V" (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.ShareArgs#copy([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.ShareArgs#copy([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.ShareArgs#copy([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0") "review.ShareArgs#copy([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#copy([I[I)V:0") "review.ShareArgs#copy([I[I)V"

achates_tv_words _root_.Ir.doc "review.ShareArgs#copy([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_active_leaf "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0" ["review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"]

achates_tv_order_key (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0") 0

achates_tv_order (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0") "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0")

achates_tv_activation_included _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V" (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V" (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0")

achates_tv_reads _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_empty_reads _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_route_record _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0") "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V:0") "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_words _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"

achates_tv_activation_root _root_.Ir.doc "review.ShareArgs#wEv([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.ShareArgs#wEv([I[II)V" "review.ShareArgs#wOd([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.ShareArgs#wEv([I[II)V" "review.ShareArgs#wEv([I[II)V" "review.ShareArgs#wOd([I[II)V"

achates_tv_active_leaf "active:review.ShareArgs#wEv([I[II)V:0" ["review.ShareArgs#wEv([I[II)V", "review.ShareArgs#wOd([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") "review.ShareArgs#wEv([I[II)V"

achates_tv_reached_member (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") "review.ShareArgs#wOd([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ShareArgs#wEv([I[II)V") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.ShareArgs#wOd([I[II)V") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.ShareArgs#wEv([I[II)V" (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ShareArgs#wEv([I[II)V" (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.ShareArgs#wEv([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.ShareArgs#wEv([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.ShareArgs#wEv([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.ShareArgs#wOd([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") "review.ShareArgs#wEv([I[II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") "review.ShareArgs#wOd([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") "review.ShareArgs#wEv([I[II)V"

achates_tv_words _root_.Ir.doc "review.ShareArgs#wEv([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.ShareArgs#wOd([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.ShareArgs#wOd([I[II)V" "review.ShareArgs#wEv([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.ShareArgs#wOd([I[II)V" "review.ShareArgs#wOd([I[II)V" "review.ShareArgs#wEv([I[II)V"

achates_tv_activation_included _root_.Ir.doc "review.ShareArgs#wOd([I[II)V" (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.ShareArgs#wOd([I[II)V" (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.ShareArgs#wOd([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.ShareArgs#wOd([I[II)V"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.ShareArgs#wEv([I[II)V:0") "review.ShareArgs#wOd([I[II)V"

achates_tv_words _root_.Ir.doc "review.ShareArgs#wOd([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review.ABox"

achates_tv_subclass_index _root_.Ir.doc "review.ABox"

achates_tv_class_node_index _root_.Ir.doc "review.ABox"

achates_tv_class_last _root_.Ir.doc "review.ABox"

achates_tv_tree_root _root_.Ir.doc "review.ABox"

achates_tv_class_fields _root_.Ir.doc "review.ABox"

achates_tv_class_names _root_.Ir.doc "review.ABox"

achates_tv_class_chain _root_.Ir.doc "review.ACell"

achates_tv_subclass_index _root_.Ir.doc "review.ACell"

achates_tv_class_node_index _root_.Ir.doc "review.ACell"

achates_tv_class_last _root_.Ir.doc "review.ACell"

achates_tv_tree_root _root_.Ir.doc "review.ACell"

achates_tv_class_fields _root_.Ir.doc "review.ACell"

achates_tv_class_names _root_.Ir.doc "review.ACell"

achates_tv_class_chain _root_.Ir.doc "review.AFrame"

achates_tv_subclass_index _root_.Ir.doc "review.AFrame"

achates_tv_class_node_index _root_.Ir.doc "review.AFrame"

achates_tv_class_last _root_.Ir.doc "review.AFrame"

achates_tv_tree_root _root_.Ir.doc "review.AFrame"

achates_tv_class_fields _root_.Ir.doc "review.AFrame"

achates_tv_class_names _root_.Ir.doc "review.AFrame"

achates_tv_class_chain _root_.Ir.doc "review.ANode"

achates_tv_subclass_index _root_.Ir.doc "review.ANode"

achates_tv_class_node_index _root_.Ir.doc "review.ANode"

achates_tv_class_last _root_.Ir.doc "review.ANode"

achates_tv_tree_root _root_.Ir.doc "review.ANode"

achates_tv_class_fields _root_.Ir.doc "review.ANode"

achates_tv_class_names _root_.Ir.doc "review.ANode"

achates_tv_class_chain _root_.Ir.doc "review.AOuter"

achates_tv_subclass_index _root_.Ir.doc "review.AOuter"

achates_tv_class_node_index _root_.Ir.doc "review.AOuter"

achates_tv_class_last _root_.Ir.doc "review.AOuter"

achates_tv_tree_root _root_.Ir.doc "review.AOuter"

achates_tv_class_fields _root_.Ir.doc "review.AOuter"

achates_tv_class_names _root_.Ir.doc "review.AOuter"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review.ABox"

achates_tv_variant_parent_index _root_.Ir.doc "review.ACell"

achates_tv_variant_parent_index _root_.Ir.doc "review.AFrame"

achates_tv_variant_parent_index _root_.Ir.doc "review.ANode"

achates_tv_variant_parent_index _root_.Ir.doc "review.AOuter"

achates_tv_variant_selected _root_.Ir.doc "review.ABox"

achates_tv_variant_selected _root_.Ir.doc "review.ACell"

achates_tv_variant_selected _root_.Ir.doc "review.AFrame"

achates_tv_variant_selected _root_.Ir.doc "review.ANode"

achates_tv_variant_selected _root_.Ir.doc "review.AOuter"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.ABox"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.ABox"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.ACell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.AFrame"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.ANode"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.ANode"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.AOuter"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.ACell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.AFrame"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.AOuter"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "review.ABox"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "review.AFrame"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review.ABox"

achates_tv_value_fields _root_.Ir.doc "review.ACell"

achates_tv_value_fields _root_.Ir.doc "review.AFrame"

achates_tv_value_fields _root_.Ir.doc "review.ANode"

achates_tv_value_fields _root_.Ir.doc "review.AOuter"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.ABox"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.AFrame"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.ANode"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.AOuter"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.pong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.pong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.pong
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.pong "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.ping "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.pong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.pong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.pong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ANode.pong "method" 2

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wOd
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wOd
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wOd
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wOd "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wEv "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wOd "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wOd "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wOd "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.ShareArgs.wOd "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.review.ANode.ping "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.review.ANode.pong "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method15") _root_.review.ShareArgs.wEv "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method16") _root_.review.ShareArgs.wOd "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.ABox#<init>([I[I)V" _root_.review.ABox.new

achates_tv_scalar_entry _root_.Ir.doc "review.ABox#fill([I)V" _root_.review.ABox.fill

achates_tv_scalar_entry _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V" _root_.review.ANode.ping

achates_tv_scalar_entry _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V" _root_.review.ANode.pong

achates_tv_scalar_entry _root_.Ir.doc "review.ShareArgs#copy([I[I)V" _root_.review.ShareArgs.copy

achates_tv_scalar_entry _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V" _root_.review.ShareArgs.twoLevels

achates_tv_scalar_entry _root_.Ir.doc "review.ShareArgs#wEv([I[II)V" _root_.review.ShareArgs.wEv

achates_tv_scalar_entry _root_.Ir.doc "review.ShareArgs#wOd([I[II)V" _root_.review.ShareArgs.wOd

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ABox#<init>([I[I)V" _root_.review.ABox.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ABox#<init>([I[I)V" _root_.review.ABox.new _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ABox#<init>([I[I)V"
-- tv-kinds: constructor,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.ABox.new.tv : _root_.Sem.tv _root_.Ir.doc "review.ABox#<init>([I[I)V" _root_.review.ABox.new [1] [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ABox#fill([I)V" _root_.review.ABox.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ABox#fill([I)V" _root_.review.ABox.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ABox#fill([I)V"
-- tv-kinds: expr.const,place.elem,place.field,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.ABox.fill.tv : _root_.Sem.tv _root_.Ir.doc "review.ABox#fill([I)V" _root_.review.ABox.fill [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ANode#ping(Lreview/ANode;I)V" _root_.review.ANode.ping _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ANode#ping(Lreview/ANode;I)V" _root_.review.ANode.ping _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ANode#ping(Lreview/ANode;I)V"
-- tv-kinds: call.exact,call.recursive,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem review.ANode.ping.tv : _root_.Sem.tv _root_.Ir.doc "review.ANode#ping(Lreview/ANode;I)V" _root_.review.ANode.ping [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ANode#pong(Lreview/ANode;I)V" _root_.review.ANode.pong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ANode#pong(Lreview/ANode;I)V" _root_.review.ANode.pong _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ANode#pong(Lreview/ANode;I)V"
-- tv-kinds: call.exact,call.recursive,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem review.ANode.pong.tv : _root_.Sem.tv _root_.Ir.doc "review.ANode#pong(Lreview/ANode;I)V" _root_.review.ANode.pong [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#copy([I[I)V" _root_.review.ShareArgs.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#copy([I[I)V" _root_.review.ShareArgs.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ShareArgs#copy([I[I)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.ShareArgs.copy.tv : _root_.Sem.tv _root_.Ir.doc "review.ShareArgs#copy([I[I)V" _root_.review.ShareArgs.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V" _root_.review.ShareArgs.twoLevels _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V" _root_.review.ShareArgs.twoLevels _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.ShareArgs.twoLevels.tv : _root_.Sem.tv _root_.Ir.doc "review.ShareArgs#twoLevels(Lreview/AOuter;Lreview/AOuter;)V" _root_.review.ShareArgs.twoLevels [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#wEv([I[II)V" _root_.review.ShareArgs.wEv _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#wEv([I[II)V" _root_.review.ShareArgs.wEv _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ShareArgs#wEv([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.call,stmt.if,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.ShareArgs.wEv.tv : _root_.Sem.tv _root_.Ir.doc "review.ShareArgs#wEv([I[II)V" _root_.review.ShareArgs.wEv [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#wOd([I[II)V" _root_.review.ShareArgs.wOd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.ShareArgs#wOd([I[II)V" _root_.review.ShareArgs.wOd _root_.Sem.Tv.Direction.backward

-- tv-method: "review.ShareArgs#wOd([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.ShareArgs.wOd.tv : _root_.Sem.tv _root_.Ir.doc "review.ShareArgs#wOd([I[II)V" _root_.review.ShareArgs.wOd [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
