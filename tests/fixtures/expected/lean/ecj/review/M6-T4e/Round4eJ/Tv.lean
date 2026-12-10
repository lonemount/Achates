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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 6

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 15

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.JOneA#f()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.JS#k(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.JW#a()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.JW#b()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review4erj.Round4eJ#wr([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 8

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JA"

achates_tv_class_position _root_.Ir.doc "review4erj.JA"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JA"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JB"

achates_tv_class_position _root_.Ir.doc "review4erj.JB"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JB"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JC"

achates_tv_class_position _root_.Ir.doc "review4erj.JC"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JC"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JD"

achates_tv_class_position _root_.Ir.doc "review4erj.JD"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JD"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JH"

achates_tv_class_position _root_.Ir.doc "review4erj.JH"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JH"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JHM"

achates_tv_class_position _root_.Ir.doc "review4erj.JHM"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JHM"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JM"

achates_tv_class_position _root_.Ir.doc "review4erj.JM"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JM"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JOne"

achates_tv_class_position _root_.Ir.doc "review4erj.JOne"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JOne"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JOneA"

achates_tv_class_position _root_.Ir.doc "review4erj.JOneA"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JOneA"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JS"

achates_tv_class_position _root_.Ir.doc "review4erj.JS"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JS"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JT"

achates_tv_class_position _root_.Ir.doc "review4erj.JT"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JT"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JTC"

achates_tv_class_position _root_.Ir.doc "review4erj.JTC"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JTC"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JTE"

achates_tv_class_position _root_.Ir.doc "review4erj.JTE"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JTE"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JW"

achates_tv_class_position _root_.Ir.doc "review4erj.JW"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JW"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JWA"

achates_tv_class_position _root_.Ir.doc "review4erj.JWA"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JWA"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JWB"

achates_tv_class_position _root_.Ir.doc "review4erj.JWB"

achates_tv_word_vertex _root_.Ir.doc "review4erj.JWB"

achates_tv_word_reaches _root_.Ir.doc "node" "review4erj.JHM" "review4erj.JM"

achates_tv_word_reaches _root_.Ir.doc "node" "review4erj.JH" "review4erj.JS"

achates_tv_word_reaches _root_.Ir.doc "node" "review4erj.JC" "review4erj.JT"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JA"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JB"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JC"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JD"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JH"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JHM"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JM"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JOne"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JOneA"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JS"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JT"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JTC"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JTE"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JW"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JWA"

achates_tv_word_class_closed _root_.Ir.doc "review4erj.JWB"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JOneA#f()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JS#k(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JW#a()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JW#b()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#wr([I)V"

achates_tv_activation_root _root_.Ir.doc "review4erj.JOneA#f()I"

achates_tv_active_leaf "active:review4erj.JOneA#f()I:0" ["review4erj.JOneA#f()I"]

achates_tv_order_key (achates_tv_active% "active:review4erj.JOneA#f()I:0") 0

achates_tv_order (achates_tv_active% "active:review4erj.JOneA#f()I:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.JOneA#f()I:0") "review4erj.JOneA#f()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.JOneA#f()I") (achates_tv_active% "active:review4erj.JOneA#f()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JOneA#f()I:0") (achates_tv_active% "active:review4erj.JOneA#f()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JOneA#f()I:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.JOneA#f()I" (achates_tv_active% "active:review4erj.JOneA#f()I:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.JOneA#f()I" (achates_tv_active% "active:review4erj.JOneA#f()I:0")

achates_tv_reads _root_.Ir.doc "review4erj.JOneA#f()I"

achates_tv_empty_reads _root_.Ir.doc "review4erj.JOneA#f()I"

achates_tv_route_record _root_.Ir.doc "review4erj.JOneA#f()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JOneA#f()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JOneA#f()I:0") "review4erj.JOneA#f()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JOneA#f()I:0") (achates_tv_active% "active:review4erj.JOneA#f()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JOneA#f()I:0") "review4erj.JOneA#f()I"

achates_tv_words _root_.Ir.doc "review4erj.JOneA#f()I"

achates_tv_activation_root _root_.Ir.doc "review4erj.JS#k(I)I"

achates_tv_active_leaf "active:review4erj.JS#k(I)I:0" ["review4erj.JS#k(I)I"]

achates_tv_order_key (achates_tv_active% "active:review4erj.JS#k(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review4erj.JS#k(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.JS#k(I)I:0") "review4erj.JS#k(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.JS#k(I)I") (achates_tv_active% "active:review4erj.JS#k(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JS#k(I)I:0") (achates_tv_active% "active:review4erj.JS#k(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JS#k(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.JS#k(I)I" (achates_tv_active% "active:review4erj.JS#k(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.JS#k(I)I" (achates_tv_active% "active:review4erj.JS#k(I)I:0")

achates_tv_reads _root_.Ir.doc "review4erj.JS#k(I)I"

achates_tv_empty_reads _root_.Ir.doc "review4erj.JS#k(I)I"

achates_tv_route_record _root_.Ir.doc "review4erj.JS#k(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JS#k(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JS#k(I)I:0") "review4erj.JS#k(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JS#k(I)I:0") (achates_tv_active% "active:review4erj.JS#k(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JS#k(I)I:0") "review4erj.JS#k(I)I"

achates_tv_words _root_.Ir.doc "review4erj.JS#k(I)I"

achates_tv_activation_root _root_.Ir.doc "review4erj.JW#a()I"

achates_tv_activation_edge _root_.Ir.doc "review4erj.JW#a()I" "review4erj.JW#b()I"

achates_tv_activation_reach _root_.Ir.doc "review4erj.JW#a()I" "review4erj.JW#a()I" "review4erj.JW#b()I"

achates_tv_active_leaf "active:review4erj.JW#a()I:0" ["review4erj.JW#a()I", "review4erj.JW#b()I"]

achates_tv_order_key (achates_tv_active% "active:review4erj.JW#a()I:0") 0

achates_tv_order_key (achates_tv_active% "active:review4erj.JW#a()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review4erj.JW#a()I:0") 0 2

achates_tv_order (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.JW#a()I:0") "review4erj.JW#a()I"

achates_tv_reached_member (achates_tv_active% "active:review4erj.JW#a()I:0") "review4erj.JW#b()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.JW#a()I") (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.JW#b()I") (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#a()I:0") (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.JW#a()I" (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.JW#a()I" (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_reads _root_.Ir.doc "review4erj.JW#a()I"

achates_tv_empty_reads _root_.Ir.doc "review4erj.JW#a()I"

achates_tv_route_record _root_.Ir.doc "review4erj.JW#a()I"

achates_tv_route_record _root_.Ir.doc "review4erj.JW#b()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#a()I:0") "review4erj.JW#a()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#a()I:0") "review4erj.JW#b()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#a()I:0") (achates_tv_active% "active:review4erj.JW#a()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#a()I:0") "review4erj.JW#a()I"

achates_tv_words _root_.Ir.doc "review4erj.JW#a()I"

achates_tv_activation_root _root_.Ir.doc "review4erj.JW#b()I"

achates_tv_active_leaf "active:review4erj.JW#b()I:0" ["review4erj.JW#b()I"]

achates_tv_order_key (achates_tv_active% "active:review4erj.JW#b()I:0") 0

achates_tv_order (achates_tv_active% "active:review4erj.JW#b()I:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.JW#b()I:0") "review4erj.JW#b()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.JW#b()I") (achates_tv_active% "active:review4erj.JW#b()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#b()I:0") (achates_tv_active% "active:review4erj.JW#b()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#b()I:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.JW#b()I" (achates_tv_active% "active:review4erj.JW#b()I:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.JW#b()I" (achates_tv_active% "active:review4erj.JW#b()I:0")

achates_tv_reads _root_.Ir.doc "review4erj.JW#b()I"

achates_tv_empty_reads _root_.Ir.doc "review4erj.JW#b()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#b()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#b()I:0") "review4erj.JW#b()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#b()I:0") (achates_tv_active% "active:review4erj.JW#b()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.JW#b()I:0") "review4erj.JW#b()I"

achates_tv_words _root_.Ir.doc "review4erj.JW#b()I"

achates_tv_activation_root _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_activation_edge _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" "review4erj.JW#b()I"

achates_tv_activation_reach _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" "review4erj.JW#b()I"

achates_tv_active_leaf "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0" ["review4erj.JW#b()I", "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"]

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") "review4erj.JW#b()I"

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.JW#b()I") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_reads _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_empty_reads _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_route_record _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") "review4erj.JW#b()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callChain(Lreview4erj/JW;)I:0") "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_words _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"

achates_tv_activation_root _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_activation_edge _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" "review4erj.JW#a()I"

achates_tv_activation_reach _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" "review4erj.JW#a()I"

achates_tv_activation_reach _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" "review4erj.JW#a()I" "review4erj.JW#b()I"

achates_tv_active_leaf "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0" ["review4erj.JW#a()I", "review4erj.JW#b()I", "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"]

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") "review4erj.JW#a()I"

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") "review4erj.JW#b()I"

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.JW#a()I") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.JW#b()I") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_reads _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_empty_reads _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_route_record _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") "review4erj.JW#a()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") "review4erj.JW#b()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I:0") "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_words _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"

achates_tv_activation_root _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_active_leaf "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0" ["review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"]

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0") 0

achates_tv_order (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0") "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I" (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I" (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0")

achates_tv_reads _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_empty_reads _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_route_record _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0") "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I:0") "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_words _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"

achates_tv_activation_root _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_activation_edge _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" "review4erj.Round4eJ#wr([I)V"

achates_tv_activation_reach _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" "review4erj.Round4eJ#wr([I)V"

achates_tv_active_leaf "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0" ["review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I", "review4erj.Round4eJ#wr([I)V"]

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") "review4erj.Round4eJ#wr([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.Round4eJ#wr([I)V") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_reads _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_empty_reads _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_route_record _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_route_record _root_.Ir.doc "review4erj.Round4eJ#wr([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") "review4erj.Round4eJ#wr([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I:0") "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_words _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"

achates_tv_activation_root _root_.Ir.doc "review4erj.Round4eJ#wr([I)V"

achates_tv_active_leaf "active:review4erj.Round4eJ#wr([I)V:0" ["review4erj.Round4eJ#wr([I)V"]

achates_tv_order_key (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0") 0

achates_tv_order (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0") "review4erj.Round4eJ#wr([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review4erj.Round4eJ#wr([I)V") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0")

achates_tv_activation_included _root_.Ir.doc "review4erj.Round4eJ#wr([I)V" (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review4erj.Round4eJ#wr([I)V" (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0")

achates_tv_reads _root_.Ir.doc "review4erj.Round4eJ#wr([I)V"

achates_tv_empty_reads _root_.Ir.doc "review4erj.Round4eJ#wr([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0") "review4erj.Round4eJ#wr([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review4erj.Round4eJ#wr([I)V:0") "review4erj.Round4eJ#wr([I)V"

achates_tv_words _root_.Ir.doc "review4erj.Round4eJ#wr([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review4erj.JS"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JS"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JS"

achates_tv_class_last _root_.Ir.doc "review4erj.JS"

achates_tv_tree_root _root_.Ir.doc "review4erj.JS"

achates_tv_class_fields _root_.Ir.doc "review4erj.JS"

achates_tv_class_names _root_.Ir.doc "review4erj.JS"

achates_tv_class_chain _root_.Ir.doc "review4erj.JA"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JA"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JA"

achates_tv_class_last _root_.Ir.doc "review4erj.JA"

achates_tv_tree_root _root_.Ir.doc "review4erj.JA"

achates_tv_class_fields _root_.Ir.doc "review4erj.JA"

achates_tv_class_names _root_.Ir.doc "review4erj.JA"

achates_tv_class_chain _root_.Ir.doc "review4erj.JB"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JB"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JB"

achates_tv_class_last _root_.Ir.doc "review4erj.JB"

achates_tv_tree_root _root_.Ir.doc "review4erj.JB"

achates_tv_class_fields _root_.Ir.doc "review4erj.JB"

achates_tv_class_names _root_.Ir.doc "review4erj.JB"

achates_tv_class_chain _root_.Ir.doc "review4erj.JM"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JM"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JM"

achates_tv_class_last _root_.Ir.doc "review4erj.JM"

achates_tv_tree_root _root_.Ir.doc "review4erj.JM"

achates_tv_class_fields _root_.Ir.doc "review4erj.JM"

achates_tv_class_names _root_.Ir.doc "review4erj.JM"

achates_tv_class_chain _root_.Ir.doc "review4erj.JC"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JC"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JC"

achates_tv_class_last _root_.Ir.doc "review4erj.JC"

achates_tv_tree_root _root_.Ir.doc "review4erj.JC"

achates_tv_class_fields _root_.Ir.doc "review4erj.JC"

achates_tv_class_names _root_.Ir.doc "review4erj.JC"

achates_tv_class_chain _root_.Ir.doc "review4erj.JD"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JD"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JD"

achates_tv_class_last _root_.Ir.doc "review4erj.JD"

achates_tv_tree_root _root_.Ir.doc "review4erj.JD"

achates_tv_class_fields _root_.Ir.doc "review4erj.JD"

achates_tv_class_names _root_.Ir.doc "review4erj.JD"

achates_tv_class_chain _root_.Ir.doc "review4erj.JH"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JH"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JH"

achates_tv_class_last _root_.Ir.doc "review4erj.JH"

achates_tv_tree_root _root_.Ir.doc "review4erj.JH"

achates_tv_class_fields _root_.Ir.doc "review4erj.JH"

achates_tv_class_names _root_.Ir.doc "review4erj.JH"

achates_tv_class_chain _root_.Ir.doc "review4erj.JHM"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JHM"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JHM"

achates_tv_class_last _root_.Ir.doc "review4erj.JHM"

achates_tv_tree_root _root_.Ir.doc "review4erj.JHM"

achates_tv_class_fields _root_.Ir.doc "review4erj.JHM"

achates_tv_class_names _root_.Ir.doc "review4erj.JHM"

achates_tv_class_chain _root_.Ir.doc "review4erj.JOne"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JOne"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JOne"

achates_tv_class_last _root_.Ir.doc "review4erj.JOne"

achates_tv_tree_root _root_.Ir.doc "review4erj.JOne"

achates_tv_class_fields _root_.Ir.doc "review4erj.JOne"

achates_tv_class_names _root_.Ir.doc "review4erj.JOne"

achates_tv_class_chain _root_.Ir.doc "review4erj.JOneA"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JOneA"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JOneA"

achates_tv_class_last _root_.Ir.doc "review4erj.JOneA"

achates_tv_tree_root _root_.Ir.doc "review4erj.JOneA"

achates_tv_class_fields _root_.Ir.doc "review4erj.JOneA"

achates_tv_class_names _root_.Ir.doc "review4erj.JOneA"

achates_tv_class_chain _root_.Ir.doc "review4erj.JT"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JT"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JT"

achates_tv_class_last _root_.Ir.doc "review4erj.JT"

achates_tv_tree_root _root_.Ir.doc "review4erj.JT"

achates_tv_class_fields _root_.Ir.doc "review4erj.JT"

achates_tv_class_names _root_.Ir.doc "review4erj.JT"

achates_tv_class_chain _root_.Ir.doc "review4erj.JTC"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JTC"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JTC"

achates_tv_class_last _root_.Ir.doc "review4erj.JTC"

achates_tv_tree_root _root_.Ir.doc "review4erj.JTC"

achates_tv_class_fields _root_.Ir.doc "review4erj.JTC"

achates_tv_class_names _root_.Ir.doc "review4erj.JTC"

achates_tv_class_chain _root_.Ir.doc "review4erj.JTE"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JTE"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JTE"

achates_tv_class_last _root_.Ir.doc "review4erj.JTE"

achates_tv_tree_root _root_.Ir.doc "review4erj.JTE"

achates_tv_class_fields _root_.Ir.doc "review4erj.JTE"

achates_tv_class_names _root_.Ir.doc "review4erj.JTE"

achates_tv_class_chain _root_.Ir.doc "review4erj.JW"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JW"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JW"

achates_tv_class_last _root_.Ir.doc "review4erj.JW"

achates_tv_tree_root _root_.Ir.doc "review4erj.JW"

achates_tv_class_fields _root_.Ir.doc "review4erj.JW"

achates_tv_class_names _root_.Ir.doc "review4erj.JW"

achates_tv_class_chain _root_.Ir.doc "review4erj.JWA"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JWA"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JWA"

achates_tv_class_last _root_.Ir.doc "review4erj.JWA"

achates_tv_tree_root _root_.Ir.doc "review4erj.JWA"

achates_tv_class_fields _root_.Ir.doc "review4erj.JWA"

achates_tv_class_names _root_.Ir.doc "review4erj.JWA"

achates_tv_class_chain _root_.Ir.doc "review4erj.JWB"

achates_tv_subclass_index _root_.Ir.doc "review4erj.JWB"

achates_tv_class_node_index _root_.Ir.doc "review4erj.JWB"

achates_tv_class_last _root_.Ir.doc "review4erj.JWB"

achates_tv_tree_root _root_.Ir.doc "review4erj.JWB"

achates_tv_class_fields _root_.Ir.doc "review4erj.JWB"

achates_tv_class_names _root_.Ir.doc "review4erj.JWB"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "review4erj.JWB"

achates_tv_variants _root_.Ir.doc "review4erj.JWA"

achates_tv_permits_begin _root_.Ir.doc "review4erj.JW"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JW" 0 "review4erj.JWA"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JW" 1 "review4erj.JWB"

achates_tv_permits_end _root_.Ir.doc "review4erj.JW" 2

achates_tv_permits_finish _root_.Ir.doc "review4erj.JW" 1 "review4erj.JWB"

achates_tv_permits_finish _root_.Ir.doc "review4erj.JW" 0 "review4erj.JWA"

achates_tv_variants _root_.Ir.doc "review4erj.JW"

achates_tv_variants _root_.Ir.doc "review4erj.JTE"

achates_tv_variants _root_.Ir.doc "review4erj.JTC"

achates_tv_permits_begin _root_.Ir.doc "review4erj.JT"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JT" 0 "review4erj.JTC"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JT" 1 "review4erj.JTE"

achates_tv_permits_end _root_.Ir.doc "review4erj.JT" 2

achates_tv_permits_finish _root_.Ir.doc "review4erj.JT" 1 "review4erj.JTE"

achates_tv_permits_finish _root_.Ir.doc "review4erj.JT" 0 "review4erj.JTC"

achates_tv_variants _root_.Ir.doc "review4erj.JT"

achates_tv_variants _root_.Ir.doc "review4erj.JOneA"

achates_tv_permits_begin _root_.Ir.doc "review4erj.JOne"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JOne" 0 "review4erj.JOneA"

achates_tv_permits_end _root_.Ir.doc "review4erj.JOne" 1

achates_tv_permits_finish _root_.Ir.doc "review4erj.JOne" 0 "review4erj.JOneA"

achates_tv_variants _root_.Ir.doc "review4erj.JOne"

achates_tv_variants _root_.Ir.doc "review4erj.JD"

achates_tv_variants _root_.Ir.doc "review4erj.JC"

achates_tv_permits_begin _root_.Ir.doc "review4erj.JM"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JM" 0 "review4erj.JC"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JM" 1 "review4erj.JD"

achates_tv_permits_end _root_.Ir.doc "review4erj.JM" 2

achates_tv_permits_finish _root_.Ir.doc "review4erj.JM" 1 "review4erj.JD"

achates_tv_permits_finish _root_.Ir.doc "review4erj.JM" 0 "review4erj.JC"

achates_tv_variants _root_.Ir.doc "review4erj.JM"

achates_tv_variants _root_.Ir.doc "review4erj.JB"

achates_tv_variants _root_.Ir.doc "review4erj.JA"

achates_tv_permits_begin _root_.Ir.doc "review4erj.JS"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JS" 0 "review4erj.JA"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JS" 1 "review4erj.JB"

achates_tv_permits_visit _root_.Ir.doc "review4erj.JS" 2 "review4erj.JM"

achates_tv_permits_end _root_.Ir.doc "review4erj.JS" 3

achates_tv_permits_finish _root_.Ir.doc "review4erj.JS" 2 "review4erj.JM"

achates_tv_permits_finish _root_.Ir.doc "review4erj.JS" 1 "review4erj.JB"

achates_tv_permits_finish _root_.Ir.doc "review4erj.JS" 0 "review4erj.JA"

achates_tv_variants _root_.Ir.doc "review4erj.JS"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JS"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JA"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JB"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JM"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JC"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JD"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JH"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JHM"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JOne"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JOneA"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JT"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JTC"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JTE"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JW"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JWA"

achates_tv_variant_parent_index _root_.Ir.doc "review4erj.JWB"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JA"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JB"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JC"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JD"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JH"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JHM"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JOneA"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JTC"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JTE"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JWA"

achates_tv_variant_selected _root_.Ir.doc "review4erj.JWB"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 8

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JOne"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 8) "review4erj.JOne"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JOne"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JOne"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JS"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 8) "review4erj.JS"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JS"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JS"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JT"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 8) "review4erj.JT"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JT"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JT"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JW"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 8) "review4erj.JW"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JW"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JW"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JA"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JA"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JB"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JB"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JC"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JD"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JD"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JH"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JHM"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JOneA"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JOneA"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JTC"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JTC"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JTE"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JTE"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JWA"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JWA"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JWB"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JWB"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JOneA")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JOne" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JOne" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JOne"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JOneA")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JOne" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JOne" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JOne"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JTE")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JTC")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JT" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JT" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JT" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JT"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JTE")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JTC")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JT" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JT" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JT" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JT"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JWB")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JWA")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JW" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JW" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JW" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JW"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JWB")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JWA")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JW" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JW" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JW" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JW"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JC"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JD")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JC")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JM" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JM" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JM" 0)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JB")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "review4erj.JA")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JS" 3)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JS" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JS" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "review4erj.JS" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JM"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JD")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JC")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JM" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JM" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JM" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JM"

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JS"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JB")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "review4erj.JA")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JS" 3)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JS" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JS" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "review4erj.JS" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "review4erj.JS"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JHM"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review4erj.JH"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JM"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JS"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JT"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review4erj.JS"

achates_tv_value_fields _root_.Ir.doc "review4erj.JA"

achates_tv_value_fields _root_.Ir.doc "review4erj.JB"

achates_tv_value_fields _root_.Ir.doc "review4erj.JM"

achates_tv_value_fields _root_.Ir.doc "review4erj.JC"

achates_tv_value_fields _root_.Ir.doc "review4erj.JD"

achates_tv_value_fields _root_.Ir.doc "review4erj.JH"

achates_tv_value_fields _root_.Ir.doc "review4erj.JHM"

achates_tv_value_fields _root_.Ir.doc "review4erj.JOne"

achates_tv_value_fields _root_.Ir.doc "review4erj.JOneA"

achates_tv_value_fields _root_.Ir.doc "review4erj.JT"

achates_tv_value_fields _root_.Ir.doc "review4erj.JTC"

achates_tv_value_fields _root_.Ir.doc "review4erj.JTE"

achates_tv_value_fields _root_.Ir.doc "review4erj.JW"

achates_tv_value_fields _root_.Ir.doc "review4erj.JWA"

achates_tv_value_fields _root_.Ir.doc "review4erj.JWB"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JA"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JB"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JC"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JD"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JH"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JHM"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JM" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JM")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 8) "review4erj.JM" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JM")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JM" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JM")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JM" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JM")

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JOneA"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JS" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JS")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 8) "review4erj.JS" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JS")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JS" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JS")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JS" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JS")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JT" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JT")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 8) "review4erj.JT" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JT")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JT" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JT")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JT" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JT")

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JTC"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JTE"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JW" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JW")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 8) "review4erj.JW" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JW")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "review4erj.JW" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JW")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "review4erj.JW" (achates_tv_variant_values% _root_.Ir.doc "review4erj.JW")

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JWA"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JWB"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review4erj.JOneA#f()I" _root_.review4erj.JOneA.f

achates_tv_scalar_entry _root_.Ir.doc "review4erj.JS#k(I)I" _root_.review4erj.JS.k

achates_tv_scalar_entry _root_.Ir.doc "review4erj.JW#a()I" _root_.review4erj.JW.a

achates_tv_scalar_entry _root_.Ir.doc "review4erj.JW#b()I" _root_.review4erj.JW.b

achates_tv_scalar_entry _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" _root_.review4erj.Round4eJ.callChain

achates_tv_scalar_entry _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" _root_.review4erj.Round4eJ.callTwo

achates_tv_scalar_entry _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I" _root_.review4erj.Round4eJ.deepM

achates_tv_scalar_entry _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" _root_.review4erj.Round4eJ.viaArr

achates_tv_scalar_entry _root_.Ir.doc "review4erj.Round4eJ#wr([I)V" _root_.review4erj.Round4eJ.wr

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JOneA#f()I" _root_.review4erj.JOneA.f _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JOneA#f()I" _root_.review4erj.JOneA.f _root_.Sem.Tv.Direction.backward

-- tv-method: "review4erj.JOneA#f()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review4erj.JOneA.f.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.JOneA#f()I" _root_.review4erj.JOneA.f [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review4erj.JS#k(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review4erj.JS.k.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.JS#k(I)I" _root_.review4erj.JS.k [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JW#b()I" _root_.review4erj.JW.b _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JW#b()I" _root_.review4erj.JW.b _root_.Sem.Tv.Direction.backward

-- tv-method: "review4erj.JW#b()I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review4erj.JW.b.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.JW#b()I" _root_.review4erj.JW.b [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JW#a()I" _root_.review4erj.JW.a _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.JW#a()I" _root_.review4erj.JW.a _root_.Sem.Tv.Direction.backward

-- tv-method: "review4erj.JW#a()I"
-- tv-kinds: call.cha,expr.binop,expr.const,expr.load,op.imul,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review4erj.JW.a.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.JW#a()I" _root_.review4erj.JW.a [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" _root_.review4erj.Round4eJ.callChain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" _root_.review4erj.Round4eJ.callChain _root_.Sem.Tv.Direction.backward

-- tv-method: "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I"
-- tv-kinds: call.cha,expr.binop,expr.const,expr.load,op.iadd,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review4erj.Round4eJ.callChain.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.Round4eJ#callChain(Lreview4erj/JW;)I" _root_.review4erj.Round4eJ.callChain [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" _root_.review4erj.Round4eJ.callTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" _root_.review4erj.Round4eJ.callTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I"
-- tv-kinds: call.cha,expr.load,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review4erj.Round4eJ.callTwo.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.Round4eJ#callTwo(Lreview4erj/JW;)I" _root_.review4erj.Round4eJ.callTwo [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I" _root_.review4erj.Round4eJ.deepM _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I" _root_.review4erj.Round4eJ.deepM _root_.Sem.Tv.Direction.backward

-- tv-method: "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.test,narrow,op.icmpne,op.isub,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem review4erj.Round4eJ.deepM.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I" _root_.review4erj.Round4eJ.deepM [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#wr([I)V" _root_.review4erj.Round4eJ.wr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#wr([I)V" _root_.review4erj.Round4eJ.wr _root_.Sem.Tv.Direction.backward

-- tv-method: "review4erj.Round4eJ#wr([I)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review4erj.Round4eJ.wr.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.Round4eJ#wr([I)V" _root_.review4erj.Round4eJ.wr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" _root_.review4erj.Round4eJ.viaArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" _root_.review4erj.Round4eJ.viaArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.elem,place.field,place.local,sealed,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review4erj.Round4eJ.viaArr.tv : _root_.Sem.tv _root_.Ir.doc "review4erj.Round4eJ#viaArr(Lreview4erj/JH;)I" _root_.review4erj.Round4eJ.viaArr [0] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
